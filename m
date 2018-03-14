Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew2yS-0001Fd-Ne
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35593)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ew2yQ-0001DI-2N
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ew2yP-0001zv-B3
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:30 -0400
Received: from johnlane.plus.com ([212.159.104.145]:58323
	helo=sodium.amajohn.co.uk)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <grub@jelmail.com>) id 1ew2yP-0001y8-3d
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:29 -0400
Received: by sodium.amajohn.co.uk (Postfix, from userid 1000)
	id 35FACAF6; Wed, 14 Mar 2018 09:45:09 +0000 (GMT)
Received: from hydrogen.lan (hydrogen.amajohn.co.uk [10.0.200.1])
	by sodium.amajohn.co.uk (Postfix) with ESMTPSA id 18D48ADB;
	Wed, 14 Mar 2018 09:45:06 +0000 (GMT)
From: John Lane <grub@jelmail.com>
To: grub-devel@gnu.org
Cc: Denis Kasak <dkasak@termina.org.uk>
Subject: [PATCH 6/7] Retain constness of parameters.
Date: Wed, 14 Mar 2018 09:45:03 +0000
Message-Id: <20180314094504.6177-6-grub@jelmail.com>
X-Mailer: git-send-email 2.16.2
In-Reply-To: <20180314094504.6177-1-grub@jelmail.com>
References: <20180314094504.6177-1-grub@jelmail.com>
X-Outbound-Checked: Yes
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 212.159.104.145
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
X-List-Received-Date: Wed, 14 Mar 2018 09:45:31 -0000

From: Denis Kasak <dkasak@termina.org.uk>

---
 grub-core/disk/cryptodisk.c | 2 +-
 include/grub/cryptodisk.h   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index c442d3a34..6fc2c23aa 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -115,7 +115,7 @@ gf_mul_be (grub_uint8_t *o, const grub_uint8_t *a, const grub_uint8_t *b)
 }
 
 int
-grub_cryptodisk_uuidcmp(char *uuid_a, char *uuid_b)
+grub_cryptodisk_uuidcmp(const char *uuid_a, const char *uuid_b)
 {
   while ((*uuid_a != '\0') && (*uuid_b != '\0'))
     {
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index 01c02696e..cd6a54582 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -169,5 +169,5 @@ grub_cryptodisk_t grub_cryptodisk_create (grub_disk_t disk, char *uuid,
 				   char *ciphername, char *ciphermode, char *digest);
 
 int
-grub_cryptodisk_uuidcmp(char *uuid_a, char *uuid_b);
+grub_cryptodisk_uuidcmp(const char *uuid_a, const char *uuid_b);
 #endif
-- 
2.16.2


