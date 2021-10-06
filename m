Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY2Ks-0000wU-BY
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 04:31:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58772)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mY2Kq-0000sK-1n
 for grub-devel@gnu.org; Wed, 06 Oct 2021 04:31:32 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:37398)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mY2Km-0005Wk-DH
 for grub-devel@gnu.org; Wed, 06 Oct 2021 04:31:31 -0400
Received: from workstation5.fritz.box
 (ip-88-152-144-157.hsi03.unitymediagroup.de [88.152.144.157])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 8A6AF3F108; 
 Wed,  6 Oct 2021 08:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1633509083;
 bh=MKvOGfm2RyT7plE+7yCYI9fA4Xqj75KjYcXIoIkIWOA=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=OAwgfiHo5S+Vtiy8IbAwZ+iBSzmM/ZECtBKROAD04XV5qmh09H1x6WgnsvIqU4LY0
 r87LA1Th5vgmUBr0B6C9iFuqgSspBV0miMYdOe3jDliEX7Ut6S8ZR+0zTAQgeBroCn
 33pG//r27r2+RbCRejVr6H6/GxHlKOuM57KZXlUmqdJLhoqgpYXBydojJSCLK6F46m
 EyZ2R8OOFvYVog9rA8xwPybzTyPqsQA0ts+GIroteM6vbLlJv5Q/y1Gd/wr2gX3W3x
 mrjFzDszmKlu9PwBRA9zuLwapJhbZsUgesYeBjFMt+6g562qeVLfnkSJSNqj5CakG8
 h4dWJYlBKq/NA==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 Andreas Schwab <schwab@linux-m68k.org>,
 GRUB development mailing list <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 0/2] efinet: correct closing of SNP protocol
Date: Wed,  6 Oct 2021 10:30:41 +0200
Message-Id: <20211006083043.9313-1-heinrich.schuchardt@canonical.com>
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
X-List-Received-Date: Wed, 06 Oct 2021 08:31:32 -0000

In the context of the implementation of the EFI_LOAD_FILE2_PROTOCOL for
the initial ramdisk it was observed that opening the SNP protocol failed
(https://lists.gnu.org/archive/html/grub-devel/2021-10/msg00020.html).
This is due to an incorrect call to CloseProtocol().

This is corrected in the first patch.

The second patch provides a new function grub_efi_close_protocol() to
simplify the coding.

Heinrich Schuchardt (2):
  efinet: correct closing of SNP protocol
  efi: library function grub_efi_close_protocol()

 grub-core/kern/efi/efi.c           | 18 ++++++++++++++++++
 grub-core/net/drivers/efi/efinet.c | 30 +++++++++++++++++++++---------
 include/grub/efi/efi.h             |  3 +++
 3 files changed, 42 insertions(+), 9 deletions(-)

-- 
2.32.0


