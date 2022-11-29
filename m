Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p04qZ-0006hH-1z
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2022 12:56:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1p04qU-0006gM-Mt
 for grub-devel@gnu.org; Tue, 29 Nov 2022 12:56:38 -0500
Received: from ams.source.kernel.org ([2604:1380:4601:e00::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1p04qS-0002Vk-V8
 for grub-devel@gnu.org; Tue, 29 Nov 2022 12:56:38 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id C7079B817B8;
 Tue, 29 Nov 2022 17:56:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6D6EC433C1;
 Tue, 29 Nov 2022 17:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1669744583;
 bh=9d6sUw5COnID70QdMt4VYurjHIAB8ZbWdw/eMBa+Htw=;
 h=From:To:Cc:Subject:Date:From;
 b=jJ3nmOt8VyL3iE4VcCuE0FbIk4khCt76O+z1E0Lt7vbQV270Y7N7X6CLKDGQMjgEC
 v0d6Y/c0CryWr28akV4qcuEU5QTQexBwUW/J3/D9w4bwb/YQ4zjRVw9uD9fU/tf9Sd
 0w7So+1MPxokuEMmIsPEyMuYi3zo3C3VMe/8n330858xUh655f//RMT8XyEOcR42K6
 Gt23qoZpIPR2H9wimMlAX/Yul0ljh3nj2ediR8pl/Ci4Oynq8N5s+KPoqwsE2wOEyx
 DOlxgY/W7gpkVNGhFHFTwXDU3RY/c/XoK0GAVx1810NM1GN9SA+vYmjNQigamzoMTL
 J5bQsM9iIC1GQ==
From: Ard Biesheuvel <ardb@kernel.org>
To: linux-efi@vger.kernel.org
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Huacai Chen <chenhuacai@kernel.org>, Atish Patra <atishp@rivosinc.com>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>
Subject: [PATCH v2 0/2] efi: Add generic magic number in header
Date: Tue, 29 Nov 2022 18:56:14 +0100
Message-Id: <20221129175616.2089294-1-ardb@kernel.org>
X-Mailer: git-send-email 2.35.1
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2138; i=ardb@kernel.org;
 h=from:subject; bh=9d6sUw5COnID70QdMt4VYurjHIAB8ZbWdw/eMBa+Htw=;
 b=owEB7QES/pANAwAKAcNPIjmS2Y8kAcsmYgBjhke7h6jKcGeiiQc98Apo55ZI03S76gsJOX05aVaK
 YnAdzeuJAbMEAAEKAB0WIQT72WJ8QGnJQhU3VynDTyI5ktmPJAUCY4ZHuwAKCRDDTyI5ktmPJOmVDA
 CGA0peXgsRkQv9ksDrqXYJOBUR0wyl3ApWn2IWUq+har6y7pp5Af5CoAv3OIfHIOKI13AXEt1ItKJx
 JpDDsc27ily5jp/yPhX5NHVEFmpVi7oOBoApDTInYVyO5W1t3j5MNf/zYk7EhHMwhlrLdW73DvxBPk
 i99bJnurj9KvLGHDQP75+Uw9sL+PriGP+vVt84ghJmlLPLwVuGTfCeRr7rL1WE22Z2kOkXdplROM3X
 Zpo/bk3akiey8N2FBnyeADWFcoxrGri+q5H+RMLhSJhXzUkKkXsUf8K8R+BwN1msjcDh48RQF/urbN
 tz3HMFSz5gmCXIJP5LChpRHMoLeYH2m/NquLvnxoMGrjKjwun2kqJREk46d/ANI/e1B3q7OKkHbgEs
 yOvhcYhzt5UKwp9eOiEIor8cw9SZxoeInJmbCYUB0U0RK9SrPAZ5lbfNQgDxDUJY94Bj8YtLdkIdEx
 QVmacZTb/GIjN67qkPB0BN0HOhd3jQruErZ5cGHtesm8s=
X-Developer-Key: i=ardb@kernel.org; a=openpgp;
 fpr=F43D03328115A198C90016883D200E9CA6329909
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2604:1380:4601:e00::1;
 envelope-from=ardb@kernel.org; helo=ams.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Nov 2022 17:56:38 -0000

This is a minimal respin of the RFC patch I sent out a few week ago. No
changes were applied except the /0x30/0x38 typo fix and some additional
wording in the commit log. I also added a patch to make the command line
initrd loader always built-in.

The purpose of all of this is to create *and document* a common baseline
for EFI booting of Linux. (I know I promised some documentation myself,
but I simply don't have time for that, so if anyone feels so inclined,
please go ahead).

The idea is that EFI images with the LINUX_PE_MAGIC number are
guaranteed to support:
- initrd loading via LoadFile2
- initrd loading via the command line
- (on x86) mixed mode boot via the .compat entry point
- other things I missed?

Architectures such as arm64 and RISC-V already have their own magic
numbers, in which case the PE/COFF major/minor image version should be
inspected, where 1.1 corresponds with the set described above.

If other architectures want to create hybrid images as well, it would be
better to use a different offset to store the magic number, so that the
generic EFI one can be carried as well. The reason for deviating from
this for arm64 and RISC-V is the simple fact that existing images
already exist, so for those architectures, we have to consider both
anyway.

Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: Atish Patra <atishp@rivosinc.com>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <quic_llindhol@quicinc.com>

Ard Biesheuvel (2):
  efi: libstub: Always enable initrd command line loader and bump
    version
  efi: Put Linux specific magic number in the DOS header

 arch/loongarch/kernel/head.S                   |  3 ++-
 arch/x86/boot/header.S                         |  3 ++-
 drivers/firmware/efi/Kconfig                   | 15 ---------------
 drivers/firmware/efi/libstub/efi-stub-helper.c |  3 +--
 drivers/firmware/efi/libstub/zboot-header.S    |  3 ++-
 include/linux/pe.h                             |  9 ++++++++-
 6 files changed, 15 insertions(+), 21 deletions(-)

-- 
2.35.1


