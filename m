Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pAaPc-0008Ar-RL
	for mharc-grub-devel@gnu.org; Wed, 28 Dec 2022 12:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pAaPa-0008Ai-WC
 for grub-devel@gnu.org; Wed, 28 Dec 2022 12:40:19 -0500
Received: from mail-4317.proton.ch ([185.70.43.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pAaPW-0001aM-Ur
 for grub-devel@gnu.org; Wed, 28 Dec 2022 12:40:18 -0500
Date: Wed, 28 Dec 2022 17:40:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1672249211; x=1672508411;
 bh=b5l8sV7ogGrQA55ZqMV6yNOr/y9ESkORaLAY9Ggorcs=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Fm1jMp4XJp4J2ioSladviryIDag0KfSbqTzXOKHUBTEc+WyJGYuKQXA5tzWFwc3F5
 1Cq9HIbR4j73uLV7rM7PJM0MMNDPqzMO0Rw/nD2mdmnqme3oy01tLrq1RF104kcQtA
 3BggK0C+RbJgXwfGdX8jkdbKizhCdTryEPl9TUF9xnHPzRlw1yzO3L+KZbU11lmPIK
 U/fXxW2Av9+q9f9YyP8OLaAMAot3HJ6lov8ysS3BOO0q7OFMdDujAJnXjrgevqW6KB
 xDR58fv2V/iXgektFk10JZ/0lZCrVFMsCWaLmVjle3Dkusc5hH7WaWqBRReaOvzsmu
 zsgTJx/dsQLrw==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Cc: "development@efficientek.com" <development@efficientek.com>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: [PATCH v2] Fix possible integer overflow in i386-pc mode with large
 partitions
Message-ID: <UH-J0LOPqsZuGPkRXs1I0uqLMNiQBLXmlgq5xn3pSQB3s8qMSnxJc630-Wo1uoOpegNn1i-HyK2RaSvhGEaw7x83CiRQo6gDh_E8_vCNH3o=@fomin.one>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.17; envelope-from=maxim@fomin.one;
 helo=mail-4317.proton.ch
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
X-List-Received-Date: Wed, 28 Dec 2022 17:40:19 -0000

From f9e2970e5731f13fdc506dbf5c722fd24b20a1aa Mon Sep 17 00:00:00 2001
From: Maxim Fomin <maxim@fomin.one>
Date: Wed, 28 Dec 2022 20:25:05 +0000
Subject: [PATCH v2] Fix possible integer overflow in i386-pc mode with larg=
e
 partitions

The i386-pc mode supports MBR partition scheme
where maximum partition size is 2 TiB. In case
of large partitions left shift expression with
unsigned long int 'length' object may cause
integer overflow making calculated partition
size less than true value. This issue is fixed
by increasing the size of 'length' integer type.
---
 grub-core/kern/fs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
index b9508296d..7ad0aaf4e 100644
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
--=20
2.39.0



