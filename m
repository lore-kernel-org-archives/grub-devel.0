Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPTdN-0002Em-3u
	for mharc-grub-devel@gnu.org; Mon, 28 Dec 2009 23:24:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPTdL-0002EK-V6
	for grub-devel@gnu.org; Mon, 28 Dec 2009 23:24:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPTdG-0002CC-DP
	for grub-devel@gnu.org; Mon, 28 Dec 2009 23:24:34 -0500
Received: from [199.232.76.173] (port=52977 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPTdG-0002C9-8k
	for grub-devel@gnu.org; Mon, 28 Dec 2009 23:24:30 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:61862)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bbenson@gmail.com>) id 1NPTdG-0000UQ-8A
	for grub-devel@gnu.org; Mon, 28 Dec 2009 23:24:30 -0500
Received: by yxe29 with SMTP id 29so30810293yxe.14
	for <grub-devel@gnu.org>; Mon, 28 Dec 2009 20:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=9fNJVG3i/Si0+VPJpSnmWaMFKQm+YQ/+ETvVT0nNTCc=;
	b=vQKB6j4NWNfXA1Tiv/AkVezpwvkGjJpGYuB2w9IReYEpRnROYnaGbxJaIwvSSKsgsA
	N9mw2dR1AUnXBplGffFWi8ZTA5XnSkPYhzxs9VaaEIOXvLXsRFOKNRMIx2DJQBAm/dW4
	C5LqV3oHsHH7v03+JwK99FRSj02Mdu1cvLDJI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=oJFsTLyzdcULEFNxS9lriLGLE8No0J1olHGXcgM/WbCn+eCiLjZiE6b+ow8pke2wh1
	dKU3yeHFDeFK3WXn0rcsNInAYpl8TLVwImKLxMPpFpKwlRsRHkIzdftAajY6pXVYDKgR
	lQEkaJhyUksbBC4AUSnHlmTiviVbPsrR5iQL0=
MIME-Version: 1.0
Received: by 10.101.10.24 with SMTP id n24mr24857843ani.78.1262060648783; Mon, 
	28 Dec 2009 20:24:08 -0800 (PST)
In-Reply-To: <ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
	<4AFD48DA.2050903@gmail.com>
	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
	<ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
Date: Mon, 28 Dec 2009 23:24:08 -0500
Message-ID: <ea1996ba0912282024k3cf3764l1c0f67a7dcc1441c@mail.gmail.com>
From: "Bruce O. Benson" <bbenson@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e68ea1caa7e07e047bd66415
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Dec 2009 04:24:36 -0000

--0016e68ea1caa7e07e047bd66415
Content-Type: text/plain; charset=ISO-8859-1

On Fri, Nov 13, 2009 at 1:12 PM, Bean <bean123ch@gmail.com> wrote:

> But no worry, I've created a fork project BURG that contains some
> brand-new features, the LUA engine will be added back soon.
>

Is there a URL for BURG yet?
As soon as I see a bootloader that uses Lua as its scripting/config engine,
I'm switching to it.


Thanks,
Bruce.
-- 
Bruce O. Benson, mailto:bbenson@gmail.com | http://www.tux.org
Donating spare CPU to science: Folding@home Team Debian (#2019)

--0016e68ea1caa7e07e047bd66415
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><div class=3D"gmail_quote">On Fri, Nov 13, 2009 at 1:12 PM, Bean <span =
dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com<=
/a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border-=
left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left=
: 1ex;">
But no worry, I&#39;ve created a fork project BURG that contains some<br>
brand-new features, the LUA engine will be added back soon.<br></blockquote=
></div><br>Is there a URL for BURG yet?<br>As soon as I see a bootloader th=
at uses Lua as its scripting/config engine, I&#39;m switching to it.<br>
<br><br clear=3D"all">Thanks,<br>Bruce.<br>-- <br>Bruce O. Benson, mailto:<=
a href=3D"mailto:bbenson@gmail.com">bbenson@gmail.com</a> | <a href=3D"http=
://www.tux.org">http://www.tux.org</a><br>Donating spare CPU to science: Fo=
lding@home Team Debian (#2019)<br>
<br>

--0016e68ea1caa7e07e047bd66415--


