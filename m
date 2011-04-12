Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9Z7J-0001oc-VD
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 04:38:33 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1Q9Z7E-0001mv-Cj
	for grub-devel@gnu.org; Tue, 12 Apr 2011 04:38:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1Q9Z77-0004Nm-4j
	for grub-devel@gnu.org; Tue, 12 Apr 2011 04:38:28 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:35740)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1Q9Z76-0004NO-Vr
	for grub-devel@gnu.org; Tue, 12 Apr 2011 04:38:21 -0400
Received: by qwa26 with SMTP id 26so4862140qwa.0
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 01:38:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:from
	:date:x-google-sender-auth:message-id:subject:to:content-type;
	bh=Y1Cbx1KiPAdv36eKRXiEnX1YF125DE03JGXp/gDKJrI=;
	b=mWnHdjgimO8IsLK6NDj0JlIeAwfGYxh+8yoc3/3OPBiAjN06SOdtDVF4UC1NAiZhXP
	XZQ2eHzkC3p9vQ8UJoFD0Lv8UTUzIQAwsbms/3XyyhycTc/1hA+vyqY4Na6BHGus6YEa
	tvvKAvlmMFYjFxlo81K5LL6wE5QTQBcoroCmI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=mkI4sRkZocZbUasCtXTPT/yu8Smwtp16aKTe2xtzwNAP/LW90AJ0ADw6taVr8DPSBC
	6M38+4FOvUDocOwLHNoSfTySFmFZlHIYLOR6KhxQYYvi/vnULEViRAWSM0UrbN2YOdZ6
	mCRM16fYwhth7q79AiWixok+ZaBkcIlIwj/vg=
Received: by 10.229.62.209 with SMTP id y17mr4563464qch.196.1302597500246;
	Tue, 12 Apr 2011 01:38:20 -0700 (PDT)
MIME-Version: 1.0
Sender: sonu.itbhu@googlemail.com
Received: by 10.229.101.199 with HTTP; Tue, 12 Apr 2011 01:38:00 -0700 (PDT)
In-Reply-To: <4DA3F9B4.8020001@gmail.com>
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>
	<4DA3F9B4.8020001@gmail.com>
From: Harshit Jain <hjain.itbhu@gmail.com>
Date: Tue, 12 Apr 2011 14:08:00 +0530
X-Google-Sender-Auth: Iq6zbQK_PhSCqORfD9q79gvkAn4
Message-ID: <BANLkTimmqQR6aTDEPsTd15zV3mHLj6z9CQ@mail.gmail.com>
Subject: Re: Issues with grub.cfg
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6546e0649993904a0b49d44
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 08:38:33 -0000

--0016e6546e0649993904a0b49d44
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2011/4/12 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 12.04.2011 08:48, Harshit Jain wrote:
> >
> > 1) GRUB shell is able to detect the label 'rpool' for booting
> > Openindiana. However, on selecting menuentry named 'Solaris' computer
> > reboots without giving any output.
> This one is because of the bug in 32-bit Opensolaris kernel. I thought
> they already fixed it. Following patch will ignore bogus values in
> multiboot header:
>
> =3D=3D=3D modified file 'grub-core/loader/i386/multiboot_mbi.c'
> --- grub-core/loader/i386/multiboot_mbi.c       2010-09-29 21:51:12 +0000
> +++ grub-core/loader/i386/multiboot_mbi.c       2010-12-18 13:31:58 +0000
> @@ -101,7 +101,7 @@
>                         "unsupported flag: 0x%x", header->flags);
>     }
>
> -  if (header->flags & MULTIBOOT_AOUT_KLUDGE)
> +  if (0)//(header->flags & MULTIBOOT_AOUT_KLUDGE)
>     {
>       int offset =3D ((char *) header - buffer -
>                    (header->header_addr - header->load_addr));
>
> Now, I am getting following error :
error: out of memory
error: you need to load the multiboot kernel first

>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


--=20
Harshit Jain,
B.Tech Part IV,
Computer Science and Engineering,
IT-BHU, Varanasi.
Work Email: harshit.jain.cse07@itbhu.ac.in

--0016e6546e0649993904a0b49d44
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2011/4/12 Vladimir &#39;=CF=86-coder/phc=
oder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.=
com">phcoder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" =
style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204, 204, 20=
4); padding-left: 1ex;">

<div class=3D"im">On 12.04.2011 08:48, Harshit Jain wrote:<br>
&gt;<br>
&gt; 1) GRUB shell is able to detect the label &#39;rpool&#39; for booting<=
br>
&gt; Openindiana. However, on selecting menuentry named &#39;Solaris&#39; c=
omputer<br>
&gt; reboots without giving any output.<br>
</div>This one is because of the bug in 32-bit Opensolaris kernel. I though=
t<br>
they already fixed it. Following patch will ignore bogus values in<br>
multiboot header:<br>
<br>
=3D=3D=3D modified file &#39;grub-core/loader/i386/multiboot_mbi.c&#39;<br>
--- grub-core/loader/i386/multiboot_mbi.c =C2=A0 =C2=A0 =C2=A0 2010-09-29 2=
1:51:12 +0000<br>
+++ grub-core/loader/i386/multiboot_mbi.c =C2=A0 =C2=A0 =C2=A0 2010-12-18 1=
3:31:58 +0000<br>
@@ -101,7 +101,7 @@<br>
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;unsupported flag: 0x%x&quot;, header-&gt;flags);<br>
 =C2=A0 =C2=A0 }<br>
<br>
- =C2=A0if (header-&gt;flags &amp; MULTIBOOT_AOUT_KLUDGE)<br>
+ =C2=A0if (0)//(header-&gt;flags &amp; MULTIBOOT_AOUT_KLUDGE)<br>
 =C2=A0 =C2=A0 {<br>
 =C2=A0 =C2=A0 =C2=A0 int offset =3D ((char *) header - buffer -<br>
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(head=
er-&gt;header_addr - header-&gt;load_addr));<br>
<br></blockquote><div>Now, I am getting following error :<br>error: out of =
memory<br>error: you need to load the multiboot kernel first <br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-le=
ft: 1px solid rgb(204, 204, 204); padding-left: 1ex;">


<br>
<br>
--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<=
br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Harshit Jain,<br>B.=
Tech Part IV,<br>Computer Science and Engineering,<br>IT-BHU, Varanasi.<br>=
Work Email: <a href=3D"mailto:harshit.jain.cse07@itbhu.ac.in" target=3D"_bl=
ank">harshit.jain.cse07@itbhu.ac.in</a>=C2=A0 <br>

<br>

--0016e6546e0649993904a0b49d44--

