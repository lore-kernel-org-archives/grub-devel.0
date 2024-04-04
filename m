Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA8F9CD1292
	for <grub-devel@archiver.kernel.org>; Thu,  4 Apr 2024 21:40:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rsUoQ-000160-EW; Thu, 04 Apr 2024 17:39:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rsUoP-00014k-GW
 for grub-devel@gnu.org; Thu, 04 Apr 2024 17:39:57 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rsUoN-0002J1-5W
 for grub-devel@gnu.org; Thu, 04 Apr 2024 17:39:57 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2d700beb6beso16812601fa.2
 for <grub-devel@gnu.org>; Thu, 04 Apr 2024 14:39:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1712266793; x=1712871593; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=aE6n5Ng2xLS2RsjXaIWS+6FqT/b2qiTznehtT+Ze4Yg=;
 b=Xs8ORbkHac/3i1lSV+kO7JQ3dvN4EBaVZFqr2Q1J9acv0lHvFAsns+XbAl1BMFuKIT
 ENVbrwiGn5R1jBonKcK0o2Q6D8jye25dPFF8tuWKmjbhdUjWN4WbMQhwmvIjh50xeGm9
 gXq5gNSGCZxT8XAVz5LIw4TaabZxclK+1KWmhLm249O+uWQaIFDcPjFS0D4wkIstERoi
 c/xv46Hv0NF443Xf3U1cygqqBTAoconEZc29a5cnA577iyry3QKUpb0/Bx5CLqOHv1Me
 2QGGYGbcWP5NFRfexahMq1+0Mq18+YR8EoehDiCZ8uCXfU/k2DU6Y9ZXlyXjtisIorO4
 zGMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712266793; x=1712871593;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=aE6n5Ng2xLS2RsjXaIWS+6FqT/b2qiTznehtT+Ze4Yg=;
 b=BJSmjevCCmygQpvZxcoeiFpg87fUrnIa4eAtJb3B4scVP2DZkuRyfqruaVNdTuRfZT
 SE3ozu23gJjLPWwixVT4401CrLMQ12V+ymqv/oMLDtyUQ1z9BxSNg2/bMxrkEZgsYiKD
 UayvEAoclRDfMQ6STLsRYvzTzpBBqhoDsL5jATv4ppXgCOi+Kke0bLmHJsHfcHrU44FY
 /2D68AuAcCV4y00uH7MCXq89WSvCkO8/DF0Vvt9xOPyJW38TOlmGN/ZSfIFwoXmHNemp
 sGDNzp9NUfAoJI/fpex/vtqsYj5YvxDSq3OlqxDLG207IG1/E+b2bHeCTSCNwq4NBRPr
 gRqA==
X-Gm-Message-State: AOJu0YwIIcyjrt/F/O/rz6Bwaq+NDsuCFStbArcOwT06BaQRyktwC8QY
 xgIP40HhTwl9aRwvwfgK07D4fOxyj5+Q7wZeM2IMALA/qDlSeUG0sOHeMMq+f/7jhjEtJ+6ujBR
 hJpwHiRvJO10ljcln/dJWF/vFLJ1IxV8IJFw=
X-Google-Smtp-Source: AGHT+IGzJpj7GsYMC9HZe8pcCZ6oYQk5P23M7K7gQkff5A7ccecc9XPLIuHKiGAVtz3XuoOtyz7gONBLUDDpvdQhE50=
X-Received: by 2002:a2e:80d6:0:b0:2d8:5af9:9097 with SMTP id
 r22-20020a2e80d6000000b002d85af99097mr1600005ljg.42.1712266792542; Thu, 04
 Apr 2024 14:39:52 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JPpGcAaHa0ZpS_tifNDjbRBO6BOQzu135kh+MYq0eUVAA@mail.gmail.com>
 <20240404204745.iqwzfikhdqcqtjsk@tomti.i.net-space.pl>
