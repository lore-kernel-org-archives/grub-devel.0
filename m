Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cfNOb-0000tl-As
	for mharc-grub-devel@gnu.org; Sun, 19 Feb 2017 04:03:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cfNOY-0000te-VX
	for grub-devel@gnu.org; Sun, 19 Feb 2017 04:03:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cfNOY-0000Cj-5Y
	for grub-devel@gnu.org; Sun, 19 Feb 2017 04:03:03 -0500
Received: from mail-vk0-x22c.google.com ([2607:f8b0:400c:c05::22c]:35960)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cfNOY-0000CJ-1U
	for grub-devel@gnu.org; Sun, 19 Feb 2017 04:03:02 -0500
Received: by mail-vk0-x22c.google.com with SMTP id t8so48772400vke.3
	for <grub-devel@gnu.org>; Sun, 19 Feb 2017 01:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=HPGXUo8S3eSbuZvHKuLDkNthEByNmFVwy7GrIeIQYbA=;
	b=Gg7uU9YfA0QlPy8Q3Ikd5dDhihfJlglDqnnB3TKqN8bjgHfAtFahrVX9OGVKW3DtU1
	5icgm+JJBmP6CuIBfBT/RJ537yEW7QgDh6i0HABX+t6Ps+rMd56HEBGUI6X1HhivRfIN
	PFYp5SwhHAtQY1JD94hX7cjQv7heeyGailvDHdqxeZ8d/N+3lkQVOtQ6nHqN2UVjV41T
	MMsymZ5YCzvdqBz6lzRCgQXg2sSsCPktyiLeccHJixIrfLeat0szxRVVhthGL94I8LQ/
	e1t7+RkMKrrWfah+fn9tCKo02zUN1Fd7hbGtL45E1+yNrvR8AK14mbcu4maxOIwQoYTU
	+9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=HPGXUo8S3eSbuZvHKuLDkNthEByNmFVwy7GrIeIQYbA=;
	b=n7HnnUeCXXXXZCuIcDjpE8tcR4CfOHwYkeaevq7uMFenWwRfAwO1uQksRqTac2+GGe
	i2hs69FBuZ6SeM5Eh+CNoTM4YralM6Hln4IQo39+p2FSkiyj9UnnWqaFZ3QL4ETuL3os
	4u+EZNR8kVUYrmRBig/OXoWoVh9+U6Xsa/O0E90kkcA3UGvN/uRL1Z7b4ALAauFT81oi
	8309zRiNzJ0yGIH89BudYoFHXsJ61IS7mP1WT3NPjicLjumFYtxBFiqnQiE568FW9KNd
	CbEeZ0ohlPkmIOhPRq0sojEguuPosDdW531SmGwyFI435IMdfZM+w3XN4OAtZVu6Y5yI
	pj5w==
X-Gm-Message-State: AMke39ljCCyySRtH6amXyX/rK5C3WE6E1f1skB4VxFzGWln1M+8DU276Jfei6fu68wSFS1iJBXqpLumZ6nm17w==
X-Received: by 10.31.79.132 with SMTP id d126mr7782661vkb.24.1487494980892;
	Sun, 19 Feb 2017 01:03:00 -0800 (PST)
MIME-Version: 1.0
References: <ddaf2e0c-e8ba-fe59-4774-38426bcee865@gmail.com>
In-Reply-To: <ddaf2e0c-e8ba-fe59-4774-38426bcee865@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 19 Feb 2017 09:02:50 +0000
Message-ID: <CAEaD8JPXFF61YGLkwkzAoLv_YyGm2xZdB3RJbORWo7XB3Ky6aA@mail.gmail.com>
Subject: Re: kernel build still pulls in host includes even with -nostdinc
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114dd4ccf0fd1e0548de695b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22c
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
X-List-Received-Date: Sun, 19 Feb 2017 09:03:04 -0000

--001a114dd4ccf0fd1e0548de695b
Content-Type: text/plain; charset=UTF-8

On Sun, Feb 19, 2017, 07:41 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> Could someone comment on this?
>
> gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHINE_PCBIOS=1
> -DGRUB_MACHINE=I386_PC -m32 -nostdinc -isystem
> /usr/lib/gcc/x86_64-linux-gnu/5/include
>
> So we do have definitions from /usr/lib/gcc/x86_64-linux-gnu/5/include
> used.
>
> How harmless/harmful is it?
>
We use it for va_args definition and related macros. I don't think we want
to reimplement those

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114dd4ccf0fd1e0548de695b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Feb 19, 2017, 0=
7:41 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Could so=
meone comment on this?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
gcc -DHAVE_CONFIG_H -I. -I..=C2=A0 -Wall -W=C2=A0 -DGRUB_MACHINE_PCBIOS=3D1=
<br class=3D"gmail_msg">
-DGRUB_MACHINE=3DI386_PC -m32 -nostdinc -isystem<br class=3D"gmail_msg">
/usr/lib/gcc/x86_64-linux-gnu/5/include<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
So we do have definitions from /usr/lib/gcc/x86_64-linux-gnu/5/include used=
.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
How harmless/harmful is it?<br class=3D"gmail_msg"></blockquote></div><div>=
We use it for va_args definition and related macros. I don&#39;t think we w=
ant to reimplement those</div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114dd4ccf0fd1e0548de695b--

