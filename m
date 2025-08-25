Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83CDBCA0EED
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 05:25:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqPhK-0000yK-2n; Mon, 25 Aug 2025 01:24:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uqPhF-0000wr-OT
 for grub-devel@gnu.org; Mon, 25 Aug 2025 01:24:45 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uqPh5-0006Ck-Qu
 for grub-devel@gnu.org; Mon, 25 Aug 2025 01:24:45 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-55f474af957so263407e87.1
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 22:24:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756099471; x=1756704271; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=oV0pLmBiJTJEfqMyaUa1J1WjhQJZRQpMoEtgXlrKLLo=;
 b=fnhLCMpO28yJlgWKL/min0/Xmy1z1hMcNbsGA5dMKkBpNXBMEAP7fj71abFoi+XP9J
 S1WJHg50dT0vYclojqe/LmRzQbWozATHOyGPWqpsM5YRHRcTfGPbVljv+NKYYGglrAnu
 gXyT+eilBaYcBRJp7GrphLA/SMmlRpIf+MeMYc7JHZ0OSRFbMG31i3ROXWQr1jcJ2O2A
 oNmI4qA9kYNtH25Df55r2dC0uT5omvq3EokUJW15vpmDTg47XOGR3IfRGLm8PJRH7AEr
 zwIQ9w1OH3PgluOzehcJG/RHHSfuDZ1Xk3yDSnVJZxuX5eyqeGaCnUGkHSB5b7lvQEWT
 mBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756099471; x=1756704271;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=oV0pLmBiJTJEfqMyaUa1J1WjhQJZRQpMoEtgXlrKLLo=;
 b=tXvHrPgb8m2m8u3iFUNXF6mBz96sI9ARIZ8L7YCGwTlwEsylCMl+blWegZSHmudjK/
 C62/eAKz90ZBc5GQ6jvXf7YNh4ADM3HcTVEyLM1jisszNnNWt+HfkDD2Vu1J+h8rpwWm
 4iWWPAojSj6yKsyoErbv+KdkME7WTZr/5Uyd944Nlf+SI36mSgFIVt4/16QHplPDLE0f
 R+zHdrz/YX0EQdxdNkDTvxzqVgir98tFlAro3aeyaoGQ3GguNIMS45LvH+AevSZD/AiM
 tSkzUuWRzW7nQdSn0xSATPCa6Bd6ox0ZhXuX3Ipq1fleMauLsHcp7W505aCp1uTxpNFR
 q7zQ==
X-Gm-Message-State: AOJu0YztPXkzv2Fe8b6xu6IGqpZgFb5HhNRkx1jtLSflBd+dJTmUrMBl
 VHwOelDgS4upFE8OCysLzBQ/CvKeuqLP/kfmALZvnw9268u+EnWOsDGcuiL9W2ojLuohntU1Rog
 T7J4NwB09dVAQ6IRDSpqqz2oAAZKLzuqdpvCRWxA=
X-Gm-Gg: ASbGnctgF36jugqjrstwTZF5zLINo566+i1/88xCYsxJCZaPw3C9ALDNfVgVw6MywEW
 CZMP+TcbhSLviAwF0knWcloHe8/2tc7NGaEt6CtxYjzicSl6hcUT1YO8XG7xUTePnKjyFgJ462O
 b0Ta3Nusq6pdX0+j1bGIJozF1zmky8Dtqg3sft3vawn650JaQhVMmiMgUJE1rPTqyuAOPrdKrXX
 Od4lyc=
X-Google-Smtp-Source: AGHT+IE3Md0XmlY9zHq/jYyZyzDWF89YilawAmPxZ795IpEVKHBfS14FP9hsDgHz70O5BhrnldCNsfOtOiuJ1fEvodc=
X-Received: by 2002:a05:651c:f17:b0:334:905:e466 with SMTP id
 38308e7fff4ca-33650e380fdmr20458551fa.8.1756099471024; Sun, 24 Aug 2025
 22:24:31 -0700 (PDT)
MIME-Version: 1.0
References: <20250825023814.128441-1-adhamilt@gmail.com>
 <20250825023814.128441-2-adhamilt@gmail.com>
In-Reply-To: <20250825023814.128441-2-adhamilt@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Aug 2025 08:24:20 +0300
X-Gm-Features: Ac12FXwLzI1VztISASnL8cPd4Zj2zQLPNjY17xoYp31ewylYd_A_WF7uetUHM5s
Message-ID: <CAEaD8JMAx3MunHX=vNWTsGmi7mkFjVsU7+5g+-bC5jCY6tArTQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] tests: Split ZFS ZSTD Test Into New File
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Andrew Hamilton <adhamilt@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12d.google.com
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
Content-Type: multipart/mixed; boundary="===============0122927432559162551=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0122927432559162551==
Content-Type: multipart/alternative; boundary="000000000000292813063d29c524"

