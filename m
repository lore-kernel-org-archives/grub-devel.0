Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCpkw-0006Ju-Dv
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 10:28:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49345)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cCpkt-0006Iv-Jt
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:28:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cCpks-0007ux-Rz
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:28:07 -0500
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:34039)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <grigore@arista.com>) id 1cCpks-0007ui-ME
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:28:06 -0500
Received: by mail-io0-x235.google.com with SMTP id c21so445371460ioj.1
	for <grub-devel@gnu.org>; Fri, 02 Dec 2016 07:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=E3O5F0xm7e8D19Otc6XPM+9LmMOS+wEnObnBnBD5yqU=;
	b=euT1r+7R8te8SPWRTXDL/B2l+g53mXHJGQZYVThj52buwTptqvSaA23dnLVJR+s4Xc
	OERIHd1DZ2jGQr0QjsfxOBg/EH+BHW3+hL5uAGZz4iZuC058wfH6NjvyDZ9etXni0BJn
	FpX7kZLPdIByQMGLaokWtBrqVVj3huw5bcjzI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=E3O5F0xm7e8D19Otc6XPM+9LmMOS+wEnObnBnBD5yqU=;
	b=X3ZhOVkgOC9J07JJEtOzlcCKVfXK5LDr/C1B807kj5ZRDyKCOcy037ESbCqupNy5z6
	xlWS5eWOjAEjKzsl79CP5bEXyUC8NLJwERyyiZjcLucOsxKv2+Txa0aFmtHLkQ7vBfW6
	9/eo+B23qeaQPFJLiSW6xKRjtLJNBpyb5XKVm12ZPZA1qOR+EgvLH5OchV2hxFd0hJGE
	KtDgkOI386Jjc0wwNkNulgMYwf/PaUt6bc/VDO9qZZR2yaOOm4QLqzJWN5bkx9LnL/6W
	FD1uIEgsKFhWiNxbsKa8i0zb2bflXTuANfh+AeZJ0918l68xbKpTB4EYIFV9nVZjVyuD
	rMow==
X-Gm-Message-State: AKaTC00tDacJZlpDglRtIHetFBmGRUFWmoTp6g2u5PXZf/TxjPUZ2wEZNyARyK2vYXbMYABlnd0x0oigfSD5Db6d
X-Received: by 10.107.29.199 with SMTP id d190mr36269969iod.82.1480692483359; 
	Fri, 02 Dec 2016 07:28:03 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.27.150 with HTTP; Fri, 2 Dec 2016 07:28:02 -0800 (PST)
From: Grigore Lupescu <grigore@arista.com>
Date: Fri, 2 Dec 2016 15:28:02 +0000
Message-ID: <CAC=inJjUyodZ5xBBiXthpndVEdq=MP9bCtwZ2hkJUP0TQUx7aA@mail.gmail.com>
Subject: Re: Boot Linux through GRUB2 on AMD DB-FT3b-LC
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113fe68c7e1ea40542ae9585
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::235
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
X-List-Received-Date: Fri, 02 Dec 2016 15:28:08 -0000

--001a113fe68c7e1ea40542ae9585
Content-Type: text/plain; charset=UTF-8

Hello Andrei,

I managed to improve the status of the *vga_text* mode. So GRUB2 was
restarting when reaching the end of the screen. I traced this to the
*screen_read_char* which is issued when the *inc_y* == ROWS (this call
would break GRUB2). I didn't go even further with the debug though. I just
clear the screen and set grub_curr_pos.y to 0 and by using set pager=1 I
can browse with enter through all the output page by page. It's not ideal
but it was fast and practical.

Linux though still doesn't boot. I am currently looking why the vga_text
mode is selected over gfxterm which is not even configured properly.

Thanks,
Grigore

--001a113fe68c7e1ea40542ae9585
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello Andrei,<div><br></div><div><span style=3D"font-size:=
12.800000190734863px">I managed to improve the status of the=C2=A0</span><b=
 style=3D"font-size:12.800000190734863px">vga_text</b><span style=3D"font-s=
ize:12.800000190734863px">=C2=A0mode. So GRUB2 was restarting when reaching=
 the end of the screen. I traced this to the=C2=A0</span><b style=3D"font-s=
ize:12.800000190734863px">screen_read_char</b><span style=3D"font-size:12.8=
00000190734863px">=C2=A0which is issued when the=C2=A0</span><b style=3D"fo=
nt-size:12.800000190734863px">inc_y</b><span style=3D"font-size:12.80000019=
0734863px">=C2=A0=3D=3D ROWS (this call would break GRUB2). I didn&#39;t go=
 even further with the debug though. I just clear the screen and set grub_c=
urr_pos.y to 0 and by using set pager=3D1 I can browse with enter through a=
ll the output page by page. It&#39;s not ideal but it was fast and practica=
l.</span><br></div><div><div style=3D"font-size:12.800000190734863px"><br><=
/div><div style=3D"font-size:12.800000190734863px">Linux though still doesn=
&#39;t boot. I am currently looking why the vga_text mode is selected over =
gfxterm which is not even configured properly.</div></div><div style=3D"fon=
t-size:12.800000190734863px"><br></div><div style=3D"font-size:12.800000190=
734863px">Thanks,</div><div style=3D"font-size:12.800000190734863px">Grigor=
e</div></div>

--001a113fe68c7e1ea40542ae9585--

