Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B87EFCD484C
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 21:58:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJIqk-0000Wy-BK; Wed, 12 Nov 2025 16:57:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJIGK-00084V-8f
 for grub-devel@gnu.org; Wed, 12 Nov 2025 16:20:23 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJIGI-00046V-3R
 for grub-devel@gnu.org; Wed, 12 Nov 2025 16:20:20 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-b472842981fso7595966b.1
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 13:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762982416; x=1763587216; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=LV6SkNnT2vYeFyi1h1vyuiDpQLOpaKwJjR3UxTqwgOw=;
 b=S88BOm92uga9PKumpVZimjucp+DTnfxi3d1hD3oroQOmGBBfXlrDBnBfqrD8ZQkGdo
 PfdZt/O0cuo+Rv8BmF+ZE6iAKXCKorL2KIDussDhTzoB07c7mG2Z1iA4OjbHi0OtRymb
 Es3NLpOi35Mgf6x+VcYGLQcjFovmBd4sTcvhU7hyqUQDs8wff5YrSmoPWQZUnKyZRDE9
 0A0RfvhYyRtSGh8nGgSihdkeMiyxc/JKUYt+3v4Zwv9F/qSyrUcV3MtKXaulaPIp0d4l
 Apb8OJLcKy+9ONjsjhxZxa7ZZsXZn+JogHWqj139IH1liQq9e3v1jqlMAYv+WiBqBJpu
 y+Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762982416; x=1763587216;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LV6SkNnT2vYeFyi1h1vyuiDpQLOpaKwJjR3UxTqwgOw=;
 b=X0DEJiAgC5DxtYE/Zw7yrWTSPFhlxX0uw23huxAMbD2nEkESmsbmWK8olF6A/qneaZ
 1lJxs3qyopxRhnh3MhNAwvyPhqIokhu6tEwPzczqLDGHXQCvEq3isMoIDkEVkFho4VId
 6FOLuKbkpeIKzjWx79ZpBLUnqK8qlLgXI2rWpTGh0XlnEKXcojid5qDySvx6ZifPPv00
 yVUJkPlCA4v8XTjpbX1TnSEyf4LpOoM3HdGYAT5cd94bKt2SjUcxOE6R3Ez3vzoEbj9y
 9zCJSMQvYjMk4QcAid8pjwQ7WFyiZFy6WmFa3pPNC7xhgb9QXXBZuytfbypcgNC+Dj1G
 H54Q==
X-Forwarded-Encrypted: i=1;
 AJvYcCWC9HOGHQhbXETNnuH2/ikWX/EG+8h+lXyBuhUTGoH5FlG7O3WTm5MjruRDm/BBQTUk2Tw8mV2bsyaV@gnu.org
X-Gm-Message-State: AOJu0Yxd6OQ9aLFKOleRwMU0PgwN2OW3MF6w3+3dVXCq2MAIt4JHF13+
 DWC6UdSoZFuxg2501ws2yP9TLNTBz9LogU0oxkfwP3Eo7nPrEfmnads6qW8gl8Ov0yhUBO2S8/X
 wRgqeXs4FeMi6qV677iHdqtadEQjBH9I=
X-Gm-Gg: ASbGncuyHDkO2aNlXaM5tLy8SQeIOJ/WOiDhUzD8bGE2mn2JGA5AwasH8Qy7LH6j4x+
 fdDhF9F0q3nk9n/LlPnMoRyqhHjFgk898Ban3C6uQSEPfZYpIkk2c6pX7mW7O2Payt4Za7BHbO9
 bDTA5q00wzo9w6FN9//ejH+5jYW4QgG52ptc0FiZ4MRp1WY4ycLwl9Gp9LncEwfaCtsYAfkoySY
 UB24BiU4dWMA2u5Tf+c9dX3QGBWFl1aq/frSpV9hmVvtuJELPCCiyXNxe61