--000000000000292813063d29c524
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This patch contains unrelated changes to .gitignore

Regards
Vladimir 'phcoder' Serbinenko

Le lun. 25 ao=C3=BBt 2025, 05:39, Andrew Hamilton <adhamilt@gmail.com> a =
=C3=A9crit :

> Split ZFS ZSTD test into its own test script. Add a check
> to the new test script to see if the zfs utility installed
> on the host supports "zstd" compression before running the
> test and skip the test if not. It seems at least some zfs-fuse
> binaries do not support zstd compression and the current test
> will fail in that case. Splitting into a new file will avoid
> masking other test failures due to missing zstd support.
>
> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> ---
>  .gitignore             |  7 +++++++
>  Makefile.util.def      |  6 ++++++
>  tests/zfs_test.in      |  1 -
>  tests/zfs_zstd_test.in | 30 ++++++++++++++++++++++++++++++
>  4 files changed, 43 insertions(+), 1 deletion(-)
>  create mode 100644 tests/zfs_zstd_test.in
>
> diff --git a/.gitignore b/.gitignore
> index 524f2e6d0..478202378 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -62,6 +62,7 @@ widthspec.bin
>  /00_header
>  /10_*
>  /20_linux_xen
> +/25_bli
>  /30_os-prober
>  /30_uefi-firmware
>  /40_custom
> @@ -74,6 +75,7 @@ widthspec.bin
>  /aclocal.m4
>  /ahci_test
>  /ascii.h
> +/asn1_test
>  /autom4te.cache/
>  /btrfs_test
>  /build-aux/
> @@ -180,11 +182,13 @@ widthspec.bin
>  /grub-script-check.exe
>  /grub-set-default
>  /grub-shell
> +/grub-shell-luks-tester
>  /grub-shell-tester
>  /grub-sparc64-setup
>  /grub-sparc64-setup.exe
>  /grub-syslinux2cfg
>  /grub-syslinux2cfg.exe
> +/grub_cmd_cryptomount
>  /grub_cmd_date
>  /grub_cmd_echo
>  /grub_cmd_regexp
> @@ -266,6 +270,7 @@ widthspec.bin
>  /pseries_test
>  /reiserfs_test
>  /romfs_test
> +/serial_test
>  /squashfs_test
>  /stamp-h
>  /stamp-h.in
> @@ -276,6 +281,7 @@ widthspec.bin
>  /test_unset
>  /tests/syslinux/ubuntu10.04_grub.cfg
>  /texinfo.tex
> +/tpm2_key_protector_test
>  /udf_test
>  /uhci_test
>  /util/bash-completion.d/grub
> @@ -283,3 +289,4 @@ widthspec.bin
>  /xfs_test
>  /xzcompress_test
>  /zfs_test
> +/zfs_zstd_test
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 038253b37..703e8c08d 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -911,6 +911,12 @@ script =3D {
>    common =3D tests/zfs_test.in;
>  };
>
> +script =3D {
> +  testcase =3D native;
> +  name =3D zfs_zstd_test;
> +  common =3D tests/zfs_zstd_test.in;
> +};
> +
>  script =3D {
>    testcase =3D native;
>    name =3D cpio_test;
> diff --git a/tests/zfs_test.in b/tests/zfs_test.in
> index 0d0a57f7d..58cc25b22 100644
> --- a/tests/zfs_test.in
> +++ b/tests/zfs_test.in
> @@ -19,7 +19,6 @@ fi
>  "@builddir@/grub-fs-tester" zfs_lzjb
>  "@builddir@/grub-fs-tester" zfs_gzip
>  "@builddir@/grub-fs-tester" zfs_zle
> -"@builddir@/grub-fs-tester" zfs_zstd
>  "@builddir@/grub-fs-tester" zfs_raidz3
>  "@builddir@/grub-fs-tester" zfs_raidz2
>  "@builddir@/grub-fs-tester" zfs_raidz
> diff --git a/tests/zfs_zstd_test.in b/tests/zfs_zstd_test.in
> new file mode 100644
> index 000000000..1b8a20212
> --- /dev/null
> +++ b/tests/zfs_zstd_test.in
> @@ -0,0 +1,30 @@
> +#!@BUILD_SHEBANG@
> +
> +set -e
> +
> +if [ "x$EUID" =3D "x" ] ; then
> +  EUID=3D`id -u`
> +fi
> +
> +if [ "$EUID" !=3D 0 ] ; then
> +   exit 99
> +fi
> +
> +if ! which zpool >/dev/null 2>&1; then
> +   echo "zpool not installed; cannot test zfs."
> +   exit 99
> +fi
> +
> +if ! which zfs >/dev/null 2>&1; then
> +   echo "zfs not installed; cannot test zfs."
> +   exit 99
> +fi
> +
> +# If OpenZFS is not installed (only zfs-fuse for example) then
> +# skip ZSTD compression testing.
> +if ! zfs get 2>&1 | grep -F "compression" | grep -F "zstd"; then
> +   echo "zfs zstd compression not supported; cannot test zfs zstd."
> +   exit 77
> +fi
> +
> +"@builddir@/grub-fs-tester" zfs_zstd
> --
> 2.39.5
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000292813063d29c524
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>This patch contains unrelated changes to .gitignore<=
/div><div><br></div><div data-smartmail=3D"gmail_signature">Regards<br>Vlad=
imir &#39;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_qu=
ote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 25=
 ao=C3=BBt 2025, 05:39, Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmai=
l.com">adhamilt@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">Split ZFS ZSTD test into its own test script. Add a chec=
k<br>
to the new test script to see if the zfs utility installed<br>
on the host supports &quot;zstd&quot; compression before running the<br>
test and skip the test if not. It seems at least some zfs-fuse<br>
binaries do not support zstd compression and the current test<br>
will fail in that case. Splitting into a new file will avoid<br>
masking other test failures due to missing zstd support.<br>
<br>
Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" ta=
rget=3D"_blank" rel=3D"noreferrer">adhamilt@gmail.com</a>&gt;<br>
---<br>
=C2=A0.gitignore=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 7 +=
++++++<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 |=C2=A0 6 ++++++<br>
=C2=A0tests/<a href=3D"http://zfs_test.in" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">zfs_test.in</a>=C2=A0 =C2=A0 =C2=A0 |=C2=A0 1 -<br>
=C2=A0tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"noreferrer noreferre=
r" target=3D"_blank">zfs_zstd_test.in</a> | 30 ++++++++++++++++++++++++++++=
++<br>
=C2=A04 files changed, 43 insertions(+), 1 deletion(-)<br>
=C2=A0create mode 100644 tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">zfs_zstd_test.in</a><br>
<br>
diff --git a/.gitignore b/.gitignore<br>
index 524f2e6d0..478202378 100644<br>
--- a/.gitignore<br>
+++ b/.gitignore<br>
@@ -62,6 +62,7 @@ widthspec.bin<br>
=C2=A0/00_header<br>
=C2=A0/10_*<br>
=C2=A0/20_linux_xen<br>
+/25_bli<br>
=C2=A0/30_os-prober<br>
=C2=A0/30_uefi-firmware<br>
=C2=A0/40_custom<br>
@@ -74,6 +75,7 @@ widthspec.bin<br>
=C2=A0/aclocal.m4<br>
=C2=A0/ahci_test<br>
=C2=A0/ascii.h<br>
+/asn1_test<br>
=C2=A0/autom4te.cache/<br>
=C2=A0/btrfs_test<br>
=C2=A0/build-aux/<br>
@@ -180,11 +182,13 @@ widthspec.bin<br>
=C2=A0/grub-script-check.exe<br>
=C2=A0/grub-set-default<br>
=C2=A0/grub-shell<br>
+/grub-shell-luks-tester<br>
=C2=A0/grub-shell-tester<br>
=C2=A0/grub-sparc64-setup<br>
=C2=A0/grub-sparc64-setup.exe<br>
=C2=A0/grub-syslinux2cfg<br>
=C2=A0/grub-syslinux2cfg.exe<br>
+/grub_cmd_cryptomount<br>
=C2=A0/grub_cmd_date<br>
=C2=A0/grub_cmd_echo<br>
=C2=A0/grub_cmd_regexp<br>
@@ -266,6 +270,7 @@ widthspec.bin<br>
=C2=A0/pseries_test<br>
=C2=A0/reiserfs_test<br>
=C2=A0/romfs_test<br>
+/serial_test<br>
=C2=A0/squashfs_test<br>
=C2=A0/stamp-h<br>
=C2=A0/<a href=3D"http://stamp-h.in" rel=3D"noreferrer noreferrer" target=
=3D"_blank">stamp-h.in</a><br>
@@ -276,6 +281,7 @@ widthspec.bin<br>
=C2=A0/test_unset<br>
=C2=A0/tests/syslinux/ubuntu10.04_grub.cfg<br>
=C2=A0/texinfo.tex<br>
+/tpm2_key_protector_test<br>
=C2=A0/udf_test<br>
=C2=A0/uhci_test<br>
=C2=A0/util/bash-completion.d/grub<br>
@@ -283,3 +289,4 @@ widthspec.bin<br>
=C2=A0/xfs_test<br>
=C2=A0/xzcompress_test<br>
=C2=A0/zfs_test<br>
+/zfs_zstd_test<br>
diff --git a/Makefile.util.def b/Makefile.util.def<br>
index 038253b37..703e8c08d 100644<br>
--- a/Makefile.util.def<br>
+++ b/Makefile.util.def<br>
@@ -911,6 +911,12 @@ script =3D {<br>
=C2=A0 =C2=A0common =3D tests/<a href=3D"http://zfs_test.in" rel=3D"norefer=
rer noreferrer" target=3D"_blank">zfs_test.in</a>;<br>
=C2=A0};<br>
<br>
+script =3D {<br>
+=C2=A0 testcase =3D native;<br>
+=C2=A0 name =3D zfs_zstd_test;<br>
+=C2=A0 common =3D tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"norefer=
rer noreferrer" target=3D"_blank">zfs_zstd_test.in</a>;<br>
+};<br>
+<br>
=C2=A0script =3D {<br>
=C2=A0 =C2=A0testcase =3D native;<br>
=C2=A0 =C2=A0name =3D cpio_test;<br>
diff --git a/tests/<a href=3D"http://zfs_test.in" rel=3D"noreferrer norefer=
rer" target=3D"_blank">zfs_test.in</a> b/tests/<a href=3D"http://zfs_test.i=
n" rel=3D"noreferrer noreferrer" target=3D"_blank">zfs_test.in</a><br>
index 0d0a57f7d..58cc25b22 100644<br>
--- a/tests/<a href=3D"http://zfs_test.in" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">zfs_test.in</a><br>
+++ b/tests/<a href=3D"http://zfs_test.in" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">zfs_test.in</a><br>
@@ -19,7 +19,6 @@ fi<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; zfs_lzjb<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; zfs_gzip<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; zfs_zle<br>
-&quot;@builddir@/grub-fs-tester&quot; zfs_zstd<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; zfs_raidz3<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; zfs_raidz2<br>
=C2=A0&quot;@builddir@/grub-fs-tester&quot; zfs_raidz<br>
diff --git a/tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"noreferrer no=
referrer" target=3D"_blank">zfs_zstd_test.in</a> b/tests/<a href=3D"http://=
zfs_zstd_test.in" rel=3D"noreferrer noreferrer" target=3D"_blank">zfs_zstd_=
test.in</a><br>
new file mode 100644<br>
index 000000000..1b8a20212<br>
--- /dev/null<br>
+++ b/tests/<a href=3D"http://zfs_zstd_test.in" rel=3D"noreferrer noreferre=
r" target=3D"_blank">zfs_zstd_test.in</a><br>
@@ -0,0 +1,30 @@<br>
+#!@BUILD_SHEBANG@<br>
+<br>
+set -e<br>
+<br>
+if [ &quot;x$EUID&quot; =3D &quot;x&quot; ] ; then<br>
+=C2=A0 EUID=3D`id -u`<br>
+fi<br>
+<br>
+if [ &quot;$EUID&quot; !=3D 0 ] ; then<br>
+=C2=A0 =C2=A0exit 99<br>
+fi<br>
+<br>
+if ! which zpool &gt;/dev/null 2&gt;&amp;1; then<br>
+=C2=A0 =C2=A0echo &quot;zpool not installed; cannot test zfs.&quot;<br>
+=C2=A0 =C2=A0exit 99<br>
+fi<br>
+<br>
+if ! which zfs &gt;/dev/null 2&gt;&amp;1; then<br>
+=C2=A0 =C2=A0echo &quot;zfs not installed; cannot test zfs.&quot;<br>
+=C2=A0 =C2=A0exit 99<br>
+fi<br>
+<br>
+# If OpenZFS is not installed (only zfs-fuse for example) then<br>
+# skip ZSTD compression testing.<br>
+if ! zfs get 2&gt;&amp;1 | grep -F &quot;compression&quot; | grep -F &quot=
;zstd&quot;; then<br>
+=C2=A0 =C2=A0echo &quot;zfs zstd compression not supported; cannot test zf=
s zstd.&quot;<br>
+=C2=A0 =C2=A0exit 77<br>
+fi<br>
+<br>
+&quot;@builddir@/grub-fs-tester&quot; zfs_zstd<br>
-- <br>
2.39.5<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000292813063d29c524--


--===============0122927432559162551==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0122927432559162551==--

