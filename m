Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B546FC001B0
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 23:58:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUc13-0007jQ-M9; Fri, 11 Aug 2023 19:58:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qUc10-0007i1-8r
 for grub-devel@gnu.org; Fri, 11 Aug 2023 19:57:58 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qUc0x-0000Mr-2B
 for grub-devel@gnu.org; Fri, 11 Aug 2023 19:57:57 -0400
Received: by mail-vk1-xa29.google.com with SMTP id
 71dfb90a1353d-48711283853so1031129e0c.0
 for <grub-devel@gnu.org>; Fri, 11 Aug 2023 16:57:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1691798273; x=1692403073;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=hkZMbernHZWbW4vv75rN75s89pSciFyLVxEU1xMFhNU=;
 b=aff84J3H0cAZXak3Z575wrvYlv4P5pAJV3zF3XVNQ9nGm99YUpAd3MMfVXeRU7Urs3
 ++RPsK8/Hb4Ly5VobTjDnKsazyL5EhwKjPDEA0y7yTVLOS0iIRbwGyTwOodSU3GhJMY3
 h2NEFcAQ22tx73b0YWjZeU5JnS2njprNt5Lm6feqRzbLHRBAsblIoqm8NFQsuplmPzcz
 3MDw2kOgUhXpB41qyKhoaFFLP5D9Vbs/C17sDSCzWUkdslkU2AGET27yCurLczBqOf34
 tMYN9YnwXadvmBG9k/tNChbR7hmeH21mmuGhWcd1SLIDpQ766TCl6w66qNBJAIaD8ydZ
 txsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691798273; x=1692403073;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hkZMbernHZWbW4vv75rN75s89pSciFyLVxEU1xMFhNU=;
 b=hhs+ToO2b/Ydc4Nac3u/NWI2ggCvGPjUWT5idWgEZiMC+o5jUZhJg78iem8Frqb4EP
 NSueRb74wS+Q76v1+YyJM7DcnZa98NpyPqXhgLOU7PMlX8A6PDeX31LFSFRwK20Hll1f
 16MJhHTw3IOJDOucBULy/w1Gf4cULfNCXnfe8gNuZpWk4G0VRe+hDM71OrVX9+YQSvL/
 XKcA0jKPR9UtXlCtKoz9jQ7k88/wnzXcjPT5KTfIPqMJzsE04c37MWwg8w3MntxkKEfY
 ptGWA5egkQGBio7rx2tQ/n6l0ePzX7WC+boYR2WTYORjzkwR0/nchhjBTsN61c6FJKgG
 m6tA==
X-Gm-Message-State: AOJu0YySrItZJ6ESVdKSD+joJJNXi1Oi0WgKAP93zDN8kev77ainN+HU
 fuDrCWdxMt+/HWP48fHRJ0cNJgChvcd5Z3WtKxg=
X-Google-Smtp-Source: AGHT+IGtjVjZ7yfNQHkxsFnNyyTlqJtPNvIFBpwcFqqvZ8+hnnPbye8olPDOuijmTr4gMHNLJFzRCf0xkT+7jubbStc=
X-Received: by 2002:a1f:3dce:0:b0:487:110d:78a9 with SMTP id
 k197-20020a1f3dce000000b00487110d78a9mr4205323vka.7.1691798272976; Fri, 11
 Aug 2023 16:57:52 -0700 (PDT)
MIME-Version: 1.0
References: <20230811222225.1647858-1-development@efficientek.com>
In-Reply-To: <20230811222225.1647858-1-development@efficientek.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 12 Aug 2023 01:57:42 +0200
Message-ID: <CAEaD8JMCc0Kjg0Xgs40DJhrBNfeoAOMK+CaQfkdgp5jg=TYy8w@mail.gmail.com>
Subject: Re: [RFC PATCH] configure: Enable -fno-omit-frame-pointer for
 backtrace module
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa29.google.com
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
Content-Type: multipart/mixed; boundary="===============8118102698037357369=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8118102698037357369==
Content-Type: multipart/alternative; boundary="00000000000017aba00602ae7be6"

