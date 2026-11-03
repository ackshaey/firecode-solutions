// Merge Intervals (Intervals, Medium)
// https://firecode.io/problems/rs/merge-intervals?ref=gh
// Solved 2026-11-03

pub struct Solution;

impl Solution {
    pub fn merge_intervals(&self, mut intervals: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        intervals.sort_by_key(|interval| interval[0]);
        let mut merged: Vec<Vec<i32>> = Vec::new();
        for interval in &intervals {
            if merged.is_empty() || merged[merged.len() - 1][1] < interval[0] {
                merged.push(vec![interval[0], interval[1]]);
            } else {
                let last = merged.len() - 1;
                merged[last][1] = merged[last][1].max(interval[1]);
            }
        }
        merged
    }
}
