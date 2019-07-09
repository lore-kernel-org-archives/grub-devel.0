Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hksQp-000344-OJ
	for mharc-grub-devel@gnu.org; Tue, 09 Jul 2019 11:53:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51881)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hksQn-0002ys-6V
 for grub-devel@gnu.org; Tue, 09 Jul 2019 11:53:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hksQl-0001Y3-3v
 for grub-devel@gnu.org; Tue, 09 Jul 2019 11:53:25 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535]:44298)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hksQj-0001LA-4G
 for grub-devel@gnu.org; Tue, 09 Jul 2019 11:53:21 -0400
Received: by mail-ed1-x535.google.com with SMTP id k8so18240664edr.11
 for <grub-devel@gnu.org>; Tue, 09 Jul 2019 08:53:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=LARESRFOe7HCK1k2oJo4bAWX4oSEgYRk+lYwPocPjr0=;
 b=gMnu7H7qjY3XWSyNcQiYxNR//zHUz/btGRqwkj78ENltRc5Iieylu85esrLeyNHoZf
 KwNxkGEU6g5g7ijNff4JugF/hZBwJZ8jB/iY0yGfxpCZQQpq/E6Xk55udArvuAQpwoBV
 /OSaWWjcvQ3rbcEw5nldyVkwjX4Rj8Zzg43Kkk050fOYhOzEh48zse+touOrcZL3zNUY
 WFcbKxUumNARa5sF1gqZvc1zdIlmVhfe7JQn/GZL2ojJxD6M0vd1wNoSty7odWPLy8cj
 HuUm7v8gm3bGZBwWtaZtKUn9pJZ5BqeHuoFiW1ldz8Cz55Vap4a1Q2hKdZiguu6t4Jpz
 +QRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=LARESRFOe7HCK1k2oJo4bAWX4oSEgYRk+lYwPocPjr0=;
 b=MQL5q8En+AnIWiCkx4CQJzZkijMG25AMz2uf6RctVe73eRyVZoLPRnhRdPkNvciR6Q
 xFiPY3fJ6zmPGKpyOns4RkcNlzMk8tTbck5XJfuIOrjDM5UgWF4YJrgi95TthJEyMRuW
 c+ue8jaFLW9ermfarH4JQ0KC4IA6daFDug3f4Jq0GPaPsh+rHz/KfaElCQqMS3xtq0rs
 pF9IDHTuz/dxiMJnypZpWxnXaDBWmzWxm5E/O/yUNAjCcMEUos0QjdmgsJ2FqgVsOfZx
 p92/Iz5UqZN4aiyNifiAoPHkoQVIgHDbGkwASI3g5RiKmZC6AAb8z+ujuT52j82h9XBW
 +62Q==
X-Gm-Message-State: APjAAAW5UdljrnSAtWJnqSiN7/kgNYXtOKvNuS0ZGpuuRQIQhX1JKYGz
 i1sYFHG1W1uS7jW256jvyIspOAkpxUCgVdAqM0a/zbFd
X-Google-Smtp-Source: APXvYqxDk35y9xuJrZgU8MCY1+U1kXrJi99AqBYid3Cj/4TUWgZBXITzhYTp9HD+CGSDSYCh1t55ZiOfxuV9886mRzE=
X-Received: by 2002:a50:8a04:: with SMTP id i4mr26223295edi.301.1562687589923; 
 Tue, 09 Jul 2019 08:53:09 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 9 Jul 2019 17:52:58 +0200
Message-ID: <CAEaD8JNFYADo-gxoEbE0XuhPTnJ=T6N-WxZKGp2XLOTDc4b5kA@mail.gmail.com>
Subject: [PATCH] configure: Add -fno-ident when available
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::535
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Jul 2019 15:53:26 -0000

On mingw i386-pc without this option mingw generates a
rdata$zzz symbol that is page-aligned and hence lzma_decompress no
longer fits in its allocated space.
With mingw this also saves a bit of space in modules
On other platforms we should already strip this, so no effect
---
 configure.ac | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/configure.ac b/configure.ac
index 7656f2434..a86951b90 100644
--- a/configure.ac
+++ b/configure.ac
@@ -999,6 +999,29 @@ if test "x$grub_cv_cc_fno_unwind_tables" = xyes; then
   TARGET_CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
 fi

+# Do not generate .ident sections
+AC_CACHE_CHECK([whether -fno-ident works], [grub_cv_cc_fno_ident], [
+  CFLAGS="$TARGET_CFLAGS -fno-ident"
+  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
+      [grub_cv_cc_fno_ident=yes],
+      [grub_cv_cc_fno_ident=no])
+])
+
+if test "x$grub_cv_cc_fno_ident" = xyes; then
+  TARGET_CFLAGS="$TARGET_CFLAGS -fno-ident"
+fi
+
+AC_CACHE_CHECK([whether -fno-unwind-tables works],
[grub_cv_cc_fno_unwind_tables], [
+  CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
+  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
+      [grub_cv_cc_fno_unwind_tables=yes],
+      [grub_cv_cc_fno_unwind_tables=no])
+])
+
+if test "x$grub_cv_cc_fno_unwind_tables" = xyes; then
+  TARGET_CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
+fi
+

 CFLAGS="$TARGET_CFLAGS"

-- 
2.11.0


-- 
Regards
Vladimir 'phcoder' Serbinenko

