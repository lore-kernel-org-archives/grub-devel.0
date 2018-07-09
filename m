Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fcbDo-0004yH-4C
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2018 14:49:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58226)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fcbDl-0004uQ-KX
	for grub-devel@gnu.org; Mon, 09 Jul 2018 14:49:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fcbDi-0007Xy-58
	for grub-devel@gnu.org; Mon, 09 Jul 2018 14:49:13 -0400
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:33635)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fcbDh-0007W0-Ud
	for grub-devel@gnu.org; Mon, 09 Jul 2018 14:49:10 -0400
Received: by mail-wr1-x441.google.com with SMTP id g6-v6so3117587wrp.0
	for <grub-devel@gnu.org>; Mon, 09 Jul 2018 11:49:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=7O9RsWkBr/MWc4coiM2Lcfk3ZQudUt942Ba+vhkEVPE=;
	b=SsER4LbgaReQGTdu/RZUfkS7kdt85BBcaXYDtFQLJDyFE37R+Fu701u6fRI1w2seNS
	0bd5Yu4nEGQZcQGVVZz771/FqIpA5K+YBxYbQ3FFnFo042XCK0z+8C+aLzqn+1gksqUF
	wITtwIxW1K3DDk47fHwbdijHzIgs2A6g8YfXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=7O9RsWkBr/MWc4coiM2Lcfk3ZQudUt942Ba+vhkEVPE=;
	b=oyX/RIjDUGgBsrz4ABs337pkp9CQIKykvTZI4qblFRU4VfUcuFIvpD70wjq8tSLbwU
	95FJNKAVMF/vWDud8CuDPPL5T1FYx9iC0b2HtKNW4hDXvbU+m8fR+D4y8E8ou+vLRApX
	HeLAbq4Jfk8uVZxKlNV4fqRZQsbSK9u7XqB3Z1FsOFvGGbx8T2y85BolrNQ8W27hbaP0
	T7JiMqRPNW1zkis62BA9M5W8iTgz6zJo5OuSWCBSIBu9s8A08dbZvdA3N4Sd3WNZUWpy
	WBRe+gRZSAqaPOXdSrnEfwKVOMVgfmCTTneIAd8ZukDIeqCc9kIjY1gWiLOoXKDRfR/I
	jiOw==
X-Gm-Message-State: APt69E2yxLmYsHpJdgI6KdBnlSrha/yOhTBJ/LixBRipwLiZTsm0q4T0
	dDtM9F6TtDofOvHN3lRSX/gCQbjGh94=
X-Google-Smtp-Source: AAOMgpc6ahf2feM/TA28y/fNg1O1lwdFMoZANZ8qt2UYbNgB61allYLusEud4ohmwEJmjHbboKCUHQ==
X-Received: by 2002:adf:f5c3:: with SMTP id
	k3-v6mr14890928wrp.219.1531162148545; 
	Mon, 09 Jul 2018 11:49:08 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	q70-v6sm27562461wmd.45.2018.07.09.11.49.07
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 09 Jul 2018 11:49:07 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
	Alexander Graf <agraf@suse.de>
Subject: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Date: Mon,  9 Jul 2018 19:49:06 +0100
Message-Id: <20180709184906.27831-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::441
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
X-List-Received-Date: Mon, 09 Jul 2018 18:49:14 -0000

Commit 0ba90a7f0178 ("efi: Move grub_reboot() into kernel") broke
the build on i386-efi - genmoddep.awk bails out with message
  grub_reboot in reboot is duplicated in kernel
This is because both lib/i386/reset.c and kern/efi/efi.c now provide
this function.

Rather than explicitly list each i386 platform variant in
Makefile.core.def, include the contents of lib/i386/reset.c only when
GRUB_MACHINE_EFI is not set.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/lib/i386/reboot.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/lib/i386/reboot.c b/grub-core/lib/i386/reboot.c
index a234244dc..9dd00d421 100644
--- a/grub-core/lib/i386/reboot.c
+++ b/grub-core/lib/i386/reboot.c
@@ -16,6 +16,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#ifndef GRUB_MACHINE_EFI
+
 #include <grub/relocator.h>
 #include <grub/cpu/relocator.h>
 #include <grub/misc.h>
@@ -58,3 +60,5 @@ grub_reboot (void)
 
   while (1);
 }
+
+#endif /* ndef GRUB_MACHINE_EFI */
-- 
2.11.0


