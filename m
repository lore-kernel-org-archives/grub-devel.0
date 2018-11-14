Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN0qz-0000l4-Lz
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41174)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qw-0000jX-IH
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qs-0004qx-4S
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:30 -0500
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:45061)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gN0qq-0004p4-Dm
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:24 -0500
Received: by mail-wr1-x443.google.com with SMTP id k15-v6so18547486wre.12
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 11:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=yq+Oh7Z1tXeXaioBrxANxSyRyt2CYL0L3nX5O4sMp0E=;
	b=OiU7uhwYxEb7BpcW86iMYwz1pJeejAj4QoJN6LbCQn6h7S/WoC4RfMZnO/umMrmY9D
	0PkQFjMGDHS7dc6Y/4j0mR7jc6csbCbyR2+mWZT5//eRONhVagjICSeMZvOxXxVt5raE
	PjScza2QcbpOBjhLjE83DQ87DTXzLi1XO7PyE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=yq+Oh7Z1tXeXaioBrxANxSyRyt2CYL0L3nX5O4sMp0E=;
	b=UAQhFFC/Wztij25jVXu/nh+1Q3xR6JgOMwO/vQOWau1pQtoC5LbuAlOuYp2keLGHpJ
	OpNiAhCiQku0WNegT+LIMv++MFnNyv6wfqyxtpy9Bm3QkzIrDU+7R3AychsNfkdEm4DO
	tOVEcYSviaikBDo6DoBqR6DZro4YxzRe3i0f3kOj6b6RAVLOAf/kW2TGarH1+SY17P8N
	7OGQ9v2dbKO+PiShm8/bnQQm7RRKYpmKC2HlUeYtbY817Ghux2sSV76qsmtcIbMjl8gG
	K+HsO8Bmr2bRFDm08DcGY4YChrH9HYps/8RsYt8NXKp30XboC7fmUJyT4pl65ujZ7dJk
	6TXA==
X-Gm-Message-State: AGRZ1gJdfxvmawu7COXsC8JeVmcTgHrCzFoXViBMasB+htKjNELbnMhu
	bsas/nKrIsWA5twmSiPkCdlIh5AzuG35Vg==
X-Google-Smtp-Source: AJdET5ed9Hc0xUB4scnCADylHUa9jSzq6lCAKf1fAtAbIlMPniRENwKoN1xtBoBN8zTlbhWSg4j7AQ==
X-Received: by 2002:adf:91c3:: with SMTP id 61-v6mr3098701wri.97.1542223760949;
	Wed, 14 Nov 2018 11:29:20 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id 127sm6260278wmb.4.2018.11.14.11.29.19
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 14 Nov 2018 11:29:20 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Fu Wei <fu.wei@linaro.org>,
	Julien Grall <julien.grall@arm.com>
Subject: [PATCH 0/5] Fix non-x86 builds after verifiers framework merged
Date: Wed, 14 Nov 2018 19:29:14 +0000
Message-Id: <20181114192919.24655-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::443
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
X-List-Received-Date: Wed, 14 Nov 2018 19:29:31 -0000

The verifiers framework caused some breakage for non-x86
platforms that need fixing.

Basically, this boils down to:
- Add an include guard for verify.h.
- Add a new file type for device tree blobs.
- Fix an error added to arm64/linux.c.
- Add file types to grub_file_open calls.

Note: only the common and arm64 fixes have actually been tested.

Fu Wei, Julien - can you guys have a look at fixing arm64/xen_boot.c?
I'm not 100% certain how multiboot should be handled.

Cc: Fu Wei <fu.wei@linaro.org>
Cc: Julien Grall <julien.grall@arm.com>
Reported-by: Alexander Graf <agraf@suse.de>

Leif Lindholm (5):
  grub/verify.h: add include guard
  file.h: add device tree file type
  loader/efi/fdt.c: fixup grub_file_open call
  arm64/efi: fix breakage caused by verifiers
  arm-uboot, ia64, sparc64: fix up grub_file_open calls

 grub-core/loader/arm/linux.c              | 6 +++---
 grub-core/loader/arm64/linux.c            | 3 ++-
 grub-core/loader/efi/fdt.c                | 2 +-
 grub-core/loader/ia64/efi/linux.c         | 2 +-
 grub-core/loader/sparc64/ieee1275/linux.c | 2 +-
 include/grub/file.h                       | 2 ++
 include/grub/verify.h                     | 5 +++++
 7 files changed, 15 insertions(+), 7 deletions(-)

-- 
2.11.0


