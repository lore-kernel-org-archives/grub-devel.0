Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJHqI-0008UV-OX
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 12:03:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59846)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3KrsnYQcKCk83r918rFx55x2v.t53x8Bs-uvCv2x4B.58x@flex--maskray.bounces.google.com>)
 id 1mJHqC-0008RW-RX
 for grub-devel@gnu.org; Thu, 26 Aug 2021 12:02:58 -0400
Received: from mail-qk1-x749.google.com ([2607:f8b0:4864:20::749]:50871)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3KrsnYQcKCk83r918rFx55x2v.t53x8Bs-uvCv2x4B.58x@flex--maskray.bounces.google.com>)
 id 1mJHqA-00005R-LO
 for grub-devel@gnu.org; Thu, 26 Aug 2021 12:02:56 -0400
Received: by mail-qk1-x749.google.com with SMTP id
 h7-20020a37b707000000b003fa4d25d9d0so2582352qkf.17
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 09:02:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
 h=date:in-reply-to:message-id:mime-version:references:subject:from:to
 :cc:content-transfer-encoding;
 bh=yhq+hBnlQN3OLL1fnzW2d7m2+g7MeegDkfCeVux8ucc=;
 b=btdFIgv8BkgR90JjwIFzhH8Un6Nez+fp/dWJ8AsUN8zCXo/rpeBwUEmS4CZKTU9Ug8
 Brd07Hfq6YNHUAJvL8hADbE093rCwVTACP1ov2HNnwaD36iWJKjPAozRthu5VVMwbZI3
 PWrDosxhSGwIS97IkDQqwB9oTtK3QkkbTPUz2Yd3gZFwIUFoNatJbuPwRn7/PKNVY8kc
 CaCNIcCBw3QTNcDodsVv909r2B4lh3YyQrAfmYbINFJ9VJrducEeQSMb7S9701ZNowC8
 qGD59xhLWnqSRYj9wNwalUr4IFj1nnW5GjyRUm3UVObADYuVW/xfV6bABtE/+c1hf0sU
 EsnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:in-reply-to:message-id:mime-version
 :references:subject:from:to:cc:content-transfer-encoding;
 bh=yhq+hBnlQN3OLL1fnzW2d7m2+g7MeegDkfCeVux8ucc=;
 b=YR69vWkYwyEvRilz0zwrLq8X1vh16nEqjopFd1j/KbY4kpd1t5dHTaosTBhdSWxc0L
 a8TtZWEudnwngdtfH7LlH3GU0htPVV63dKDfxH/YhjoWxGWrEznhXya8rjxHAIwCRiL9
 e/NxnDwfY4qI+6qcycE/oYL8mlq4Gv2SGvMKjDV6cr2yTL9HSkRuQIKGEC/3v0udUCpA
 UDI/JEi7jWhA25cJ8MkezBlBYujNZd4nqc3rsial1D9J/TsFFC2446zD1d9klImOyUEG
 fsJmpOQPub6t6tTaC4RMlwXI+V6y81xd2dUYR60v+RQhEb1xiJcEGOnh9/7StxY4KZLj
 9ewg==
X-Gm-Message-State: AOAM5325tLCdgzxhvFnmKaV/N2DFk4+bvbrasTfI90TinehlhDFI2jkM
 /zqIXK5KGYiU5oJcRnDTDEf30PfisKXQcKZYd229UbEyHqPkfKkJ3zqUV5UO1wX97Zc+hmYYxBa
 tZs8xVOnjhhjA8S+8EyUPBkLD3Y4tRYejay+XNxlOz6nPThrt8XbV1LB0lRI=
X-Google-Smtp-Source: ABdhPJxbdhgEHlK+nrpGOhLOPI7DYxWt0o0qfiVrCEYeM5tdv2dsHJugH3xtkDHPbFPuy6ABWi41bKuCO02y
X-Received: from maskray1.svl.corp.google.com
 ([2620:15c:2ce:200:15b4:cfcb:3ed7:d7d2])
 (user=maskray job=sendgmr) by 2002:a0c:ef4b:: with SMTP id
 t11mr1632219qvs.57.1629993770356; Thu, 26 Aug 2021 09:02:50 -0700 (PDT)
Date: Thu, 26 Aug 2021 09:02:31 -0700
In-Reply-To: <20210826160232.1189046-1-maskray@google.com>
Message-Id: <20210826160232.1189046-2-maskray@google.com>
Mime-Version: 1.0
References: <20210826160232.1189046-1-maskray@google.com>
Subject: [PATCH v3 1/2] configure: Remove obsoleted -malign-{jumps, loops,
 functions}
From: Fangrui Song <maskray@google.com>
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Alex Burmashev <alexander.burmashev@oracle.com>, 
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Fangrui Song <maskray@google.com>, Paul Menzel <pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::749;
 envelope-from=3KrsnYQcKCk83r918rFx55x2v.t53x8Bs-uvCv2x4B.58x@flex--maskray.bounces.google.com;
 helo=mail-qk1-x749.google.com
X-Spam_score_int: -95
X-Spam_score: -9.6
X-Spam_bar: ---------
X-Spam_report: (-9.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 26 Aug 2021 16:02:58 -0000

GCC warns `cc1: warning: =E2=80=98-malign-loops=E2=80=99 is obsolete, use =
=E2=80=98-falign-loops=E2=80=99`.
Clang silently ignores -malign-{jumps,loops,functions}.

The preferred -falign-* forms have been supported since GCC 3.2, so just
remove -malign-{jumps,loops,functions}.

Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
Signed-off-by: Fangrui Song <maskray@google.com>
---
 configure.ac | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/configure.ac b/configure.ac
index bee28dbeb..9a12151bd 100644
--- a/configure.ac
+++ b/configure.ac
@@ -805,17 +805,8 @@ if test "x$target_cpu" =3D xi386; then
 	[grub_cv_cc_falign_loop=3Dno])
   ])
=20
-  AC_CACHE_CHECK([whether -malign-loops works], [grub_cv_cc_malign_loop], =
[
-    CFLAGS=3D"$TARGET_CFLAGS -malign-loops=3D1 -Werror"
-    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
-        [grub_cv_cc_malign_loop=3Dyes],
-	[grub_cv_cc_malign_loop=3Dno])
-  ])
-
   if test "x$grub_cv_cc_falign_loop" =3D xyes; then
     TARGET_CFLAGS=3D"$TARGET_CFLAGS -falign-jumps=3D1 -falign-loops=3D1 -f=
align-functions=3D1"
-  elif test "x$grub_cv_cc_malign_loop" =3D xyes; then
-    TARGET_CFLAGS=3D"$TARGET_CFLAGS -malign-jumps=3D1 -malign-loops=3D1 -m=
align-functions=3D1"
   fi
 fi
=20
--=20
2.33.0.rc2.250.ged5fa647cd-goog


