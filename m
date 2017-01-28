Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXRWM-00021w-L7
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2017 06:50:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35704)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXRWJ-00021q-UT
	for grub-devel@gnu.org; Sat, 28 Jan 2017 06:50:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXRWI-0005sg-DI
	for grub-devel@gnu.org; Sat, 28 Jan 2017 06:50:16 -0500
Received: from mail-vk0-x230.google.com ([2607:f8b0:400c:c05::230]:34345)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cXRWI-0005sO-7o
	for grub-devel@gnu.org; Sat, 28 Jan 2017 06:50:14 -0500
Received: by mail-vk0-x230.google.com with SMTP id r136so191209059vke.1
	for <grub-devel@gnu.org>; Sat, 28 Jan 2017 03:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=pnSokRabn0JgQjIDfRQOPFfI4yCxheZAD+V+h8sFIXE=;
	b=swu9R5GjHJSBMLW1ppbIlBbYbcrLFzm/5aSew0il4uaG8OXxxL6cwGsGBpoxohBEOh
	hHMXv8iUyKJBpkF8rqZtpwwHO+Uq21EGdP+JdxqKj8wNEbxYe06wE/ItsInz7Gmn+muW
	ZwEvp8wPCFv5RT0QrFlYovr8kujtIQS4/mlrjvAMSjuEcGZJX8TQGllV34IhM21zCNTq
	pNCSpIp6fjepm8G+cfmoskJGFi00sk5pgxh7d8mORS3hv6UGsCTi17VzOtr5bNG50+I6
	sIxO38LBDqmEp8wYZBx59Hr+YzfLoAHVDIkL1BYZmRmpKvWj8db3ip9SVfcbU7inGkNU
	wTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=pnSokRabn0JgQjIDfRQOPFfI4yCxheZAD+V+h8sFIXE=;
	b=B/oSweBEhiW8FVmidDF6qZt/O2uGwidz1W9WmBAifrTL4M2UguM6/Zy9EyQFwGZv5S
	0C1krhTXzH5rk0N3zqK9PUhxcd5XhqLugJY+tgGKOjec16noE9SxJ/pVxLgtL72JLkWS
	+Bbv9uVPq+4DSBKTD/OGSxyZWWSZtpQLFwbZFVwVZHa/MSc3gq4cFC9IukGYIOJ7UM+T
	NBevaC0J7Mek7D+ZYjWCmGYEPD1WLpPeG5rszQf6OCXU/+l/qpK0OHa5FqetDsNQFYth
	Sgj25BLWJ+611mLee7SbUegEJ67m/BSsuG+Yw6lSRPv6XoN1ywWy12bVndf0M1rVg+HY
	wyhg==
X-Gm-Message-State: AIkVDXLs63GUX2yu666Ql/stac9F2D37yC3qBJ9/5BPNFsOW7/V0ViPGgJfYKBEarAzMamSVDlaFYHfqgs0TWg==
X-Received: by 10.31.79.132 with SMTP id d126mr6161944vkb.24.1485604213292;
	Sat, 28 Jan 2017 03:50:13 -0800 (PST)
MIME-Version: 1.0
References: <b1cfb54c-3039-001e-4e3e-5c105166a5da@gmail.com>
In-Reply-To: <b1cfb54c-3039-001e-4e3e-5c105166a5da@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 28 Jan 2017 11:50:02 +0000
Message-ID: <CAEaD8JMzc+fh=qrQmL6dPGPuT5RdQcXon+4R1JD1X4Sn0KqrJg@mail.gmail.com>
Subject: Re: Disable movw/movt with clang
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114dd4cc6903b80547262ff6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::230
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
X-List-Received-Date: Sat, 28 Jan 2017 11:50:17 -0000

--001a114dd4cc6903b80547262ff6
Content-Type: text/plain; charset=UTF-8

On Sat, 28 Jan 2017, 09:27 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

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
The only other workaround there is, is to use -march=armv6. The window for
the problem is narrow as apparently there wasn't a lot of time between use
of movt/movw and the option to disable it.
The problem when exists is successfully detected by module-verifier.

>
> Is "-mllvm -arm-use-movt=0" different from "-mno-movt" which appears to
> be "official" way to disable it?
>
 I peeked this option at uboot which has the same problem.
Mno-movt needs clang 3.8 whereas the llvm variant only 3.7. I'm unsure when
movt/movw was introduced.

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114dd4cc6903b80547262ff6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, 28 Jan 2017, 09=
:27 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">&gt; diff -=
-git a/<a href=3D"http://configure.ac" rel=3D"noreferrer" class=3D"gmail_ms=
g" target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=
=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">configure.ac</a><br c=
lass=3D"gmail_msg">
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
leads to broken code?<br class=3D"gmail_msg"></blockquote></div><div>The on=
ly other workaround there is, is to use -march=3Darmv6. The window for the =
problem is narrow as apparently there wasn&#39;t a lot of time between use =
of movt/movw and the option to disable it.</div><div>The problem when exist=
s is successfully detected by module-verifier.</div><div class=3D"gmail_quo=
te"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
Is &quot;-mllvm -arm-use-movt=3D0&quot; different from &quot;-mno-movt&quot=
; which appears to<br class=3D"gmail_msg">
be &quot;official&quot; way to disable it?<br class=3D"gmail_msg"></blockqu=
ote></div><div>=C2=A0I peeked this option at uboot which has the same probl=
em.=C2=A0</div><div>Mno-movt needs clang 3.8 whereas the llvm variant only =
3.7. I&#39;m unsure when movt/movw was introduced.</div><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114dd4cc6903b80547262ff6--

