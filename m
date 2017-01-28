Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXRof-0000nz-LF
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2017 07:09:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37929)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXRoZ-0000nj-Kj
	for grub-devel@gnu.org; Sat, 28 Jan 2017 07:09:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXRoV-0001e6-AF
	for grub-devel@gnu.org; Sat, 28 Jan 2017 07:09:07 -0500
Received: from mail-vk0-x22a.google.com ([2607:f8b0:400c:c05::22a]:32942)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cXRoV-0001dq-4l
	for grub-devel@gnu.org; Sat, 28 Jan 2017 07:09:03 -0500
Received: by mail-vk0-x22a.google.com with SMTP id k127so190844806vke.0
	for <grub-devel@gnu.org>; Sat, 28 Jan 2017 04:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=9JVGv0zi+A+UNle65oNtpnvkgg72mgRdRudmhbr8sP4=;
	b=FLPewrJl7KYRfvcLWU4PVchGH96DjxDksfLJ5EdrjyuP5GrsowZCUoBkfpn8Rp8M6B
	ifDkC7zKoXf/ewNqvJUDINVYvAHJ871nSZlY8kETIgAiHJ+HyKCQtbXB0uJn/6J2sfq1
	fNEXn7ZsjuxalN8z+fPry1EFq1SxjSnxEss46TXnp/cr/nLX0lRTbB6mB9Phu0nEEqs8
	+Rzdb5f6XEoXixTPy2Uedxegz71NSIsmbGM/ZMrvnfyejuhL+FSJHr7XMRSnOIpBff6g
	4G+5yu2qN9FDPVCW7MsBKcQFAsw4S91W3L4W/1uNh09v3rzgpKwPXq8c/rJ9OV8kUIeH
	M1Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=9JVGv0zi+A+UNle65oNtpnvkgg72mgRdRudmhbr8sP4=;
	b=gI6xPQ3z4Axngnz1oAcZ/8p3YSs1yvWwrBZMkiT4H0KVdeE7ERHc0DJopEyh52oXJ7
	F2jsKpkHC53yfEW07kBdO7jlVe5j46rzKdWarhMiLlTlhp0vqF9LC7/8zvs1NilTfKu6
	ZI8Y6fR0Gr49VQH0fTcsq3q51wAV/OeRj5tENqRdrR5ow05UcN3t500eCUGqvuHG8IQy
	ICCu9jSFYg2/jWlteZ+0ZRM3Nk3TJ00hNe3f9qA26rqfbjzdYUk+63Ucfzg/qkAaNcQQ
	9vGrA8Hx8H0RCvmC4jw0CyYzkfvff5qxr1YDMSov+twnntoJmBlN544FEx6qmuoKpEL0
	NLzg==
X-Gm-Message-State: AIkVDXLh/G/uGByDfgnpMTGsP5dkCyoeH0qsB1vJcMD0lrj8obvPD9yZjC0RjjL99F4pxamuFVdX7SsAWN/d5Q==
X-Received: by 10.31.21.84 with SMTP id 81mr6526946vkv.17.1485605342385; Sat,
	28 Jan 2017 04:09:02 -0800 (PST)
MIME-Version: 1.0
References: <b1cfb54c-3039-001e-4e3e-5c105166a5da@gmail.com>
	<CAEaD8JMzc+fh=qrQmL6dPGPuT5RdQcXon+4R1JD1X4Sn0KqrJg@mail.gmail.com>
In-Reply-To: <CAEaD8JMzc+fh=qrQmL6dPGPuT5RdQcXon+4R1JD1X4Sn0KqrJg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 28 Jan 2017 12:08:52 +0000
Message-ID: <CAEaD8JP63dXn=fQHbVPPg1ZTAMztVWXaXGHWZwKHnmiT7Uw4LA@mail.gmail.com>
Subject: Re: Disable movw/movt with clang
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11430488b59ffa054726722f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22a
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
X-List-Received-Date: Sat, 28 Jan 2017 12:09:12 -0000

--001a11430488b59ffa054726722f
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
Actually mllvm variant apparently was introduced even earlier. My clang 3.5
has it already. On the other hand apparently 3.9 recognises only mno-movt.
I'll fix it to prefer mno-movt.
phcoder@localhost:~/clang-uboot$ clang -mno-llvm 1.c -c
clang: error: unknown argument: '-mno-llvm'
phcoder@localhost:~/clang-uboot$ clang -mllvm -arm-use-movt=0 1.c -c
phcoder@localhost:~/clang-uboot$ clang --version
Debian clang version 3.5.0-10 (tags/RELEASE_350/final) (based on LLVM 3.5.0)
Target: arm-unknown-linux-gnueabihf
Thread model: posix

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a11430488b59ffa054726722f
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
was introduced.</div></blockquote></div><div>Actually mllvm variant apparen=
tly was introduced even earlier. My clang 3.5 has it already. On the other =
hand apparently 3.9 recognises only mno-movt. I&#39;ll fix it to prefer mno=
-movt.</div><div>phcoder@localhost:~/clang-uboot$ clang -mno-llvm 1.c -c<br=
>clang: error: unknown argument: &#39;-mno-llvm&#39;<br>phcoder@localhost:~=
/clang-uboot$ clang -mllvm -arm-use-movt=3D0 1.c -c<br>phcoder@localhost:~/=
clang-uboot$ clang --version<br>Debian clang version 3.5.0-10 (tags/RELEASE=
_350/final) (based on LLVM 3.5.0)<br>Target: arm-unknown-linux-gnueabihf<br=
>Thread model: posix<br></div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div class=3D"gmail_quote gmail_msg"><blockquote class=3D"gma=
il_quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div></blockquote></div>

--001a11430488b59ffa054726722f--

