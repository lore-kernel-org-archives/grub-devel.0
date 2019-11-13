Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iUsbt-0003Rr-BA
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2019 08:23:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43219)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iUsbr-0003RZ-8W
 for grub-devel@gnu.org; Wed, 13 Nov 2019 08:23:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iUsbq-0003lu-3S
 for grub-devel@gnu.org; Wed, 13 Nov 2019 08:22:59 -0500
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:36139)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iUsbp-0003lT-GE
 for grub-devel@gnu.org; Wed, 13 Nov 2019 08:22:58 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 6ECA955E;
 Wed, 13 Nov 2019 08:22:56 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Wed, 13 Nov 2019 08:22:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=s2V9iQ1+pJUYA
 FMhoVWbY2YLei9ila2Irdk1sgvpH0E=; b=1TlzBNYbqO1k6bnGPcXsRRXDMWGXM
 GgSEf+gVdBVsy0qIamjUZXJMeRCro3OBjYNxicNssY3dcDb7xw2UipWM6s3qTqp1
 MGIEYbeQ/rFdkZOtenYctvjiHIRxxG3wWCoC2grtcJZKzn/AnhK/43dgR4W8/2X7
 tBloEPHkCGk922pXBUxGaqjSfQ9bSCSGKQpaUwiddEcmeGN8+vwpathJQfSXaFeU
 oSrfd+Bx+U8J720ylMqkbQrefYHcUo00rXEeW7hBzUfHAGDXSrnk0jw9k8PC5rCH
 dwuz+R52Tv1pXlI0zqN1TQuTa2N44exux/QFXzIh1QH1cF2dNJ+wLX75A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=s2V9iQ1+pJUYAFMhoVWbY2YLei9ila2Irdk1sgvpH0E=; b=K0e6BXUd
 gE7m5J/Sk3uupfzMsXp1K4rTK9G6NTHCZRiEsq5DqtUMDpf6ThlHkYbJIj6/xoc1
 MUvSJbGiuC/a7B+PN0S7neZqvJrrd4RFZbOTkd4G3eiSijclDnafYcPinJ1X/8vQ
 zFqFBjhMLUVVBtbkCiWd/QcEBq8OLSLtRCTeMoULSYlx82LzVahnCLLGEOFJLMVr
 TcgzhY6FqSe/iFXDRrhwhHTqXX2JY9FzZcogt0bPVyv2vM4J2IvFXGmQFqmuu8Gk
 176G8HB1IMcbVg2UL7q/MyScg4wQmCaLSHvJJW50GjSpXA0ujxt1OFuSZ2L4NcgM
 9YQPPu0SIODGWw==
X-ME-Sender: <xms:rwPMXavP1UadLLUi8qnahcBieyBCVyEuoRFxkflE_sxvFa9khe-9Wg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedrudefuddgheefucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrddufe
 drvdehtddrudegheenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimhen
 ucevlhhushhtvghrufhiiigvpedt
X-ME-Proxy: <xmx:rwPMXW9lOLXnOKujKECkjTrIXmH0OR9TVvniQKpB8Xc1wBgL5YglbA>
 <xmx:rwPMXb0AHSInHIXjTM2NufVFx19eHsY47T2TqtyPBQvL-6DWTeioDQ>
 <xmx:rwPMXTQo8HiC-Hv0qox1Wc-Baqthxs-fuBe7HZmr2ofEjgIouKBgyg>
 <xmx:sAPMXaYLBm3v6awjHM8XWhqT-MzExAl-q5GYfGJc1FQULy-cQCLO0g>
Received: from NSJAIL (x4d0dfa91.dyn.telefonica.de [77.13.250.145])
 by mail.messagingengine.com (Postfix) with ESMTPA id E5D5B8005A;
 Wed, 13 Nov 2019 08:22:54 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by NSJAIL (OpenSMTPD) with ESMTPSA id 5266138e
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 13 Nov 2019 13:22:51 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Max Tottenham <mtottenh@akamai.com>,
 Daniel Kiper <dkiper@net-space.pl>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 3/6] bootstrap: Add gnulib's base64 module
