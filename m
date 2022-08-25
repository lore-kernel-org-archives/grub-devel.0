Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRISB-0003Ju-3I
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2022 15:23:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55186)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRIS7-0003Ix-Od
 for grub-devel@gnu.org; Thu, 25 Aug 2022 15:23:44 -0400
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f]:45046)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRIS5-0001AB-7H
 for grub-devel@gnu.org; Thu, 25 Aug 2022 15:23:43 -0400
Received: by mail-qt1-x82f.google.com with SMTP id g14so6489188qto.11
 for <grub-devel@gnu.org>; Thu, 25 Aug 2022 12:23:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=24HJG+cICGMFk8/Kvzyy1fyqBmvMU+iFk9vy9Hk8K94=;
 b=PXp0pqNKc7NB+cZLI/t/hZ/CYgPtiS78D6z8XECQGIUb7gHFOY2kLqcBc9IdMNdB0w
 2cOwRRBRJ4mpYfzI0Fl1Bh1oPWQi6VrIFoq0OIaFkdKtmCuNIbyvbTsx+VJV4lYEaR90
 X1HuLksvVLDZaOon9gq/J0VyOtHv5hI4SPRJWFAkqQb4P9+XPENe14K3mKfWvF11tvYu
 xQsq28zfWQm64iMPYUwbk+bQinu/fxnDitlNgSaMcbhQt9q9qgT6LYPwLpNz9U7qZTzC
 vYsuUSAmvwhb20EKeKOhu01Ax9pzArhISv2b1nG9a/ea3VYT+GF/QxM/JbvX0hDCTPNE
 d+Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=24HJG+cICGMFk8/Kvzyy1fyqBmvMU+iFk9vy9Hk8K94=;
 b=VrN8n/lAZFLTDJtZqn8JFysx42k1d+zUmXYCW50N9syyMsNxTifrR0v9qblXLDO1va
 W8hEidkiMuDeKNqp6maQ5048i0OSiK4CEMv9pM0F3VSyLuPsU8pyNr/hiyNJulAJXywy
 FBRuUY+lv4rFsxQhKcw+FhgoxjWxosW4cGNweuV0LnYGa/oeTSTxNPp/dIGgPL/5H70k
 rHPQhVY5ckaZLiNYS9a6IYqTpGcJQsWNUenTX1AkYV3IyP6zhE0ldgWGmjAsyKJu1TsS
 u3+AS9LMXb/edPAcU1h8b1tN7FwPuP2HxTNFoQMa6NPbgiKe0afGgFKnzimS5CtCKE8H
 8F7Q==
X-Gm-Message-State: ACgBeo14LU/Y+DvXf6n8hAAPhPl3nmjNPabPzO0aBu2R6nqjiZpTYNTL
 AIJYz6kCOLAGQeQuMRwL5eMsYCNrP5tjKw==
X-Google-Smtp-Source: AA6agR54DoecRQc1xYeKPsU2qb7TBYL0rbvVYpCZixmrHXHdcAOA0AXju9m1h6t9lkojWwFMEZRYIQ==
X-Received: by 2002:ac8:5cca:0:b0:344:9548:7bb8 with SMTP id
 s10-20020ac85cca000000b0034495487bb8mr5020756qta.347.1661455419781; 
 Thu, 25 Aug 2022 12:23:39 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 j15-20020a05620a288f00b006a793bde241sm205766qkp.63.2022.08.25.12.23.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Aug 2022 12:23:39 -0700 (PDT)
Date: Thu, 25 Aug 2022 14:23:34 -0500
From: Glenn Washburn <development@efficientek.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] term/serial: Add support for PCI serial devices
Message-ID: <20220825142320.47e09095@crass-HP-ZBook-15-G2>
In-Reply-To: <YwcuhbNktRBM6sPT@worktop.programming.kicks-ass.net>
References: <YwYLQ0YUNq387CzN@worktop.programming.kicks-ass.net>
 <20220824151355.6312d89d@crass-HP-ZBook-15-G2>
 <YwaRovV+dHhXZB1M@worktop.programming.kicks-ass.net>
 <20220824183627.62abec4e@crass-HP-ZBook-15-G2>
 <YwcuhbNktRBM6sPT@worktop.programming.kicks-ass.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 25 Aug 2022 19:23:45 -0000

