Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UO4r3-0002wt-7L
	for mharc-grub-devel@gnu.org; Fri, 05 Apr 2013 07:30:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44272)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO4qv-0002wA-MV
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:30:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO4qq-0003nY-Pp
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:30:41 -0400
Received: from mail-la0-x236.google.com ([2a00:1450:4010:c03::236]:52779)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UO4qq-0003nM-IY
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:30:36 -0400
Received: by mail-la0-f54.google.com with SMTP id gw10so3309120lab.41
	for <grub-devel@gnu.org>; Fri, 05 Apr 2013 04:30:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:from:to:subject:date:message-id:x-mailer;
	bh=GNaWx8flEUb3Uhr96UoeZF2a7SDa1ygYWTjgiSN5ujs=;
	b=Ma4l4p4n8CTIP6aJM/pNpXFU88NysFhdwUFTLuxiRC/z+mQTiJwdRtRV/fjF9byo6J
	3VwufXrxKqjr7yAaD088LF0Oc76+hJUQLsx8mMI7DZvcXvEUa6bgUcliTH7clZBnZ9NZ
	mbGRdHwYJAt4XIhLmX27CbvdTUkBZbwIqWSYOqSBGcLTZ0YITv2EIls8unxblGm3jxSZ
	p7AgJU5HxudGVfUfYYG1DA2LfQoMnd45WRN3CTjti16+It8zm5w315ySP1ejQsQqwqkR
	bKs8Bfz0iN5q9TeW/ljB/QzXwpA7WNNCu8g9C8NP5TRS+GcGtHCWKt0jiSxXrF65E3ZG
	xQNQ==
X-Received: by 10.112.150.4 with SMTP id ue4mr5834284lbb.28.1365161435542;
	Fri, 05 Apr 2013 04:30:35 -0700 (PDT)
Received: from localhost.localdomain ([94.29.72.160])
	by mx.google.com with ESMTPS id t20sm5335070lbi.5.2013.04.05.04.30.34
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 05 Apr 2013 04:30:35 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] make autogen.sh work on tardist again
Date: Fri,  5 Apr 2013 15:30:28 +0400
Message-Id: <1365161428-8455-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 05 Apr 2013 11:30:47 -0000

bor@opensuse:~/build/grub/foo/grub-2.00> ./autogen.sh 
Importing unicode...
Importing libgcrypt...
WARNING: grub-core/lib/libgcrypt-grub already exists
WARNING: grub-core/lib/libgcrypt-grub/cipher already exists
WARNING: grub-core/lib/libgcrypt-grub/mpi already exists
WARNING: grub-core/lib/libgcrypt-grub/src already exists
./autogen.sh: line 16: grub-core/lib/libgcrypt/src/gcrypt.h.in: ??? ?????? ????? ??? ????????
bor@opensuse:~/build/grub/foo/grub-2.00> cp ~/src/grub/grub-core/lib/libgcrypt/src/gcrypt.h.in grub-core/lib/libgcrypt/src/gcrypt.h.in
bor@opensuse:~/build/grub/foo/grub-2.00> ./autogen.sh Importing unicode...
Importing libgcrypt...
WARNING: grub-core/lib/libgcrypt-grub already exists
WARNING: grub-core/lib/libgcrypt-grub/cipher already exists
WARNING: grub-core/lib/libgcrypt-grub/mpi already exists
WARNING: grub-core/lib/libgcrypt-grub/src already exists
sed: ?????????? ??????? ???? util/import_gcrypth.sed: ??? ?????? ????? ??? ????????

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 conf/Makefile.extra-dist | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index c862206..2e36500 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -31,11 +31,13 @@ EXTRA_DIST += $(shell find $(top_srcdir)/include -name '*.h')
 EXTRA_DIST += $(shell find $(top_srcdir)/grub-core/lib -name '*.h')
 EXTRA_DIST += $(shell find $(top_srcdir)/grub-core/gnulib -name '*.h')
 EXTRA_DIST += grub-core/efiemu/runtime/config.h
+EXTRA_DIST += grub-core/lib/libgcrypt/src/gcrypt.h.in
 
 EXTRA_DIST += grub-core/lib/LzmaDec.c
 
 EXTRA_DIST += BUGS
 EXTRA_DIST += util/i386/efi/grub-dumpdevtree
+EXTRA_DIST += util/import_gcrypth.sed
 
 EXTRA_DIST += m4/gnulib-cache.m4
 EXTRA_DIST += m4/glibc2.m4
-- 
tg: (28877a0..) u/fix-autogen-crypto (depends on: master)

