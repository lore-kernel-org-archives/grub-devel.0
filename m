Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ntBaz-0007Oa-4Q
	for mharc-grub-devel@gnu.org; Mon, 23 May 2022 13:11:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56352)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ansiwen@gmail.com>) id 1ntBaw-0007Nv-G9
 for grub-devel@gnu.org; Mon, 23 May 2022 13:11:50 -0400
Received: from mail-oi1-f181.google.com ([209.85.167.181]:34382)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ansiwen@gmail.com>) id 1ntBau-0004Eo-GC
 for grub-devel@gnu.org; Mon, 23 May 2022 13:11:50 -0400
Received: by mail-oi1-f181.google.com with SMTP id y66so12518283oia.1
 for <grub-devel@gnu.org>; Mon, 23 May 2022 10:11:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=3EqZqVvddOtujNmVgt41EF3ecUUPOqmD1DcUM0zCWkg=;
 b=NZYOL70I+RZu0n1VoBLR0r6UtFTvLhvKvCiBYbeOsx4C/hMph5qCecIyCQjEjfl/t9
 Ljk512be1VKaU75wrLMJr9b6P2GcYa0Pb6yZUwyoMyO8Wjxbc07ERLZn7DPH5Mg03smY
 7ZYEbR/bN1Bhf+3VP0MibKP+q+Rm3W7i5pinOV4u3f0W7+NCyW4aTbGzBunL5s8yQTRj
 XGI7jdkcNAsYuKhBEo3LnWJ0VYeLT9u/+Z39SQqYoCa+UJMnvjAirqKckR9M93gu6qY0
 /bf4vyCT4gdyavIeDGaOJ27y8Oq5vOFDCo+ldNm8bm8li2CYqaJyrtGbMfREuZ+CjfX5
 g+ZA==
X-Gm-Message-State: AOAM533wCSZXDjP0siysbmqTiinHHwp/KjTcTNgXzrzJJ57FOQToQNA8
 /0L/QBdG0bRSYbH+NVg2TOkgHYyN9TyLAzuUz4M=
X-Google-Smtp-Source: ABdhPJxM5Lzd6W/lrJBOSFEdSnk0kTF2JXm+ErTVz0v3mRS7OF/Jgtn1JdclLL6y2Cuu+WfrZJfBDzcRcT6b83bBvgo=
X-Received: by 2002:a05:6808:16ac:b0:2f9:52e5:da90 with SMTP id
 bb44-20020a05680816ac00b002f952e5da90mr14091oib.5.1653325902327; Mon, 23 May
 2022 10:11:42 -0700 (PDT)
MIME-Version: 1.0
References: <20210318220728.495970-1-benh@kernel.crashing.org>
 <20210318220728.495970-4-benh@kernel.crashing.org>
In-Reply-To: <20210318220728.495970-4-benh@kernel.crashing.org>
From: Sven Anderson <sven@anderson.de>
Date: Mon, 23 May 2022 19:11:31 +0200
Message-ID: <CAAQhRycnu8WyieWZ8uGT7T+in_s9rASQndRtCMhkMnOibPqKOQ@mail.gmail.com>
Subject: Re: [PATCH 3/5] ns8250: Add base support for MMIO UARTs
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: grub-devel@gnu.org, Matthias Lange <matthias.lange@kernkonzept.com>
Content-Type: multipart/alternative; boundary="0000000000001b365a05dfb0efba"
Received-SPF: pass client-ip=209.85.167.181; envelope-from=ansiwen@gmail.com;
 helo=mail-oi1-f181.google.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.249, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 23 May 2022 17:11:50 -0000

--0000000000001b365a05dfb0efba
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

Am Do., 18. M=C3=A4rz 2021 um 23:08 Uhr schrieb Benjamin Herrenschmidt <
benh@kernel.crashing.org>:

> This adds the ability for the driver to access UARTs via MMIO instead
> of PIO selectively at runtime, and exposes a new function to add an
> MMIO port.
>

I had a couple of sleepless nights trying to find out why this didn't work
for my MMIO UART (Intel Cannon Lake PCH Intel C246), so I thought I would
share my findings with others in a similar situation. (See below.)


> diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c
> index 39809d042..183e14b3b 100644
> --- a/grub-core/term/ns8250.c
> +++ b/grub-core/term/ns8250.c
> @@ -44,6 +44,24 @@ static int dead_ports =3D 0;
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
> +ns8250_reg_write (struct grub_serial_port *port, unsigned char value,
> grub_addr_t reg)
> +{
> +  asm volatile("" : : : "memory");
> +  if (port->mmio)
> +    *((volatile char *)(port->mmio_base + reg)) =3D value;
> +  else
> +    grub_outb (value, port->port + reg);
> +}
>

This code assumes that the registers are only 8 bit wide. Apparently for my
chipset they are 32 bits wide, so it only (finally) worked when I rewrote
this code to address and write full grub_uint32_t values, like this:

------
  volatile grub_uint32_t* p =3D (void*)(port->mmio_base);
  *(p + reg) =3D (grub_uint32_t)(value);
------

Cheers

Sven

--0000000000001b365a05dfb0efba
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi all,</div><div><br></div><div dir=3D"ltr">Am Do., =
18. M=C3=A4rz 2021 um 23:08=C2=A0Uhr schrieb Benjamin Herrenschmidt &lt;<a =
href=3D"mailto:benh@kernel.crashing.org">benh@kernel.crashing.org</a>&gt;:<=
br></div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">This adds the ability for the driver to access UARTs via MMIO in=
stead<br>
of PIO selectively at runtime, and exposes a new function to add an<br>
MMIO port.<br></blockquote><div><br></div><div>I had a couple of sleepless =
nights trying to find out why this didn&#39;t work for my MMIO UART (Intel =
Cannon Lake PCH=C2=A0<span style=3D"font-family:&quot;Helvetica Neue&quot;;=
font-size:13px">Intel=C2=A0</span>C246), so I thought I would share my find=
ings with others in a similar=C2=A0situation. (See below.)</div><div>=C2=A0=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">diff --git a/gr=
ub-core/term/ns8250.c b/grub-core/term/ns8250.c<br>
index 39809d042..183e14b3b 100644<br>
--- a/grub-core/term/ns8250.c<br>
+++ b/grub-core/term/ns8250.c<br>
@@ -44,6 +44,24 @@ static int dead_ports =3D 0;<br>
=C2=A0#define DEFAULT_BASE_CLOCK 115200<br>
=C2=A0#endif<br>
<br>
+static inline unsigned char<br>
+ns8250_reg_read (struct grub_serial_port *port, grub_addr_t reg)<br>
+{<br>
+=C2=A0 asm volatile(&quot;&quot; : : : &quot;memory&quot;);<br>
+=C2=A0 if (port-&gt;mmio)<br>
+=C2=A0 =C2=A0 return *((volatile unsigned char *)(port-&gt;mmio_base + reg=
));<br>
+=C2=A0 return grub_inb (port-&gt;port + reg);<br>
+}<br>
+<br>
+static inline void<br>
+ns8250_reg_write (struct grub_serial_port *port, unsigned char value, grub=
_addr_t reg)<br>
+{<br>
+=C2=A0 asm volatile(&quot;&quot; : : : &quot;memory&quot;);<br>
+=C2=A0 if (port-&gt;mmio)<br>
+=C2=A0 =C2=A0 *((volatile char *)(port-&gt;mmio_base + reg)) =3D value;<br=
>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 grub_outb (value, port-&gt;port + reg);<br>
+}<br></blockquote><div><br></div><div>This code assumes that the registers=
 are only 8 bit wide. Apparently for my chipset they are 32 bits wide, so i=
t only (finally) worked when I rewrote this code to address=C2=A0and write =
full grub_uint32_t values, like this:=C2=A0</div><div><br></div><div>------=
</div><div>=C2=A0 volatile grub_uint32_t* p =3D (void*)(port-&gt;mmio_base)=
;</div>=C2=A0 *(p + reg) =3D (grub_uint32_t)(value);<br><div>------</div><d=
iv><br></div><div>Cheers</div><div><br></div><div>Sven</div><div><br></div>=
<div><br></div></div></div>

--0000000000001b365a05dfb0efba--