On Thu, 25 Aug 2022 10:10:45 +0200
Peter Zijlstra <peterz@infradead.org> wrote:

> 
> 
> How's this then? seems to build. If this looks allright, I'll post it as
> v2 I suppose.

Yes, this is what I was thinking, with the nice addition of
GRUB_HAS_PCI, which I wasn't considering.

> 
> ---
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 5212dfab1369..c0683da2353b 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -224,12 +224,14 @@ kernel = {
>  
>    i386_efi = kern/i386/efi/init.c;
>    i386_efi = bus/pci.c;
> +  i386_efi_cppflags = '-DGRUB_HAS_PCI';

I imagine this should be enabled for all i386 and x86_64 targets, not
just the few that you have here. For instance, what about i386-pc,
which is the 32-bit BIOS target?

>  
>    x86_64 = kern/x86_64/dl.c;
>    x86_64_xen = kern/x86_64/dl.c;
>    x86_64_efi = kern/x86_64/efi/callwrap.S;
>    x86_64_efi = kern/i386/efi/init.c;
>    x86_64_efi = bus/pci.c;
> +  x86_64_efi_cppflags = '-DGRUB_HAS_PCI';
>  
>    xen = kern/i386/tsc.c;
>    xen = kern/i386/xen/tsc.c;
> @@ -271,6 +273,7 @@ kernel = {
>    i386_pc = term/i386/pc/console.c;
>  
>    i386_qemu = bus/pci.c;
> +  i386_qemu_cppflags = '-DGRUB_HAS_PCI';
>    i386_qemu = kern/vga_init.c;
>    i386_qemu = kern/i386/qemu/mmap.c;
>  
> @@ -303,6 +306,7 @@ kernel = {
>    mips_loongson = bus/bonito.c;
>    mips_loongson = bus/cs5536.c;
>    mips_loongson = bus/pci.c;
> +  mips_loongson_cppflags = '-DGRUB_HAS_PCI';
>    mips_loongson = kern/mips/loongson/init.c;
>    mips_loongson = term/at_keyboard.c;
>    mips_loongson = term/ps2.c;
> @@ -2047,6 +2051,8 @@ module = {
>    ieee1275 = term/ieee1275/serial.c;
>    mips_arc = term/arc/serial.c;
>    efi = term/efi/serial.c;
> +  x86 = term/pci/serial.c;
> +  mips_loongson = term/pci/serial.c;
>  
>    enable = terminfomodule;
>    enable = ieee1275;
> diff --git a/grub-core/term/pci/serial.c b/grub-core/term/pci/serial.c
> new file mode 100644
> index 000000000000..581d0760f9f4
> --- /dev/null
> +++ b/grub-core/term/pci/serial.c
> @@ -0,0 +1,83 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2000,2001,2002,2003,2004,2005,2007,2008,2009,2010  Free Software Foundation, Inc.

s/2000,2001,2002,2003,2004,2005,2007,2008,2009,2010/2022/

> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/serial.h>
> +#include <grub/term.h>
> +#include <grub/types.h>
> +#include <grub/pci.h>
> +#include <grub/mm.h>
> +#include <grub/misc.h>
> +
> +static int
> +find_pciserial (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
> +{
> +  grub_pci_address_t cmd_addr, class_addr, bar_addr;
> +  struct grub_serial_port *port;
> +  grub_uint32_t class, bar;
> +  grub_uint16_t cmdreg;
> +  int *nr = data;

I'd prefer a more descriptive name, like port_num.

> +  int err;

s/int/grub_err_t/

> +
> +  (void)pciid;
> +
> +  cmd_addr = grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
> +  cmdreg = grub_pci_read (cmd_addr);
> +
> +  class_addr = grub_pci_make_address (dev, GRUB_PCI_REG_REVISION);
> +  class = grub_pci_read (class_addr);
> +
> +  bar_addr = grub_pci_make_address (dev, GRUB_PCI_REG_ADDRESS_REG0);
> +  bar = grub_pci_read (bar_addr);
> +
> +  /* 16550 compattible MODEM or SERIAL */
> +  if (((class >> 16) != GRUB_PCI_CLASS_COMMUNICATION_MODEM &&
> +       (class >> 16) != GRUB_PCI_CLASS_COMMUNICATION_SERIAL) ||
> +      ((class >> 8) & 0xff) != GRUB_PCI_SERIAL_16550_COMPATIBLE)
> +    return 0;
> +
> +  if ((bar & GRUB_PCI_ADDR_SPACE_MASK) != GRUB_PCI_ADDR_SPACE_IO)
> +    return 0;
> +
> +  port = grub_zalloc (sizeof (*port));
> +  if (!port)

Daniel prefers: port != NULL

> +    return 0;
> +
> +  grub_pci_write (cmd_addr, cmdreg | GRUB_PCI_COMMAND_IO_ENABLED);
> +
> +  port->name = grub_xasprintf ("pci%d", (*nr)++);

Incrementing nr should happen just before the return on the success
path.

I believe there will be a memory leak when removing the serial module.
And I'm noticing that there appears to be a memory leak in the efi
serial code also. So maybe this is acceptable.

There should probably be code like:

  if (port->name == NULL)
    goto error;

> +  port->driver = &grub_ns8250_driver;
> +  port->port = bar & GRUB_PCI_ADDR_IO_MASK;
> +  err = grub_serial_config_defaults (port);
> +  if (err)

  if (err != GRUB_ERR_NONE)

> +    {
> +      grub_print_error ();
> +      return 0;

  goto error;

> +    }
> +
> +  grub_serial_register (port);

  err = grub_serial_register (port);
  if (err != GRUB_ERR_NONE)
    goto error;

  (*port_num)++;

> +
> +  return 0;

 error:
   grub_free (port->name);
   grub_free (port);
   return 0;

> +}
> +
> +void
> +grub_pciserial_init (void)
> +{
> +  int nr = 0;

Let's rename this also.

> +
> +  grub_pci_iterate (find_pciserial, &nr);
> +}
> diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
> index 842322b1c607..09c9e1cd1fdc 100644
> --- a/grub-core/term/serial.c
> +++ b/grub-core/term/serial.c
> @@ -448,6 +448,9 @@ GRUB_MOD_INIT(serial)
>  #ifdef GRUB_MACHINE_ARC
>    grub_arcserial_init ();
>  #endif
> +#ifdef GRUB_HAS_PCI
> +  grub_pciserial_init ();
> +#endif
>  }
>  
>  GRUB_MOD_FINI(serial)
> diff --git a/include/grub/pci.h b/include/grub/pci.h
> index 262c89b748bb..b228bb1b71fd 100644
> --- a/include/grub/pci.h
> +++ b/include/grub/pci.h
> @@ -80,8 +80,13 @@
>  
>  #define  GRUB_PCI_STATUS_DEVSEL_TIMING_SHIFT 9
>  #define  GRUB_PCI_STATUS_DEVSEL_TIMING_MASK 0x0600
> +
>  #define  GRUB_PCI_CLASS_SUBCLASS_VGA  0x0300
>  #define  GRUB_PCI_CLASS_SUBCLASS_USB  0x0c03
> +#define  GRUB_PCI_CLASS_COMMUNICATION_SERIAL  0x0700
> +#define  GRUB_PCI_CLASS_COMMUNICATION_MODEM   0x0703
> +
> +#define  GRUB_PCI_SERIAL_16550_COMPATIBLE 0x02
>  
>  #ifndef ASM_FILE
>  
> diff --git a/include/grub/serial.h b/include/grub/serial.h
> index 67379de45dd1..c57aed19ff2b 100644
> --- a/include/grub/serial.h
> +++ b/include/grub/serial.h
> @@ -193,6 +193,8 @@ const char *
>  grub_arcserial_add_port (const char *path);
>  #endif
>  
> +void grub_pciserial_init (void);

I think this should be wrapped in "#ifdef GRUB_HAS_PCI" for clarity of
use.

Glenn

> +
>  struct grub_serial_port *grub_serial_find (const char *name);
>  extern struct grub_serial_driver grub_ns8250_driver;
>  void EXPORT_FUNC(grub_serial_unregister_driver) (struct grub_serial_driver *driver);

