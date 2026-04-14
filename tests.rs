#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_compute() {
        assert_eq!(lib::compute(5), 10);
    }

    #[test]
    fn test_double() {
        assert_eq!(lib::double(5), 10);
    }
}
