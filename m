Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fYE4R-0004b0-N7
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4O-0004aS-Vo
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fYE4K-0006HN-Ax
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:28 -0400
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:50248)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fYE4K-0006Fr-44
	for grub-devel@gnu.org; Wed, 27 Jun 2018 13:17:24 -0400
Received: by mail-wm0-x243.google.com with SMTP id e16-v6so6666775wmd.0
	for <grub-devel@gnu.org>; Wed, 27 Jun 2018 10:17:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=cAv4UvDB4O6eVVKnh0efIV9szEV/BMFFGsSstEpIdtI=;
	b=Ab6C/WreqTB/1t4Ta8AhE3lRp2YnwBBtsoTOgAVnLW4kcf9cbjEkH53zVZ0ROgJ4Gx
	SaTawle5dw5IJ1/8KbAkMNbsmoJmEbUaqtsDoT4dXV+2dL6+gM4q3rQaLAOUACv0NftQ
	uzFg47J9in0BiyqcoWzwbuWEcNbVVssxW07DY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=cAv4UvDB4O6eVVKnh0efIV9szEV/BMFFGsSstEpIdtI=;
	b=X/Jv0FziTIhoKagB/VRsfE+WXVjk9Psk1be7Wi8bbFbf/9hFGVLuX8xNPosICPeIyy
	8OJ6d6LbedGOQ0KVbygOyBQrZHN6cEWB3tLiaYHq9MQh/DBQsbYD0GFCj+EMpiTBuACB
	ftO46R3CSB5AuD+7WfrX7xGxwLZScKEAwDNxgWBPDSedJ9lEspcY6N+HPB/drT2k6bb0
	GzGUAygPaZoLiV4BbdMOSE+YRRSDziEq6LxiniAOoWXMUmir+ck44fKFciTrxRlqsiBv
	8ifCEXFT0mzdTH2LZrauQ2zrQvF3Gsuc7M6eElHopPMksFZTSmGnHCv1HbjOJo0huAOU
	fTWA==
X-Gm-Message-State: APt69E3FsMmza4oSHrbtR3Yp+P8HV99iR/UAgu9OmBwAGfznln0kfQnu
	OmPQOcNbvqnovObAz1i1ZmiCEnsURis=
X-Google-Smtp-Source: AAOMgpdPD086+ciAMrO2Ns20R0z6oSTcF2SWrUx5hJKtQ8RxE64UJ/WHATwqQduu9t26vTUFeLOnEw==
X-Received: by 2002:a1c:1905:: with SMTP id 5-v6mr5611131wmz.91.1530119842397; 
	Wed, 27 Jun 2018 10:17:22 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	a2-v6sm3406572wmb.6.2018.06.27.10.17.21
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 27 Jun 2018 10:17:21 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 0/6] efi: arm linux loader unification and correctness
Date: Wed, 27 Jun 2018 18:17:14 +0100
Message-Id: <20180627171720.27028-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Wed, 27 Jun 2018 17:17:30 -0000

The existing linux loader for 32-bit ARM is really only a piggy-back
on the U-Boot loader, and for UEFI it's entirely possible to reuse
the same loader across multiple architectures.

This set will stop the ability to boot non-efistub kernels on arm-efi,
but that has really only ever worked by luck.

Also, both arm and arm64 have certain requirements with regards to
placement of the initrd, which weren't honored by the existing loader -
leading to theoretical issues on arm and some very observable ones on
arm64 systems with large amounts of RAM or large holes in the memory
map. So ensure the unified loader respects these requirements.

It would be difficult to provide a linear history of this set, but the
main change since v2 is the renaming/refactoring of linux headers to
be included for multiple architectures in a single source file
(which was actually submitted as a separate set), and the follow-on
changes this required for the unified apis.

Leif Lindholm (6):
  efi: add central copy of grub_efi_find_mmap_size
  efi: add grub_efi_get_ram_base() function for arm64
  arm64 linux loader: rename functions and macros and move to common
    headers
  arm/efi: switch to arm64 linux loader
  arm: delete unused efi support from loader/arm
  efi: restrict arm/arm64 linux loader initrd placement

 grub-core/Makefile.am             |   1 -
 grub-core/Makefile.core.def       |   7 +-
 grub-core/kern/arm/efi/misc.c     | 202 --------------------------------------
 grub-core/kern/efi/mm.c           |  56 +++++++++++
 grub-core/loader/arm/linux.c      |  28 ------
 grub-core/loader/arm64/linux.c    |  53 ++++++++--
 grub-core/loader/arm64/xen_boot.c |  10 +-
 include/grub/arm/efi/loader.h     |  26 -----
 include/grub/arm/linux.h          |  21 +---
 include/grub/arm64/linux.h        |   9 +-
 include/grub/efi/efi.h            |   6 ++
 11 files changed, 125 insertions(+), 294 deletions(-)
 delete mode 100644 grub-core/kern/arm/efi/misc.c
 delete mode 100644 include/grub/arm/efi/loader.h

-- 
2.11.0


