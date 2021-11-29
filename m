Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mri9W-0007uz-8K
	for mharc-grub-devel@gnu.org; Mon, 29 Nov 2021 10:01:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mri9A-0007mZ-QI
 for grub-devel@gnu.org; Mon, 29 Nov 2021 10:00:52 -0500
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:45442)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mri97-0006sM-DK
 for grub-devel@gnu.org; Mon, 29 Nov 2021 10:00:47 -0500
Received: from workstation5.fritz.box
 (ip-88-152-144-157.hsi03.unitymediagroup.de [88.152.144.157])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 156053F215; 
 Mon, 29 Nov 2021 15:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1638198041;
 bh=CBostyKB/15Tp1BQJ1TJ7gQ+dEBKvW3APc3i0w7KB4A=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=aSQQ5NfcCL07EHhcxbUuhEp7SbSLNxD+0CHrJdEi+sz0XTXu7M26RzctohyL67CuZ
 fzZ87Hc3bq2rcgEkOSRsIMG7w+4Uo4P4fd7rP1lv4uZ27Q/ZYrJ2lXiK8jR0ejcJN1
 Ix+xHjp0g1S5rm9tTqxP/jvdJJBIZCdRmuIqyqJ4HFiAbhL3kdMn/xlUw7qXHBWAZ+
 KE0EqiVechEYwIXW540g2BqjdmbzFazRjztJEX5HBa4JrBvhXuyWhbIBr+WJ+NING7
 A5CUhotS3yWl3ExGtndd5INVs0715arxucEVaWjMCMEMP6xDDwDVeHTj0Q5rSREmdp
 kUiO3nBcRNCxw==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <atishp04@gmail.com>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 Andreas Schwab <schwab@linux-m68k.org>,
 GRUB development mailing list <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH v2 0/2] efinet: correct closing of SNP protocol
Date: Mon, 29 Nov 2021 16:00:27 +0100
Message-Id: <20211129150029.152010-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 29 Nov 2021 15:00:52 -0000

In the context of the implementation of the EFI_LOAD_FILE2_PROTOCOL for
the initial ramdisk it was observed that opening the SNP protocol failed
(https://lists.gnu.org/archive/html/grub-devel/2021-10/msg00020.html).
This is due to an incorrect call to CloseProtocol().

This is corrected in the first patch.

The second patch provides a new function grub_efi_close_protocol() to
simplify the coding.

v2:
	do not open SNP protocol non-exclusively
	adjust code style

Heinrich Schuchardt (2):
  efinet: correct closing of SNP protocol
  efi: library function grub_efi_close_protocol()

 grub-core/kern/efi/efi.c           | 12 ++++++++++++
 grub-core/net/drivers/efi/efinet.c | 29 +++++++++++++++++++----------
 include/grub/efi/efi.h             |  3 +++
 3 files changed, 34 insertions(+), 10 deletions(-)

-- 
2.32.0


