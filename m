Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dv18i-0007ET-MT
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2005 19:04:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dv18f-0007CT-Ny
	for grub-devel@gnu.org; Tue, 19 Jul 2005 19:04:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dv18d-0007Af-9K
	for grub-devel@gnu.org; Tue, 19 Jul 2005 19:04:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dv18a-0007AP-Dw
	for grub-devel@gnu.org; Tue, 19 Jul 2005 19:04:33 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dv1Eo-0005j3-Mq
	for grub-devel@gnu.org; Tue, 19 Jul 2005 19:10:58 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	11C1A18001BA
	for <grub-devel@gnu.org>; Tue, 19 Jul 2005 23:01:23 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.49)
	by wfilter.us4.outblaze.com; 19 Jul 2005 23:01:23 -0000
Received: by ws1-1.us4.outblaze.com (Postfix, from userid 1001)
	id F19A64BEAD; Tue, 19 Jul 2005 23:01:22 +0000 (GMT)
Content-Transfer-Encoding: 7bit
Content-Type: multipart/alternative; boundary="_----------=_112181408296547"
MIME-Version: 1.0
Date: Tue, 19 Jul 2005 18:01:22 -0500
Received: from [84.53.202.16] by ws1-1.us4.outblaze.com with http for
	nruslan@mail.com; Tue, 19 Jul 2005 18:01:22 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
X-Originating-Ip: 84.53.202.16
X-Originating-Server: ws1-1.us4.outblaze.com
Message-Id: <20050719230122.F19A64BEAD@ws1-1.us4.outblaze.com>
Subject: Re: [PATCH] ELF64 and changelog and 4Gb
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jul 2005 23:04:38 -0000

This is a multi-part message in MIME format.

--_----------=_112181408296547
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-5"

> I agree. This is more readable.

I can change it of course... But it is not so bad:

1. if elf class =3D=3D 64 =3D> using ELF64 validate & loading code

2. else:

- validate header by grub_dl_check_header(). Function
grub_dl_check_header() also will check that elf class is 32-bit.

and so on...

I'm very busy now, but if you want I can update code... As for me I think
that is no need to check elf class twice (small optimization).


> Could you provide us detailed information? What information is passed
> precisely?

Ok... But first I have a question about grub2. Does it really provide
"mmap" information for OS as multiboot defined or memory size only?

As for 4Gb limit:

1. Memory size variable is a 32-bit. It measures in bytes =3D> max 4Gb.
When it passes to OS it converts to KB measuring but it's still truncated
to 4Gb.

2. You can see the following code in file "init.c":

 /* Ignore >4GB.  */
 if (entry->addr <=3D 0xFFFFFFFF && entry->type =3D=3D 1)
{
grub_addr_t addr;
grub_size_t len;

addr =3D (grub_addr_t) entry->addr;
len =3D ((addr + entry->len > 0xFFFFFFFF)
? 0xFFFFFFFF - addr
: (grub_size_t) entry->len);
add_mem_region (addr, len);
}

Memory regions addr and len also is a 32-bit when BIOS provides it as a
64-bit numbers.

Of course I can be wrong because I don't know grub code very well.

New ChangeLog:

2005-07-17 Ruslan Nikolaev <nruslan@mail.com>

* multiboot.c (grub_rescue_cmd_multiboot): using ELF64 loading code if
ELF CLASS is a 64-bit and CPU CLASS is X86_64

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm


--_----------=_112181408296547
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="iso-8859-5"

<P>&gt; I agree. This is more readable.</P>
<P>I can change it of course... But it is not so bad:</P>
<P>1. if elf class =3D=3D 64 =3D&gt; using ELF64 validate &amp; loading cod=
e</P>
<P>2. else:</P>
<P>- validate header by grub_dl_check_header(). Function grub_dl_check_head=
er() also will check that elf class is 32-bit.</P>
<P>and so on...</P>
<P>I'm very busy now, but if you want I can update code... As for me I thin=
k that is no need to check elf class twice (small optimization).</P>
<P><BR>&gt; Could you provide us detailed information? What information is =
passed <BR>&gt; precisely? </P>
<P>Ok... But first I have a question about grub2. Does it really provide "m=
map" information for OS as multiboot defined or memory size only?</P>
<P>As for 4Gb limit:</P>
<P>1. Memory size variable is a 32-bit. It measures in bytes =3D&gt; max 4G=
b. When it passes to OS it converts to KB measuring but it's still truncate=
d to 4Gb.</P>
<P>2. You can see the following code in file "init.c":</P>
<P>&nbsp;/* Ignore &gt;4GB.&nbsp; */<BR>&nbsp;if (entry-&gt;addr &lt;=3D 0x=
FFFFFFFF &amp;&amp; entry-&gt;type =3D=3D 1)<BR>&nbsp;&nbsp; {<BR>&nbsp;&nb=
sp;&nbsp;&nbsp; grub_addr_t addr;<BR>&nbsp;&nbsp;&nbsp;&nbsp; grub_size_t l=
en;</P>
<P>&nbsp;&nbsp;&nbsp;&nbsp; addr =3D (grub_addr_t) entry-&gt;addr;<BR>&nbsp=
;&nbsp;&nbsp;&nbsp; len =3D ((addr + entry-&gt;len &gt; 0xFFFFFFFF)<BR>&nbs=
p;&nbsp;&nbsp;&nbsp; ? 0xFFFFFFFF - addr<BR>&nbsp;&nbsp;&nbsp;&nbsp; : (gru=
b_size_t) entry-&gt;len);<BR>&nbsp;&nbsp;&nbsp;&nbsp; add_mem_region (addr,=
 len);<BR>&nbsp;&nbsp; } </P>
<P>Memory regions addr and len also is a 32-bit when BIOS provides it as a =
64-bit numbers.</P>
<P>Of course I can be wrong because I don't know grub code very well.</P>
<P>&nbsp;</P>
<P>New ChangeLog:</P>
<P>2005-07-17 Ruslan Nikolaev &lt;<A href=3D"mailto:nruslan@mail.com">nrusl=
an@mail.com</A>&gt;</P>
<P>* multiboot.c (grub_rescue_cmd_multiboot): using ELF64 loading code if E=
LF CLASS is a 64-bit and CPU CLASS is X86_64<BR></P><BR>

--=20
<p>___________________________________________________________<br>Sign-up f=
or Ads Free at Mail.com<br>
<a href=3D"http://mail01.mail.com/scripts/payment/adtracking.cgi?bannercode=
=3Dadsfreejump01" target=3D"_blank">http://www.mail.com/?sr=3Dsignup</a></p>

--_----------=_112181408296547--



