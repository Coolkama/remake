#!/usr/bin/env python3
"""Recover the dictionary, compressed replies and conversation dispatch data.

Lookup, expansion and keyword matching are checked against isolated original
Z80 routines. Dispatch addresses are evidence, not a complete native AI model.
"""
import json

from movie_binary import ROOT, call, char, encode, memory, oracle, word


def dictionary(m):
    entries = []
    p = 0x7A0E
    while m[p] != 255:
        start = p
        assert m[p] & 128
        p += 1
        while m[p] < 128:
            p += 1
        codes = [b & 127 for b in m[start:p]]
        entries.append({'id': len(entries), 'address': start,
                        'codes': codes, 'text': ''.join(char(b) for b in codes)})
    assert p == 0x7C1A and len(entries) == 128
    return entries


def expand_reply(m, raw, words):
    # EA53 clears 27 characters only. In particular response 21 skips over the
    # existing FF at character 27 before writing another FF at character 28.
    buffer = list(m[0xB9AD:0xB9ED])
    buffer[:27] = [3] * 27
    cursor = 0
    for token in raw:
        if token < 128:
            codes = words[token]['codes']
            buffer[cursor:cursor + len(codes)] = codes
            cursor += len(codes) + 1
        elif token < 192:
            if token & 32:
                buffer[cursor] = 31
                cursor += 1
            cursor += (token & 31) if token & 31 else -1
        else:
            suffix = token & 7
            if suffix:
                buffer[cursor - 1] = m[0xEA92 + suffix]
            buffer[cursor] = 255
            return buffer
        assert 0 <= cursor < len(buffer)
    raise ValueError('Unterminated reply')


def match_word(codes, keyword_id):
    sim, tracer = oracle()
    sim.memory[0xB9AD:0xB9AD + len(codes) + 1] = codes + [255]
    sim.memory[0x9581:0x9585] = [1, 0xAD, 0xB9, len(codes)]
    sim.memory[0x9CDD] = keyword_id
    call(sim, tracer, 0x75E3, hl=0x9CDD, de=1, bc=0x0100, iy=0x9581)
    return not bool(sim.registers[1] & 0x40)  # NZ signals a match at 761A.


def dispatch_table(m, words, address, count, stride=3):
    entries = []
    for p in range(address, address + count * stride, stride):
        row = {'address': p, 'keyword_id': m[p], 'keyword': words[m[p]]['text'],
               'raw': list(m[p:p + stride])}
        if stride == 3:
            row['handler_address'] = word(m, p + 1)
        elif stride == 6:
            row['secondary_keywords'] = dispatch_table(m, words, word(m, p + 2), m[p + 1])
            row['fallback_handler_address'] = word(m, p + 4)
        entries.append(row)
    return entries


def main():
    source = memory()
    words = dictionary(source)
    lookups = matches = 0
    for entry in words:
        sim, tracer = oracle()
        call(sim, tracer, 0x7825, a=entry['id'], hl=0x7A0D)
        assert (sim.registers[6] << 8 | sim.registers[7]) == entry['address']
        lookups += 1
        assert match_word(entry['codes'], entry['id']), entry['text']
        assert not match_word(entry['codes'] + encode('X'), entry['id']), entry['text']
        matches += 2

    replies = []
    p = 0x76B8
    while p < 0x77DB:
        start = p
        while source[p] < 192:
            p += 1
        p += 1
        raw = list(source[start:p])
        expected = expand_reply(source, raw, words)
        sim, tracer = oracle()
        call(sim, tracer, 0x77EE, a=len(replies))
        assert (sim.registers[6] << 8 | sim.registers[7]) == start
        call(sim, tracer, 0xEA53, de=start, ix=0x8200)
        assert list(sim.memory[0xB9AD:0xB9ED]) == expected, len(replies)
        codes = expected[:expected.index(255)]
        text = ''.join(char(code) for code in codes)
        replies.append({'id': len(replies), 'address': start, 'tokens': raw,
                        'codes': codes, 'text': text,
                        'screen_lines': [text[i:i + 9] for i in range(0, len(text), 9)]})
    assert p == 0x77DB and len(replies) == 57

    room_words = {source[p]: words[source[p + 5]]['text'] for p in range(0x77E4, 0x77E9)}
    special_words = {source[p]: source[p + 3] for p in range(0x73B0, 0x73B3)}
    room_overrides = [
        {'room_id': rid, 'room_hex': f'{rid:02X}', 'reply_id': reply,
         'reply': replies[reply]['text']} for rid, reply in special_words.items()]
    gates = [{'address': p, 'room_id': source[p], 'room_hex': f'{source[p]:02X}',
              'initial_flags': source[p + 1], 'condition_kind': source[p + 1] >> 4,
              'instruction_reply_id': 0x32 + (source[p + 1] & 15)}
             for p in range(0x72F8, 0x731C, 2)]
    ending = ''.join(char(b) for b in source[0x7939:0x7950])
    result = {
        'source': 'snapshots/movie_original_entry.z80',
        'dictionary': words, 'replies': replies,
        'matching': {'routine': '75E3/75E6', 'rule': 'Exact encoded word length and content; bit 7 ignored during comparison.',
                     'tokeniser': '731D replaces period, comma, question mark and exclamation mark with spaces; apostrophe is retained.',
                     'scope': 'Matcher tests bypass the interactive text-entry/tokenisation path.'},
        'dispatch': {'general': dispatch_table(source, words, 0x7630, 8),
                     'questions': dispatch_table(source, words, 0x763C, 7),
                     'conditional': dispatch_table(source, words, 0x7651, 6, 6),
                     'question_openers': [words[b]['text'] for b in source[0x76A8:0x76AC]]},
        'special_rooms': {'fallback_reply_table': room_overrides,
                          'scope': 'Tables used by 7386-73AE. Earlier room/keyword branches can bypass the fallback reply table; these are not unconditional room replies.',
                          'keyword_checks': [{'room_id': r, 'room_hex': f'{r:02X}', 'keyword': w}
                                             for r, w in room_words.items()],
                          'room_79': 'Separate handler at 73DA; not interpreted as an ordinary reply.'},
        'progression': {'table': gates, 'routine': '7875-7938', 'ending_text': ending,
                        'scope': 'Raw conditions and reply IDs only. These are not verified puzzle solutions or an end-to-end ending test.'},
        'scope': 'Complete 128-entry dictionary and 57-entry static reply bank at this baseline; dynamic replies and state-dependent actions remain to be reconstructed.'}
    (ROOT / 'analysis/dialogue.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
    report = {'dictionary_entries': len(words), 'original_dictionary_lookup_checks': lookups,
              'original_keyword_match_checks': matches, 'static_replies': len(replies),
              'original_reply_lookup_checks': len(replies),
              'original_reply_buffer_checks': len(replies), 'reply_buffer_bytes_per_check': 64,
              'progression_records_extracted': len(gates), 'mismatches': 0}
    (ROOT / 'analysis/dialogue_validation.json').write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(report))


if __name__ == '__main__':
    main()
