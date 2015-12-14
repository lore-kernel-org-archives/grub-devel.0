Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a8X5Q-0000J7-NP
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2015 12:39:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59340)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a8X5N-0000GB-S3
	for grub-devel@gnu.org; Mon, 14 Dec 2015 12:38:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a8X5M-0004uY-Vj
	for grub-devel@gnu.org; Mon, 14 Dec 2015 12:38:57 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:35300)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a8X5M-0004uR-Nq
	for grub-devel@gnu.org; Mon, 14 Dec 2015 12:38:56 -0500
Received: by mail-wm0-x231.google.com with SMTP id p66so55167399wmp.0
	for <grub-devel@gnu.org>; Mon, 14 Dec 2015 09:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=JZeXLJ+wvSZcBMVDGO7Aox0Zmt9ufGG+/cg/fBbsHiM=;
	b=ADM81xare1eG8UUj56XljbTlxjSZK1sjj0ZcqoUAW/FFjovxfPs78R64W7xtN5RybD
	4SwFwaQMnfzwTLQJ0r+SWIm1wrd1qslFypAz0HsKfQuYcwZsNBMU5gd2hjXFzqyVgfwm
	4wrqRGxziobBCxZUakACuO8woygC3Lf3rL2lyoXUEffRzmOzMzA2GrNGv//Kf5YWHZ29
	srJxf7W0B1u0ll2kfN/t1l7dFEO9WvhsafjLXaSh/gg/QObkOkTlbPM1hAYUfnVa5xIM
	cH7U8+Wsfg9CcJYVIuUtZya7nLUIKyaCTU+jvOlh5DYZLR00Aue0tEYrQ2wj4NgC3VhM
	5UqQ==
MIME-Version: 1.0
X-Received: by 10.28.223.212 with SMTP id w203mr27292657wmg.88.1450114736016; 
	Mon, 14 Dec 2015 09:38:56 -0800 (PST)
Received: by 10.27.30.129 with HTTP; Mon, 14 Dec 2015 09:38:55 -0800 (PST)
Received: by 10.27.30.129 with HTTP; Mon, 14 Dec 2015 09:38:55 -0800 (PST)
In-Reply-To: <566EF2B9.3000109@gmail.com>
References: <566EF2B9.3000109@gmail.com>
Date: Mon, 14 Dec 2015 18:38:55 +0100
Message-ID: <CAEaD8JOWNzR-cXEFQrt8=4P3mC5xKAjg0imr0PZR77BSZjO6=g@mail.gmail.com>
Subject: Re: multiboot bootlocation
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114b0fd4b96e3a0526df25b3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Mon, 14 Dec 2015 17:38:59 -0000

--001a114b0fd4b96e3a0526df25b3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

It reffered to i386-multiboot port, not starting i386-pc from multiboot
Le 14 d=C3=A9c. 2015 5:48 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =
=C3=A9crit :

> Why table says "no" for multiboot? It actually supports passing
> partition, although with some limitation.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114b0fd4b96e3a0526df25b3
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p style=3D"margin-top:0;margin-bottom:0">It reffered to i386-multiboot por=
t, not starting i386-pc from multiboot</p><div class=3D"gmail_quote">Le=C2=
=A014 d=C3=A9c. 2015 5:48 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"m=
ailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<=
br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Why table says &quot=
;no&quot; for multiboot? It actually supports passing<br>
partition, although with some limitation.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114b0fd4b96e3a0526df25b3--

