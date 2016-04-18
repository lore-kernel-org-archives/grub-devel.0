Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as6k4-0000Ns-Kq
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 06:49:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32837)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as6k1-0000HS-Ma
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:49:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as6jz-0003pF-Nq
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:49:17 -0400
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:37917)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as6jz-0003p3-DK
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:49:15 -0400
Received: by mail-wm0-x233.google.com with SMTP id u206so117641872wme.1
	for <grub-devel@gnu.org>; Mon, 18 Apr 2016 03:49:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=IwUrcbAyeRN+PxDk5fmvsE+sF0jbxkoOibj9Gz18LYY=;
	b=lnLod6Baa1aiqnNHb4fJQI6ksK8YoVJhYPncZtxyogs7I6nhej1WUxNJlc9Y7uGQp+
	ienw+WD/XiH5lnU5KTgf0E3mFtWsYdZ/FMzKwgaCLhIlUooDqQUcsFx8i9G+MV6LUHkc
	oQ0ivmz3jIVbNP1hcx8bQAayvYJq1HDQFvvJbdC1ILfRnBGmoNKja/JK+2JuE2uMWJ22
	BFMrPQB3e244W7aVyij0s/B095HSzBN+8iEcRiM+fN6yxTmGt5yFgZqgGrHiABrRSH3f
	FUNXfAs8N8yyC1/2JKeAj8GHPkOvYeUmF07XqdNFvS1Bx+jBC/GAGdLW2h0KJdm+35XU
	Oojw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=IwUrcbAyeRN+PxDk5fmvsE+sF0jbxkoOibj9Gz18LYY=;
	b=BDihNGQIOnJY832GGSLd3o4lVieyLVfjTQj0wTUweanjKgBweKGivIszm6uZ/JBi3l
	LZdZJLIn4PVIqkmciukkAy18ac4ckTaYFIsKfLAv2VGsImauraNZ5sbc/gzYSI9LJt8Q
	wCJyKSMTDVTeIL3KiecAWBISh4795iaPQFYf1y9t+tnhlfzLDJrOwdXt6CbrIICeSg6G
	GAKF2Wevx7Q+Ob/Ir/x6P6wDVeeCoW5sxh7Y5cGLSszhlZQufA6FLPL1BVMlU7wvqwrk
	D+bIRUnw20hst5Lw4sNLopSTEhjoByC0PYVqdMkI2M12CJY4ZtxVy27i+JgRX1BuESdZ
	W4qw==
X-Gm-Message-State: AOPr4FU7WtBr64KHEMczguOawUS9RZuURFrrJkxdLopE2nnimhPyfGfXCxLo9sVPRPbOtqgZB00Jj0AdFeyXhA==
MIME-Version: 1.0
X-Received: by 10.194.62.145 with SMTP id y17mr38667770wjr.109.1460976554611; 
	Mon, 18 Apr 2016 03:49:14 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Mon, 18 Apr 2016 03:49:14 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Mon, 18 Apr 2016 03:49:14 -0700 (PDT)
In-Reply-To: <CAA91j0XFgJ=z3z-MW0neWsdWUBozFEo+hUt5ZcxaF8+ZYj0g0Q@mail.gmail.com>
References: <570A5AB8.7040901@akeo.ie>
	<CAEaD8JNm61wut+sFkc104FP0pj-Y8FVa_dzpjEgGbRikxZ6vZw@mail.gmail.com>
	<570A7632.1060209@akeo.ie>
	<CAEaD8JO2Yp3RTfNjjqReiHoi=eWxMzWG7qg9=7yBa+Ts0RtTJQ@mail.gmail.com>
	<5714B34A.6050501@akeo.ie>
	<CAA91j0XFgJ=z3z-MW0neWsdWUBozFEo+hUt5ZcxaF8+ZYj0g0Q@mail.gmail.com>
Date: Mon, 18 Apr 2016 12:49:14 +0200
Message-ID: <CAEaD8JMFCL75ynmkV7s3X6cNeMf0aA9JgqbD=aCPR=R+P=gO-A@mail.gmail.com>
Subject: Re: [PATCH] fs: remove implicit compiler calls to memset/memcpy
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bacc81e901a7f0530c01c41
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Mon, 18 Apr 2016 10:49:19 -0000

