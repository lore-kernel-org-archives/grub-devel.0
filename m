Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNIjj-0007Nc-A9
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 13:16:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNIjh-0007ND-Ea
 for grub-devel@gnu.org; Fri, 19 Mar 2021 13:16:33 -0400
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731]:46671)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNIje-0003c7-Az
 for grub-devel@gnu.org; Fri, 19 Mar 2021 13:16:33 -0400
Received: by mail-qk1-x731.google.com with SMTP id z10so3678061qkz.13
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 10:16:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=ls74BiUZ2FfT4aDcy8BlkXRfGEo4dBp6Aaan89sugfs=;
 b=V25EnVZrXBuoVHVekc4td/fI7o8qtSaj7Eq1CekWdR0/DL8EEYRQy3SbKXmp3WjTsv
 mF3gr7Dww7wB+gNEUKBM8CuMQuBPB8WYrDohh29zs1ifzy6jqrY78wctSixr3PHwpBQu
 wYy2Siy3qiAPHfkpE7diky8+kvUYC0YaoruNqQxzxd2YHTNiR+l0Mv/fJpUgEbHU0mEN
 RLA7A63rR/t4AztdqAhbWZ+Y6byBeEnlHmukaNrLOtXXta7wVTqgMdn471fzadOPkJ+W
 e4LL/1eYWlaHezYYylkjuqYstFafzw/NXK9l+E5rJ/rqAwDRqDbIvxH44zJV/AlXjVyY
 xBsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=ls74BiUZ2FfT4aDcy8BlkXRfGEo4dBp6Aaan89sugfs=;
 b=YkkdAHzkYtIRuvRi201u5FOiOBe2dKGUqOgf77Hb7BHtMCex28J7qCHnWQ6xY4liLq
 sKkRSTxRHFmL3exPwiApzWaIHK1MxbPIVbA/+JtHfD5LCoUTPRclVACecKFRg3RIEzS9
 Mf5tKvmWDJwGbjXy7kINC8XU/69d+Cy+oaazYvVMREYzMtOd8cdSb8tKgC6b2oGxUXi4
 QdXbFOPvwrVBk+w07ma3riqg/zwv81JeZYWnNQaNCeQDW2G03Y8qa0mtRbreCavWvdYk
 3V3ENETtcgQ7WIY/DZo87lVKwaKc72cyBBuyD51pZGGjVnBgqY3uojxnMuXH6T2jbz5A
 jzDA==
X-Gm-Message-State: AOAM532zivfHRUivLdhv+Jk5B1BBAI1p7xxqf/tYNLT2i2HZPh77iNll
 18w4f+swEl4PWhx+MjNGHmPIoKf5SjXZyQ==
X-Google-Smtp-Source: ABdhPJyVdGq6HMNNDk/jAUK3wTP2eZ4+RwdoexFbCB5oPtGPxNSZrj27vXlpfvQIeyS/NHOrMzvR+g==
X-Received: by 2002:ae9:e008:: with SMTP id m8mr10326194qkk.17.1616174188970; 
 Fri, 19 Mar 2021 10:16:28 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id w6sm4106887qtt.96.2021.03.19.10.16.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 10:16:28 -0700 (PDT)
Date: Fri, 19 Mar 2021 12:16:23 -0500
From: Glenn Washburn <development@efficientek.com>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Matthias Lange
 <matthias.lange@kernkonzept.com>
Subject: Re: [PATCH 3/5] ns8250: Add base support for MMIO UARTs
Message-ID: <20210319121623.1119889e@crass-HP-ZBook-15-G2>
In-Reply-To: <20210318220728.495970-4-benh@kernel.crashing.org>
References: <20210318220728.495970-1-benh@kernel.crashing.org>
 <20210318220728.495970-4-benh@kernel.crashing.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Mar 2021 17:16:34 -0000

On Fri, 19 Mar 2021 09:07:26 +1100
Benjamin Herrenschmidt <benh@kernel.crashing.org> wrote:

