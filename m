Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qO8a3-00007s-1a
	for mharc-grub-devel@gnu.org; Mon, 24 Jul 2023 23:19:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1qO8a1-00007k-RL
 for grub-devel@gnu.org; Mon, 24 Jul 2023 23:19:21 -0400
Received: from szxga02-in.huawei.com ([45.249.212.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1qO8Zz-0000MQ-9q
 for grub-devel@gnu.org; Mon, 24 Jul 2023 23:19:21 -0400
Received: from dggpeml500002.china.huawei.com (unknown [172.30.72.55])
 by szxga02-in.huawei.com (SkyGuard) with ESMTP id 4R92Jm1s07zVjxQ
 for <grub-devel@gnu.org>; Tue, 25 Jul 2023 11:17:28 +0800 (CST)
Received: from huawei.com (10.136.117.208) by dggpeml500002.china.huawei.com
 (7.185.36.158) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.27; Tue, 25 Jul
 2023 11:18:59 +0800
From: Qiumiao Zhang <zhangqiumiao1@huawei.com>
To: <grub-devel@gnu.org>
CC: <fengtao40@huawei.com>, <zhangqiumiao1@huawei.com>, <yanan@huawei.com>
Subject: [PATCH] util/grub-mount: fix memory leak in fuse_getattr
Date: Tue, 25 Jul 2023 11:18:59 +0800
Message-ID: <20230725031859.920-1-zhangqiumiao1@huawei.com>
X-Mailer: git-send-email 2.28.0.windows.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Originating-IP: [10.136.117.208]
X-ClientProxiedBy: dggems705-chm.china.huawei.com (10.3.19.182) To
 dggpeml500002.china.huawei.com (7.185.36.158)
X-CFilter-Loop: Reflected
Received-SPF: pass client-ip=45.249.212.188;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga02-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 25 Jul 2023 03:19:22 -0000

Signed-off-by: Qiumiao Zhang <zhangqiumiao1@huawei.com>
---
 util/grub-mount.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/util/grub-mount.c b/util/grub-mount.c
index 1c35b6a6e..c69889df9 100644
--- a/util/grub-mount.c
+++ b/util/grub-mount.c
@@ -198,6 +198,7 @@ fuse_getattr (const char *path, struct stat *st,
   (fs->fs_dir) (dev, path2, fuse_getattr_find_file, &ctx);
 
   grub_free (path2);
+  free (pathname);
   if (!ctx.file_exists)
     {
       grub_errno = GRUB_ERR_NONE;
-- 
2.28.0.windows.1


