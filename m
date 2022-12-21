Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7zDL-0006Yo-BA
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 08:32:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7zD5-0006Vh-VU
 for grub-devel@gnu.org; Wed, 21 Dec 2022 08:32:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7zD4-0000nb-A5
 for grub-devel@gnu.org; Wed, 21 Dec 2022 08:32:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42938 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2170928AbiLUNca (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Dec 2022 14:32:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Dec 2022 14:32:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: grub-devel@gnu.org, Benjamin Herrenschmidt <benh@amazon.com>
Subject: Re: [PATCH 4/7] ns8250: Add configuration parameter when adding ports
Message-ID: <20221221133208.66uik6l3bz6n3xzi@tomti.i.net-space.pl>
References: <20221201230526.881378-1-benh@kernel.crashing.org>
 <20221201230526.881378-5-benh@kernel.crashing.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221201230526.881378-5-benh@kernel.crashing.org>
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
X-List-Received-Date: Wed, 21 Dec 2022 13:32:51 -0000

On Fri, Dec 02, 2022 at 10:05:23AM +1100, Benjamin Herrenschmidt wrote:
> From: Benjamin Herrenschmidt <benh@amazon.com>
>
> This will allow ports to be added with a pre-set configuration
>
> Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
> ---
>  grub-core/term/ns8250.c | 25 +++++++++++++++++++------
>  grub-core/term/serial.c |  2 +-
>  include/grub/serial.h   |  4 ++--
>  3 files changed, 22 insertions(+), 9 deletions(-)
>
> diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c
> index b640508d0..08dfb99da 100644
> --- a/grub-core/term/ns8250.c
> +++ b/grub-core/term/ns8250.c
> @@ -303,7 +303,7 @@ grub_ns8250_hw_get_port (const unsigned int unit)
>  }
>
>  char *
> -grub_serial_ns8250_add_port (grub_port_t port)
> +grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config)
>  {
>    struct grub_serial_port *p;
>    unsigned i;
> @@ -312,6 +312,9 @@ grub_serial_ns8250_add_port (grub_port_t port)
>        {
>  	if (dead_ports & (1 << i))
>  	  return NULL;
> +	/* give the opportunity for SPCR to configure a default com port */
> +	if (config)
> +	  grub_serial_port_configure (&com_ports[i], config);
>  	return com_names[i];
>        }
>
> @@ -333,22 +336,29 @@ grub_serial_ns8250_add_port (grub_port_t port)
>        return NULL;
>      }
>    p->driver = &grub_ns8250_driver;
> -  grub_serial_config_defaults (p);
>    p->mmio = 0;
>    p->port = port;
> +  if (config)
> +    grub_serial_port_configure (p, config);
> +  else
> +    grub_serial_config_defaults (p);
>    grub_serial_register (p);
>
>    return p->name;
>  }
>
>  char *
> -grub_serial_ns8250_add_mmio(grub_addr_t addr)
> +grub_serial_ns8250_add_mmio(grub_addr_t addr, struct grub_serial_config *config)

If you touch the code and its coding style is broken please fix it. Here
a space is missing before "(".

>  {
>    struct grub_serial_port *p;
>    unsigned i;
>    for (i = 0; i < GRUB_SERIAL_PORT_NUM; i++)
> -    if (com_ports[i].mmio &&  com_ports[i].mmio_base == addr)
> -	return com_names[i];
> +    if (com_ports[i].mmio && com_ports[i].mmio_base == addr)
> +      {
> +        if (config)
> +          grub_serial_port_configure (&com_ports[i], config);
> +        return com_names[i];
> +      }
>
>    p = grub_malloc (sizeof (*p));
>    if (!p)
> @@ -360,9 +370,12 @@ grub_serial_ns8250_add_mmio(grub_addr_t addr)
>        return NULL;
>      }
>    p->driver = &grub_ns8250_driver;
> -  grub_serial_config_defaults (p);
>    p->mmio = 1;
>    p->mmio_base = addr;
> +  if (config)
> +    grub_serial_port_configure (p, config);
> +  else
> +    grub_serial_config_defaults (p);
>    grub_serial_register (p);
>
>    return p->name;
> diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
> index c8f5f02db..a1707d2f7 100644
> --- a/grub-core/term/serial.c
> +++ b/grub-core/term/serial.c
> @@ -156,7 +156,7 @@ grub_serial_find (const char *name)
>        && grub_isxdigit (name [sizeof ("port") - 1]))
>      {
>        name = grub_serial_ns8250_add_port (grub_strtoul (&name[sizeof ("port") - 1],
> -							0, 16));
> +							0, 16), NULL);
>        if (!name)
>  	return NULL;
>
> diff --git a/include/grub/serial.h b/include/grub/serial.h
> index ccf464d41..7efc956b0 100644
> --- a/include/grub/serial.h
> +++ b/include/grub/serial.h
> @@ -185,8 +185,8 @@ grub_serial_config_defaults (struct grub_serial_port *port)
>
>  #if defined(__mips__) || defined (__i386__) || defined (__x86_64__)
>  void grub_ns8250_init (void);
> -char *grub_serial_ns8250_add_port (grub_port_t port);
> -char *grub_serial_ns8250_add_mmio(grub_addr_t addr);
> +char *grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config);
> +char *grub_serial_ns8250_add_mmio(grub_addr_t addr, struct grub_serial_config *config);

Again, please do not break coding style...

Daniel