> This adds the ability for the driver to access UARTs via MMIO instead
> of PIO selectively at runtime, and exposes a new function to add an
> MMIO port.
> 
> Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
> ---
>  docs/grub.texi          |  3 +-
>  grub-core/term/ns8250.c | 78
> ++++++++++++++++++++++++++++++++--------- grub-core/term/serial.c |
> 22 ++++++++++-- include/grub/serial.h   | 10 +++++-
>  4 files changed, 92 insertions(+), 21 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index eeb3118eb..4a3287119 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3878,7 +3878,8 @@ Commands usable anywhere in the menu and in the
> command-line. Initialize a serial device. @var{unit} is a number in
> the range 0-3 specifying which serial port to use; default is 0,
> which corresponds to the port often called COM1. @var{port} is the
> I/O port where the UART 

Perhaps instead of
  "@var{port} is the I/O port where the UART is to be found"
it should be changed to
  "@var{port} is the I/O port or MMIO address where the UART is to be
  found" 

> -is to be found; if specified it takes precedence over @var{unit}. 
> +is to be found; if specified it takes precedence over @var{unit}. It
>can 
> +also be ``mmio'' followed by the MMIO address of the port in
> hexadecimal. 

This was unclear to me without reading the source. "It can also be
``mmio''" -- perhaps "It" should be "The port argument can also be an
MMIO address in hexadecimal prefixed by ``mmio''".

Or if the change in my first comment is made the whole sentence could
instead read:
  "The form of the MMIO address port argument is ``mmio'' followed by
  the MMIO address in hexadecimal." 

