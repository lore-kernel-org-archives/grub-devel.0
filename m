Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nZ999-0007LP-Hb
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2022 06:32:19 -0400
Received: from eggs.gnu.org ([209.51.188.92]:45032)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nZ998-0007HN-91
 for grub-devel@gnu.org; Tue, 29 Mar 2022 06:32:18 -0400
Received: from rateau.libregerbil.fr ([195.154.177.100]:35428
 helo=mx.libregerbil.fr)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nZ995-0000Xi-H5
 for grub-devel@gnu.org; Tue, 29 Mar 2022 06:32:17 -0400
Received: from seau.ir5.eu (lfbn-idf1-1-2296-111.w92-151.abo.wanadoo.fr
 [92.151.91.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (Client did not present a certificate)
 by mx.libregerbil.fr (Postfix) with ESMTPSA id 4KSQqH2vBqz33Ht
 for <grub-devel@gnu.org>; Tue, 29 Mar 2022 12:32:11 +0200 (CEST)
From: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
To: grub-devel@gnu.org
Subject: [PATCH v2 2/3] commands/probe: improve support of LUKS2 devices
Date: Tue, 29 Mar 2022 12:31:57 +0200
Message-Id: <20220329103158.4096409-3-pierre-louis.bonicoli@libregerbil.fr>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.154.177.100;
 envelope-from=pierre-louis.bonicoli@libregerbil.fr; helo=mx.libregerbil.fr
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 29 Mar 2022 10:32:18 -0000

The --target=drive option of the probe command doesn't handle LUKS2
devices:

  # dd if=/dev/zero of=data count=10 bs=1M
  # losetup --show -f data
  /dev/loop4
  # echo -n pass | cryptsetup luksFormat -v --type luks2 /dev/loop4
  Key slot 0 created.
  Command successful.
  # echo -n pass | cryptsetup -v open /dev/loop4 test
  No usable token is available.
  Key slot 0 unlocked.
  Command successful.
  # grub-probe --device /dev/mapper/test --target=drive
  (hostdisk//dev/mapper/test)

The updated output:

  # grub-probe --device /dev/mapper/test --target=drive
  (cryptouuid/be6f4e00637148a9a40453fe9cb7f0a5)
---
 grub-core/osdep/devmapper/getroot.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
index 9ba5c9865..96781714c 100644
--- a/grub-core/osdep/devmapper/getroot.c
+++ b/grub-core/osdep/devmapper/getroot.c
@@ -138,7 +138,8 @@ grub_util_get_dm_abstraction (const char *os_dev)
       grub_free (uuid);
       return GRUB_DEV_ABSTRACTION_LVM;
     }
-  if (strncmp (uuid, "CRYPT-LUKS1-", 12) == 0)
+  if (strncmp (uuid, "CRYPT-LUKS1-", sizeof ("CRYPT-LUKS1-") - 1) == 0
+      || strncmp (uuid, "CRYPT-LUKS2-", sizeof ("CRYPT-LUKS2-") - 1) == 0)
     {
       grub_free (uuid);
       return GRUB_DEV_ABSTRACTION_LUKS;
-- 
2.35.1