--00000000000017aba00602ae7be6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le sam. 12 ao=C3=BBt 2023, 00:22, Glenn Washburn <development@efficientek.c=
om> a
=C3=A9crit :

> The backtrace module is written assuming that the frame pointer is in %eb=
p.
> By default, -Os optimization level is used, which enables the gcc option
> -fomit-frame-pointer. This break the backtrace functionality. Enabling
> this may cause an unnoticeable performance cost and virtually no size
> increase.
>
Do you have numbers on core.img size on i386-pc?

>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
> The backtrace command on x86_64 and probably i386 is broken due to the
> above rationale. I've not verified, but presumably the backtrace that use=
d
> to be printed for an unhandled CPU exception is also broken. Do any distr=
os
> handle this?
>
> Considering that (to my knowledge) no one has complained about this in th=
e
> over 13 years that -Os has been used, has this code actually been useful?
> Is it worth disabling -fomit-frame-pointer? Though, I don't see much
> downside
> right now in disabling it. Alternatively, we could disable/remove the
> backtrace code. I think it would be nice to keep it and have it working.
>
> Nowadays, presumably QEMU makes the GDB stub rarely used as I imagine mos=
t
> are developing in a virual machine. Also, the GDB stub does not work in
> UEFI
> so if anyone is using it on real hardware, they are doing so on pretty ol=
d
> machines. The lack of a GDB stub does not seem to be a pain point because
> no one has got it working on UEFI.
>
> This patch gets the backtrace command working on x86_64-efi in QEMU for m=
e.
> However, it hangs when run on my laptop. Not sure what's going on there.
>
> Also, I've noticed that recents builds have caused a big slow down in the
> already slow LUKS unlock code on real hardware, but not noticeable in QEM=
U.
> It seems to occur with and without this patch. I mention this if others
> would be interested in testing this.
>
> Glenn
> ---
>  configure.ac | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/configure.ac b/configure.ac
> index 278e5a81f805..545cf69c272a 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1020,6 +1020,19 @@ if test x"$target_cpu" =3D xsparc64 ; then
>    TARGET_LDFLAGS=3D"$TARGET_LDFLAGS $grub_cv_target_cc_mno_relax"
>  fi
>
> +# The backtrace module relies on frame pointers and the default
> optimization
> +# level, -Os, omits them. Make sure they are enabled.
> +AC_CACHE_CHECK([whether -fno-omit-frame-pointer works],
> [grub_cv_cc_fno_omit_frame_pointer], [
> +  CFLAGS=3D"$TARGET_CFLAGS -fno-omit-frame-pointer"
> +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> +      [grub_cv_cc_fno_omit_frame_pointer=3Dyes],
> +      [grub_cv_cc_fno_omit_frame_pointer=3Dno])
> +])
> +
> +if test "x$grub_cv_cc_fno_omit_frame_pointer" =3D xyes; then
> +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -fno-omit-frame-pointer"
> +fi
> +
>  # By default, GCC 4.4 generates .eh_frame sections containing unwind
>  # information in some cases where it previously did not. GRUB doesn't ne=
ed
>  # these and they just use up vital space. Restore the old compiler
> --
> 2.34.1
>
>

--00000000000017aba00602ae7be6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le sam. 12 ao=C3=BBt 2023, 00:22, Glenn Washburn &lt;<=
a href=3D"mailto:development@efficientek.com">development@efficientek.com</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The back=
trace module is written assuming that the frame pointer is in %ebp.<br>
By default, -Os optimization level is used, which enables the gcc option<br=
>
-fomit-frame-pointer. This break the backtrace functionality. Enabling<br>
this may cause an unnoticeable performance cost and virtually no size<br>
increase.<br></blockquote></div></div><div dir=3D"auto">Do you have numbers=
 on core.img size on i386-pc?</div><div dir=3D"auto"><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">