> @var{speed} is the
> transmission speed; default is 9600. @var{word} and @var{stop} are
> the number of data bits and stop bits. Data bits must be in the range
> 5-8 and stop bits must be 1 or 2. Default is 8 data diff --git
> a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c index
> 39809d042..183e14b3b 100644 --- a/grub-core/term/ns8250.c
> +++ b/grub-core/term/ns8250.c
> @@ -44,6 +44,24 @@ static int dead_ports = 0;
>  #define DEFAULT_BASE_CLOCK 115200
>  #endif
>  
> +static inline unsigned char
> +ns8250_reg_read (struct grub_serial_port *port, grub_addr_t reg)
> +{
> +  asm volatile("" : : : "memory");
> +  if (port->mmio)
> +    return *((volatile unsigned char *)(port->mmio_base + reg));
> +  return grub_inb (port->port + reg);
> +}
> +
> +static inline void
> +ns8250_reg_write (struct grub_serial_port *port, unsigned char
> value, grub_addr_t reg) +{
> +  asm volatile("" : : : "memory");
> +  if (port->mmio)
> +    *((volatile char *)(port->mmio_base + reg)) = value;
> +  else
> +    grub_outb (value, port->port + reg);
> +}
>  
>  /* Convert speed to divisor.  */
>  static unsigned short
> @@ -94,43 +112,42 @@ do_real_config (struct grub_serial_port *port)
>    divisor = serial_get_divisor (port, &port->config);
>  
>    /* Turn off the interrupt.  */
> -  grub_outb (0, port->port + UART_IER);
> +  ns8250_reg_write (port, 0, UART_IER);
>  
>    /* Set DLAB.  */
> -  grub_outb (UART_DLAB, port->port + UART_LCR);
> +  ns8250_reg_write (port, UART_DLAB, UART_LCR);
>  
> -  /* Set the baud rate.  */
> -  grub_outb (divisor & 0xFF, port->port + UART_DLL);
> -  grub_outb (divisor >> 8, port->port + UART_DLH);
> +  ns8250_reg_write (port, divisor & 0xFF, UART_DLL);
> +  ns8250_reg_write (port, divisor >> 8, UART_DLH);
>  
>    /* Set the line status.  */
>    status |= (parities[port->config.parity]
>  	     | (port->config.word_len - 5)
>  	     | stop_bits[port->config.stop_bits]);
> -  grub_outb (status, port->port + UART_LCR);
> +  ns8250_reg_write (port, status, UART_LCR);
>  
>    if (port->config.rtscts)
>      {
>        /* Enable the FIFO.  */
> -      grub_outb (UART_ENABLE_FIFO_TRIGGER1, port->port + UART_FCR);
> +      ns8250_reg_write (port, UART_ENABLE_FIFO_TRIGGER1, UART_FCR);
>  
>        /* Turn on DTR and RTS.  */
> -      grub_outb (UART_ENABLE_DTRRTS, port->port + UART_MCR);
> +      ns8250_reg_write (port, UART_ENABLE_DTRRTS, UART_MCR);
>      }
>    else
>      {
>        /* Enable the FIFO.  */
> -      grub_outb (UART_ENABLE_FIFO_TRIGGER14, port->port + UART_FCR);
> +      ns8250_reg_write (port, UART_ENABLE_FIFO_TRIGGER14, UART_FCR);
>  
>        /* Turn on DTR, RTS, and OUT2.  */
> -      grub_outb (UART_ENABLE_DTRRTS | UART_ENABLE_OUT2, port->port +
> UART_MCR);
> +      ns8250_reg_write (port, UART_ENABLE_DTRRTS | UART_ENABLE_OUT2,
> UART_MCR); }
>  
>    /* Drain the input buffer.  */
>    endtime = grub_get_time_ms () + 1000;
> -  while (grub_inb (port->port + UART_LSR) & UART_DATA_READY)
> +  while (ns8250_reg_read (port, UART_LSR) & UART_DATA_READY)
>      {
> -      grub_inb (port->port + UART_RX);
> +      ns8250_reg_read (port, UART_RX);
>        if (grub_get_time_ms () > endtime)
>  	{
>  	  port->broken = 1;
> @@ -146,8 +163,8 @@ static int
>  serial_hw_fetch (struct grub_serial_port *port)
>  {
>    do_real_config (port);
> -  if (grub_inb (port->port + UART_LSR) & UART_DATA_READY)
> -    return grub_inb (port->port + UART_RX);
> +  if (ns8250_reg_read (port, UART_LSR) & UART_DATA_READY)
> +    return ns8250_reg_read (port, UART_RX);
>  
>    return -1;
>  }
> @@ -167,7 +184,7 @@ serial_hw_put (struct grub_serial_port *port,
> const int c) else
>      endtime = grub_get_time_ms () + 200;
>    /* Wait until the transmitter holding register is empty.  */
> -  while ((grub_inb (port->port + UART_LSR) & UART_EMPTY_TRANSMITTER)
> == 0)
> +  while ((ns8250_reg_read (port, UART_LSR) & UART_EMPTY_TRANSMITTER)
> == 0) {
>        if (grub_get_time_ms () > endtime)
>  	{
> @@ -180,7 +197,7 @@ serial_hw_put (struct grub_serial_port *port,
> const int c) if (port->broken)
>      port->broken--;
>  
> -  grub_outb (c, port->port + UART_TX);
> +  ns8250_reg_write (port, c, UART_TX);
>  }
>  
>  /* Initialize a serial device. PORT is the port number for a serial
> device. @@ -260,6 +277,7 @@ grub_ns8250_init (void)
>  	com_ports[i].name = com_names[i];
>  	com_ports[i].driver = &grub_ns8250_driver;
>  	com_ports[i].port = serial_hw_io_addr[i];
> +	com_ports[i].mmio = 0;
>  	err = grub_serial_config_defaults (&com_ports[i]);
>  	if (err)
>  	  grub_print_error ();
> @@ -311,8 +329,36 @@ grub_serial_ns8250_add_port (grub_port_t port)
>      }
>    p->driver = &grub_ns8250_driver;
>    grub_serial_config_defaults (p);
> +  p->mmio = 0;
>    p->port = port;
>    grub_serial_register (p);  
>  
>    return p->name;
>  }
> +
> +char *
> +grub_serial_ns8250_add_mmio(grub_addr_t addr)
> +{
> +  struct grub_serial_port *p;
> +  unsigned i;
> +  for (i = 0; i < GRUB_SERIAL_PORT_NUM; i++)
> +    if (com_ports[i].mmio &&  com_ports[i].mmio_base == addr)
> +	return com_names[i];
> +
> +  p = grub_malloc (sizeof (*p));
> +  if (!p)
> +    return NULL;
> +  p->name = grub_xasprintf ("mmio%llx", (unsigned long long) addr);
> +  if (!p->name)
> +    {
> +      grub_free (p);
> +      return NULL;
> +    }
> +  p->driver = &grub_ns8250_driver;
> +  grub_serial_config_defaults (p);
> +  p->mmio = 1;
> +  p->mmio_base = addr;
> +  grub_serial_register (p);
> +
> +  return p->name;
> +}
> diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
> index f9271b092..7d4dbb2de 100644
> --- a/grub-core/term/serial.c
> +++ b/grub-core/term/serial.c
> @@ -160,6 +160,18 @@ grub_serial_find (const char *name)
>        if (!name)
>  	return NULL;
>  
> +      FOR_SERIAL_PORTS (port)
> +	if (grub_strcmp (port->name, name) == 0)
> +	  break;
> +    }
> +  if (!port && grub_memcmp (name, "mmio", sizeof ("mmio") - 1) == 0
> +      && grub_isxdigit (name [sizeof ("mmio") - 1]))

It would look nicer if the prefix were "mmio:" to more clearly mark it
as a prefix.

> +    {
> +      name = grub_serial_ns8250_add_mmio (grub_strtoul (&name[sizeof
> ("mmio") - 1],
> +							0, 16),
> NULL);
> +      if (!name)
> +	return NULL;
> +
>        FOR_SERIAL_PORTS (port)
>  	if (grub_strcmp (port->name, name) == 0)
>  	  break;
> @@ -195,14 +207,18 @@ grub_cmd_serial (grub_extcmd_context_t ctxt,
> int argc, char **args) if (state[OPTION_UNIT].set)
>      {
>        grub_snprintf (pname, sizeof (pname), "com%ld",
> -		     grub_strtoul (state[0].arg, 0, 0));
> +		     grub_strtoul (state[OPTION_UNIT].arg, 0, 0));
>        name = pname;
>      }
>  
>    if (state[OPTION_PORT].set)
>      {
> -      grub_snprintf (pname, sizeof (pname), "port%lx",
> -		     grub_strtoul (state[1].arg, 0, 0));
> +      if (grub_memcmp (state[OPTION_PORT].arg, "mmio", 4) == 0)
> +          grub_snprintf(pname, sizeof (pname), "%s",
> state[OPTION_PORT].arg);
> +      else
> +          grub_snprintf (pname, sizeof (pname), "port%lx",
> +                         grub_strtoul (state[OPTION_PORT].arg, 0,
> 0)); +
>        name = pname;
>      }
>  
> diff --git a/include/grub/serial.h b/include/grub/serial.h
> index 67379de45..a5756cd25 100644
> --- a/include/grub/serial.h
> +++ b/include/grub/serial.h
> @@ -86,9 +86,16 @@ struct grub_serial_port
>     */
>    union
>    {
> +    struct
> +    {
> +      int mmio;
> +      union {
>  #if defined(__mips__) || defined (__i386__) || defined (__x86_64__)
> -    grub_port_t port;
> +        grub_port_t port;
>  #endif
> +        grub_addr_t mmio_base;
> +      };
> +    };
>      struct
>      {
>        grub_usb_device_t usbdev;
> @@ -178,6 +185,7 @@ grub_serial_config_defaults (struct
> grub_serial_port *port) #if defined(__mips__) || defined (__i386__)
> || defined (__x86_64__) void grub_ns8250_init (void);
>  char *grub_serial_ns8250_add_port (grub_port_t port);
> +char *grub_serial_ns8250_add_mmio(grub_addr_t addr);
>  #endif
>  #ifdef GRUB_MACHINE_IEEE1275
>  void grub_ofserial_init (void);

Glenn

