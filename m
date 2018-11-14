Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN0qz-0000lK-RS
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41179)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qw-0000jY-Ie
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qs-0004r2-4y
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:30 -0500
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:36902)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gN0qq-0004pq-Ib
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:26 -0500
Received: by mail-wm1-x343.google.com with SMTP id p2-v6so15744959wmc.2
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 11:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=q1pSPo5xkjiiyDB6pmm9a5o33fy3CrrRt+c9fBt9G3o=;
	b=UMGGmHNSsw03dQGI8DqTAtpDR2VB45DZUmxXtRcx8JMx2gIZG5djl/2M0uDydhQgWk
	SftHav10HAokwG1QOFTgCE6uPdBBkrjsTZJeXUtZKPJCYPqGBLsh9b03pGqi2N47EhWD
	+Lt6McZxFSyoBqRM2yZj0/e1bUj0pgiLcokWw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=q1pSPo5xkjiiyDB6pmm9a5o33fy3CrrRt+c9fBt9G3o=;
	b=Qe5I9ci8W66eR9YQK3RlSyO1D5924lCka79ooGrR526czEO/CiNLb6SAPiRp4mA4G6
	zB69K/oRfCUr0KIUn3io6G9rkp339m9+g/OhWsUUY6U61A79XPf9nC/Bj9l9QcSY1k9D
	930uPbKAVW2jN0K0x7cBI0sybH8NhYKvpNSLJo3Fium9yeHtFx3VRny4JDluLjXBB/0P
	jWOuDwiWYp3tSXdY6OEXJlWcgw0bi/nPvTeVc9BsAoTo4Cf+iqDAhz9on+dLxHDV1k8S
	WzHP36hrlUMVCfsi/5sXTVSv1LTo5tpBFMZlanCMi8jc/BS8eDnD6O13ydlzCf38g59l
	c7zQ==
X-Gm-Message-State: AGRZ1gLugRRlfkG26UXTEWGxgZ1YC78arGVIU0/ldnrHMCK3jkx0BfeY
	81968jvb22DHuH+D8GcWHvW2Vk9M44bPew==
X-Google-Smtp-Source: AJdET5c8TfPOPadOarEZ3OWSBIhKVyKDBnulD9l/6HFvuNTumRhW5u/xO3pWgzdzs/PewMGl1iTAew==
X-Received: by 2002:a1c:1c88:: with SMTP id
	c130-v6mr2993183wmc.115.1542223762824; 
	Wed, 14 Nov 2018 11:29:22 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id 127sm6260278wmb.4.2018.11.14.11.29.21
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 14 Nov 2018 11:29:21 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: [PATCH 1/5] grub/verify.h: add include guard
Date: Wed, 14 Nov 2018 19:29:15 +0000
Message-Id: <20181114192919.24655-2-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20181114192919.24655-1-leif.lindholm@linaro.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::343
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
X-List-Received-Date: Wed, 14 Nov 2018 19:29:32 -0000

verify.h was added without include guards. This means compiling anything
including both grub/verify.h and grub/lib/cmdline.h fails (at least
loader/arm64/linux.c.

Add the necessary include guard.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 include/grub/verify.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/grub/verify.h b/include/grub/verify.h
index 79022b422..dedb14a1d 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -16,6 +16,9 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#ifndef GRUB_VERIFY_HEADER
+#define GRUB_VERIFY_HEADER
+
 #include <grub/file.h>
 #include <grub/list.h>
 
@@ -76,3 +79,5 @@ grub_verifier_unregister (struct grub_file_verifier *ver)
 
 grub_err_t
 grub_verify_string (char *str, enum grub_verify_string_type type);
+
+#endif /* ! GRUB_VERIFY_HEADER */
-- 
2.11.0