--047d7bacc81e901a7f0530c01c41
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 18 avr. 2016 20:36, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cri=
t :
>
> On Mon, Apr 18, 2016 at 1:13 PM, Pete Batard <pete@akeo.ie> wrote:
> > On 2016.04.18 07:50, Vladimir 'phcoder' Serbinenko wrote:
> >>
> >> You can use asm to get around msvc limitations. Sth like
> >>
> >> .global memcpy
> >> memcpy:
> >>        jmp grub_memcpy
> >
> >
> > Yes I'm well aware I could try to create my own library (or equivalent)
that
> > redefines memcpy/memset, using some workaround to avoid the MSVC
compiler
> > error (if needed, I could create a compatible aliasing lib with gcc).
But
> > that's something I'd prefer to avoid because it's never that simple in
the
> > MSVC world, and I'm also compiling for multiple archs (x86 and ARM,
possibly
> > more in the future), which makes assembly workarounds an annoyance.
Besides,
>
> grub so far was relatively good at localizing platform and compiler
> specific code. It sounds like something that fits well.
>
> > I already have to patch the GRUB source anyway, with some MSVC specific
> > quirks (some of which I doubt you guys would like [1]), so adding some
more
> > to my current patch series to remove the implicits is not exactly a big
> > deal. But of course, I sure wouldn't mind minimizing the amount of code
I
> > need to patch to use GRUB in my scope, which is the whole point of this
> > submission.
> >
> >> Where implicit memcpy is inserted is pretty much unpredictable
> >
> >
> > You're missing the purpose of my request. I'm not asking the GRUB
project to
> > do anything about predicting where memset/memcpy are going inserted, or
even
> > attempt to be preemptive about that in the future. I'm simply asking it
to
> > address the ones that were isolated with 100% accuracy (compiler flag t=
o
> > generate assembly with source + grep on said assembly) from using the
> > current GRUB source in the specific context that I have.
> > There's no "predictive" component in what I am requesting here, not
even an
> > implied one.
> >
>
> Compilers quite likely avoid calling external functions in this case;
> so it prevents optimizing code on other platforms/compilers.
>
> > So, in case that is the crux of the issue, should this patch be
integrated,
> > I am not asking any GRUB contributor to try to keep conscious of or try
to
> > identify potential implicits as they go about modifying fs or any other
> > parts of the code. It is in fact of little consequence if someone comes
in
> > and breaks the applied implicits removal the day after it is applied,
as I
> > am using GRUB as a git submodule, therefore it'll remain tied to the
> > specific git rev where it isn't broken. And if I try to update the
> > submodule, and identify breakage, I will of course submit a new patch t=
o
> > this list as needed.
> >
> >> and we're
> >> not going to maintain memcpy-free environment because of this
> >
> >
> > Again, this is not what I am asking. This is a simple "you scratch my
back,
> > I'll scratch yours" request, that, in a way, is pretty much akin to
asking
> > the GRUB project to add extra parenthesis in _very specific_ parts of
> > source, to make it more palatable when these specific parts are used
with
> > compilers that are not officially supported by the project, and as a
one-off
> > thing (i.e. without asking for anyone to be tasked to maintaining that
new
> > parenthesis layout going forward).
> >
> > If you want to say: "Well, we don't official support MSVC, so we're not
> > going to pick a patch that is essentially aimed at improving MSVC
support,
> > especially if only applies to a limited set of sources", that's fine
with
> > me.
>
> Personally I would welcome any patch aimed at improving MSVC support
> as long as it is not added at expense of another platforms. We do
> support native grub on Windows so it is just logical to support native
> Windows build environment. It is just that no current grub maintainers
> is using MSVC so if you volunteer to step in it would be great.
>
Supporting MSVC would also allow compiling to EBC, even though benefits of
this are questionable.
This patch is not about full support but only about one specific folder and
doesn't give us full support.
I think we might be setting wrong expectations here. In any case it's not
2.02 material, so I put it lower in my priority list
> > But please don't try to imply that the patch has a much larger scope
than it
> > actually does, as your justification for rejection, or that it is going
to
> > require any extra work/maintainance from GRUB contributors once applied=
.
> >
> > Regards,
> >
> > /Pete
> >
> > [1]
> >
https://github.com/pbatard/efifs/blob/master/0001-GRUB-fixes-for-MSVC-compi=
lation-part-1.patch#L366-L410
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bacc81e901a7f0530c01c41
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A018 avr. 2016 20:36, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mai=
lto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br=
>
&gt;<br>
&gt; On Mon, Apr 18, 2016 at 1:13 PM, Pete Batard &lt;<a href=3D"mailto:pet=
e@akeo.ie">pete@akeo.ie</a>&gt; wrote:<br>
&gt; &gt; On 2016.04.18 07:50, Vladimir &#39;phcoder&#39; Serbinenko wrote:=
<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; You can use asm to get around msvc limitations. Sth like<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; .global memcpy<br>
&gt; &gt;&gt; memcpy:<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 jmp grub_memcpy<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; Yes I&#39;m well aware I could try to create my own library (or e=
quivalent) that<br>
&gt; &gt; redefines memcpy/memset, using some workaround to avoid the MSVC =
compiler<br>
&gt; &gt; error (if needed, I could create a compatible aliasing lib with g=
cc). But<br>
&gt; &gt; that&#39;s something I&#39;d prefer to avoid because it&#39;s nev=
er that simple in the<br>
&gt; &gt; MSVC world, and I&#39;m also compiling for multiple archs (x86 an=
d ARM, possibly<br>
&gt; &gt; more in the future), which makes assembly workarounds an annoyanc=
e. Besides,<br>
&gt;<br>
&gt; grub so far was relatively good at localizing platform and compiler<br=
>
&gt; specific code. It sounds like something that fits well.<br>
&gt;<br>
&gt; &gt; I already have to patch the GRUB source anyway, with some MSVC sp=
ecific<br>
&gt; &gt; quirks (some of which I doubt you guys would like [1]), so adding=
 some more<br>
