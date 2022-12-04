Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p1ohy-0006io-DV
	for mharc-grub-devel@gnu.org; Sun, 04 Dec 2022 08:07:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p1ohw-0006hs-Du
 for grub-devel@gnu.org; Sun, 04 Dec 2022 08:07:00 -0500
Received: from mail-4323.proton.ch ([185.70.43.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p1ohr-0000Tg-Vi
 for grub-devel@gnu.org; Sun, 04 Dec 2022 08:07:00 -0500
Date: Sun, 04 Dec 2022 13:06:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1670159202; x=1670418402;
 bh=kZq2uWsT+ckda9J0DOXSshf7tmhNSyicPPTQOCiGkRE=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=PjiSeDT7zuXrxohnsj5QGZwAD9V6KadFNXa1Fm/hY9dsdJLflxj/Xh3Mrcrecy83W
 xOb+mr/4ftyfkfuHqWDVLyLx6SCsYgJMg6qG6W7bVBbndlKXF8qJOkxnc60pF0JMH0
 LmooFqbOOFaB+AOh647RrOL5/qp4OxXo48S/z34Xauk+58x6BCFknk9kcSgWhBKxhG
 q7zZgQPwL9AVsr0Bc63WroMjlWUcmbb+ri11Y00+PDMaDi69kESg5LeEPo+lqSatRU
 egQqiwOvi0mxVFNqcI7oocdLRQia51CPwo/3hfpjFx5oQxZEUwtszRcexkebOktXCT
 u8uuJZ3CNdK2g==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>,
 "development@efficientek.com" <development@efficientek.com>
From: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH] Fix integer overflow at left shift expression
Message-ID: <OZwDXq_di-WnejPzEu4N0fr216ZgKRGLAJo53Gwa3EXydgHptvSvTrAVQPYD1aysS4G1L8xrOVmTw-eX9UduMKTDFAeIR0Fhz0lbEnKyAJs=@fomin.one>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sun, 04 Dec 2022 13:07:00 -0000

From db82faafba5e7eccd9fd6c0b7314f7322c1aecbd Mon Sep 17 00:00:00 2001
From: Maxim Fomin <maxim@fomin.one>
Date: Sun, 4 Dec 2022 12:05:34 +0000
Subject: [PATCH] Fix integer overflow at left shift expression.

In case of large partitions (>1TiB) left shift
with signed int GRUB_DISK_SECTOR_BITS macro may
cause integer overflow which results in wrong
partition size.
---
 grub-core/kern/fs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
index b9508296d..c196f2bf1 100644
--- a/grub-core/kern/fs.c
+++ b/grub-core/kern/fs.c
@@ -130,7 +130,7 @@ grub_fs_probe (grub_device_t device)
 struct grub_fs_block
 {
   grub_disk_addr_t offset;
-  unsigned long length;
+  grub_disk_addr_t length;
 };
=20
 static grub_err_t
@@ -195,7 +195,7 @@ grub_fs_blocklist_open (grub_file_t file, const char *n=
ame)
 =09  goto fail;
 =09}
=20
-      file->size +=3D (blocks[i].length << GRUB_DISK_SECTOR_BITS);
+      file->size +=3D (blocks[i].length << (grub_disk_addr_t) GRUB_DISK_SE=
CTOR_BITS);
       p++;
     }
=20
--=20
2.38.1



