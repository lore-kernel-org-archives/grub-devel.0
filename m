Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PnW0m-0006d2-KO
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2011 07:52:40 -0500
Received: from [140.186.70.92] (port=59797 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PnW0j-0006c5-MU
	for grub-devel@gnu.org; Thu, 10 Feb 2011 07:52:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1PnW0d-0002V4-0O
	for grub-devel@gnu.org; Thu, 10 Feb 2011 07:52:31 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:36380)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <baisheng.wang.cn@gmail.com>) id 1PnW0c-0002Us-TM
	for grub-devel@gnu.org; Thu, 10 Feb 2011 07:52:30 -0500
Received: by iyi20 with SMTP id 20so1390055iyi.0
	for <grub-devel@gnu.org>; Thu, 10 Feb 2011 04:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=CVc5o5Zop807dYJYhrRgN1dM9QQ9tU0kEuA7186d3Ho=;
	b=YPySzbv1kB/AvypUQHvK2/eX8uoaJZUjIv0fYfg90hMS7DNfT6Z1uNzlCgTDLBg8P+
	Y75twa5mtt98REs9XfAEypzr82xHjHFQFtRiuSRHfq2YFr9EYe1Qvee5SEJEaav9cmB3
	gsoCJSmRLrRONGrIPvf8l07oUYVTK4HS0Q8wc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Iv9T+EA8tAAs0veIbNmz36Yl7qAQE36pBnZ3LUyE5jZtkESkKc9+U1fBg3nn+7LcYA
	gJPlUWQSFW44YjvlyAHcFAuqX2pJDvEorpsPf3SKMTuYtsodYCk6MqxA3mzAdofqKIzx
	7uVQFmhaNoRSk0m/VYLNqHUK2r9lUvzouKK4k=
MIME-Version: 1.0
Received: by 10.42.3.133 with SMTP id 5mr4541968ico.351.1297342350260; Thu, 10
	Feb 2011 04:52:30 -0800 (PST)
Received: by 10.42.148.134 with HTTP; Thu, 10 Feb 2011 04:52:30 -0800 (PST)
In-Reply-To: <AANLkTineCsf_u4V-Tz0iUWCf4QjE6DDfyRpCGhn0PgGP@mail.gmail.com>
References: <AANLkTineCsf_u4V-Tz0iUWCf4QjE6DDfyRpCGhn0PgGP@mail.gmail.com>
Date: Thu, 10 Feb 2011 20:52:30 +0800
Message-ID: <AANLkTike=1HP=yT+No82MxaQmTtq9OpUWc9BDE1ABOGq@mail.gmail.com>
From: Baisheng Wang <baisheng.wang.cn@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016368e2c94f07ae4049bed0d1c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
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
X-List-Received-Date: Thu, 10 Feb 2011 12:52:38 -0000

--0016368e2c94f07ae4049bed0d1c
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: quoted-printable

Let me clarify again.

In grub-1.98/loader/i386/linux.c, for the code lines=A3=BA

"grub_file_seek (file, real_size + GRUB_DISK_SECTOR_SIZE);"

and

"prot_size =3D grub_file_size (file) - real_size - GRUB_DISK_SECTOR_SIZE;"

I want to know why there is another sector, I mean GRUB_DISK_SECTOR_SIZE ?

Thanks,
Baisheng


2011/2/10 Baisheng Wang <baisheng.wang.cn@gmail.com>

> Dear all:
>
> In the file grub-1.98/loader/i386/linux.c, for the variable prot_size, wh=
y
> subtract GRUB_DISK_SECTOR_SIZE ?
>
> Thanks & Regards,
> Baisheng
>
>

--0016368e2c94f07ae4049bed0d1c
Content-Type: text/html; charset=GB2312
Content-Transfer-Encoding: quoted-printable

<br>Let me clarify again.<br><br>In grub-1.98/loader/i386/linux.c, for the =
code lines=A3=BA<br><br>&quot;grub_file_seek (file, real_size + GRUB_DISK_S=
ECTOR_SIZE);&quot;<br><br>and<br><br>&quot;prot_size =3D grub_file_size (fi=
le) - real_size - GRUB_DISK_SECTOR_SIZE;&quot;<br>
<br>I want to know why there is another sector, I mean GRUB_DISK_SECTOR_SIZ=
E ?<br><br>Thanks,<br>Baisheng<br><br><br><div class=3D"gmail_quote">2011/2=
/10 Baisheng Wang <span dir=3D"ltr">&lt;<a href=3D"http://baisheng.wang.cn"=
>baisheng.wang.cn</a>@<a href=3D"http://gmail.com">gmail.com</a>&gt;</span>=
<br>
<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; borde=
r-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">Dear all:<br><br>=
In the file grub-1.98/loader/i386/linux.c, for the variable prot_size, why =
subtract GRUB_DISK_SECTOR_SIZE ?<br>
<br>Thanks &amp; Regards,<br><font color=3D"#888888">Baisheng<br><br>
</font></blockquote></div><br>

--0016368e2c94f07ae4049bed0d1c--

