Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXRXf-0002dq-H4
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2017 06:51:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35873)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXRXc-0002WU-Gb
	for grub-devel@gnu.org; Sat, 28 Jan 2017 06:51:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXRXb-00063o-Bk
	for grub-devel@gnu.org; Sat, 28 Jan 2017 06:51:36 -0500
Received: from mail-ua0-x233.google.com ([2607:f8b0:400c:c08::233]:35490)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cXRXb-00063d-65
	for grub-devel@gnu.org; Sat, 28 Jan 2017 06:51:35 -0500
Received: by mail-ua0-x233.google.com with SMTP id y9so223871050uae.2
	for <grub-devel@gnu.org>; Sat, 28 Jan 2017 03:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=PxhftZVb257GXifUY8XKv3dgbHuqYHGx1Mu2AUMg7PQ=;
	b=fb/bfGc+3r0qhodYP4MJY5XpiFCWX2L4KyHVEOMnl5OCeA8ybCpOz8myeJ3TYiT1if
	Q6HF5yJh12afbzMY7kB8L6mKaLqFcIwCNESMYV/IFfE8aw4g47tBOHSNq6JIomA1V8jV
	PnmyvXEKQ7sys9HPDCfIm/kogrGjmyhLaAYsxsRfiBLDtc+V0ytKs/wKpRXJw/+k+78P
	oLOg5AsTykGyTiJ7W2rydiaKX46Shh9OWwsq1H18uuXoqXU17KpLQSiDG2NCWfWcxPmq
	TyPcwmWd4n+XdAydiDnL6LzCjWtlev8Lr1eduY1SDDoGtRjj5RvgzP77Hj+2pkkolin0
	SDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=PxhftZVb257GXifUY8XKv3dgbHuqYHGx1Mu2AUMg7PQ=;
	b=kTqITT5N8ze9Nu5vwC3clAXpxzSx+Z1RgaTii1myToEgw/C/wR22YpaXfBipO2t/zc
	8dPwJUxdUDJAHdP7JpEH174KU884bJwPPQkvo1roCGGZBy/RJRYmvXhOCi/dfWcwsz0W
	Zq802tUA40HZ8mckIE5nuKZbbps2ORTgNKqzVqATyBhzGL8n82E9elF4kgRPj1hDiIML
	h+XHqxswrsK8Is3SZX72BfV8kURh7olqCT6mejeidzdtBhWLboLBrwq8YmMLXPBaDpxz
	70hIRDTVGxFwJ6NI5fGMdrOW1g7wngI/I/hYvSxZo9CRGWhmjBTKiFgWVvDIldmkyvNA
	HZNQ==
X-Gm-Message-State: AIkVDXJjXcYWZKTMmh+QolT3oHNigVl5OsR2tOGXF1NuSIWAWXMIuFbSL5mSv7FslI3mkyp6CMwefyjyHENCgw==
X-Received: by 10.176.1.79 with SMTP id 73mr6699234uak.170.1485604294397; Sat,
	28 Jan 2017 03:51:34 -0800 (PST)
MIME-Version: 1.0
References: <b1cfb54c-3039-001e-4e3e-5c105166a5da@gmail.com>
	<CAEaD8JMzc+fh=qrQmL6dPGPuT5RdQcXon+4R1JD1X4Sn0KqrJg@mail.gmail.com>
In-Reply-To: <CAEaD8JMzc+fh=qrQmL6dPGPuT5RdQcXon+4R1JD1X4Sn0KqrJg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 28 Jan 2017 11:51:24 +0000
Message-ID: <CAEaD8JOz+b3TxPuBgCSuskTRHevi9baw_ob+6a0LWRC5Ywfm1Q@mail.gmail.com>
Subject: Re: Disable movw/movt with clang
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1141482c3e973b0547263448
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::233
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
X-List-Received-Date: Sat, 28 Jan 2017 11:51:37 -0000

--001a1141482c3e973b0547263448
Content-Type: text/plain; charset=UTF-8

On Sat, 28 Jan 2017, 14:49 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
wrote:

