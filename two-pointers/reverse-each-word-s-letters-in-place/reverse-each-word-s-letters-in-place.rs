// Reverse Each Word's Letters In-Place (Two pointers, Easy)
// https://firecode.io/problems/rs/reverse-each-word-s-letters-in-place?ref=gh
// Solved 2026-10-28

pub struct Solution;

impl Solution {
    pub fn reverse_words(&self, s: String) -> String {
        let mut bytes = s.into_bytes();
        let n = bytes.len();
        let mut i = 0;
        while i < n {
            let mut j = i;
            while j < n && bytes[j] != b' ' {
                j += 1;
            }
            bytes[i..j].reverse();
            i = j + 1;
        }
        String::from_utf8(bytes).unwrap()
    }
}
