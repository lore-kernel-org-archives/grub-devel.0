Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVpzc-00074b-1O
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34624)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVpzZ-000736-DD
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVpzY-0007Q0-Ea
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:49 -0500
Received: from mail-vk0-x229.google.com ([2607:f8b0:400c:c05::229]:34919)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cVpzY-0007Pd-9Y
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:48 -0500
Received: by mail-vk0-x229.google.com with SMTP id x75so102937862vke.2
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 17:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=/UatX8RCeoLHPL2rGU7fqJgBX7VddUH9lDYC8+hs7ws=;
	b=SWDkefyoUwyGwReMGBV1RQ4lfwN/5vHrsmW5mMkWtiA7uoJwXJOnWrufgsRRIV/1gp
	cuVN+zaq1ZL1c5uRiZit8tdNshNi9aj42tnbLu1/HE3ATuB9q47XzsHwDs9bn8XYqeD2
	sIs7pgyOCejaN5LPgf2jcVlCmLwGjIUctxvWOaZjHK2UaZT4XjjAHrHybtsn4hZlnj3k
	3P1Fduz4hHJSPsYwwS63yh3VP47L7xVOo2fcWBrJ/an+dcUzhfTEWF3mZlhkXd3bjCqw
	HmHgMFkRtJ1kgV5GaHpoYLwmgvAnNqnKG2f5R+rF8LZfpjS6Ch1aBkLeCGWjx5keWh0U
	0ekg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=/UatX8RCeoLHPL2rGU7fqJgBX7VddUH9lDYC8+hs7ws=;
	b=t/WVVTigJLSShpVPxRxW83frD+PyscTbeExJig1wUlmaTXJBM1xp0NXUSVP3w3aU4/
	jdQboAirIM+0lpx1FD9LqZlsrUR3hfGQP7PmYu6+Y8z8Vm3YyUYTfVeM64+i0llNQBh0
	vvFkLB+/eLEuivZBGeO7lx4ufDsTZS3Qki2+NuyeUW4bd4FBslz5SEgRbKqA1d/gZZ44
	RRZrWE7DkPFFFekefSiDPZ7XTRkM0s+HOR7xdh/BJ0TLusCqq2vcVHqVnqERFt6wow+4
	lhlhzwaBSnP3ilPSW6x1OI5aLpsmx4NZz+Fp2K0X2ua7qK3ypU/B1ko9e179iNtj8tmj
	2vDQ==
X-Gm-Message-State: AIkVDXINXqUi9uu7wdQN07tzQ1kJHDlb88SG22epf+gicdAFYh9mTniBV+dxsh/yGCoIcvpR+ErVT2cOt2xiRw==
X-Received: by 10.31.83.66 with SMTP id h63mr15053039vkb.72.1485221627603;
	Mon, 23 Jan 2017 17:33:47 -0800 (PST)
MIME-Version: 1.0
References: <CAEYzJUFJgPEYTHw5-JWuuJHyyhAJzgDmaPVmF6oBvYgzKpMCog@mail.gmail.com>
In-Reply-To: <CAEYzJUFJgPEYTHw5-JWuuJHyyhAJzgDmaPVmF6oBvYgzKpMCog@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 24 Jan 2017 01:33:37 +0000
Message-ID: <CAEaD8JNtu0fDb8bj8L_ZNfX_b=dsMW48xv6CNBTnQVn=Tpr7wQ@mail.gmail.com>
Subject: Re: Why is stdint.h so little used?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114e5a5486afaa0546cd1b42
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::229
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
X-List-Received-Date: Tue, 24 Jan 2017 01:33:50 -0000

--001a114e5a5486afaa0546cd1b42
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

All files in posix_wrap are only for porting code to GRUB with little
modification. No GRUB-specific code should use it.

On Wed, 30 Nov 2016, 13:17 Bj=C3=B8rn Forsman <bjorn.forsman@gmail.com> wro=
te:

> Hi all,
>
> I see that grub has an stdint.h header in
> grub-core/lib/posix_wrap/stdint.h. But hardly any code use it. Why is
> that?
>
> When projects have these custom types (e.g. grub_uint32_t) it just
> makes porting more difficult IMHO. I'm currently working on a xHCI
> driver for GRUB, and I'd like to use stdint.h types (where
> appropriate). Any objections?
>
> Best regards,
> Bj=C3=B8rn Forsman
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114e5a5486afaa0546cd1b42
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

All files in posix_wrap are only for porting code to GRUB with little modif=
ication. No GRUB-specific code should use it.<br><br><div class=3D"gmail_qu=
ote"><div dir=3D"ltr">On Wed, 30 Nov 2016, 13:17 Bj=C3=B8rn Forsman &lt;<a =
href=3D"mailto:bjorn.forsman@gmail.com">bjorn.forsman@gmail.com</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">Hi all,<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
I see that grub has an stdint.h header in<br class=3D"gmail_msg">
grub-core/lib/posix_wrap/stdint.h. But hardly any code use it. Why is<br cl=
ass=3D"gmail_msg">
that?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
When projects have these custom types (e.g. grub_uint32_t) it just<br class=
=3D"gmail_msg">
makes porting more difficult IMHO. I&#39;m currently working on a xHCI<br c=
lass=3D"gmail_msg">
driver for GRUB, and I&#39;d like to use stdint.h types (where<br class=3D"=
gmail_msg">
appropriate). Any objections?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Best regards,<br class=3D"gmail_msg">
Bj=C3=B8rn Forsman<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114e5a5486afaa0546cd1b42--

