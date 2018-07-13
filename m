Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fe120-0005eX-HT
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2018 12:34:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43164)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fe11y-0005eD-4r
	for grub-devel@gnu.org; Fri, 13 Jul 2018 12:34:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fe11u-0000NA-5s
	for grub-devel@gnu.org; Fri, 13 Jul 2018 12:34:54 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:33987)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fe11t-0000LT-NW
	for grub-devel@gnu.org; Fri, 13 Jul 2018 12:34:50 -0400
Received: by mail-wr1-x442.google.com with SMTP id c13-v6so25672234wrt.1
	for <grub-devel@gnu.org>; Fri, 13 Jul 2018 09:34:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=XudT/t65ijmNlFj2vb1DUd+UAKAhEem++JlHHsJfKII=;
	b=CfmGTdowg4Cm1A9nTL491BL9+2h8ZimxCN/tN5RnFxN3dkeYs6PfhtVMrU67CJSVJ9
	DXJddFcmxH8trwK/xRhXmUNPqEb/a1a+i4ot71crIuaM5T+WcP4u1rzOk2kyzo3O1Fqe
	K4dG5O5/F/LB46pfqzK/TU540qyeErTxUP+G4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=XudT/t65ijmNlFj2vb1DUd+UAKAhEem++JlHHsJfKII=;
	b=lkXYK4kehCk1PZEJ5paND3Um4WaIQ5xFHh333jw9x6CvkoOEOMBWWT0saEvcGep6R9
	Fd1gpOqy6pFgTJzjJ3BgsHZsNLTb8S19UQvvo0x1BJemItE4zlgllnOyuhuHwhyl4LSE
	kyXclzQjSO9lqrPCTZFciEvMmShGp0wYrFsKN4QiN+eypUUXXtxzjdeegIM1cIAifcoq
	MHH+zO+nhOrSndAuz/yScRU71yxGOp/aZP69mRfEc5k34gC2taMlV2ZE+BRRDfvMp3qJ
	nSGJe/uSOnJC9BiE1P4LNMQFTXIf5nsinJwJVDdAV7WWgTOt+wLp8y3i07AkYDfAkKrU
	akIg==
X-Gm-Message-State: AOUpUlGjs/J6MmqmLepfbE7atkwPpiZMbQLokptT8PwkEVGMEQh/oBu4
	CmIfW9/ToeORsEm7oMkyWCDO9WpTX1U=
X-Google-Smtp-Source: AAOMgpdmBxGHRJNR2+L4axxtjWcO75GIZe1//VAqxxW373x1gr/r5PSO99MY2g3HNXEm43WiBENPEQ==
X-Received: by 2002:a5d:5088:: with SMTP id a8-v6mr5631452wrt.37.1531499687945;
	Fri, 13 Jul 2018 09:34:47 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	h5-v6sm16245899wrr.19.2018.07.13.09.34.46
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 13 Jul 2018 09:34:46 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 0/3] use central copy of grub_efi_find_mmap_size
Date: Fri, 13 Jul 2018 17:34:42 +0100
Message-Id: <20180713163445.29478-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Fri, 13 Jul 2018 16:34:55 -0000

There were multiple local implementations of functions to determine the
size of buffer required to hold a UEFI memory map. Drop these and switch to
grub_efi_find_mmap_size() in kern/efi/mm.c.

I'm not going to lie. I no longer have an ia64 cross-toolchain, so that one
is not even compile tested.

Leif Lindholm (3):
  loader/i386/linux: use central copy of grub_efi_find_mmap_size
  loader/ia64/linux: use central copy of grub_efi_find_mmap_size
  loader/multiboot_mbi2: use central copy of grub_efi_find_mmap_size

 grub-core/loader/i386/linux.c     | 51 +--------------------------------------
 grub-core/loader/ia64/efi/linux.c | 46 ++---------------------------------
 grub-core/loader/multiboot_mbi2.c | 38 +----------------------------
 3 files changed, 4 insertions(+), 131 deletions(-)

-- 
2.11.0