In-Reply-To: <20240404204745.iqwzfikhdqcqtjsk@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 5 Apr 2024 00:39:41 +0300
Message-ID: <CAEaD8JNWh_5ByoA0EoJiTceztmw13yvm-ES737g3wEqz3ScpFQ@mail.gmail.com>
Subject: Re: [PATCH] STACK_PROTECTOR: Support symbols emitted by windows
 compiler
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Ard Biesheuvel <ardb@kernel.org>, 
 Glenn Washburn <development@efficientek.com>, Dave Pickens <drummer@pobox.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5990233830809227476=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5990233830809227476==
Content-Type: multipart/alternative; boundary="000000000000ee2d1306154c2d70"

--000000000000ee2d1306154c2d70
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I didn't know about using weakref for this but I'm fine with the approach.
Just one thing: can we condition it on HAVE_ASM_USCORE test instead of
platform?

Le jeu. 4 avr. 2024, 23:47, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> Adding Ard, Glenn and Dave...
>
> First of all, sorry for late reply but I was busy with other stuff...
>
> On Fri, Mar 15, 2024 at 09:43:22PM +0300, Vladimir 'phcoder' Serbinenko
> wrote:
> > stack protector needs symbols with just one underscore in C
> > name unlike unix variant that needs double underscore.
> > Supply both symbols for simplicity
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
>
> I do not like your solution because it adds unneeded code/symbols to
> some EFI builds. I come up with two other solutions.
>
> First, let's define an alias when using MinGW build environment:
>
> diff --git a/include/grub/stack_protector.h
> b/include/grub/stack_protector.h
> index c88dc00b5..8d99fd50e 100644
> --- a/include/grub/stack_protector.h
> +++ b/include/grub/stack_protector.h
> @@ -25,6 +25,10 @@
>  #ifdef GRUB_STACK_PROTECTOR
>  extern grub_addr_t EXPORT_VAR (__stack_chk_guard);
>  extern void __attribute__ ((noreturn)) EXPORT_FUNC (__stack_chk_fail)
> (void);
> +#if defined(_WIN32) && !defined(__CYGWIN__)
> +static grub_addr_t __attribute__ ((weakref("__stack_chk_guard")))
> EXPORT_VAR (_stack_chk_guard);
> +static void __attribute__ ((noreturn, weakref("__stack_chk_fail")))
> EXPORT_FUNC (_stack_chk_fail) (void);
> +#endif
>  #endif
>
>  #endif /* GRUB_STACK_PROTECTOR_H */
>
> Tested and it works. We have to use weakref() instead of alias() due to
> definition in separate translation unit.
>
> Second, do not drop leading underscore:
>
> diff --git a/conf/Makefile.common b/conf/Makefile.common
> index b8f216f6c..fd20f6b4e 100644
> --- a/conf/Makefile.common
> +++ b/conf/Makefile.common
> @@ -38,7 +38,7 @@ CCASFLAGS_DEFAULT =3D $(CPPFLAGS_DEFAULT) -DASM_FILE=3D=
1
>  BUILD_CPPFLAGS +=3D $(CPPFLAGS_DEFAULT)
>
>  CFLAGS_KERNEL =3D $(CFLAGS_PLATFORM) -ffreestanding
> -LDFLAGS_KERNEL =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAG=
IC)
> +LDFLAGS_KERNEL =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAG=
IC)
> -Wl,--leading-underscore
>  CPPFLAGS_KERNEL =3D $(CPPFLAGS_CPU) $(CPPFLAGS_PLATFORM) -DGRUB_KERNEL=
=3D1
>  CCASFLAGS_KERNEL =3D $(CCASFLAGS_CPU) $(CCASFLAGS_PLATFORM)
>  STRIPFLAGS_KERNEL =3D -R .rel.dyn -R .reginfo -R .note -R .comment -R
> .drectve -R .note.gnu.gold-version -R .MIPS.abiflags -R .ARM.exidx
> @@ -51,12 +51,12 @@ endif
>  endif
>
>  CFLAGS_MODULE =3D $(CFLAGS_PLATFORM) -ffreestanding
> -LDFLAGS_MODULE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAG=
IC)
> -Wl,-r
> +LDFLAGS_MODULE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAG=
IC)
> -Wl,-r -Wl,--leading-underscore
>  CPPFLAGS_MODULE =3D $(CPPFLAGS_CPU) $(CPPFLAGS_PLATFORM)
>  CCASFLAGS_MODULE =3D $(CCASFLAGS_CPU) $(CCASFLAGS_PLATFORM)
>
>  CFLAGS_IMAGE =3D $(CFLAGS_PLATFORM) -fno-builtin
> -LDFLAGS_IMAGE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGI=
C)
> -Wl,-S
> +LDFLAGS_IMAGE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGI=
C)
> -Wl,-S -Wl,--leading-underscore
>  CPPFLAGS_IMAGE =3D $(CPPFLAGS_CPU) $(CPPFLAGS_PLATFORM)
>  CCASFLAGS_IMAGE =3D $(CCASFLAGS_CPU) $(CCASFLAGS_PLATFORM)
>
> diff --git a/grub-core/genmod.sh.in b/grub-core/genmod.sh.in
> index e57c4d920..04b680ad0 100644
> --- a/grub-core/genmod.sh.in
> +++ b/grub-core/genmod.sh.in
> @@ -83,9 +83,9 @@ else
>      for dep in $deps; do echo "char moddep_$dep[] __attribute__
> ((section(\"_moddeps, _moddeps\"))) =3D \"$dep\";" >>$t2; done
>
>      if test -n "$deps"; then
> -       @TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -nostdlib -o
> $tmpfile2 $t1 $t2 $tmpfile -Wl,-r
> +       @TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -nostdlib
> -Wl,--leading-underscore -o $tmpfile2 $t1 $t2 $tmpfile -Wl,-r
>      else
> -       @TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -nostdlib -o
> $tmpfile2 $t1 $tmpfile -Wl,-r
> +       @TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -nostdlib
> -Wl,--leading-underscore -o $tmpfile2 $t1 $tmpfile -Wl,-r
>      fi
>      rm -f $t1 $t2 $tmpfile
>      mv $tmpfile2 $tmpfile
> diff --git a/util/grub-pe2elf.c b/util/grub-pe2elf.c
> index 11331294f..233118252 100644
> --- a/util/grub-pe2elf.c
> +++ b/util/grub-pe2elf.c
> @@ -71,7 +71,7 @@ insert_string (const char *name)
>  {
>    int len, result;
>
> -  if (*name =3D=3D '_')
> +  if (*name =3D=3D '_' && !strcmp("__stack_chk_fail", name) &&
> !strcmp("__stack_chk_guard", name))
>      name++;
>
>    len =3D strlen (name);
>
> This one works too. However, it breaks normal builds. So, it requires som=
e
> tweaking to make it production ready.
>
> Anyway, I prefer first solution because it is simpler. I do not mention
> that the second one may break other symbols with leading underscore.
>
> What do you think?
>
> Daniel
>

--000000000000ee2d1306154c2d70
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I didn&#39;t know about using weakref for this but I&#39;=
m fine with the approach. Just one thing: can we condition it on HAVE_ASM_U=
SCORE test instead of platform?</div><br><div class=3D"gmail_quote"><div di=
r=3D"ltr" class=3D"gmail_attr">Le jeu. 4 avr. 2024, 23:47, Daniel Kiper &lt=
;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Adding Ard, Glenn an=
d Dave...<br>
<br>
First of all, sorry for late reply but I was busy with other stuff...<br>
<br>
On Fri, Mar 15, 2024 at 09:43:22PM +0300, Vladimir &#39;phcoder&#39; Serbin=
enko wrote:<br>
&gt; stack protector needs symbols with just one underscore in C<br>
&gt; name unlike unix variant that needs double underscore.<br>
&gt; Supply both symbols for simplicity<br>
&gt;<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
<br>
I do not like your solution because it adds unneeded code/symbols to<br>
some EFI builds. I come up with two other solutions.<br>
<br>
First, let&#39;s define an alias when using MinGW build environment:<br>
<br>
diff --git a/include/grub/stack_protector.h b/include/grub/stack_protector.=
h<br>
index c88dc00b5..8d99fd50e 100644<br>
--- a/include/grub/stack_protector.h<br>
+++ b/include/grub/stack_protector.h<br>
@@ -25,6 +25,10 @@<br>
=C2=A0#ifdef GRUB_STACK_PROTECTOR<br>
=C2=A0extern grub_addr_t EXPORT_VAR (__stack_chk_guard);<br>
=C2=A0extern void __attribute__ ((noreturn)) EXPORT_FUNC (__stack_chk_fail)=
 (void);<br>
+#if defined(_WIN32) &amp;&amp; !defined(__CYGWIN__)<br>
+static grub_addr_t __attribute__ ((weakref(&quot;__stack_chk_guard&quot;))=
) EXPORT_VAR (_stack_chk_guard);<br>
+static void __attribute__ ((noreturn, weakref(&quot;__stack_chk_fail&quot;=
))) EXPORT_FUNC (_stack_chk_fail) (void);<br>
+#endif<br>
=C2=A0#endif<br>
<br>
=C2=A0#endif /* GRUB_STACK_PROTECTOR_H */<br>
<br>
Tested and it works. We have to use weakref() instead of alias() due to<br>
definition in separate translation unit.<br>
<br>
Second, do not drop leading underscore:<br>
<br>
diff --git a/conf/Makefile.common b/conf/Makefile.common<br>
index b8f216f6c..fd20f6b4e 100644<br>
--- a/conf/Makefile.common<br>
+++ b/conf/Makefile.common<br>
@@ -38,7 +38,7 @@ CCASFLAGS_DEFAULT =3D $(CPPFLAGS_DEFAULT) -DASM_FILE=3D1<=
br>
=C2=A0BUILD_CPPFLAGS +=3D $(CPPFLAGS_DEFAULT)<br>
<br>
=C2=A0CFLAGS_KERNEL =3D $(CFLAGS_PLATFORM) -ffreestanding<br>
-LDFLAGS_KERNEL =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC=
)<br>
+LDFLAGS_KERNEL =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC=
) -Wl,--leading-underscore<br>
=C2=A0CPPFLAGS_KERNEL =3D $(CPPFLAGS_CPU) $(CPPFLAGS_PLATFORM) -DGRUB_KERNE=
L=3D1<br>
=C2=A0CCASFLAGS_KERNEL =3D $(CCASFLAGS_CPU) $(CCASFLAGS_PLATFORM)<br>
=C2=A0STRIPFLAGS_KERNEL =3D -R .rel.dyn -R .reginfo -R .note -R .comment -R=
 .drectve -R .note.gnu.gold-version -R .MIPS.abiflags -R .ARM.exidx<br>
@@ -51,12 +51,12 @@ endif<br>
=C2=A0endif<br>
<br>
=C2=A0CFLAGS_MODULE =3D $(CFLAGS_PLATFORM) -ffreestanding<br>
-LDFLAGS_MODULE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC=
) -Wl,-r<br>
+LDFLAGS_MODULE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC=
) -Wl,-r -Wl,--leading-underscore<br>
=C2=A0CPPFLAGS_MODULE =3D $(CPPFLAGS_CPU) $(CPPFLAGS_PLATFORM)<br>
=C2=A0CCASFLAGS_MODULE =3D $(CCASFLAGS_CPU) $(CCASFLAGS_PLATFORM)<br>
<br>
=C2=A0CFLAGS_IMAGE =3D $(CFLAGS_PLATFORM) -fno-builtin<br>
-LDFLAGS_IMAGE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC)=
 -Wl,-S<br>