Date: Wed, 13 Nov 2019 14:22:35 +0100
Message-Id: <461696fe7e3c9c016d34d3a15cb03fe7de504dc8.1573651222.git.ps@pks.im>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <cover.1573651222.git.ps@pks.im>
References: <cover.1572717208.git.ps@pks.im> <cover.1573651222.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.21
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
X-List-Received-Date: Wed, 13 Nov 2019 13:23:00 -0000

The upcoming support for LUKS2 disc encryption requires us to include a
parser for base64-encoded data, as it is used to represent salts and
digests. As gnulib already has code to decode such data, we can just
add it to the boostrapping configuration in order to make it available
in GRUB.

The gnulib module makes use of booleans via the <stdbool.h> header. As
GRUB does not provide any POSIX wrapper header for this, but instead
implements support for `bool` in <sys/types.h>, we need to patch
base64.h to not use <stdbool.h> anymore. We unfortunately cannot include
<sys/types.h> instead, as it would then use gnulib's internal header
while compiling the gnulib object but our own <sys/types.h> when
including it in a GRUB module. Because of this, the patch replaces the
include with a direct typedef.

A second fix is required to make available `_GL_ATTRIBUTE_CONST`, which
is provided by the configure script. As "base64.h" does not include
<config.h>, it is thus not available and results in a compile error.
This is fixed by adding an include of <config-util.h>.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 bootstrap.conf                                |  3 ++-
 conf/Makefile.extra-dist                      |  1 +
 grub-core/lib/gnulib-patches/fix-base64.patch | 23 +++++++++++++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 grub-core/lib/gnulib-patches/fix-base64.patch

diff --git a/bootstrap.conf b/bootstrap.conf
index 988dda099..22b908f36 100644
--- a/bootstrap.conf
+++ b/bootstrap.conf
@@ -23,6 +23,7 @@ GNULIB_REVISION=d271f868a8df9bbec29049d01e056481b7a1a263
 # directly.
 gnulib_modules="
   argp
+  base64
   error
   fnmatch
   getdelim
@@ -78,7 +79,7 @@ cp -a INSTALL INSTALL.grub
 
 bootstrap_post_import_hook () {
   set -e
-  for patchname in fix-null-deref fix-width no-abort; do
+  for patchname in fix-base64 fix-null-deref fix-width no-abort; do
     patch -d grub-core/lib/gnulib -p2 \
       < "grub-core/lib/gnulib-patches/$patchname.patch"
   done
diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index 46c4e95e2..32b217853 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -28,6 +28,7 @@ EXTRA_DIST += grub-core/gensymlist.sh
 EXTRA_DIST += grub-core/genemuinit.sh
 EXTRA_DIST += grub-core/genemuinitheader.sh
 
+EXTRA_DIST += grub-core/lib/gnulib-patches/fix-base64.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-deref.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/no-abort.patch
diff --git a/grub-core/lib/gnulib-patches/fix-base64.patch b/grub-core/lib/gnulib-patches/fix-base64.patch
new file mode 100644
index 000000000..e075b6fab
--- /dev/null
+++ b/grub-core/lib/gnulib-patches/fix-base64.patch
@@ -0,0 +1,23 @@
+diff --git a/lib/base64.h b/lib/base64.h
+index 9cd0183b8..a2aaa2d4a 100644
+--- a/lib/base64.h
++++ b/lib/base64.h
+@@ -18,11 +18,16 @@
+ #ifndef BASE64_H
+ # define BASE64_H
+ 
++/* Get _GL_ATTRIBUTE_CONST */
++# include <config-util.h>
++
+ /* Get size_t. */
+ # include <stddef.h>
+ 
+-/* Get bool. */
+-# include <stdbool.h>
++#ifndef GRUB_POSIX_BOOL_DEFINED
++typedef enum { false = 0, true = 1 } bool;
++#define GRUB_POSIX_BOOL_DEFINED 1
++#endif
+ 
+ # ifdef __cplusplus
+ extern "C" {
-- 
2.24.0


