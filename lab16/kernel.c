#define COM1 0x3F8

static inline void outb(unsigned short port, unsigned char value)
{
    __asm__ volatile ("outb %0, %1" : : "a"(value), "Nd"(port));
}

static inline unsigned char inb(unsigned short port)
{
    unsigned char value;
    __asm__ volatile ("inb %1, %0" : "=a"(value) : "Nd"(port));
    return value;
}

static void serial_init(void)
{
    outb(COM1 + 1, 0x00);  // UART interrupts off
    outb(COM1 + 3, 0x80);  // enable divisor latch
    outb(COM1 + 0, 0x03);  // 115200 / 3 = 38400 baud
    outb(COM1 + 1, 0x00);
    outb(COM1 + 3, 0x03);  // 8 data bits, no parity, 1 stop bit
    outb(COM1 + 2, 0xC7);  // enable and clear FIFOs
    outb(COM1 + 4, 0x0B);  // DTR, RTS, OUT2
}

static void serial_putc(char c)
{
    while (!(inb(COM1 + 5) & 0x20)) { }  // wait for transmitter
    outb(COM1, c);
}

static char serial_getc(void)
{
    while (!(inb(COM1 + 5) & 0x01)) { }  // wait for data
    return (char)inb(COM1);
}

static void serial_print(const char *s)
{
    while (*s)
        serial_putc(*s++);
}

void kmain(void)
{
    serial_init();
    serial_print("Hello from C Kernel!\r\nInput: ");
    char previous = 0;
    for (;;) {
        char c = serial_getc();
        if (c == '\r' || c == '\n') {
            if (!(previous == '\r' && c == '\n'))
                serial_print("\r\nInput: ");
        } else {
            serial_putc(c);
        }
        previous = c;
    }
}
