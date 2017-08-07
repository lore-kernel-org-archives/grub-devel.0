Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dejCh-0003eo-4d
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:40:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45462)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dejCa-0003Yl-13
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:40:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dejCU-0006xe-Qo
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:40:16 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:32800)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dejCU-0006wF-Kw
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:40:10 -0400
Received: by mail-yw0-x244.google.com with SMTP id u207so411656ywc.0
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:40:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=NfBU14D+FzaezCOe922y6M7lNM8YHLbpVyBB8wFEASo=;
	b=rkhQBYKhlOyl+Xd7+GWHeGx2Gi54wAHB18Yg8MjlB3YpG9Hd7qSkqIJknHT8gd9ATn
	FbyfsdWM/VMH8niVJoWByfFk3sESiUe9p/Iyc7sctjEUUARW+Teq0/oqA6TK9s1/pDGN
	tJsz7NcnUE8qObjO2hYAy21MuP/VRd71rUiEBUxHVXN0VyyGdqKowenpPgziksxigCza
	neTTwIgMwTDGzGh5EmFZPT/V8H5e8x+vBCeNBSylGTXdrY8UE4W0sDMHJkqeMEpUgMpb
	KlftkoI0tGTSXr9XpPw7gLvzV0Rpu7nSwXKwLLeHgL3uKVMm3Sj10fXqN1vPydBMGbba
	fUIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=NfBU14D+FzaezCOe922y6M7lNM8YHLbpVyBB8wFEASo=;
	b=RjPp+aSj5fims2do3f/hVkWH4Q3jAWRvySAjNZ9O6Rt2H7ZM0KqqiIFRZCFzKlDghL
	RdYhTOyIXRLJZyBLAjXgLx0kXSJ6hNbEBh8/oaW66RnaYmzIHD3OLICxDytGBoce7sBa
	meJhbNu8nwjnlSGCGUGktBA3BB8fbMQC/KjYAPLyye6Tftbm1C4F9zwJs2qBtH+AMcky
	aCI9wT0impcEakUfjzME55KYeBoSXag9td1Bi5gRJog6nf9lR3sCFxEvVpFet64qkGNZ
	3FuGOlTg8HiUpeV1Vqp2tQYw1JzRVTWpbBdUVTN2PbSNCA7Y+IaKMm0er6Vgp3uEjlpV
	Dhzg==
X-Gm-Message-State: AHYfb5hBRVSNyMz84JB5xuzwOAjfOSJNrYK6lKBsLss4M3//u01qNm7r
	YDL913lLi4l6L9ViVdBSrJzgZOQAj+Yp
X-Received: by 10.129.201.2 with SMTP id o2mr675045ywi.98.1502116809805; Mon,
	07 Aug 2017 07:40:09 -0700 (PDT)
MIME-Version: 1.0
References: <20170613065106.GA29780@linux-9gqx.suse.de>
In-Reply-To: <20170613065106.GA29780@linux-9gqx.suse.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:39:59 +0000
Message-ID: <CAEaD8JNmCcbgDP7qcFjPLuYtBq=0W8O7jLSwajDvJjnJP3jRcA@mail.gmail.com>
Subject: Re: [PATCH] ehci: fix build error of print format specifier
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="089e0821ead8dc1e0f05562ad2f4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 14:40:21 -0000

--089e0821ead8dc1e0f05562ad2f4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Fixed in 284afab081ef7ed7db2c59151853aa3c92d988f2

Le Tue, Jun 13, 2017 =C3=A0 8:52 AM, Michael Chang <mchang@suse.com> a =C3=
=A9crit :

