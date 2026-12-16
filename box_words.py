"""Head projection for compositions of A, B and boxes, as in note 41."""

# Nonnegative letters refer to boxed words. A pair is a rigid variable head
# with an argument count. The other two letters act on every nonempty word.
A, B = -1, -2


class Words:
    def __init__(self):
        self.ids = {}
        self.words = []

    def box(self, w):
        if w not in self.ids:
            self.ids[w] = len(self.words)
            self.words.append(w)
        return self.ids[w]

    def act(self, w, x):
        for c in reversed(w):
            if type(c) == tuple:
                x = ((c[0], c[1] + 1),)
            elif c == B:
                x = (self.box(x),)
            elif c == A:
                j = self.box(x)
                x = (j, j, self.box((j,)), B)
            else:
                x = self.words[c] + x
        return x

    def head(self, w, limit):
        for i in range(limit + 1):
            if len(w) == 1 and type(w[0]) == tuple:
                return i, *w[0]
            if i < limit:
                w = self.act(w, ((i + 1, 0),))

    def double(self, w):
        # (F ∘ B) w
        return w + w + (self.box(w), B)

    def example(self):
        d = self.double((A,))
        e = self.double(d)
        return self.act(e, self.act(e, e + (B,)))


if __name__ == "__main__":
    words = Words()
    print(words.head(words.example(), 150000))
