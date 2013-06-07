Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ukqkb-0001yh-K9
	for mharc-grub-devel@gnu.org; Fri, 07 Jun 2013 03:06:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UkqkW-0001yC-6t
	for grub-devel@gnu.org; Fri, 07 Jun 2013 03:06:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UkqkT-000259-BA
	for grub-devel@gnu.org; Fri, 07 Jun 2013 03:06:12 -0400
Received: from mail-qa0-x22c.google.com ([2607:f8b0:400d:c00::22c]:46592)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UkqkT-000253-3h
	for grub-devel@gnu.org; Fri, 07 Jun 2013 03:06:09 -0400
Received: by mail-qa0-f44.google.com with SMTP id j8so864065qah.17
	for <grub-devel@gnu.org>; Fri, 07 Jun 2013 00:06:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=4ClcL4wVMgJV3R53K/rFrbywXgmmE85OBFHDBksyYTQ=;
	b=PdnDs02sp9pjwLwuD46HADUwh8tFapr4dIvrr0th11Cvmios5rJinfRDDhR27mtYJN
	23Dcp77eHqS0aYN2B6th1LddeFwGX9BpqvP+clif6rdMkCTNAgln+TfxJSALiGkrt9eG
	XogNoTOXgMFlC+ltFEN/Mla32fktgWeKK2GXabIJBNp56thRIh3HvlJ3TynSKR/y/DDz
	7ZJkzBCue+FXO659uyODzgdqd93R5oZwgkh3tMQV5m+UweZ0khclSjk7mrcXmYtVo3Hc
	VqErRCQzwFjVPNlqfxehdvYyxfkjP8+p/Qyy4yb86dGlVC38Gxy7WheiiO22oqXOARQy
	DVYg==
MIME-Version: 1.0
X-Received: by 10.229.105.215 with SMTP id u23mr11705355qco.153.1370588768710; 
	Fri, 07 Jun 2013 00:06:08 -0700 (PDT)
Received: by 10.49.0.66 with HTTP; Fri, 7 Jun 2013 00:06:08 -0700 (PDT)
In-Reply-To: <BLU173-W4506A98A41140E5BAB26E1FD930@phx.gbl>
References: <CADqfLFooogwvBOHUTv=p+Fcsw0WzjwoNX9eW9is_TeDwDbobQA@mail.gmail.com>
	<20130531144935.GP11182@csclub.uwaterloo.ca>
	<CADqfLFpDDPcfGeNtf=ThCksiM5iFf=1CYAd4wMj3+313g+Za6w@mail.gmail.com>
	<BLU173-W4506A98A41140E5BAB26E1FD930@phx.gbl>
Date: Fri, 7 Jun 2013 12:36:08 +0530
Message-ID: <CADqfLFrrcrXfy77PmoV3xD0mb2f9=dJfaiuWq+3GRFD=pbCakQ@mail.gmail.com>
Subject: Re: horizontal boot menu
From: kiran ps <pskirann@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00235447085cb1567604de8b10e6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22c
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
X-List-Received-Date: Fri, 07 Jun 2013 07:06:15 -0000

--00235447085cb1567604de8b10e6
Content-Type: text/plain; charset=ISO-8859-1

how to apply these paches



On 2 June 2013 02:52, Gerard Butler <legendary_bibo@hotmail.com> wrote:

> Here's the link
> http://lists.gnu.org/archive/html/grub-devel/2011-04/msg00083.html
>
> ------------------------------
> Date: Fri, 31 May 2013 23:12:59 +0530
> Subject: Re: horizontal boot menu
> From: pskirann@gmail.com
> To: grub-devel@gnu.org
>
> can someone post the patches
>
>
>
> On 31 May 2013 20:19, Lennart Sorensen <lsorense@csclub.uwaterloo.ca>wrote:
>
> On Fri, May 31, 2013 at 12:32:56PM +0530, kiran ps wrote:
> > is there any way to make horizontal boot menu
>
> I remember someone working on it in the past with some patches suggested,
> but I don't think they were ever sufficiently done to get accepted.
>
> --
> Len Sorensen
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________ Grub-devel mailing list
> Grub-devel@gnu.org https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--00235447085cb1567604de8b10e6
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">how to apply these paches<div><br></div></div><div class=
=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On 2 June 2013 02:52, G=
erard Butler <span dir=3D"ltr">&lt;<a href=3D"mailto:legendary_bibo@hotmail=
.com" target=3D"_blank">legendary_bibo@hotmail.com</a>&gt;</span> wrote:<br=
>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">


<div><div dir=3D"ltr">Here&#39;s the link<div><a href=3D"http://lists.gnu.o=
rg/archive/html/grub-devel/2011-04/msg00083.html" target=3D"_blank">http://=
lists.gnu.org/archive/html/grub-devel/2011-04/msg00083.html</a><br><br><div=
>
<hr>Date: Fri, 31 May 2013 23:12:59 +0530<br>Subject: Re: horizontal boot m=
enu<br>From: <a href=3D"mailto:pskirann@gmail.com" target=3D"_blank">pskira=
nn@gmail.com</a><br>To: <a href=3D"mailto:grub-devel@gnu.org" target=3D"_bl=
ank">grub-devel@gnu.org</a><br>
<br><div dir=3D"ltr">can someone post the patches<div><br></div></div><div>=
<br><br><div>On 31 May 2013 20:19, Lennart Sorensen <span dir=3D"ltr">&lt;<=
a href=3D"mailto:lsorense@csclub.uwaterloo.ca" target=3D"_blank">lsorense@c=
sclub.uwaterloo.ca</a>&gt;</span> wrote:<br>

<blockquote style=3D"border-left:1px #ccc solid;padding-left:1ex">On Fri, M=
ay 31, 2013 at 12:32:56PM +0530, kiran ps wrote:<br>
&gt; is there any way to make horizontal boot menu<br>
<br>
I remember someone working on it in the past with some patches suggested,<b=
r>
but I don&#39;t think they were ever sufficiently done to get accepted.<br>
<span><font color=3D"#888888"><br>
--<br>
Len Sorensen<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></span></blockquote></div><br></div>
<br>_______________________________________________
Grub-devel mailing list
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a></div></div> 		 	=
   		  </div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--00235447085cb1567604de8b10e6--

