Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkqfK-0000wg-Bb
	for mharc-grub-devel@gnu.org; Fri, 07 Jun 2013 03:00:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48642)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UkqfG-0000wX-Cn
	for grub-devel@gnu.org; Fri, 07 Jun 2013 03:00:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UkqfD-0000Kw-MK
	for grub-devel@gnu.org; Fri, 07 Jun 2013 03:00:46 -0400
Received: from mail-qc0-x235.google.com ([2607:f8b0:400d:c01::235]:40504)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UkqfD-0000Ks-HM
	for grub-devel@gnu.org; Fri, 07 Jun 2013 03:00:43 -0400
Received: by mail-qc0-f181.google.com with SMTP id u11so2211956qcx.26
	for <grub-devel@gnu.org>; Fri, 07 Jun 2013 00:00:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=yygmx6468tENsuXdsmA2UwJa/mXr9HIUf2CkAOwo+gQ=;
	b=s/WunCWnkKLCBk44XXVqFWn2z0BJ4UxBIl6axt0+W67NmsizKCWevsFthxkER8Ej/7
	L1rTghrLA9L1YHkhRRndG/SGZTHM7sLwlmP5achSSd2JQ7YttkkqfL/6NKUCQ6/cIUyX
	hyja8eJ5f8+NL2WxG7H+sKNDUixLUXhge1VfoyngU+mSZbHuzLIGtDiHjTOTkcZxfbAH
	HNg0OkImSbSeOpSQgn/3/32D6ZHugiSidOws8SnLnu7ogBmWNZR3//sMuH/XgZj2MydX
	9u2W07Dg+TDvfASmEzz9IV0tbsHSInTJcTQGyxbGpd4AnRbMw132+3J/7M/Axy7sZ5BH
	+Qmw==
MIME-Version: 1.0
X-Received: by 10.224.182.79 with SMTP id cb15mr1327926qab.48.1370588442928;
	Fri, 07 Jun 2013 00:00:42 -0700 (PDT)
Received: by 10.49.0.66 with HTTP; Fri, 7 Jun 2013 00:00:42 -0700 (PDT)
In-Reply-To: <BLU173-W4506A98A41140E5BAB26E1FD930@phx.gbl>
References: <CADqfLFooogwvBOHUTv=p+Fcsw0WzjwoNX9eW9is_TeDwDbobQA@mail.gmail.com>
	<20130531144935.GP11182@csclub.uwaterloo.ca>
	<CADqfLFpDDPcfGeNtf=ThCksiM5iFf=1CYAd4wMj3+313g+Za6w@mail.gmail.com>
	<BLU173-W4506A98A41140E5BAB26E1FD930@phx.gbl>
Date: Fri, 7 Jun 2013 12:30:42 +0530
Message-ID: <CADqfLFqeq3CgAuWM49fFXVZZ8f76o_H_yGEJoievP8mBcxmsuw@mail.gmail.com>
Subject: Re: horizontal boot menu
From: kiran ps <pskirann@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf303b42914649a504de8afd94
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::235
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
X-List-Received-Date: Fri, 07 Jun 2013 07:00:49 -0000

--20cf303b42914649a504de8afd94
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

--20cf303b42914649a504de8afd94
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

--20cf303b42914649a504de8afd94--

