from collections import Counter
def analyze_file(file):

    with open("sample.txt","r") as file:
        content = file.read()


    content = content.lower()
    words = content.split()
    

    word_count= Counter(words)
    total_words = len(words)
    unique_words= len(word_count)
    top_5_words = word_count.most_common(5)

    print("Total words:", total_words)
    print("Unique words:", unique_words)
    print("count of words ",word_count)

    print("\nTop 5 most common words:")
    for word, count in top_5_words:
        print(f"{word} → {count}")



    

stats= analyze_file("sample.txt")   