Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAcJY-0004Qj-5S
	for mharc-grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44119)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jAcJU-0004I6-4m
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jAcJQ-0003DS-LZ
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:32 -0500
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:54767)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jAcJQ-00038J-9E
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:28 -0500
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id AE3D052C;
 Sat,  7 Mar 2020 11:28:24 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sat, 07 Mar 2020 11:28:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=33IVrefP7Kpc7
 L+aIPT8E2bJoO1exvYZX7Xi9YcFGZs=; b=YZ/nPH57Tk9pnuJtVmMm+6epp1NFz
 G0rihKlz+BjXOmRI8iE626XrJgef+4Sw6FcKb1freN0hCV7uR+fSJZa6QHwi+jAs
 1Iv6wTiBXouXmhSyg3WiSwzMimnzBuHMMEl4kguJN8VCabfsPnxC8NVOR3V2sJp9
 61ESZLAa8P3pqZ1eaq1qbdHGLHZwrrK4Gaf/19jFcAdN9dzX0sSXpMsfuVG4iHAn
 ZDW1SlOe5TIpJ0HKqDMPnrJ3WcgH7OnbqWMPhxAAT6/Sh5pVbi2QpBdzFzXD0rIw
 3U3Axal3qopD6UUNkNktdroXZ3KwrgY5Ll4X+EywJTVCADKhRC5T8hJQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=33IVrefP7Kpc7L+aIPT8E2bJoO1exvYZX7Xi9YcFGZs=; b=gKpnTYKk
 66dHiRwedH45IZlXstmNtFS+Ubm4eryKCaqIY+k3AA55k2MrhqOxBRTbJTwWrNzc
 z2xFcGd74f2k1TazdFEwwKVivgDEKn8QBi3AIqsdID88anDl8CaT5DrITdW/e4NR
 r9MtFxJOYGikIAyI9KTp7DmN7bQKPEBFK8eTtOCvClPCbc/kfXQwlc0BP79dmlYU
 wEcLDiS5MADHeCbCEwKl1rL81YHlVMoL2/LP4UhZtkqcvytQeeaUVopLiii1YLhC
 oTo5nw2Fjx4o99yjQMnI7rLgmuUR6sHaOg5PllWQyCcICkDCYTVhdPNlX9SD00qU
 0Kqw2muya6R6tg==
X-ME-Sender: <xms:qMtjXuLmqF9ske2dpLtNc6tHj_jGzhaNcSil8hD7UsRl3AkiCe_6EA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddugedgleduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrddule
 durddvhedvrddugeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:qMtjXjo9n8jIeSiY1IOhbhQjIu1fE6wPszsS1MjYJZl6Oued1O_j2w>
 <xmx:qMtjXhUhDdihaj-VJdPk-JcHE6i5BxkgMRq3cnb1qd10YWKsCLPYzQ>
 <xmx:qMtjXo1BI0b0cPAQEuM32D1Oc7Te1z5bj1xHu3ZGJ3Skomh49ejXmw>
 <xmx:qMtjXpiNPg2KIyIIPtv8Mq0Ig4gED86gf-F4GhcFQSGXrwekDrXe7g>
Received: from vm-mail (x4dbffc0e.dyn.telefonica.de [77.191.252.14])
 by mail.messagingengine.com (Postfix) with ESMTPA id 85796328005D;
 Sat,  7 Mar 2020 11:28:23 -0500 (EST)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id 9f77864c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sat, 7 Mar 2020 16:28:22 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Olaf Hering <olaf@aepfle.de>,
 Paul Menzel <pmenzel@molgen.mpg.de>, Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH 1/2] build: Fix option to explicitly disable memory debugging
Date: Sat,  7 Mar 2020 17:29:08 +0100
Message-Id: <ac2ba1a933732086633927f7423002c928d7adff.1583584285.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1583584285.git.ps@pks.im>
References: <cover.1583584285.git.ps@pks.im>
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
X-List-Received-Date: Sat, 07 Mar 2020 16:28:34 -0000

The memory management system supports a debug mode that can be enabled
at build time by passing "--enable-mm-debug" to the configure script.
Passing the option will cause us define MM_DEBUG as expected, but in
fact the reverse option "--disable-mm-deubg" will do the exact same
thing and also set up the define. This currently causes the build of
"lib/gnulib/base64.c" to fail as it tries to use `grub_debug_malloc()`
and `grub_debug_free()` even though both symbols aren't defined.

Seemingly, `AC_ARG_ENABLE()` will always execute the third argument if
either the positive or negative option was passed. Let's thus fix the
issue by moving the call to`AC_DEFINE()` into an explicit `if test
$xenable_mm_debug` block, similar to how other defines work.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 configure.ac | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/configure.ac b/configure.ac
index f19489418..9eeec2d76 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1448,9 +1448,11 @@ LIBS="$tmp_LIBS"
 # Memory manager debugging.
 AC_ARG_ENABLE([mm-debug],
 	      AS_HELP_STRING([--enable-mm-debug],
-                             [include memory manager debugging]),
-              [AC_DEFINE([MM_DEBUG], [1],
-                         [Define to 1 if you enable memory manager debugging.])])
+                             [include memory manager debugging]))
+if test x$enable_mm_debug = xyes; then
+    AC_DEFINE([MM_DEBUG], [1],
+            [Define to 1 if you enable memory manager debugging.])
+fi
 
 AC_ARG_ENABLE([cache-stats],
 	      AS_HELP_STRING([--enable-cache-stats],
-- 
2.25.1


