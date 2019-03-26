Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8mni-0003yl-6F
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 10:11:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56649)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8mne-0003ws-1d
	for grub-devel@gnu.org; Tue, 26 Mar 2019 10:11:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8mna-0005cJ-IG
	for grub-devel@gnu.org; Tue, 26 Mar 2019 10:11:34 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:39558)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8mna-0005bw-1h
	for grub-devel@gnu.org; Tue, 26 Mar 2019 10:11:30 -0400
Received: by mail-ed1-x542.google.com with SMTP id p20so10409075eds.6
	for <grub-devel@gnu.org>; Tue, 26 Mar 2019 07:11:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=ch02RW31/S9raFCuNmanlzIkOTkUnyjYioNn0Y9oVWc=;
	b=eWTtCjNtVn6DfYGdbFIbyjry33ubqscmTYRtBnLNTYONy4SsAmhoxwqVJm5+AWClqp
	gluM3g7DnWbG1saBU4IcHOOJ6ADd5TXRRvRCL6qfo2jog+YcOklJ9auxK+q3f4Ne3SiE
	Bp/GBCbtEh42v4uInDmimyIBvACjiSH9P5ZOvZauvqn9bx8lxtb54sEdJifQRpyLONVU
	80hD1se3jw4UWEkDitX+v8bJfSjkOfEtRkK2RKlR/u8inf9tbKVC528YxwxCgGLOZOHv
	/XVZkxPxOnHc/KWzWoEC8RytJIguxo0k8sOXMrJgmLsWTnpBk6dENBk4EOMbF3buKSDi
	aXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=ch02RW31/S9raFCuNmanlzIkOTkUnyjYioNn0Y9oVWc=;
	b=CVITeq0AiJOvt0Eq68+jZWUyTBRaL3dEwhQom7qf5/v+0oW8/+d7UZawOu1khu+Hdi
	R9WpHnX9E4ZjyOpid7cETkEFDncrbp4eWzw083kMl01mjcxMalM42l4dfUruuPdktiX2
	zvPVBej2HHudb6Y4tbRiF1Kec/glSlmMOdISBLMfGkRm7b4hEFz1kK6MyaPQiQKtGn4C
	rGgohR1WSb8pN9nqT83BCqP6t4qEuryWn1gqi0soJ/kAZVy1ER8tNzx06CuVG10IEeRO
	AIRyLCio7T2yHc8NgNt0tT9dORAThLhcpC541FUe64Itwv/T4WV0xeZSf4qcd9aQ9BWT
	jtew==
X-Gm-Message-State: APjAAAXFzieHrlG3xJZWVuVTaa2wjp82Y5JQ1aGDHJHQAlOWhUpvOKoa
	RV6ilc2ozKTS57V1Fu3JfmofD4tenP1nevz+gBFGq9bR9yLlCg==
X-Google-Smtp-Source: APXvYqxyxtR5cP4akmLbDM47l3woX/TVxDcO5N1hap7R8X0LDH7jwI/Ihe+BSYwaAT1imMtarMzBbUyiAYPSew3M9NQ=
X-Received: by 2002:a17:906:90d:: with SMTP id
	i13mr17560316ejd.48.1553609488206; 
	Tue, 26 Mar 2019 07:11:28 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 26 Mar 2019 15:11:16 +0100
Message-ID: <CAEaD8JM0hX6=4+xDGnRt5PW0yA8=59LDnaGHSedOMhqi_aeosQ@mail.gmail.com>
Subject: [PATCH] Pair -Qn with -Qunused-arguments.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Tue, 26 Mar 2019 14:11:37 -0000

From fb3c8789bba1ef744acf950b0a36345d9d04e2e6 Mon Sep 17 00:00:00 2001
From: Vladimir Serbinenko <phcoder@google.com>
Date: Mon, 25 Mar 2019 17:43:18 +0100
Subject: [PATCH] Pair -Qn with -Qunused-arguments.

When assembling module wirh clang -Qn ends up on command line but later ignored
To avoid it breaking the compile, add -Qunused-arguments.

Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
---
 configure.ac | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/configure.ac b/configure.ac
index 2f53a5683..8578d01b7 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1228,12 +1228,12 @@ if test "x$target_cpu" = xarm; then
 fi

 AC_CACHE_CHECK([whether option -Qn works], grub_cv_target_cc_qn, [
-  CFLAGS="$TARGET_CFLAGS -Qn -Werror"
+  CFLAGS="$TARGET_CFLAGS -Qn -Qunused-arguments -Werror"
   AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
      [grub_cv_target_cc_qn=yes],
      [grub_cv_target_cc_qn=no])])
 if test "x$grub_cv_target_cc_qn" = xyes; then
-  TARGET_CFLAGS="$TARGET_CFLAGS -Qn"
+  TARGET_CFLAGS="$TARGET_CFLAGS -Qn -Qunused-arguments"
 fi

 #
-- 
2.11.0


-- 
Regards
Vladimir 'phcoder' Serbinenko