X-Google-Smtp-Source: AGHT+IFLNDmBWrKjEnnyHtW0zdYkYOqn5TO38YHfyHtCQK7E4Z4fjX5avVGv/KfTVMvFK5YvtL7orDAhnsK1nWWAeoU=
X-Received: by 2002:a17:907:2dab:b0:b70:86c1:b6a7 with SMTP id
 a640c23a62f3a-b7331af08c0mr483061466b.62.1762982415968; Wed, 12 Nov 2025
 13:20:15 -0800 (PST)
MIME-Version: 1.0
References: <20251107034141.578535-1-adhamilt@gmail.com>
 <20251107034141.578535-2-adhamilt@gmail.com>
 <20251108205548.0886f2a9@crass-HP-ZBook-15-G2>
 <aRTlhw3Nh0JxriSH@tomti.i.net-space.pl>
In-Reply-To: <aRTlhw3Nh0JxriSH@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 12 Nov 2025 15:20:04 -0600
X-Gm-Features: AWmQ_bmDsmz_TySgYUta2aKfuORjnaMG2z3JXAYIPViHa3r2-2KdClenuc72leA
Message-ID: <CA+04=DZG8DgyFemObzJYmbtf8UANLgqS70mp7KYLZ1QuLGCAeQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/3] tests: Split ZFS ZSTD Test Into New File
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>, lsandova@redhat.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62f.google.com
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
Content-Type: multipart/mixed; boundary="===============5206509052912642730=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5206509052912642730==
Content-Type: multipart/alternative; boundary="000000000000a62de506436c54c6"

--000000000000a62de506436c54c6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes I=E2=80=99ll fix the comment and change the return code(s) depending on=
 Glenn=E2=80=99s
response to your clarification question.

Thanks,
Andrew

On Wed, Nov 12, 2025 at 1:52=E2=80=AFPM Daniel Kiper <daniel.kiper@oracle.c=
om>
wrote:

