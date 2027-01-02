volatile unsigned int result;

static void print(const char *s)
{
    while (*s) {
        __asm__ volatile ("outb %0, $0xe9" : : "a"(*s));
        ++s;
    }
}

void kmain(void)
{
    print("Lab 11 - kmain() in 32-bit C\r\n");
    result = 5 + 3;
    print("Returning to Assembly\r\n");
}
