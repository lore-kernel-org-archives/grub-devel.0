Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PMid4-00065Q-BK
	for mharc-grub-devel@gnu.org; Sun, 28 Nov 2010 09:53:26 -0500
Received: from [140.186.70.92] (port=47426 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PMid0-00063a-GR
	for grub-devel@gnu.org; Sun, 28 Nov 2010 09:53:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <baishuwei@gmail.com>) id 1PMicz-000064-7X
	for grub-devel@gnu.org; Sun, 28 Nov 2010 09:53:22 -0500
Received: from mail-qy0-f176.google.com ([209.85.216.176]:62512)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <baishuwei@gmail.com>) id 1PMicz-00005j-1B
	for grub-devel@gnu.org; Sun, 28 Nov 2010 09:53:21 -0500
Received: by qyk10 with SMTP id 10so5046155qyk.0
	for <grub-devel@gnu.org>; Sun, 28 Nov 2010 06:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=9+oZbJcPXIP6DbMOJ7XoB9JVy+ngsN+zJHJUcFqV/ZI=;
	b=gD3CTCGDYBbJZwbDSAniGbJlU4+0qZUD3D+qJserR0h3X4u+KHi7ZxwcT7ay7EH92U
	r8O8/GXRAFlIDoSHvW3c+DgkKlT2we4qrNzhhZ1kb8Fm8h7cOnPCNJ8HlJ6SiBwOreGD
	kqwdroTsHDDhZD5GLwt+HxdPby3Ul4Qcwqghk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=i+r2U+BeMPNFehUAdwIOA7fHvMCOeNCqN2sHyQxEJnBUCV4zL1UOaK6mY7UFoZpNg3
	l75UrNrHWswllgDccDiR1hjgWy1R+gFZWHev1teCUSTGWRp4TxX1eZLLqMRkwOFTJpin
	RmBuRwfV/Mwxs62aPMMLV9W118S6nAgA51zfk=
MIME-Version: 1.0
Received: by 10.229.75.3 with SMTP id w3mr3884875qcj.83.1290955999851; Sun, 28
	Nov 2010 06:53:19 -0800 (PST)
Received: by 10.229.62.81 with HTTP; Sun, 28 Nov 2010 06:53:19 -0800 (PST)
In-Reply-To: <926068.28819.qm@web114708.mail.gq1.yahoo.com>
References: <926068.28819.qm@web114708.mail.gq1.yahoo.com>
Date: Sun, 28 Nov 2010 22:53:19 +0800
Message-ID: <AANLkTikyjZn3YhXviS6UvindRL2R-LJ73S330qi7UmOT@mail.gmail.com>
From: Bai Shuwei <baishuwei@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00163646c12ecab49704961e1d7e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 Feature Request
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
X-List-Received-Date: Sun, 28 Nov 2010 14:53:23 -0000

--00163646c12ecab49704961e1d7e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

No=EF=BC=8C I think you cann't. If the BIOS not support USB, which means th=
ere is no
"USB driver" in BIOS. So the BIOS don't know how to load data from USB
device.

On 27 November 2010 04:20, Dan M <imwithid@yahoo.com> wrote:

>   Support for USB devices even though BIOS does not support boot from USB=
.
>
>
> I find that I can boot from most computers but some older (between 2001 a=
nd
> 2006) will not boot via USB external hard drive. I'm wondering if this is=
 a
> possible hdx vs sdx issue since the error I get is:
>
>
> error: no such device xxxxxxx-4xxx-xxxx-xxxx-xxxxxxxxxxxx.
> error: hd1,1 cannot get C/H/S values.
> error: you need to load the kernel first.
>
> Press any key to continue...
>
>
> Using Ubuntu 10.04.1 x86 Kernel 2.6.32-26 and GNU GRUB 1.98-1ubuntu8
>
>
> Regards,
>
> Dan.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


--=20
Love other people, as same as love yourself!
Don't think all the time, do it by your hands!

E-Mail: baishuwei@gmail.com

--00163646c12ecab49704961e1d7e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div>No=EF=BC=8C I think you cann&#39;t. If the BIOS not support USB, which=
 means there is no &quot;USB driver&quot; in BIOS. So the BIOS don&#39;t kn=
ow how to load data from USB device. <br><br></div>
<div class=3D"gmail_quote">On 27 November 2010 04:20, Dan M <span dir=3D"lt=
r">&lt;<a href=3D"mailto:imwithid@yahoo.com">imwithid@yahoo.com</a>&gt;</sp=
an> wrote:<br>
<blockquote style=3D"BORDER-LEFT: #ccc 1px solid; MARGIN: 0px 0px 0px 0.8ex=
; PADDING-LEFT: 1ex" class=3D"gmail_quote">
<table border=3D"0" cellspacing=3D"0" cellpadding=3D"0">
<tbody>
<tr>
<td valign=3D"top">
<p>Support for USB devices even though BIOS does not support boot from USB.=
</p>
<p><br></p>
<p>I find that I can boot from most computers but some older (between 2001 =
and 2006) will not boot via USB external hard drive. I&#39;m wondering if t=
his is a possible hdx vs sdx issue since the error I get is:</p>
<p><br></p>
<p>error: no such device xxxxxxx-4xxx-xxxx-xxxx-xxxxxxxxxxxx.<br>error: hd1=
,1 cannot get C/H/S values.<br>error: you need to load the kernel first.<br=
><br>Press any key to continue...<br></p>
<p><br></p>
<p>Using Ubuntu 10.04.1 x86 Kernel 2.6.32-26 and GNU GRUB 1.98-1ubuntu8</p>
<p><br></p>
<p>Regards,</p>
<p>Dan.</p></td></tr></tbody></table><font color=3D"#888888"><br></font><br=
>_______________________________________________<br>Grub-devel mailing list=
<br><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href=
=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank">htt=
p://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Love other people, =
as same as love yourself!<br>Don&#39;t think all the time, do it by your ha=
nds!<br><br>E-Mail: <a href=3D"mailto:baishuwei@gmail.com">baishuwei@gmail.=
com</a> <br>

--00163646c12ecab49704961e1d7e--

