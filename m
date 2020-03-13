Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCpoK-00045O-9O
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 15:17:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43642)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jCpoH-00042d-JX
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:17:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jCpoF-0005R5-Gl
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:17:29 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:47002
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jCpoF-0005Ok-Cb
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:17:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584127047;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=YkZThtGw72dPP+BKlD54044tKwaQmlqUxyfXVlHIp48=;
 b=iM4+OmL94CW7Y4gzJvHdoAuV6JDcXaslpEks3gYEkBzByOztGhYg+lvJ0t4w8FeEg5RvyA
 qgxiUDvbn3dsHAoiNKd2jcw4/lqt0haOhbZOljVHx8Tx0O03/u6LHxReJ6JU/MYAF2uouB
 7wwHSsC2oy/S2ayY6yp//dO0i+OPVlo=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-392-6qmd_YjgNOi4fvIOHMmMsQ-1; Fri, 13 Mar 2020 15:17:23 -0400
X-MC-Unique: 6qmd_YjgNOi4fvIOHMmMsQ-1
Received: by mail-wr1-f71.google.com with SMTP id 94so73460wrr.3
 for <grub-devel@gnu.org>; Fri, 13 Mar 2020 12:17:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=NsTzrE2+mLRxmNYQjfYXYYvVTFDf83FH9IGB3PPMIlk=;
 b=SijjHlxPyYoujkmR+Bi7+B5gNQlgCM9hIMz9w3LGghiL8cbrjaQjqTn/Fo0OHp8xGM
 P9iTyiWToG0UqfxLW1bZr4w6lDo2F2bkVVByGVOs9/IM+/61GdRX9G8tf/nx2meg12RF
 QfDBAC1RTPxyyGHQmfRejKl7vwqFaDh9eQvYl2ZW37h21uEAk/AiZfwjEYs+P4MhqsJ/
 ImC+MZUhj2Gc7g7fDTa+WKEiFmepyxq5anFGRkWrqDtUjUgRoCwhv5BIsuMzceC5X5wz
 /NZmEoIggsNcuCiZrMnTsaBVU5TUhLuUUnnIHiNnmKMyqHg/4e85MIUkpuE7PVQBlS7k
 MwGg==
X-Gm-Message-State: ANhLgQ2N/5CTluLPwTl/i2dyJ2ylOQc05DNkgGCmYl5CK6gplVmK0OFw
 wYJJOPhr/HFzHDFCC7BLr2ZY0fvhtm80m4zuPToGI6hayzeisCSYgfndA8GdQCBUNLfpvU1heqO
 C3KbbO28Aum8=
X-Received: by 2002:a1c:b686:: with SMTP id g128mr7399400wmf.75.1584127041828; 
 Fri, 13 Mar 2020 12:17:21 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vsw8n8TI1bqzqCp1BFuPEOwP+edvN6YZVy74iP7kkVTMWhSolaHkPiTfwZoINVFtPADNCEwqA==
X-Received: by 2002:a1c:b686:: with SMTP id g128mr7399383wmf.75.1584127041556; 
 Fri, 13 Mar 2020 12:17:21 -0700 (PDT)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 y80sm1044555wmc.45.2020.03.13.12.17.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Mar 2020 12:17:21 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 10/10] module-verifier: make it possible to run checkers on
 grub-module-verifierxx.c
Date: Fri, 13 Mar 2020 20:17:17 +0100
Message-Id: <20200313191717.829225-1-javierm@redhat.com>
X-Mailer: git-send-email 2.24.1
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.120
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
X-List-Received-Date: Fri, 13 Mar 2020 19:17:30 -0000

From: Peter Jones <pjones@redhat.com>

This makes it so you can treat grub-module-verifierxx.c as a file you can
build directly, so syntax checkers like vim's "syntastic" plugin, which use=
s
"gcc -x c -fsyntax-only" to build it, will work.

One still has to do whatever setup is required to make it pick the right
include dirs, which -W options we use, etc., but this makes it so you can d=
o
the checking on the file you're editing, rather than on a different file.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

---

 util/grub-module-verifier32.c | 2 ++
 util/grub-module-verifier64.c | 2 ++
 util/grub-module-verifierXX.c | 9 +++++++++
 3 files changed, 13 insertions(+)

diff --git a/util/grub-module-verifier32.c b/util/grub-module-verifier32.c
index 257229f8f08..ba7d41aafea 100644
--- a/util/grub-module-verifier32.c
+++ b/util/grub-module-verifier32.c
@@ -1,2 +1,4 @@
 #define MODULEVERIFIER_ELF32 1
+#ifndef GRUB_MODULE_VERIFIERXX
 #include "grub-module-verifierXX.c"
+#endif
diff --git a/util/grub-module-verifier64.c b/util/grub-module-verifier64.c
index 4db6b4bedd1..fc23ef800b3 100644
--- a/util/grub-module-verifier64.c
+++ b/util/grub-module-verifier64.c
@@ -1,2 +1,4 @@
 #define MODULEVERIFIER_ELF64 1
+#ifndef GRUB_MODULE_VERIFIERXX
 #include "grub-module-verifierXX.c"
+#endif
diff --git a/util/grub-module-verifierXX.c b/util/grub-module-verifierXX.c
index ceb24309aec..a98e2f9b1ac 100644
--- a/util/grub-module-verifierXX.c
+++ b/util/grub-module-verifierXX.c
@@ -1,3 +1,12 @@
+#define GRUB_MODULE_VERIFIERXX
+#if !defined(MODULEVERIFIER_ELF32) && !defined(MODULEVERIFIER_ELF64)
+#if __SIZEOF_POINTER__ =3D=3D 8
+#include "grub-module-verifier64.c"
+#else
+#include "grub-module-verifier32.c"
+#endif
+#endif
+
 #include <string.h>
=20
 #include <grub/elf.h>
--=20
2.24.1


