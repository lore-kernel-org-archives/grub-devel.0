Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQC9Y-0006y1-HV
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 04:51:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60762)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQC9R-0006xt-22
	for grub-devel@gnu.org; Tue, 24 Feb 2015 04:51:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQC9Q-0002bC-0H
	for grub-devel@gnu.org; Tue, 24 Feb 2015 04:51:36 -0500
Received: from mail-wi0-x230.google.com ([2a00:1450:400c:c05::230]:60924)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQC9P-0002al-P1
	for grub-devel@gnu.org; Tue, 24 Feb 2015 04:51:35 -0500
Received: by mail-wi0-f176.google.com with SMTP id h11so24022328wiw.3
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 01:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=CRayzzX1rj0CMGienx/+mz1lpT2ehXTP8J8x6opni3s=;
	b=Z4zsQI5B+wyNbRe7on/1BQEzwHv3iSe2omUzJK9Rl/8rQdvvV+tpbSlZzv9+hDMzwl
	bk3btLjVum7Z5riEuyqMlt01WjxJL1UoP94Io8sEjOh5boYi6VQtyDxPZnEsV8+rZsOl
	uVw/fmjlvvz6pmAuzuL4oOAVdzOgymnBA63iB0mGUKyJmVz64GUoWKIwnltY26Hzp9V3
	butiO9tq7QodZGCy/Xn7DLMP9iw9ABmdoJR0TmOlGzY2zybmNvXT7csijRrEmhfCzyXt
	LbQaiRUFbAhO8uryKKRlRDPJSLpPgvAS9QzEHSvzu+e4ZI+5UiuVwQdmbvNzfIDMaUeC
	ZP3A==
MIME-Version: 1.0
X-Received: by 10.194.108.162 with SMTP id hl2mr30147570wjb.81.1424771494142; 
	Tue, 24 Feb 2015 01:51:34 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Tue, 24 Feb 2015 01:51:33 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Tue, 24 Feb 2015 01:51:33 -0800 (PST)
In-Reply-To: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
Date: Tue, 24 Feb 2015 10:51:33 +0100
Message-ID: <CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
Subject: Re: Image scaling performance
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0102f212cb6ae0050fd276a8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::230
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
X-List-Received-Date: Tue, 24 Feb 2015 09:51:42 -0000

--089e0102f212cb6ae0050fd276a8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Did you try to look at ASM of the function in question? Do you compile to
thumb? Multiplication sometimes generates function calls in thumb. Try
marking the scaling function as arm explicitly
Le 2015-02-24 10:39, "Michael Zimmermann" <sigmaepsilon92@gmail.com> a
=C3=A9crit :

> Any ideas what could slow down the image scaling algorithm?
> The only reasons I could think of would either be slow memory or some
> compiler problems. Since my Ram is mapped cachable I don't think the
> RAM is too slow.
>
> I even forces using the Nearest neighbor algorithm already. It speeds
> things up a lot but it's not as fast as you'd expect.
>
> Some technical info:
> ARMv7
> Linaro GCC 4.9
> MMU setup is done by the previous bootloader(I disabled GRUB's (uboot)
> MMU setup - it prooved to be faster)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0102f212cb6ae0050fd276a8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Did you try to look at ASM of the function in question? Do y=
ou compile to thumb? Multiplication sometimes generates function calls in t=
humb. Try marking the scaling function as arm explicitly</p>
<div class=3D"gmail_quote">Le 2015-02-24 10:39, &quot;Michael Zimmermann&qu=
ot; &lt;<a href=3D"mailto:sigmaepsilon92@gmail.com">sigmaepsilon92@gmail.co=
m</a>&gt; a =C3=A9crit :<br type=3D"attribution"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Any ideas what could slow down the image scaling algorithm?<br>
The only reasons I could think of would either be slow memory or some<br>
compiler problems. Since my Ram is mapped cachable I don&#39;t think the<br=
>
RAM is too slow.<br>
<br>
I even forces using the Nearest neighbor algorithm already. It speeds<br>
things up a lot but it&#39;s not as fast as you&#39;d expect.<br>
<br>
Some technical info:<br>
ARMv7<br>
Linaro GCC 4.9<br>
MMU setup is done by the previous bootloader(I disabled GRUB&#39;s (uboot)<=
br>
MMU setup - it prooved to be faster)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--089e0102f212cb6ae0050fd276a8--

