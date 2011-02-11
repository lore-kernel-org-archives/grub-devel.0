Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pngw0-0005DF-Vo
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2011 19:32:29 -0500
Received: from [140.186.70.92] (port=52681 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pngvy-0005CS-2U
	for grub-devel@gnu.org; Thu, 10 Feb 2011 19:32:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1Pngvw-000292-TP
	for grub-devel@gnu.org; Thu, 10 Feb 2011 19:32:25 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:55919)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1Pngvw-00028w-L9
	for grub-devel@gnu.org; Thu, 10 Feb 2011 19:32:24 -0500
Received: by iwc10 with SMTP id 10so2056036iwc.0
	for <grub-devel@gnu.org>; Thu, 10 Feb 2011 16:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=8Dy2BCEZ+2gFs7frZuR0bTL2LssHDw3fUdmxjQkSCT0=;
	b=XcRejytq2V16Ll3+1darkvmV5oRMcoSglE9rG1kUt+T51pca3C5TQyAPtAHFvuNDRH
	3KfPfMreBSssxurvAPuWGv+JAr/ryUgMFKpahStMyPDcf2z9571AkGBnZHbzEmiWQogI
	OQjYklEeb1HmtMMGCjmRzXhOKNXuouyXozs9Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=P7SMvx5mtIT2Iistn7tm3RDi379y/iNiDqFbm4ZaB3W9KDfj3wZtQDUcT+Z3DIErte
	pTPvnM20V9rvnKehzaxlFgoW0829sQaQ74Tq/zSQmxFhLyRBeFMJFPbk5C3KiVe8Q9Tz
	6Qom0aejmtJdCpV9Q6kAxWE+fDuqpZ0zz7htc=
MIME-Version: 1.0
Received: by 10.42.223.198 with SMTP id il6mr24460882icb.284.1297384343644;
	Thu, 10 Feb 2011 16:32:23 -0800 (PST)
Received: by 10.42.148.134 with HTTP; Thu, 10 Feb 2011 16:32:23 -0800 (PST)
In-Reply-To: <4D5459CC.8000703@gmail.com>
References: <AANLkTineCsf_u4V-Tz0iUWCf4QjE6DDfyRpCGhn0PgGP@mail.gmail.com>
	<AANLkTike=1HP=yT+No82MxaQmTtq9OpUWc9BDE1ABOGq@mail.gmail.com>
	<4D5459CC.8000703@gmail.com>
Date: Fri, 11 Feb 2011 08:32:23 +0800
Message-ID: <AANLkTikhyMK_5W9PC43m9wWEzdBeQHbL6BkwV38vNp8Y@mail.gmail.com>
From: Baisheng Wang <baisheng.wang.cn@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf30549613f0aca1049bf6d4c2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Subject: Re: Why prot_size subtract GRUB_DISK_SECTOR_SIZE in the file
 grub-1.98/loader/i386/linux.c ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Feb 2011 00:32:27 -0000

--20cf30549613f0aca1049bf6d4c2
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: quoted-printable

Ok, It seems that I'v got it.

In file arch/x86/boot/tools/build.c, fill the setup_sects parameters in
header.S with "setup_sectors-1". Why build tool do this, It very strange!

Regards,
Baisheng

"buf[0x1f1] =3D setup_sectors-1;"

