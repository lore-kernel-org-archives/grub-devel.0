Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCrHt-0000IX-Ql
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 12:06:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52230)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cCrHp-0000Hy-PH
	for grub-devel@gnu.org; Fri, 02 Dec 2016 12:06:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cCrHo-0007dG-Q1
	for grub-devel@gnu.org; Fri, 02 Dec 2016 12:06:13 -0500
Received: from mail-io0-x22e.google.com ([2607:f8b0:4001:c06::22e]:35884)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <grigore@arista.com>) id 1cCrHo-0007cY-Gm
	for grub-devel@gnu.org; Fri, 02 Dec 2016 12:06:12 -0500
Received: by mail-io0-x22e.google.com with SMTP id m5so354313033ioe.3
	for <grub-devel@gnu.org>; Fri, 02 Dec 2016 09:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=X+miD8//3sQN9OEi5xVMzjAQHmXL8/UkT50xZO3TwFc=;
	b=HoXabFY+QeB2cHWU/4qewRu9LHKTNwCYDmzU17NS7eEH+t6lITAJCYk1Yd4I42jY9O
	7t0kbNypH/VKdM090H5YIViOY6rwxIYyE4UeNEE/m+uw0cv9aKqdX4CkRh+3qlirIBhm
	e38EUVgJkJmXovDRH7pU1AyVU20FI0Ry0R+C0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=X+miD8//3sQN9OEi5xVMzjAQHmXL8/UkT50xZO3TwFc=;
	b=ESxq+M86QQZVt7Dghr+FRWSZpLbLt77cjoN0M5amYZiSp/mo1PyLBpsBPghUJYY3Yy
	N4H8VNQFstSw8Ih1x16XozoBrGVkNceMXiA6oDb0LqrP2YTDFyHD9dWeWH9B9mYJIeeN
	BKTUnQ+UZnhFp/mc2hDm9zk66OTmLfYFePoKBlW+HE5xc/OHKc91vWiPk5soV8ZVlUAx
	aKneBhDeiYa9tGCLLw9cIBOOnr/P5vzhaePIoDq+eIQdZ/SJvWlmtphER4+209Kvj0Iw
	qZrPpWM/x/vY/GD/tkQrlylhjBBzF4SraWQdIHnKUX+7VPPgfu6ngiMMo/Q68Eb3KAD5
	8zwQ==
X-Gm-Message-State: AKaTC02Ir/Jq3nUQrmqiyLw2lWX2z8pDC5OW9LuZ/S0wRXdr1biVUvu6x1ipMzt9BnkY2xPkNkf7NMBixFy9BLGy
X-Received: by 10.36.90.80 with SMTP id v77mr3518630ita.73.1480698370955; Fri,
	02 Dec 2016 09:06:10 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.27.150 with HTTP; Fri, 2 Dec 2016 09:06:10 -0800 (PST)
In-Reply-To: <CAC=inJjUyodZ5xBBiXthpndVEdq=MP9bCtwZ2hkJUP0TQUx7aA@mail.gmail.com>
References: <CAC=inJjUyodZ5xBBiXthpndVEdq=MP9bCtwZ2hkJUP0TQUx7aA@mail.gmail.com>
From: Grigore Lupescu <grigore@arista.com>
Date: Fri, 2 Dec 2016 17:06:10 +0000
Message-ID: <CAC=inJg_Q_+cdeJxUG30tWKFnHTMPgA92ij71YNXctoa+XhrXg@mail.gmail.com>
Subject: Re: Boot Linux through GRUB2 on AMD DB-FT3b-LC
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1143d1206bbbcb0542aff408
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22e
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
X-List-Received-Date: Fri, 02 Dec 2016 17:06:15 -0000

--001a1143d1206bbbcb0542aff408
Content-Type: text/plain; charset=UTF-8

Restarting the config from scratch in Coreboot and setting Keep Vesa
framebuffer I am able to enter gfxterm in GRUB2.
So at this point *gfxterm* is selected not *vga_text. *Linux is booting
without any issue now. Apparently the vga_text mode was the source of all
problems/limitations.

On Fri, Dec 2, 2016 at 3:28 PM, Grigore Lupescu <grigore@arista.com> wrote:

> Hello Andrei,
>
> I managed to improve the status of the *vga_text* mode. So GRUB2 was
> restarting when reaching the end of the screen. I traced this to the
> *screen_read_char* which is issued when the *inc_y* == ROWS (this call
> would break GRUB2). I didn't go even further with the debug though. I just
> clear the screen and set grub_curr_pos.y to 0 and by using set pager=1 I
> can browse with enter through all the output page by page. It's not ideal
> but it was fast and practical.
>
> Linux though still doesn't boot. I am currently looking why the vga_text
> mode is selected over gfxterm which is not even configured properly.
>
> Thanks,
> Grigore
>

--001a1143d1206bbbcb0542aff408
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><span style=3D"font-size:12.800000190734863px">Restarting =
the config from scratch in Coreboot and setting Keep Vesa framebuffer I am =
able to enter gfxterm in GRUB2.</span><br><div><span style=3D"font-size:12.=
800000190734863px">So at this point <b>gfxterm</b> is selected not <b>vga_t=
ext. </b>Linux is booting without any issue now. Apparently the vga_text mo=
de was the source of all problems/limitations.</span></div></div><div class=
=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Dec 2, 2016 at 3:28=
 PM, Grigore Lupescu <span dir=3D"ltr">&lt;<a href=3D"mailto:grigore@arista=
.com" target=3D"_blank">grigore@arista.com</a>&gt;</span> wrote:<br><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex"><div dir=3D"ltr">Hello Andrei,<div><br></div><div><=
span style=3D"font-size:12.800000190734863px">I managed to improve the stat=
us of the=C2=A0</span><b style=3D"font-size:12.800000190734863px">vga_text<=
/b><span style=3D"font-size:12.800000190734863px">=C2=A0mode. So GRUB2 was =
restarting when reaching the end of the screen. I traced this to the=C2=A0<=
/span><b style=3D"font-size:12.800000190734863px">screen_read_char</b><span=
 style=3D"font-size:12.800000190734863px">=C2=A0which is issued when the=C2=
=A0</span><b style=3D"font-size:12.800000190734863px">inc_y</b><span style=
=3D"font-size:12.800000190734863px">=C2=A0=3D=3D ROWS (this call would brea=
k GRUB2). I didn&#39;t go even further with the debug though. I just clear =
the screen and set grub_curr_pos.y to 0 and by using set pager=3D1 I can br=
owse with enter through all the output page by page. It&#39;s not ideal but=
 it was fast and practical.</span><br></div><div><div style=3D"font-size:12=
.800000190734863px"><br></div><div style=3D"font-size:12.800000190734863px"=
>Linux though still doesn&#39;t boot. I am currently looking why the vga_te=
xt mode is selected over gfxterm which is not even configured properly.</di=
v></div><div style=3D"font-size:12.800000190734863px"><br></div><div style=
=3D"font-size:12.800000190734863px">Thanks,</div><div style=3D"font-size:12=
.800000190734863px">Grigore</div></div>
</blockquote></div><br></div>

--001a1143d1206bbbcb0542aff408--

