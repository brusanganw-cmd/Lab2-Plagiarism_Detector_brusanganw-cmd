# Plagiarism Detector

A Python command-line tool that analyzes two essays for plagiarism by comparing their text content and calculating similarity metrics.

## Features

- **Text Processing**: Cleans and normalizes text by removing punctuation and filtering common stop words
- **Word Search**: Find specific words and their occurrence counts in both essays
- **Common Words Analysis**: Identify and display words shared between essays
- **Plagiarism Detection**: Calculate Jaccard similarity percentage to detect potential plagiarism
- **Report Generation**: Optionally save similarity reports to a file

## Requirements

- Python 3.x
- No external dependencies required (uses only standard library: `string`, `os`)

## Usage

1. Prepare two essay files in an `essays/` directory:
   - `essays/essay1.txt`
   - `essays/essay2.txt`

2. Run the program:
   ```bash
   python plagiarism-detector.py
   ```

3. Follow the interactive prompts:
   - Enter a word to search for
   - Review common words between essays
   - View the plagiarism similarity percentage
   - Choose whether to save a report

## How It Works

### Similarity Calculation

The program uses the **Jaccard Similarity** metric:

$$\text{Jaccard Similarity} = \frac{|A \cap B|}{|A \cup B|} \times 100$$

Where:
- $A$ = set of unique words in essay 1
- $B$ = set of unique words in essay 2
- $|A \cap B|$ = number of common words
- $|A \cup B|$ = total number of unique words

### Plagiarism Threshold

- **≥ 50%**: High similarity detected (possible plagiarism)
- **< 50%**: Acceptable similarity level

## Output

The program generates:
1. **Console Output**: Word counts, common words, and similarity percentage
2. **Optional Report File**: Saved to `reports/similarity_report.txt` (if user chooses)

## Functions

| Function | Purpose |
|----------|---------|
| `clean_text(file_path)` | Reads, processes, and returns cleaned word list |
| `word_search(word, words1, words2)` | Displays occurrence count of a word in both essays |
| `common_words(words1, words2)` | Returns and displays words common to both essays |
| `jaccard_similarity(words1, words2)` | Calculates similarity percentage |
| `main()` | Orchestrates the program flow |

## Stop Words

The following common words are filtered during text processing:
`a`, `an`, `the`, `is`, `in`, `of`, `on`, `and`, `to`, `for`, `at`, `by`

## Example

```
Both essays processed successfully.

Enter a word to search for: python
'python' occurs 3 times in essay1 and 2 times in essay2.

Common words (45):
algorithm, analysis, code, data, function, programming, ...

Plagiarism similarity: 35.67%
Acceptable similarity level.

Save similarity report? (y/n): y
Report saved to reports/similarity_report.txt
```

## Error Handling

- Checks for missing or empty essay files before processing
- Handles file encoding issues with UTF-8
- Gracefully exits if required files are not found

## Author

brusanganw

## License

Academic project for Lab 2 - Plagiarism Detector