+LDFLAGS_IMAGE =3D $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC)=
 -Wl,-S -Wl,--leading-underscore<br>
=C2=A0CPPFLAGS_IMAGE =3D $(CPPFLAGS_CPU) $(CPPFLAGS_PLATFORM)<br>
=C2=A0CCASFLAGS_IMAGE =3D $(CCASFLAGS_CPU) $(CCASFLAGS_PLATFORM)<br>
<br>
diff --git a/grub-core/<a href=3D"http://genmod.sh.in" rel=3D"noreferrer no=
referrer" target=3D"_blank">genmod.sh.in</a> b/grub-core/<a href=3D"http://=
genmod.sh.in" rel=3D"noreferrer noreferrer" target=3D"_blank">genmod.sh.in<=
/a><br>
index e57c4d920..04b680ad0 100644<br>
--- a/grub-core/<a href=3D"http://genmod.sh.in" rel=3D"noreferrer noreferre=
r" target=3D"_blank">genmod.sh.in</a><br>
+++ b/grub-core/<a href=3D"http://genmod.sh.in" rel=3D"noreferrer noreferre=
r" target=3D"_blank">genmod.sh.in</a><br>
@@ -83,9 +83,9 @@ else<br>
=C2=A0 =C2=A0 =C2=A0for dep in $deps; do echo &quot;char moddep_$dep[] __at=
tribute__ ((section(\&quot;_moddeps, _moddeps\&quot;))) =3D \&quot;$dep\&qu=
ot;;&quot; &gt;&gt;$t2; done<br>
<br>
=C2=A0 =C2=A0 =C2=A0if test -n &quot;$deps&quot;; then<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0@TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -no=
stdlib -o $tmpfile2 $t1 $t2 $tmpfile -Wl,-r<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0@TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -no=
stdlib -Wl,--leading-underscore -o $tmpfile2 $t1 $t2 $tmpfile -Wl,-r<br>
=C2=A0 =C2=A0 =C2=A0else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0@TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -no=
stdlib -o $tmpfile2 $t1 $tmpfile -Wl,-r<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0@TARGET_CC@ @TARGET_LDFLAGS@ -ffreestanding -no=
stdlib -Wl,--leading-underscore -o $tmpfile2 $t1 $tmpfile -Wl,-r<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0 =C2=A0rm -f $t1 $t2 $tmpfile<br>
=C2=A0 =C2=A0 =C2=A0mv $tmpfile2 $tmpfile<br>
diff --git a/util/grub-pe2elf.c b/util/grub-pe2elf.c<br>
index 11331294f..233118252 100644<br>
--- a/util/grub-pe2elf.c<br>
+++ b/util/grub-pe2elf.c<br>
@@ -71,7 +71,7 @@ insert_string (const char *name)<br>
=C2=A0{<br>
=C2=A0 =C2=A0int len, result;<br>
<br>
-=C2=A0 if (*name =3D=3D &#39;_&#39;)<br>
+=C2=A0 if (*name =3D=3D &#39;_&#39; &amp;&amp; !strcmp(&quot;__stack_chk_f=
ail&quot;, name) &amp;&amp; !strcmp(&quot;__stack_chk_guard&quot;, name))<b=
r>
=C2=A0 =C2=A0 =C2=A0name++;<br>
<br>
=C2=A0 =C2=A0len =3D strlen (name);<br>
<br>
This one works too. However, it breaks normal builds. So, it requires some<=
br>
tweaking to make it production ready.<br>
<br>
Anyway, I prefer first solution because it is simpler. I do not mention<br>
that the second one may break other symbols with leading underscore.<br>
<br>
What do you think?<br>
<br>
Daniel<br>
</blockquote></div>

--000000000000ee2d1306154c2d70--


--===============5990233830809227476==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5990233830809227476==--