2011/2/11 Vladimir '=A6=D5-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 02/10/2011 03:52 PM, Baisheng Wang wrote:
> >
> > Let me clarify again.
> >
> > In grub-1.98/loader/i386/linux.c, for the code lines=A3=BA
> >
> > "grub_file_seek (file, real_size + GRUB_DISK_SECTOR_SIZE);"
> >
> > and
> >
> > "prot_size =3D grub_file_size (file) - real_size - GRUB_DISK_SECTOR_SIZ=
E;"
> >
> > I want to know why there is another sector, I mean GRUB_DISK_SECTOR_SIZ=
E
> ?
> >
> Trivial, Watson. first sector contains the part which is launched only
> when dd'ing to floppy, not with a propoer bootloader. Actually recent
> kernels just contain a stub instruction to use a bootloader
> > Thanks,
> > Baisheng
> >
> >
> > 2011/2/10 Baisheng Wang <baisheng.wang.cn
> > <http://baisheng.wang.cn>@gmail.com <http://gmail.com>>
> >
> >     Dear all:
> >
> >     In the file grub-1.98/loader/i386/linux.c, for the variable
> >     prot_size, why subtract GRUB_DISK_SECTOR_SIZE ?
> >
> >     Thanks & Regards,
> >     Baisheng
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=A6=D5-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--20cf30549613f0aca1049bf6d4c2
Content-Type: text/html; charset=GB2312
Content-Transfer-Encoding: quoted-printable

Ok, It seems that I&#39;v got it. <br><br>In file arch/x86/boot/tools/build=
.c, fill the setup_sects parameters in header.S with &quot;setup_sectors-1&=
quot;. Why build tool do this, It very strange!<br><br>Regards,<br>Baisheng=
 <br>
<br>&quot;buf[0x1f1] =3D setup_sectors-1;&quot;<br><br><div class=3D"gmail_=
quote">2011/2/11 Vladimir &#39;=A6=D5-coder/phcoder&#39; Serbinenko <span d=
ir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&g=
t;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; borde=
r-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><div class=3D"im"=
>On 02/10/2011 03:52 PM, Baisheng Wang wrote:<br>
&gt;<br>
&gt; Let me clarify again.<br>
&gt;<br>
&gt; In grub-1.98/loader/i386/linux.c, for the code lines=A3=BA<br>
&gt;<br>
&gt; &quot;grub_file_seek (file, real_size + GRUB_DISK_SECTOR_SIZE);&quot;<=
br>
&gt;<br>
&gt; and<br>
&gt;<br>
&gt; &quot;prot_size =3D grub_file_size (file) - real_size - GRUB_DISK_SECT=
OR_SIZE;&quot;<br>
&gt;<br>
&gt; I want to know why there is another sector, I mean GRUB_DISK_SECTOR_SI=
ZE ?<br>
&gt;<br>
</div>Trivial, Watson. first sector contains the part which is launched onl=
y<br>
when dd&#39;ing to floppy, not with a propoer bootloader. Actually recent<b=
r>
kernels just contain a stub instruction to use a bootloader<br>
<div class=3D"im">&gt; Thanks,<br>
&gt; Baisheng<br>
&gt;<br>
&gt;<br>
&gt; 2011/2/10 Baisheng Wang &lt;<a href=3D"http://baisheng.wang.cn" target=
=3D"_blank">baisheng.wang.cn</a><br>
</div>&gt; &lt;<a href=3D"http://baisheng.wang.cn" target=3D"_blank">http:/=
/baisheng.wang.cn</a>&gt;@<a href=3D"http://gmail.com" target=3D"_blank">gm=
ail.com</a> &lt;<a href=3D"http://gmail.com" target=3D"_blank">http://gmail=
.com</a>&gt;&gt;<br>

<div class=3D"im">&gt;<br>
&gt; &nbsp; &nbsp; Dear all:<br>
&gt;<br>
&gt; &nbsp; &nbsp; In the file grub-1.98/loader/i386/linux.c, for the varia=
ble<br>
&gt; &nbsp; &nbsp; prot_size, why subtract GRUB_DISK_SECTOR_SIZE ?<br>
&gt;<br>
&gt; &nbsp; &nbsp; Thanks &amp; Regards,<br>
&gt; &nbsp; &nbsp; Baisheng<br>
&gt;<br>
&gt;<br>
&gt;<br>
</div>&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;=A6=D5-coder/phcoder&#39; Serbinenko<=
br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--20cf30549613f0aca1049bf6d4c2--

