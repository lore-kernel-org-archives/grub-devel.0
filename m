Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d2pjE-0000XZ-UU
	for mharc-grub-devel@gnu.org; Mon, 24 Apr 2017 21:57:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59623)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d2nl3-0005Yr-OI
	for grub-devel@gnu.org; Mon, 24 Apr 2017 19:51:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d2nl2-0007iI-Pu
	for grub-devel@gnu.org; Mon, 24 Apr 2017 19:51:05 -0400
Received: from mail-io0-x232.google.com ([2607:f8b0:4001:c06::232]:35534)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jwerner@google.com>) id 1d2nl2-0007hN-4x
	for grub-devel@gnu.org; Mon, 24 Apr 2017 19:51:04 -0400
Received: by mail-io0-x232.google.com with SMTP id r16so199401655ioi.2
	for <grub-devel@gnu.org>; Mon, 24 Apr 2017 16:51:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=E9eXmkAc4YJVVw0f1cCLfqWY59hLJefWg7bPZ8HiEVc=;
	b=m8JskuV2JLE/MU1Zfm889X5C6COPR5bAdiRNCkpk1uEVDdCIgo8d8+JafiajuctU9n
	SQAJazF7umChXNmDOvsUrFpupVJZBC2kYZuWbuuI8Iwh8I/bQEjiEBCGmt//sX4981s6
	qDjbsqNadrt32+rb8+bLDWUi6bcjChxvkWLtLMNcAp/WR8KIqDhXGhpkA8FqEISGguyV
	DTeNPaa7Kx1A+AxtAsuVDBVpsNM1QIc9tBJkhWKsNMKhL7bd3VAFMY+5BQrYU0XPffR5
	Sw2Q//QLQ9VALrnWOV7uUL6FxJXiYDTrCkFpp0Hbyye/SAlcsHxNHkDlc4925D5FcqKF
	Oswg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chromium.org; s=google;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=E9eXmkAc4YJVVw0f1cCLfqWY59hLJefWg7bPZ8HiEVc=;
	b=DqG0Xn0SCyWo+Xhfdz1AFVjcWytKqIfAl79atm+HAk2W07t0YnNVB0HE/0iEL172Us
	GMh/FVbVQ1AG+NFCMm6MmoXYoe4Nj59JdQkS5I1X5doBkDfXGpgJfzm2mXH+Gq0ndNW/
	xzq0Nb9gIhRYJVo/og+sI/3rxiMxzRynjEJfw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=E9eXmkAc4YJVVw0f1cCLfqWY59hLJefWg7bPZ8HiEVc=;
	b=dOjlt+kkMpIJk1IMcUwGfk3i/ERRTiBszuo/2v1JTDB7k53SczqeBRGH9Q17Adtgu4
	KBteDTz3ru40SmWbUZg1JiyvjqO1SeGCAmIt+Q2Ixajgt35DKi5L2JJ61i8dKeTNT/5Q
	5+wPVFB+PKfCIy4kR0cGDEnjruTwC0jzspYmUTzRwPo99EmRRZ9QClzp8gLSbHKRm3pJ
	CtVaEoiUTmwcJ0Sd9gG74jD6ddJ5twa6flyN0bvIIqUtKEi1umAxKzO2rGaeR760BXPf
	FrIw/SfjPJaBvt7bKueK/eby46xYufhlVTCmoP70Iwk4dnEpBw1wnbD3o8rjAiTSyy6X
	/W/Q==
X-Gm-Message-State: AN3rC/5AGChH+2+dPeR/hMDZGKKUo5TMcguBBatcog0cLrx2/3Q/SG7g
	JHfFrVWfcD54iUwS7FdnkoSqzZvGhfnI
X-Received: by 10.107.46.215 with SMTP id u84mr11698761iou.147.1493077862819; 
	Mon, 24 Apr 2017 16:51:02 -0700 (PDT)
MIME-Version: 1.0
Sender: jwerner@google.com
Received: by 10.36.54.20 with HTTP; Mon, 24 Apr 2017 16:51:02 -0700 (PDT)
In-Reply-To: <1492845773.2760.209.camel@users.sourceforge.net>
References: <CAODwPW_V+y_JmDx66g738vT=7uJwch=NXXVVHJ1y1K-urO=rDA@mail.gmail.com>
	<1492845773.2760.209.camel@users.sourceforge.net>
From: Julius Werner <jwerner@chromium.org>
Date: Mon, 24 Apr 2017 16:51:02 -0700
X-Google-Sender-Auth: eTtHRHAM1SCB85TgrDnZYVo4sp8
Message-ID: <CAODwPW-8724NWYQowbp-CG3xFr6GLxhWkxsy1xN+1f_=Oe26Bg@mail.gmail.com>
Subject: Re: [coreboot] RFC: Changing CBMEM console to run as a persistent
	ring-buffer
To: Paul Menzel <paulepanter@users.sourceforge.net>, 
	Vladimir Serbinenko <phcoder@google.com>
Cc: Coreboot <coreboot@coreboot.org>, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c1564ca306b8054df24745
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::232
X-Mailman-Approved-At: Mon, 24 Apr 2017 21:57:19 -0400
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
X-List-Received-Date: Mon, 24 Apr 2017 23:51:07 -0000

--001a11c1564ca306b8054df24745
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

[-seabios for the GRUB part of the thread]


> Could you please also check, if GRUB=E2=80=99s CBMEM console driver, and =
the
> the command cbmemc to display it need any updates?
>

Thanks, I wasn't aware that GRUB also had a driver for this. I'm happy to
write a patch for it, but unfortunately I'm having some trouble testing it.
I managed to build it after some effort, but I don't have hardware that
supports it. Maybe you (or Vladimir?) could double-check that it works?


> PS: Where can I get your S/MIME certificate, used to sign your email?
>

Sorry, that wasn't supposed to be there... I accidentally sent the first
mail in here from the wrong account.

--001a11c1564ca306b8054df24745
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><div=
>[-seabios for the GRUB part of the thread]</div><div>=C2=A0</div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">Could you please also check, if GRUB=E2=80=99s CBMEM =
console driver, and the<br>
the command cbmemc to display it need any updates?<br></blockquote><div><br=
></div><div>Thanks, I wasn&#39;t aware that GRUB also had a driver for this=
. I&#39;m happy to write a patch for it, but unfortunately I&#39;m having s=
ome trouble testing it. I managed to build it after some effort, but I don&=
#39;t have hardware that supports it. Maybe you (or Vladimir?) could double=
-check that it works?</div><div>=C2=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
PS: Where can I get your S/MIME certificate, used to sign your email?<br></=
blockquote><div><br></div><div>Sorry, that wasn&#39;t supposed to be there.=
.. I accidentally sent the first mail in here from the wrong account.=C2=A0=
</div></div></div></div>

--001a11c1564ca306b8054df24745--

