pub fn reverse(input: &str) -> String {
    let chars = input.chars(); // returns an iterator
    let reverse_chars = chars.rev(); // returns an iterator that is reversed
    reverse_chars.collect() // collects into a String (inferred from the function declaration) return keyword is optional!
}
