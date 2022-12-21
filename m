Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7zcJ-0007mK-Pz
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 08:58:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7zcG-0007kf-6H
 for grub-devel@gnu.org; Wed, 21 Dec 2022 08:58:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7zcE-0005XU-Gs
 for grub-devel@gnu.org; Wed, 21 Dec 2022 08:58:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42992 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2167472AbiLUN6d (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Dec 2022 14:58:33 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Dec 2022 14:58:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: grub-devel@gnu.org, Benjamin Herrenschmidt <benh@amazon.com>
Subject: Re: [PATCH 6/7] ns8250: Support more MMIO access sizes
Message-ID: <20221221135831.euovtw4ext5ybaeq@tomti.i.net-space.pl>
References: <20221201230526.881378-1-benh@kernel.crashing.org>
 <20221201230526.881378-7-benh@kernel.crashing.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221201230526.881378-7-benh@kernel.crashing.org>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 21 Dec 2022 13:58:41 -0000

On Fri, Dec 02, 2022 at 10:05:25AM +1100, Benjamin Herrenschmidt wrote:
> From: Benjamin Herrenschmidt <benh@amazon.com>
>
> It is common for PCI based UARTs to use larger than one byte access
> sizes. This adds support for this and uses the information present
> in SPCR accordingly.
>
> Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
> ---
>  grub-core/term/ns8250-spcr.c |  3 ++-
>  grub-core/term/ns8250.c      | 45 +++++++++++++++++++++++++++++++++---
>  include/grub/serial.h        |  9 ++++++--
>  3 files changed, 51 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/term/ns8250-spcr.c b/grub-core/term/ns8250-spcr.c
> index 0786aee1b..dd589af60 100644
> --- a/grub-core/term/ns8250-spcr.c
> +++ b/grub-core/term/ns8250-spcr.c
> @@ -73,7 +73,8 @@ grub_ns8250_spcr_init (void)
>    switch (spcr->base_addr.space_id)
>      {
>        case GRUB_ACPI_GENADDR_MEM_SPACE:
> -        return grub_serial_ns8250_add_mmio(spcr->base_addr.addr, &config);
> +        return grub_serial_ns8250_add_mmio(spcr->base_addr.addr,
> +                                           spcr->base_addr.access_size, &config);
>        case GRUB_ACPI_GENADDR_IO_SPACE:
>          return grub_serial_ns8250_add_port(spcr->base_addr.addr, &config);
>        default:
> diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c
> index 08dfb99da..76f68c037 100644
> --- a/grub-core/term/ns8250.c
> +++ b/grub-core/term/ns8250.c
> @@ -48,7 +48,26 @@ ns8250_reg_read (struct grub_serial_port *port, grub_addr_t reg)
>  {
>    asm volatile("" : : : "memory");
>    if (port->mmio)
> -    return *((volatile unsigned char *)(port->mmio_base + reg));
> +    {
> +      /* Note: we assume MMIO UARTs are little endian. This is not true of all
> +       * embedded platforms but will do for now
> +       */
> +      switch(port->access_size)
> +        {
> +        default:
> +        case 1:
> +          return *((volatile unsigned char  *)(port->mmio_base + reg));

s/unsigned char/grub_uint8_t/a

And now I think ns8250_reg_read()/ns8250_reg_write() in patch #3 probably
should use grub_uint8_t instead of "unsigned char" everywhere...

> +        case 2:
> +          return grub_le_to_cpu16(*((volatile unsigned short *)(port->mmio_base + (reg << 1))));

s/unsigned short/grub_uint16_t/

> +        case 3:
> +          return grub_le_to_cpu32(*((volatile unsigned long *)(port->mmio_base + (reg << 2))));

s/unsigned long/grub_uint32_t/

I do not mention cast coding style issue...

> +        case 4:
> +          /* This will only work properly on 64-bit systems, thankfully it
> +           * also probably doesn't exist
> +           */
> +          return grub_le_to_cpu64(*((volatile unsigned long long *)(port->mmio_base + (reg << 3))));

s/unsigned long long/grub_uint64_t/

Then maybe comment after "case 4" can be dropped...

> +        }
> +    }
>    return grub_inb (port->port + reg);
>  }
>
> @@ -57,7 +76,24 @@ ns8250_reg_write (struct grub_serial_port *port, unsigned char value, grub_addr_
>  {
>    asm volatile("" : : : "memory");
>    if (port->mmio)
> -    *((volatile char *)(port->mmio_base + reg)) = value;
> +    {
> +      switch(port->access_size)
> +        {
> +        default:
> +        case 1:
> +          *((volatile unsigned char *)(port->mmio_base + reg)) = value;

s/unsigned char/grub_uint8_t/a

And please fix the similar problems accordingly in this and other patches...

> +          break;
> +        case 2:
> +          *((volatile unsigned short *)(port->mmio_base + (reg << 1))) = grub_cpu_to_le16(value);
> +          break;
> +        case 3:
> +          *((volatile unsigned long *)(port->mmio_base + (reg << 2))) = grub_cpu_to_le32(value);
> +          break;
> +        case 4:
> +          *((volatile unsigned long long *)(port->mmio_base + (reg << 3))) = grub_cpu_to_le64(value);
> +          break;
> +        }
> +    }
>    else
>      grub_outb (value, port->port + reg);
>  }
> @@ -285,6 +321,7 @@ grub_ns8250_init (void)
>  	  grub_print_error ();
>
>  	grub_serial_register (&com_ports[i]);
> +	com_ports[i].access_size = 1;
>        }
>  }
>
> @@ -338,6 +375,7 @@ grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config
>    p->driver = &grub_ns8250_driver;
>    p->mmio = 0;
>    p->port = port;
> +  p->access_size = 1;
>    if (config)
>      grub_serial_port_configure (p, config);
>    else
> @@ -348,7 +386,7 @@ grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config
>  }
>
>  char *
> -grub_serial_ns8250_add_mmio(grub_addr_t addr, struct grub_serial_config *config)
> +grub_serial_ns8250_add_mmio(grub_addr_t addr, unsigned int acc_size, struct grub_serial_config *config)
>  {
>    struct grub_serial_port *p;
>    unsigned i;
> @@ -372,6 +410,7 @@ grub_serial_ns8250_add_mmio(grub_addr_t addr, struct grub_serial_config *config)
>    p->driver = &grub_ns8250_driver;
>    p->mmio = 1;
>    p->mmio_base = addr;
> +  p->access_size = acc_size;
>    if (config)
>      grub_serial_port_configure (p, config);
>    else
> diff --git a/include/grub/serial.h b/include/grub/serial.h
> index 646bdf1bb..8875eaf82 100644
> --- a/include/grub/serial.h
> +++ b/include/grub/serial.h
> @@ -94,7 +94,12 @@ struct grub_serial_port
>  #if defined(__mips__) || defined (__i386__) || defined (__x86_64__)
>          grub_port_t port;
>  #endif
> -        grub_addr_t mmio_base;
> +        struct
> +        {
> +          grub_addr_t mmio_base;
> +          /* Access size uses ACPI definition */
> +          unsigned int access_size;

Is this 32-bit value? If yes then s/unsigned int/grub_uint32_t/...

> +        };
>        };
>      };
>      struct
> @@ -187,7 +192,7 @@ grub_serial_config_defaults (struct grub_serial_port *port)
>  void grub_ns8250_init (void);
>  char * grub_ns8250_spcr_init (void);
>  char *grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config);
> -char *grub_serial_ns8250_add_mmio(grub_addr_t addr, struct grub_serial_config *config);
> +char *grub_serial_ns8250_add_mmio(grub_addr_t addr, unsigned int acc_size, struct grub_serial_config *config);

Please fix coding style...

Daniel