> It is introduced by commit e058df7b5a9cc7aaa9872eaa916b715544a8f9840, use
> PRIxGRUB_ADDR as format specfier to fix the portability problem.
> ---
>  grub-core/bus/usb/ehci.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/bus/usb/ehci.c b/grub-core/bus/usb/ehci.c
> index c772e76..bdd77b5 100644
> --- a/grub-core/bus/usb/ehci.c
> +++ b/grub-core/bus/usb/ehci.c
> @@ -504,7 +504,7 @@ grub_ehci_init_device (volatile void *regs)
>  #endif
>
>    grub_dprintf ("ehci",
> -               "EHCI grub_ehci_pci_iter: iobase of oper. regs: %08x\n",
> +               "EHCI grub_ehci_pci_iter: iobase of oper. regs: %08"
> PRIxGRUB_ADDR "\n",
>                 (grub_addr_t) e->iobase_ehcc + caplen);
>    grub_dprintf ("ehci", "EHCI grub_ehci_pci_iter: COMMAND: %08x\n",
>                 grub_ehci_oper_read32 (e, GRUB_EHCI_COMMAND));
> @@ -696,7 +696,7 @@ grub_ehci_init_device (volatile void *regs)
>    grub_dprintf ("ehci", "EHCI grub_ehci_pci_iter: OK at all\n");
>
>    grub_dprintf ("ehci",
> -               "EHCI grub_ehci_pci_iter: iobase of oper. regs: %08x\n",
> +               "EHCI grub_ehci_pci_iter: iobase of oper. regs: %08"
> PRIxGRUB_ADDR "\n",
>                 (grub_addr_t) regs);
>    grub_dprintf ("ehci", "EHCI grub_ehci_pci_iter: COMMAND: %08x\n",
>                 grub_ehci_oper_read32 (e, GRUB_EHCI_COMMAND));
> --
> 2.6.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0821ead8dc1e0f05562ad2f4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Fixed in=C2=A0284afab081ef7ed7db2c59151853aa3c92d988f2</di=
v><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Tue, Jun 13, 2017=
 =C3=A0=C2=A08:52 AM, Michael Chang &lt;<a href=3D"mailto:mchang@suse.com">=
mchang@suse.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">It is introduced by commit e058df7b5a9cc7aaa9872eaa916b715544a8f98=
40, use<br>
PRIxGRUB_ADDR as format specfier to fix the portability problem.<br>
---<br>
=C2=A0grub-core/bus/usb/ehci.c | 4 ++--<br>
=C2=A01 file changed, 2 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/bus/usb/ehci.c b/grub-core/bus/usb/ehci.c<br>
index c772e76..bdd77b5 100644<br>
--- a/grub-core/bus/usb/ehci.c<br>
+++ b/grub-core/bus/usb/ehci.c<br>
@@ -504,7 +504,7 @@ grub_ehci_init_device (volatile void *regs)<br>
=C2=A0#endif<br>
<br>
=C2=A0 =C2=A0grub_dprintf (&quot;ehci&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EHCI grub_ehc=
i_pci_iter: iobase of oper. regs: %08x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EHCI grub_ehc=
i_pci_iter: iobase of oper. regs: %08&quot; PRIxGRUB_ADDR &quot;\n&quot;,<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_addr_t) e-&gt=
;iobase_ehcc + caplen);<br>
=C2=A0 =C2=A0grub_dprintf (&quot;ehci&quot;, &quot;EHCI grub_ehci_pci_iter:=
 COMMAND: %08x\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ehci_oper_read=
32 (e, GRUB_EHCI_COMMAND));<br>
@@ -696,7 +696,7 @@ grub_ehci_init_device (volatile void *regs)<br>
=C2=A0 =C2=A0grub_dprintf (&quot;ehci&quot;, &quot;EHCI grub_ehci_pci_iter:=
 OK at all\n&quot;);<br>
<br>
=C2=A0 =C2=A0grub_dprintf (&quot;ehci&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EHCI grub_ehc=
i_pci_iter: iobase of oper. regs: %08x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;EHCI grub_ehc=
i_pci_iter: iobase of oper. regs: %08&quot; PRIxGRUB_ADDR &quot;\n&quot;,<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_addr_t) regs)=
;<br>
=C2=A0 =C2=A0grub_dprintf (&quot;ehci&quot;, &quot;EHCI grub_ehci_pci_iter:=
 COMMAND: %08x\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ehci_oper_read=
32 (e, GRUB_EHCI_COMMAND));<br>
--<br>
2.6.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e0821ead8dc1e0f05562ad2f4--

