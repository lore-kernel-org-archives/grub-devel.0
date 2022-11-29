Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ozwiA-0007Pv-Tg
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2022 04:15:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fengtao40@huawei.com>)
 id 1ozwi7-0007Nz-SH
 for grub-devel@gnu.org; Tue, 29 Nov 2022 04:15:27 -0500
Received: from szxga03-in.huawei.com ([45.249.212.189])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fengtao40@huawei.com>)
 id 1ozwhn-0000j8-Ru
 for grub-devel@gnu.org; Tue, 29 Nov 2022 04:15:09 -0500
Received: from dggemv711-chm.china.huawei.com (unknown [172.30.72.55])
 by szxga03-in.huawei.com (SkyGuard) with ESMTP id 4NLxR42gSSzJntQ;
 Tue, 29 Nov 2022 17:11:28 +0800 (CST)
Received: from kwepemm600019.china.huawei.com (7.193.23.64) by
 dggemv711-chm.china.huawei.com (10.1.198.66) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.31; Tue, 29 Nov 2022 17:14:50 +0800
Received: from huawei.com (10.44.134.232) by kwepemm600019.china.huawei.com
 (7.193.23.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2375.31; Tue, 29 Nov
 2022 17:14:50 +0800
From: t.feng <fengtao40@huawei.com>
To: <grub-devel@gnu.org>
CC: <fengtao40@huawei.com>, <daniel.kiper@oracle.com>, <yanan@huawei.com>,
 <zhaowei23@huawei.com>
Subject: [PATCH V2 0/9] fix memory leaks in fs module
Date: Tue, 29 Nov 2022 17:14:06 +0800
Message-ID: <20221129091415.759389-1-fengtao40@huawei.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Originating-IP: [10.44.134.232]
X-ClientProxiedBy: dggems704-chm.china.huawei.com (10.3.19.181) To
 kwepemm600019.china.huawei.com (7.193.23.64)
X-CFilter-Loop: Reflected
Received-SPF: pass client-ip=45.249.212.189; envelope-from=fengtao40@huawei.com;
 helo=szxga03-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 29 Nov 2022 09:15:28 -0000

Hi all,
I am doing code review in grub-core/fs module and I found some
memory leaks.

V2:
  use goto statement in fs/minix and fs/ntfs.

**************************

t.feng (9):
  fs/affs:Fix memory leaks in grub_affs_create_node
  fs/btrfs: Fix memory leak in find_path
  fs/minix: Fix memory leak in grub_minix_lookup_symlink
  fs/ntfs: Fix memory leak in  grub_ntfs_read_symlink
  fs/bfs: Fix memory leak in read_bfs_file
  fs/hfsplus: Fix memory leak in grub_hfsplus_btree_search
  fs/iso9660: Fix memory leak in grub_iso9660_susp_iterate
  fs/squash4: Fix memeory leak in grub_squash_iterate_dir
  fs/xfs: Fix memory leaks in xfs

 grub-core/fs/affs.c    | 11 +++--------
 grub-core/fs/bfs.c     |  2 ++
 grub-core/fs/btrfs.c   |  7 ++++++-
 grub-core/fs/hfsplus.c |  5 ++++-
 grub-core/fs/iso9660.c | 10 ++++++++--
 grub-core/fs/minix.c   |  6 ++++--
 grub-core/fs/ntfs.c    | 26 +++++++++++++++-----------
 grub-core/fs/squash4.c | 20 ++++++++++++++++----
 grub-core/fs/xfs.c     | 11 +++++++++--
 9 files changed, 67 insertions(+), 31 deletions(-)

-- 
2.27.0