<br>
Signed-off-by: Glenn Washburn &lt;<a href=3D"mailto:development@efficientek=
.com" target=3D"_blank" rel=3D"noreferrer">development@efficientek.com</a>&=
gt;<br>
---<br>
The backtrace command on x86_64 and probably i386 is broken due to the<br>
above rationale. I&#39;ve not verified, but presumably the backtrace that u=
sed<br>
to be printed for an unhandled CPU exception is also broken. Do any distros=
<br>
handle this?<br>
<br>
Considering that (to my knowledge) no one has complained about this in the<=
br>
over 13 years that -Os has been used, has this code actually been useful?<b=
r>
Is it worth disabling -fomit-frame-pointer? Though, I don&#39;t see much do=
wnside<br>
right now in disabling it. Alternatively, we could disable/remove the<br>
backtrace code. I think it would be nice to keep it and have it working.<br=
>
<br>
Nowadays, presumably QEMU makes the GDB stub rarely used as I imagine most<=
br>
are developing in a virual machine. Also, the GDB stub does not work in UEF=
I<br>
so if anyone is using it on real hardware, they are doing so on pretty old<=
br>
machines. The lack of a GDB stub does not seem to be a pain point because<b=
r>
no one has got it working on UEFI.<br>
<br>
This patch gets the backtrace command working on x86_64-efi in QEMU for me.=
<br>
However, it hangs when run on my laptop. Not sure what&#39;s going on there=
.<br>
<br>
Also, I&#39;ve noticed that recents builds have caused a big slow down in t=
he<br>
already slow LUKS unlock code on real hardware, but not noticeable in QEMU.=
<br>
It seems to occur with and without this patch. I mention this if others<br>
would be interested in testing this.<br>
<br>
Glenn<br>
---<br>
=C2=A0<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a> | 13 +++++++++++++<br>
=C2=A01 file changed, 13 insertions(+)<br>
<br>
diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" =
target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D=
"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
index 278e5a81f805..545cf69c272a 100644<br>
--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
+++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
@@ -1020,6 +1020,19 @@ if test x&quot;$target_cpu&quot; =3D xsparc64 ; then=
<br>
=C2=A0 =C2=A0TARGET_LDFLAGS=3D&quot;$TARGET_LDFLAGS $grub_cv_target_cc_mno_=
relax&quot;<br>
=C2=A0fi<br>
<br>
+# The backtrace module relies on frame pointers and the default optimizati=
on<br>
+# level, -Os, omits them. Make sure they are enabled.<br>
+AC_CACHE_CHECK([whether -fno-omit-frame-pointer works], [grub_cv_cc_fno_om=
it_frame_pointer], [<br>
+=C2=A0 CFLAGS=3D&quot;$TARGET_CFLAGS -fno-omit-frame-pointer&quot;<br>
+=C2=A0 AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],<br>
+=C2=A0 =C2=A0 =C2=A0 [grub_cv_cc_fno_omit_frame_pointer=3Dyes],<br>
+=C2=A0 =C2=A0 =C2=A0 [grub_cv_cc_fno_omit_frame_pointer=3Dno])<br>
+])<br>
+<br>
+if test &quot;x$grub_cv_cc_fno_omit_frame_pointer&quot; =3D xyes; then<br>
+=C2=A0 TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -fno-omit-frame-pointer&quot;<=
br>
+fi<br>
+<br>
=C2=A0# By default, GCC 4.4 generates .eh_frame sections containing unwind<=
br>
=C2=A0# information in some cases where it previously did not. GRUB doesn&#=
39;t need<br>
=C2=A0# these and they just use up vital space. Restore the old compiler<br=
>
-- <br>
2.34.1<br>
<br>
</blockquote></div></div></div>

--00000000000017aba00602ae7be6--


--===============8118102698037357369==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8118102698037357369==--

