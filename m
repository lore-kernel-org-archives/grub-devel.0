Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ljEii-0005jY-PO
	for mharc-grub-devel@gnu.org; Wed, 19 May 2021 01:26:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47958)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob@smtp-1.87k.net>)
 id 1ljEih-0005gw-9L
 for grub-devel@gnu.org; Wed, 19 May 2021 01:26:11 -0400
Received: from 162-245.23-133.public.monkeybrains.net ([162.245.23.133]:51776
 helo=smtp-1.87k.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob@smtp-1.87k.net>)
 id 1ljEif-0008PL-82
 for grub-devel@gnu.org; Wed, 19 May 2021 01:26:11 -0400
Received: by smtp-1.87k.net (Postfix, from userid 501)
 id 52F001C7EAED; Tue, 18 May 2021 22:16:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=87k.net; s=mail;
 t=1621401378; bh=yardIXkdm3DneY4rl4sflIEGQLlA9l0HojqsU9EYRy8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=mftJWrADZKWhB5uy4R1FGHcSVZO9lK/ZRo+M/Ql0rEuaF8rHy3rIkp4gat6IVOwQl
 XCGkH/m2kZUllgu7nistOfdPhJHCoRf4pzA5mfSmukiUe4YpPXbtxsq7+aSLfTB6xo
 YncjTekm6eICw8BKtNSD54D99N2NHzu+cjDSJs9Q=
From: jacob berkman <jacob@87k.net>
To: grub-devel@gnu.org
Cc: jacob berkman <jacob@87k.net>
Subject: [PATCH 3/3] Use size_t printf format to match type
Date: Tue, 18 May 2021 22:14:15 -0700
Message-Id: <20210519051415.847-4-jacob@87k.net>
X-Mailer: git-send-email 2.30.1 (Apple Git-130)
In-Reply-To: <20210519051415.847-1-jacob@87k.net>
References: <20210519051415.847-1-jacob@87k.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=162.245.23.133; envelope-from=jacob@smtp-1.87k.net;
 helo=smtp-1.87k.net
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RDNS_DYNAMIC=0.982,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 TVD_RCVD_IP=0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 19 May 2021 05:26:11 -0000

---
 grub-core/fs/zfs/zfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index f9e755197..a29db8827 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -1881,8 +1881,8 @@ zio_read (blkptr_t *bp, grub_zfs_endian_t endian, void **buf,
 	        << SPA_MINBLOCKSHIFT));
       psize = get_psize (bp, endian);
     }
-  grub_dprintf("zfs", "zio_read: E %d: size %" PRIdGRUB_SSIZE "/%"
-	       PRIdGRUB_SSIZE "\n", (int)BP_IS_EMBEDDED(bp), lsize, psize);
+  grub_dprintf("zfs", "zio_read: E %d: size %" PRIuGRUB_SIZE "/%"
+	       PRIuGRUB_SIZE "\n", (int)BP_IS_EMBEDDED(bp), lsize, psize);
 
   if (size)
     *size = lsize;
-- 
2.30.1 (Apple Git-130)