>
>
> On Sat, 28 Jan 2017, 09:27 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> > diff --git a/configure.ac b/configure.ac
> > index 4e980c5..ab7fa92 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -1152,6 +1152,16 @@ if test "$target_cpu"-"$platform" = x86_64-efi;
> then
> >  fi
> >
> >  if test "x$target_cpu" = xarm; then
> > +  AC_CACHE_CHECK([whether option -mllvm -arm-use-movt=0 works],
> grub_cv_cc_mllvm_arm_use_movt, [
> > +    CPPFLAGS="$TARGET_CPPFLAGS -mllvm -arm-use-movt=0 -Werror"
> > +    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > +                     [grub_cv_cc_mllvm_arm_use_movt=yes],
> > +                     [grub_cv_cc_mllvm_arm_use_movt=no])
> > +  ])
> > +  if test "x$grub_cv_cc_mllvm_arm_use_movt" = xyes; then
> > +    # A trick so that clang doesn't see it on link stage
> > +    TARGET_CPPFLAGS="$TARGET_CPPFLAGS -mllvm -arm-use-movt=0"
> > +  fi
> >    AC_CACHE_CHECK([whether option -mlong-calls works],
> grub_cv_cc_mlong_calls, [
> >      CFLAGS="$TARGET_CFLAGS -mlong-calls -Werror"
> >      AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>
> Is this option supported by all clang versions? What should we do if
> this is *not* supported? As far as I understand commit message this
> leads to broken code?
>
> The only other workaround there is, is to use -march=armv6. The window for
> the problem is narrow as apparently there wasn't a lot of time between use
> of movt/movw and the option to disable it.
> The problem when exists is successfully detected by module-verifier.
>
>
> Is "-mllvm -arm-use-movt=0" different from "-mno-movt" which appears to
> be "official" way to disable it?
>
>  I peeked this option at uboot which has the same problem.
> Mno-movt needs clang 3.8 whereas the llvm variant only 3.7. I'm unsure
> when movt/movw was introduced.
>
This being said, I'm fine with preferring mno-movt. I just didn't care
enough either way.

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1141482c3e973b0547263448
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, 28 Jan 2017, 14=
:49 Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gma=
il.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><br class=3D"gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail_q=
uote gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Sat, 28 Jan 2017, 0=
9:27 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" class=3D"g=
mail_msg" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br class=3D"=
gmail_msg"></div><blockquote class=3D"gmail_quote gmail_msg" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">&gt; diff --git a=
/<a href=3D"http://configure.ac" rel=3D"noreferrer" class=3D"gmail_msg" tar=
get=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D"no=
referrer" class=3D"gmail_msg" target=3D"_blank">configure.ac</a><br class=
=3D"gmail_msg">
&gt; index 4e980c5..ab7fa92 100644<br class=3D"gmail_msg">
&gt; --- a/<a href=3D"http://configure.ac" rel=3D"noreferrer" class=3D"gmai=
l_msg" target=3D"_blank">configure.ac</a><br class=3D"gmail_msg">
&gt; +++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer" class=3D"gmai=
l_msg" target=3D"_blank">configure.ac</a><br class=3D"gmail_msg">
&gt; @@ -1152,6 +1152,16 @@ if test &quot;$target_cpu&quot;-&quot;$platform=
&quot; =3D x86_64-efi; then<br class=3D"gmail_msg">
&gt;=C2=A0 fi<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 if test &quot;x$target_cpu&quot; =3D xarm; then<br class=3D"gmai=
l_msg">
&gt; +=C2=A0 AC_CACHE_CHECK([whether option -mllvm -arm-use-movt=3D0 works]=
, grub_cv_cc_mllvm_arm_use_movt, [<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 CPPFLAGS=3D&quot;$TARGET_CPPFLAGS -mllvm -arm-use-movt=
=3D0 -Werror&quot;<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],<br cla=
ss=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0[grub_cv_cc_mllvm_arm_use_movt=3Dyes],<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0[grub_cv_cc_mllvm_arm_use_movt=3Dno])<br class=3D"gmail_msg">
&gt; +=C2=A0 ])<br class=3D"gmail_msg">
&gt; +=C2=A0 if test &quot;x$grub_cv_cc_mllvm_arm_use_movt&quot; =3D xyes; =
then<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 # A trick so that clang doesn&#39;t see it on link stag=
e<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 TARGET_CPPFLAGS=3D&quot;$TARGET_CPPFLAGS -mllvm -arm-us=
e-movt=3D0&quot;<br class=3D"gmail_msg">
&gt; +=C2=A0 fi<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 AC_CACHE_CHECK([whether option -mlong-calls works], grub_=
cv_cc_mlong_calls, [<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 CFLAGS=3D&quot;$TARGET_CFLAGS -mlong-calls -Werror=
&quot;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],<b=
r class=3D"gmail_msg">
<br class=3D"gmail_msg">
Is this option supported by all clang versions? What should we do if<br cla=
ss=3D"gmail_msg">
this is *not* supported? As far as I understand commit message this<br clas=
s=3D"gmail_msg">
leads to broken code?<br class=3D"gmail_msg"></blockquote></div><div class=
=3D"gmail_msg">The only other workaround there is, is to use -march=3Darmv6=
. The window for the problem is narrow as apparently there wasn&#39;t a lot=
 of time between use of movt/movw and the option to disable it.</div><div c=
lass=3D"gmail_msg">The problem when exists is successfully detected by modu=
le-verifier.</div><div class=3D"gmail_quote gmail_msg"><blockquote class=3D=
"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">
<br class=3D"gmail_msg">
Is &quot;-mllvm -arm-use-movt=3D0&quot; different from &quot;-mno-movt&quot=
; which appears to<br class=3D"gmail_msg">
be &quot;official&quot; way to disable it?<br class=3D"gmail_msg"></blockqu=
ote></div><div class=3D"gmail_msg">=C2=A0I peeked this option at uboot whic=
h has the same problem.=C2=A0</div><div class=3D"gmail_msg">Mno-movt needs =
clang 3.8 whereas the llvm variant only 3.7. I&#39;m unsure when movt/movw =
was introduced.</div></blockquote></div><div>This being said, I&#39;m fine =
with preferring mno-movt. I just didn&#39;t care enough either way.</div><d=
iv class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"gmail=
_quote gmail_msg"><blockquote class=3D"gmail_quote gmail_msg" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div></blockquote></div>

--001a1141482c3e973b0547263448--

