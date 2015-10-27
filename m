Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zr295-0007lt-11
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2015 07:10:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49456)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zr292-0007hZ-0x
	for grub-devel@gnu.org; Tue, 27 Oct 2015 07:10:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zr28x-0008Sq-LH
	for grub-devel@gnu.org; Tue, 27 Oct 2015 07:10:23 -0400
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:36016)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zr28x-0008Sm-Em
	for grub-devel@gnu.org; Tue, 27 Oct 2015 07:10:19 -0400
Received: by wicfx6 with SMTP id fx6so154027911wic.1
	for <grub-devel@gnu.org>; Tue, 27 Oct 2015 04:10:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=QIgs56gasB3lKbuiMaQtt7BcAV/8uaw8F4QFRPUC5xo=;
	b=jBLj4s+S1HTk/yV6umPLKa8gHfD492XBb/9AKWtRB75har6XJ0WxjdGhW/7BW9PgKV
	KNYDUVkiA6yCRVG1wan/hzIqgLbnz1kgX01oDrX33rJKIFEfdFxQJV/wuLjVCzNLFSKl
	YTMjZKMUiucCpHpG861/4jV5L6rT32nSejw+CZGw0VWkdG+rK9abY5dzzPlJF6mo0l/8
	WYpkiBMHTU93/WHkBQvM0hPZtRkWVCPv/e0Ip4dIcKGPYJw5W4rGAIjYVq8EeSaVJwHV
	AHFEK0qgfp4QanFYNigSuVYUWJGKfFQ/0I1nHv5/5N3SOOCu0EgPCuM/bh+mRf5LGuor
	oCeg==
MIME-Version: 1.0
X-Received: by 10.194.61.70 with SMTP id n6mr44554846wjr.81.1445944218338;
	Tue, 27 Oct 2015 04:10:18 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Tue, 27 Oct 2015 04:10:18 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Tue, 27 Oct 2015 04:10:18 -0700 (PDT)
In-Reply-To: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
References: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
Date: Tue, 27 Oct 2015 12:10:18 +0100
Message-ID: <CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
Subject: Re: Plain dm-crypt
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b86d79a7fcdd50523141f2f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Oct 2015 11:10:25 -0000

--047d7b86d79a7fcdd50523141f2f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

There are patches for it but they will not be integrated as plain dm-crypt
has no advantages compared to LUKS and cannot be configured reliably when
device names change as they have no UUID
Le 27 oct. 2015 8:20 AM, <christopher.toews@riseup.net> a =C3=A9crit :

> Hello;
> I apologize if this question has already been asked. A web search didn't
> turn anything up. Are there any plans to include plain dm-crypt support i=
n
> a future version of grub?
>
> Thank you.
> Chris
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b86d79a7fcdd50523141f2f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">There are patches for it but they will not be integrated as =
plain dm-crypt has no advantages compared to LUKS and cannot be configured =
reliably when device names change as they have no UUID</p>
<div class=3D"gmail_quote">Le=C2=A027 oct. 2015 8:20 AM,  &lt;<a href=3D"ma=
ilto:christopher.toews@riseup.net">christopher.toews@riseup.net</a>&gt; a =
=C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">He=
llo;<br>
I apologize if this question has already been asked. A web search didn&#39;=
t turn anything up. Are there any plans to include plain dm-crypt support i=
n a future version of grub?<br>
<br>
Thank you.<br>
Chris<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b86d79a7fcdd50523141f2f--