&gt; &gt; to my current patch series to remove the implicits is not exactly=
 a big<br>
&gt; &gt; deal. But of course, I sure wouldn&#39;t mind minimizing the amou=
nt of code I<br>
&gt; &gt; need to patch to use GRUB in my scope, which is the whole point o=
f this<br>
&gt; &gt; submission.<br>
&gt; &gt;<br>
&gt; &gt;&gt; Where implicit memcpy is inserted is pretty much unpredictabl=
e<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; You&#39;re missing the purpose of my request. I&#39;m not asking =
the GRUB project to<br>
&gt; &gt; do anything about predicting where memset/memcpy are going insert=
ed, or even<br>
&gt; &gt; attempt to be preemptive about that in the future. I&#39;m simply=
 asking it to<br>
&gt; &gt; address the ones that were isolated with 100% accuracy (compiler =
flag to<br>
&gt; &gt; generate assembly with source + grep on said assembly) from using=
 the<br>
&gt; &gt; current GRUB source in the specific context that I have.<br>
&gt; &gt; There&#39;s no &quot;predictive&quot; component in what I am requ=
esting here, not even an<br>
&gt; &gt; implied one.<br>
&gt; &gt;<br>
&gt;<br>
&gt; Compilers quite likely avoid calling external functions in this case;<=
br>
&gt; so it prevents optimizing code on other platforms/compilers.<br>
&gt;<br>
&gt; &gt; So, in case that is the crux of the issue, should this patch be i=
ntegrated,<br>
&gt; &gt; I am not asking any GRUB contributor to try to keep conscious of =
or try to<br>
&gt; &gt; identify potential implicits as they go about modifying fs or any=
 other<br>
&gt; &gt; parts of the code. It is in fact of little consequence if someone=
 comes in<br>
&gt; &gt; and breaks the applied implicits removal the day after it is appl=
ied, as I<br>
&gt; &gt; am using GRUB as a git submodule, therefore it&#39;ll remain tied=
 to the<br>
&gt; &gt; specific git rev where it isn&#39;t broken. And if I try to updat=
e the<br>
&gt; &gt; submodule, and identify breakage, I will of course submit a new p=
atch to<br>
&gt; &gt; this list as needed.<br>
&gt; &gt;<br>
&gt; &gt;&gt; and we&#39;re<br>
&gt; &gt;&gt; not going to maintain memcpy-free environment because of this=
<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; Again, this is not what I am asking. This is a simple &quot;you s=
cratch my back,<br>
&gt; &gt; I&#39;ll scratch yours&quot; request, that, in a way, is pretty m=
uch akin to asking<br>
&gt; &gt; the GRUB project to add extra parenthesis in _very specific_ part=
s of<br>
&gt; &gt; source, to make it more palatable when these specific parts are u=
sed with<br>
&gt; &gt; compilers that are not officially supported by the project, and a=
s a one-off<br>
&gt; &gt; thing (i.e. without asking for anyone to be tasked to maintaining=
 that new<br>
&gt; &gt; parenthesis layout going forward).<br>
&gt; &gt;<br>
&gt; &gt; If you want to say: &quot;Well, we don&#39;t official support MSV=
C, so we&#39;re not<br>
&gt; &gt; going to pick a patch that is essentially aimed at improving MSVC=
 support,<br>
&gt; &gt; especially if only applies to a limited set of sources&quot;, tha=
t&#39;s fine with<br>
&gt; &gt; me.<br>
&gt;<br>
&gt; Personally I would welcome any patch aimed at improving MSVC support<b=
r>
&gt; as long as it is not added at expense of another platforms. We do<br>
&gt; support native grub on Windows so it is just logical to support native=
<br>
&gt; Windows build environment. It is just that no current grub maintainers=
<br>
&gt; is using MSVC so if you volunteer to step in it would be great.<br>
&gt;<br>
Supporting MSVC would also allow compiling to EBC, even though benefits of =
this are questionable.<br>
This patch is not about full support but only about one specific folder and=
 doesn&#39;t give us full support.<br>
I think we might be setting wrong expectations here. In any case it&#39;s n=
ot 2.02 material, so I put it lower in my priority list<br>
&gt; &gt; But please don&#39;t try to imply that the patch has a much large=
r scope than it<br>
&gt; &gt; actually does, as your justification for rejection, or that it is=
 going to<br>
&gt; &gt; require any extra work/maintainance from GRUB contributors once a=
pplied.<br>
&gt; &gt;<br>
&gt; &gt; Regards,<br>
&gt; &gt;<br>
&gt; &gt; /Pete<br>
&gt; &gt;<br>
&gt; &gt; [1]<br>
&gt; &gt; <a href=3D"https://github.com/pbatard/efifs/blob/master/0001-GRUB=
-fixes-for-MSVC-compilation-part-1.patch#L366-L410">https://github.com/pbat=
ard/efifs/blob/master/0001-GRUB-fixes-for-MSVC-compilation-part-1.patch#L36=
6-L410</a><br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">htt=
ps://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bacc81e901a7f0530c01c41--

