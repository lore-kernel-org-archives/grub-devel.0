Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fSPd0-0004qG-Kh
	for mharc-grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39009)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fSPcy-0004mV-Ar
	for grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fSPcu-0007lU-BM
	for grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:08 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:56065)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fSPct-0007jV-SB
	for grub-devel@gnu.org; Mon, 11 Jun 2018 12:25:04 -0400
Received: by mail-wm0-x241.google.com with SMTP id v16-v6so15758620wmh.5
	for <grub-devel@gnu.org>; Mon, 11 Jun 2018 09:25:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=hUautdxMtCnuz6hILdeO4kvuhCFvPdQDTvAvyDyQbcM=;
	b=Jq0irlsWLaC9C9PcAO/aHEI1cDthdjZhMmb4z3ijuLx9kOTc9YtoTkm4OLe0pmX3KB
	G0Sd0GZffzZwm9hkec1TYJCxk/uGP4STfvnPT/u1P4J1o0EqgLSHEVTP9f5eiHlBM1ax
	pqolnihkKIwEpgPXMQYC6r2oHBPTidSqQ9tzI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=hUautdxMtCnuz6hILdeO4kvuhCFvPdQDTvAvyDyQbcM=;
	b=YjU/8WzCTeILq2/bsHvQH7eGu7fQAnDUZCHVQi9wO6sPLZlRFzplazSv5UXvfvUeBp
	GqLy83n9pkbJ85t2w1XRtZwmBDmrVFm37s5HPHMQbnwtumeJyz7Iv6k/aPmaFMn0Kpvs
	gGnI1mGgT/BJWDiE1DwIzuUGicubhXwECaOM4dhi+poVEv7J4cBHN0h7jj+HVeqNqWx/
	iiGtMjKR7BCmCzhJB+RomwfM/yRVKS6BJH7iHvyhbS/45OxWE2yBZMMrO45DjM446xFW
	rIQny2QCed3+NviCFcTiDL3p135sNEBZ4+dH7oNGgyql/4S62lCfQmrYFyU0q2ZATzQ3
	1HCg==
X-Gm-Message-State: APt69E1MVM/QnEy+SuWvtsMdV5YVTJZ/fXpvuaIZ2nbQhzu3CIT6n3WV
	aoHQzDZCFaFMhB0btLLUzfpytTzX1P8=
X-Google-Smtp-Source: ADUXVKJ9Mp1IJdEN0weUvxhn3U7K0tpRsx5/yeQN2r1NLzmAXTh/IencMf5s9dgKCpG4Zdv6mJ0mnw==
X-Received: by 2002:a1c:96d3:: with SMTP id
	y202-v6mr8392634wmd.76.1528734302296; 
	Mon, 11 Jun 2018 09:25:02 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	s191-v6sm16460925wmd.27.2018.06.11.09.25.00
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 11 Jun 2018 09:25:00 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 0/2] efi/fdt: set #address-cells/#size-cells on empty tree
Date: Mon, 11 Jun 2018 17:24:57 +0100
Message-Id: <20180611162459.9178-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Mon, 11 Jun 2018 16:25:09 -0000

Set #address-cells and #size-cells properties (to 2) for ARM*/UEFI
systems when creating an empty DT at boot time. This resolves an issue
seen in the wild with kexec on certain 64-bit ARM systems.

First part is moving out the prop_entry_size macro from lib/fdt.c
and make it available in <grub/fdt.h> (with the required name
change).

Second part is adding the two properties to the empty tree.

Leif Lindholm (2):
  fdt: move prop_entry_size to fdt.h
  efi/fdt: set address/size cells to 2 for empty tree

 grub-core/lib/fdt.c        | 25 ++++++++++---------------
 grub-core/loader/efi/fdt.c | 18 ++++++++++++++++--
 include/grub/fdt.h         |  5 +++++
 3 files changed, 31 insertions(+), 17 deletions(-)

-- 
2.11.0


