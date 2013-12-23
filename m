Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vv5gd-0003b3-Dx
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 08:36:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40592)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv5ga-0003aF-14
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:36:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv5gY-0005rN-Le
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:36:43 -0500
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:36383)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv5gY-0005rG-7v
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:36:42 -0500
Received: by mail-wg0-f41.google.com with SMTP id y10so9161468wgg.2
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 05:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=h2VK0iHQOhqjxOZV3rie4lnNAXVPkXc+ziJAWmY/XOQ=;
	b=daGibF66rvUOOndc+8bSMZgEfFipcRdd3KjyppTdy1a96nRn2vGMTH+ngrtqrq1yqr
	4RKAX4LmjAG29wIHmGxd3OfGT/+NeE/UJPHpyr3BNj3/0mS7mkozjLq28OVKbCJSHK31
	wqruiv2ZlgJ2Vfyt+lu32gsyhn9bFWdLPhp9R3rz+eQXdGVRxvF3MPssdOvmON6Nr/2o
	kWevU9T1Dgln4ps4e16G8QT6k3N6ihB6UsMRHhzhGBNjM/xpZZ+tucSKohLwWGjZrVsN
	EUYFJV21XlF0O4dg6Qpdq8MNU21S6HRWiDeguxCU4+p3Av+Nt7tXi8CvQKkCuhZ/YEwt
	73Xw==
MIME-Version: 1.0
X-Received: by 10.180.198.43 with SMTP id iz11mr18884003wic.0.1387805801337;
	Mon, 23 Dec 2013 05:36:41 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Mon, 23 Dec 2013 05:36:41 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Mon, 23 Dec 2013 05:36:41 -0800 (PST)
In-Reply-To: <CAA91j0XE5ZqBwbk6X46Tn1vfXchpudL6V9SgY=XCKOQaeh0gRw@mail.gmail.com>
References: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
	<CAEaD8JPTHGRa-C8eQy8kU6u-5DMt+p54fS=yBys-6xygEHL-pA@mail.gmail.com>
	<CAA91j0XE5ZqBwbk6X46Tn1vfXchpudL6V9SgY=XCKOQaeh0gRw@mail.gmail.com>
Date: Mon, 23 Dec 2013 14:36:41 +0100
Message-ID: <CAEaD8JMXWEtuc5prVSH0_0A2WVt-CkX5FoGXqZ-9SYn+Dpyujw@mail.gmail.com>
Subject: Re: "Decompressor is too big" building i386-pc image on Cygwin
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b6250e0ce5ab104ee33b78a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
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
X-List-Received-Date: Mon, 23 Dec 2013 13:36:45 -0000

--047d7b6250e0ce5ab104ee33b78a
Content-Type: text/plain; charset=ISO-8859-1

Just mail it to me. Of interest are extra sections other than .text
On Dec 23, 2013 2:29 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> On Mon, Dec 23, 2013 at 5:16 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > coyld you objdunp lzma_decompressor.image ?
> >
>
> Any specific options? Or I can just e-mail it to you (~6K)
>
> > On Dec 23, 2013 1:43 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:
> >>
> >> bor@server ~/grub-2.02~beta1
> >> $ ./grub-mkimage -d grub-core -O i386-pc -o grub.img
> >> ./grub-mkimage: error: Decompressor is too big.
> >>
> >> bor@server ~/grub-2.02~beta1
> >> $ ls -l grub-core/*_decompress.img
> >> -rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.img
> >>
> >> bor@server ~/grub-2.02~beta1
> >> $
> >>
> >> Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 ==
> >> 3584). As I definitely can use beta1 on Linux for the same platform,
> >> it looks like Cygwin related?
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b6250e0ce5ab104ee33b78a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>Just mail it to me. Of interest are extra sections other than .text</p>
<div class=3D"gmail_quote">On Dec 23, 2013 2:29 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
On Mon, Dec 23, 2013 at 5:16 PM, Vladimir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<b=
r>
&gt; coyld you objdunp lzma_decompressor.image ?<br>
&gt;<br>
<br>
Any specific options? Or I can just e-mail it to you (~6K)<br>
<br>
&gt; On Dec 23, 2013 1:43 PM, &quot;Andrey Borzenkov&quot; &lt;<a href=3D"m=
ailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; bor@server ~/grub-2.02~beta1<br>
&gt;&gt; $ ./grub-mkimage -d grub-core -O i386-pc -o grub.img<br>
&gt;&gt; ./grub-mkimage: error: Decompressor is too big.<br>
&gt;&gt;<br>
&gt;&gt; bor@server ~/grub-2.02~beta1<br>
&gt;&gt; $ ls -l grub-core/*_decompress.img<br>
&gt;&gt; -rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.=
img<br>
&gt;&gt;<br>
&gt;&gt; bor@server ~/grub-2.02~beta1<br>
&gt;&gt; $<br>
&gt;&gt;<br>
&gt;&gt; Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 =3D=
=3D<br>
&gt;&gt; 3584). As I definitely can use beta1 on Linux for the same platfor=
m,<br>
&gt;&gt; it looks like Cygwin related?<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" targ=
et=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7b6250e0ce5ab104ee33b78a--