> On Sat, Nov 08, 2025 at 08:55:48PM -0600, Glenn Washburn wrote:
> > On Thu,  6 Nov 2025 21:41:37 -0600 Andrew Hamilton <adhamilt@gmail.com>
> wrote:
> > > Split ZFS ZSTD test into its own test script. Add a check
> > > to the new test script to see if the zfs utility installed
> > > on the host supports "zstd" compression before running the
> > > test and skip the test if not. It seems at least some
> > > zfs-fuse binaries do not support zstd compression and the current
> > > test will fail in that case. Splitting into a new file will avoid
> > > masking other test failures due to missing zstd support.
> > >
> > > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > > ---
> > >  .gitignore             |  1 +
> > >  Makefile.util.def      |  6 ++++++
> > >  tests/zfs_test.in      |  1 -
> > >  tests/zfs_zstd_test.in | 30 ++++++++++++++++++++++++++++++
> > >  4 files changed, 37 insertions(+), 1 deletion(-)
> > >  create mode 100644 tests/zfs_zstd_test.in
> > >
> > > diff --git a/.gitignore b/.gitignore
> > > index 524f2e6d0..67ad2d26d 100644
> > > --- a/.gitignore
> > > +++ b/.gitignore
> > > @@ -283,3 +283,4 @@ widthspec.bin
> > >  /xfs_test
> > >  /xzcompress_test
> > >  /zfs_test
> > > +/zfs_zstd_test
> > > diff --git a/Makefile.util.def b/Makefile.util.def
> > > index 91720e627..7b91c0b61 100644
> > > --- a/Makefile.util.def
> > > +++ b/Makefile.util.def
> > > @@ -914,6 +914,12 @@ script =3D {
> > >    common =3D tests/zfs_test.in;
> > >  };
> > >
> > > +script =3D {
> > > +  testcase =3D native;
> > > +  name =3D zfs_zstd_test;
> > > +  common =3D tests/zfs_zstd_test.in;
> > > +};
> > > +
> > >  script =3D {
> > >    testcase =3D native;
> > >    name =3D cpio_test;
> > > diff --git a/tests/zfs_test.in b/tests/zfs_test.in
> > > index e1cb766a5..cd547b4d2 100644
> > > --- a/tests/zfs_test.in
> > > +++ b/tests/zfs_test.in
> > > @@ -19,7 +19,6 @@ fi
> > >  "@builddir@/grub-fs-tester" zfs_lzjb
> > >  "@builddir@/grub-fs-tester" zfs_gzip
> > >  "@builddir@/grub-fs-tester" zfs_zle
> > > -"@builddir@/grub-fs-tester" zfs_zstd
> > >  "@builddir@/grub-fs-tester" zfs_raidz3
> > >  "@builddir@/grub-fs-tester" zfs_raidz2
> > >  "@builddir@/grub-fs-tester" zfs_raidz
> > > diff --git a/tests/zfs_zstd_test.in b/tests/zfs_zstd_test.in
> > > new file mode 100644
> > > index 000000000..1b8a20212
> > > --- /dev/null
> > > +++ b/tests/zfs_zstd_test.in
> > > @@ -0,0 +1,30 @@
> > > +#!@BUILD_SHEBANG@
> > > +
> > > +set -e
> > > +
> > > +if [ "x$EUID" =3D "x" ] ; then
> > > +  EUID=3D`id -u`
> > > +fi
> > > +
> > > +if [ "$EUID" !=3D 0 ] ; then
> > > +   exit 99
> > > +fi
> > > +
> > > +if ! which zpool >/dev/null 2>&1; then
> > > +   echo "zpool not installed; cannot test zfs."
> > > +   exit 77
> > > +fi
> > > +
> > > +if ! which zfs >/dev/null 2>&1; then
> > > +   echo "zfs not installed; cannot test zfs."
> > > +   exit 77
> > > +fi
> > > +
> > > +# If OpenZFS is not installed (only zfs-fuse for example) then
> > > +# skip ZSTD compression testing.
> >
> > This is kind of misleading as a comment. Its really, "If the ZFS
> > implementation does not support ZSTD compression, for example zfs-fuse,
> > then fail early." OpenZFS just happens to be the only ZFS
> > implementation that currently supports ZSTD compression. And this might
> > not even be true, do Solaris implementations support ZSTD? A quick
> > search suggests yes. Now running tests is only officially on Debian (as
> > of now), but I don't think this comment needs to take that as an
> > assumption.
>
> Andrew, could you fix this?
>
> > > +if ! zfs get 2>&1 | grep -F "compression" | grep -F "zstd"; then
> > > +   echo "zfs zstd compression not supported; cannot test zfs zstd."
> > > +   exit 77
> >
> > These should be reverted to return 99. I explained in a reply to the v4
> > patch. Apologize for not catching this sooner.
>
> Glenn, OK, so, AIUI you are OK with earlier two 77's but this one should
> be reverted to 99. Right?
>
> Daniel
>

--000000000000a62de506436c54c6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Yes I=E2=80=99ll fix the comment and change the return co=
de(s) depending on Glenn=E2=80=99s response to your clarification question.=
</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div dir=
=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Nov 12, 2025 at 1:52=E2=
=80=AFPM Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel=
.kiper@oracle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On=
 Sat, Nov 08, 2025 at 08:55:48PM -0600, Glenn Washburn wrote:<br>
&gt; On Thu,=C2=A0 6 Nov 2025 21:41:37 -0600 Andrew Hamilton &lt;<a href=3D=
"mailto:adhamilt@gmail.com" target=3D"_blank">adhamilt@gmail.com</a>&gt; wr=
ote:<br>
&gt; &gt; Split ZFS ZSTD test into its own test script. Add a check<br>
&gt; &gt; to the new test script to see if the zfs utility installed<br>
&gt; &gt; on the host supports &quot;zstd&quot; compression before running =
the<br>
&gt; &gt; test and skip the test if not. It seems at least some<br>
&gt; &gt; zfs-fuse binaries do not support zstd compression and the current=
<br>
&gt; &gt; test will fail in that case. Splitting into a new file will avoid=
<br>
&gt; &gt; masking other test failures due to missing zstd support.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gma=
il.com" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; &gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@orac=
le.com" target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 .gitignore=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 1 +<br>
&gt; &gt;=C2=A0 Makefile.util.def=C2=A0 =C2=A0 =C2=A0 |=C2=A0 6 ++++++<br>
&gt; &gt;=C2=A0 tests/<a href=3D"http://zfs_test.in" rel=3D"noreferrer" tar=
get=3D"_blank">zfs_test.in</a>=C2=A0 =C2=A0 =C2=A0 |=C2=A0 1 -<br>
&gt; &gt;=C2=A0 tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"noreferrer=
" target=3D"_blank">zfs_zstd_test.in</a> | 30 +++++++++++++++++++++++++++++=
+<br>
&gt; &gt;=C2=A0 4 files changed, 37 insertions(+), 1 deletion(-)<br>
&gt; &gt;=C2=A0 create mode 100644 tests/<a href=3D"http://zfs_zstd_test.in=
" rel=3D"noreferrer" target=3D"_blank">zfs_zstd_test.in</a><br>
&gt; &gt;<br>
&gt; &gt; diff --git a/.gitignore b/.gitignore<br>
&gt; &gt; index 524f2e6d0..67ad2d26d 100644<br>
&gt; &gt; --- a/.gitignore<br>
&gt; &gt; +++ b/.gitignore<br>
&gt; &gt; @@ -283,3 +283,4 @@ widthspec.bin<br>
&gt; &gt;=C2=A0 /xfs_test<br>
&gt; &gt;=C2=A0 /xzcompress_test<br>
&gt; &gt;=C2=A0 /zfs_test<br>
&gt; &gt; +/zfs_zstd_test<br>
&gt; &gt; diff --git a/Makefile.util.def b/Makefile.util.def<br>
&gt; &gt; index 91720e627..7b91c0b61 100644<br>
&gt; &gt; --- a/Makefile.util.def<br>
&gt; &gt; +++ b/Makefile.util.def<br>
&gt; &gt; @@ -914,6 +914,12 @@ script =3D {<br>
&gt; &gt;=C2=A0 =C2=A0 common =3D tests/<a href=3D"http://zfs_test.in" rel=
=3D"noreferrer" target=3D"_blank">zfs_test.in</a>;<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt; +script =3D {<br>
&gt; &gt; +=C2=A0 testcase =3D native;<br>
&gt; &gt; +=C2=A0 name =3D zfs_zstd_test;<br>
&gt; &gt; +=C2=A0 common =3D tests/<a href=3D"http://zfs_zstd_test.in" rel=
=3D"noreferrer" target=3D"_blank">zfs_zstd_test.in</a>;<br>
&gt; &gt; +};<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 script =3D {<br>
&gt; &gt;=C2=A0 =C2=A0 testcase =3D native;<br>
&gt; &gt;=C2=A0 =C2=A0 name =3D cpio_test;<br>
&gt; &gt; diff --git a/tests/<a href=3D"http://zfs_test.in" rel=3D"noreferr=
er" target=3D"_blank">zfs_test.in</a> b/tests/<a href=3D"http://zfs_test.in=
" rel=3D"noreferrer" target=3D"_blank">zfs_test.in</a><br>
&gt; &gt; index e1cb766a5..cd547b4d2 100644<br>
&gt; &gt; --- a/tests/<a href=3D"http://zfs_test.in" rel=3D"noreferrer" tar=
get=3D"_blank">zfs_test.in</a><br>
&gt; &gt; +++ b/tests/<a href=3D"http://zfs_test.in" rel=3D"noreferrer" tar=
get=3D"_blank">zfs_test.in</a><br>
&gt; &gt; @@ -19,7 +19,6 @@ fi<br>
&gt; &gt;=C2=A0 &quot;@builddir@/grub-fs-tester&quot; zfs_lzjb<br>
&gt; &gt;=C2=A0 &quot;@builddir@/grub-fs-tester&quot; zfs_gzip<br>
&gt; &gt;=C2=A0 &quot;@builddir@/grub-fs-tester&quot; zfs_zle<br>
&gt; &gt; -&quot;@builddir@/grub-fs-tester&quot; zfs_zstd<br>
&gt; &gt;=C2=A0 &quot;@builddir@/grub-fs-tester&quot; zfs_raidz3<br>
&gt; &gt;=C2=A0 &quot;@builddir@/grub-fs-tester&quot; zfs_raidz2<br>
&gt; &gt;=C2=A0 &quot;@builddir@/grub-fs-tester&quot; zfs_raidz<br>
&gt; &gt; diff --git a/tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"nor=
eferrer" target=3D"_blank">zfs_zstd_test.in</a> b/tests/<a href=3D"http://z=
fs_zstd_test.in" rel=3D"noreferrer" target=3D"_blank">zfs_zstd_test.in</a><=
br>
&gt; &gt; new file mode 100644<br>
&gt; &gt; index 000000000..1b8a20212<br>
&gt; &gt; --- /dev/null<br>
&gt; &gt; +++ b/tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"noreferrer=
" target=3D"_blank">zfs_zstd_test.in</a><br>
&gt; &gt; @@ -0,0 +1,30 @@<br>
&gt; &gt; +#!@BUILD_SHEBANG@<br>
&gt; &gt; +<br>
&gt; &gt; +set -e<br>
&gt; &gt; +<br>
&gt; &gt; +if [ &quot;x$EUID&quot; =3D &quot;x&quot; ] ; then<br>
&gt; &gt; +=C2=A0 EUID=3D`id -u`<br>
&gt; &gt; +fi<br>
&gt; &gt; +<br>
&gt; &gt; +if [ &quot;$EUID&quot; !=3D 0 ] ; then<br>
&gt; &gt; +=C2=A0 =C2=A0exit 99<br>
&gt; &gt; +fi<br>
&gt; &gt; +<br>
&gt; &gt; +if ! which zpool &gt;/dev/null 2&gt;&amp;1; then<br>
&gt; &gt; +=C2=A0 =C2=A0echo &quot;zpool not installed; cannot test zfs.&qu=
ot;<br>
&gt; &gt; +=C2=A0 =C2=A0exit 77<br>
&gt; &gt; +fi<br>
&gt; &gt; +<br>
&gt; &gt; +if ! which zfs &gt;/dev/null 2&gt;&amp;1; then<br>
&gt; &gt; +=C2=A0 =C2=A0echo &quot;zfs not installed; cannot test zfs.&quot=
;<br>
&gt; &gt; +=C2=A0 =C2=A0exit 77<br>
&gt; &gt; +fi<br>
&gt; &gt; +<br>
&gt; &gt; +# If OpenZFS is not installed (only zfs-fuse for example) then<b=
r>
&gt; &gt; +# skip ZSTD compression testing.<br>
&gt;<br>
&gt; This is kind of misleading as a comment. Its really, &quot;If the ZFS<=
br>
&gt; implementation does not support ZSTD compression, for example zfs-fuse=
,<br>
&gt; then fail early.&quot; OpenZFS just happens to be the only ZFS<br>
&gt; implementation that currently supports ZSTD compression. And this migh=
t<br>
&gt; not even be true, do Solaris implementations support ZSTD? A quick<br>
&gt; search suggests yes. Now running tests is only officially on Debian (a=
s<br>
&gt; of now), but I don&#39;t think this comment needs to take that as an<b=
r>
&gt; assumption.<br>
<br>
Andrew, could you fix this?<br>
<br>
&gt; &gt; +if ! zfs get 2&gt;&amp;1 | grep -F &quot;compression&quot; | gre=
p -F &quot;zstd&quot;; then<br>
&gt; &gt; +=C2=A0 =C2=A0echo &quot;zfs zstd compression not supported; cann=
ot test zfs zstd.&quot;<br>
&gt; &gt; +=C2=A0 =C2=A0exit 77<br>
&gt;<br>
&gt; These should be reverted to return 99. I explained in a reply to the v=
4<br>
&gt; patch. Apologize for not catching this sooner.<br>
<br>
Glenn, OK, so, AIUI you are OK with earlier two 77&#39;s but this one shoul=
d<br>
be reverted to 99. Right?<br>
<br>
Daniel<br>
</blockquote></div></div>

--000000000000a62de506436c54c6--


--===============5206509052912642730==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5206509052912642730==--

