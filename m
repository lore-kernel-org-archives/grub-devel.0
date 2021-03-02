Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Oe-0006BE-BY
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34268)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oa-00064O-8B
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:20 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57168)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000FK-1o
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:19 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxbu6180650
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=/d5Ll7+ZMf/0bkHOp3JBmNAsIAzeAdTU/2Nq8pBVnb0=;
 b=WEUaQQEoWfaYAXLMNNFNQlJKm/4jJMecNz3CLN6jKMDml7Tl/smsbTfuA+6xefFykzbb
 MkK4r4raEiDgfYrzMbhJ2y/Nn22onB0HbXBybdK5mwsC9lFJD6J3iIXvGsQRfJp++tzw
 GXp5kfuJOH1n4R3QZvVoqxCG/H65yrDQXFW1SlyAN+GoX9B2BOd68nBvnZYDkI9NmMgm
 M7tclxzVn4a8CEiv2hQdJ/UJx26hz4wtKFZvjPa2uqyDgk8k+qBp9XpY7YxM4Vp8TG90
 YX5gP3pK6CBaoYy0evePrlj1EGWsnyQ/TTqIj0rZh35H0FsjtwPmbJ1YiH3KWddqZEtS yA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 371hhc21st-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I50JL189474
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:07 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2054.outbound.protection.outlook.com [104.47.37.54])
 by userp3030.oracle.com with ESMTP id 37000xc1ka-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=n4QX27x1QGjLWlBHldrfQmw7Ot7FJZaKFSIWxpqgA+KbKWXWwcPqn43a2G5wZDGfB2jxsDJp+7Dl5in/7joddBDLOTc7E3fs6y3uP6FZDiEub4CM7ZG5Wtv6HUjR1eMeFXGIR0b/YT/1u/CAfYWLHzgfrj/tmo0fxSCZiFD67AbldRc8ZftxcvCr2ZfNqlKg1SbutnX81y6BhmqtZQfDnHbCxAY2CFeTAohTK43kSsxZwkQz4GUSdP2WRNwjpLFafT/+AF/02Ga/lH+rCDtWJg4iF48uB6Qt4sGWsCr2Com+lbx7JYE5MxgBksKI1ULa7nj6iSgCmCPSRW1WWMAhDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/d5Ll7+ZMf/0bkHOp3JBmNAsIAzeAdTU/2Nq8pBVnb0=;
 b=ASAIw6PoRWy5qf1s1sDgMqPTQTsXpGLK4qO2od2eE949jiapsbtVTWmrGMi+pH69k7djPLSSTWD8+5PBcnxALs7M8fMFCGdAtUjHJflqRhodOeP7xEMjvBscenPfZujJlHfN2CQePcQwFlDIovsremiBKvQd9yuUz+5SLHJtjfUMosVyJ1gr7l2QU+0zkVzr/BsraeSnwpm8MvkeRndit0mkziKTxgLzyHbxkg8StLRhes18+AdwjCVth8XABzK+o+qkIm4FGQfw/sVj1yZFA3EfM9u1S36IwlEvPY7nOWo09NVDJJsIBPXz41AvhghXtDWCo+aprqK2yuYIo1pTkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/d5Ll7+ZMf/0bkHOp3JBmNAsIAzeAdTU/2Nq8pBVnb0=;
 b=pur7CXbO+nFFCEGCgglyx4fbhYiydX6VsLUQgHQiAbR1xsw0prw+Fn3q0/c/eMaFMHJKyGwrdng8AcTtGvXKXXvnyo1Eq1TpfDClFSisPOtRuQy8E45fsmAbRNDeWIgc47aELTB2bKJklHHUF2LPyVUgyrEESr23FftGfxe/+zM=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:57 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:57 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 079/117] fs/nilfs2: Reject too-large keys
Date: Tue,  2 Mar 2021 19:01:26 +0100
Message-Id: <20210302180204.23887-79-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:03:47 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 414aca66-467b-4c25-53e4-08d8dda5874d
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2225ACF1EE5B41D267C65280E3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Q4IleRFJa4ZdYEYlWsehc5JfVyr0Leq5++NcJg4A32E9vO0Q9rMnaZ2eDpe8VCwrnQPdRZzs00JowD9cbBNY+Lgctq30ve5MR3uLyHJBxAvWjp7eQ8as7LDyPupL631OgVo8OsosALSzEbBlddXtjadvYbeBGV5s6+ISoAC4cHDovmqXTtQ1O4EngVfRLTNVA9haWUPhL2yrppqx/Cl37G8mZFGpLUhS2pnzkP/G4eWZ9ijijtBzkZeEWgzUNQEUFeygnKwfwgfkHfnYCJtALBU3dTb7lRxUUsvCjzG5olCU6WR8+Cv/ZgIXnX98GSpcVQ7Z7wDVXX3tR1UbkyC1/QC1UzL9roC0jW0eQPmhVhcROESwv8uaI4JYiUxx1tjEk2XshxhRji77SDElGlbHVxJOp2qraJHZYu3JyDE8LROEQ9i9BoDbqfbw4/64fMkN6Y/by5E017LxxZ/lYH32kaMhlRVH9zTnTOHSKeWotfsTgv9WnPhDM1NtRx5FMzodUPQ1aqHq0090amxHcLGhxA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?N3c0IgjnMxfFCWFJm0buUPAtHmAhY/+bI35EroycPMtFhZePW6fKL5vtRUz7?=
 =?us-ascii?Q?Xv8i/U7StRCP2O441HWO0PA8eV1/tYL1br0OqKmB8mTvQxyz2dpblsnx2TSS?=
 =?us-ascii?Q?OUFZ0GLaDDWwm2pP+/MtDRVIEDto9VT9gcCTJJu5/C56BHMQsPQSE3srYwP7?=
 =?us-ascii?Q?yt+sthaK2zos5EpluLOSSl+ENU3s1MYSjyiWdddtfjbb0eVbP3VUuoE37IUU?=
 =?us-ascii?Q?nUid8WB0QeB7px1Kutsm8UYdKI5kO8KxCSCRP/cwmm5+ImzZ+IfdP8UKRXxW?=
 =?us-ascii?Q?0haIqPc92MN+3mjqK3AOOYuD63zTWy52RL3ENFNB+f9eCEEFNDB29CLzHuCj?=
 =?us-ascii?Q?q/bVJ4OMBNC4aXHXDywzmRYIt+awYNL+UrpNOW7c+soHrg4rzmSdSi7NWRC/?=
 =?us-ascii?Q?KHiqw4/L+W/4C4ZPImOoHoawfwgdDtVK/eQVeOw3WufYsasH3PkEZm56TjPr?=
 =?us-ascii?Q?2JeD+UkLBdRXu6xDGQ7w9k/C/eLFPo+4cgEHGJ9q+vsGK3+lMaCU5JCs0ydE?=
 =?us-ascii?Q?JOX8/1/OBtnQ8GypXxoaNyT3af+8XLKkt5oaxxrbORZdtyWdrZDKsIUFcQmj?=
 =?us-ascii?Q?e533xRR0mjz5ZA1+HYFfwqJ4n6a9r6C33pbQ5qrqy5iXK8jZpZkyhPKV1EQC?=
 =?us-ascii?Q?oKuMwTL92mtCq1nDsYDkw97SZNoqxug/jXHylOQ+kQUNPWyxPtMZUyrbw/ys?=
 =?us-ascii?Q?l85vGzgQfCabaMBgW7O5ohC+FJbQv0mGY60L0aIrmuKje8LLkonhFfCIFlf8?=
 =?us-ascii?Q?FyTo3PZ0xSf7MwStg5PE3wdBsodWRY9+R88Jh5+j9KiiHkJICYKA6zDOWubn?=
 =?us-ascii?Q?zStaJe1GkDhwLR7KRNgbXiNItCOsRZtqYlVMGRE1eF+UWJYj9FHzSizHcUXA?=
 =?us-ascii?Q?j6lKXfbpIKljq67EL1aGIfoBs0BLyrw/7KdW4w17kDeRJ5WSd+UvBbXA9EBS?=
 =?us-ascii?Q?gpreDwAq3rPE2cgO8/0fuuRhBXqpsU3v156M0k92UVmlo1Sp2KrUjhll9peG?=
 =?us-ascii?Q?aPPE+BoZ+nSKY6v6ibGhh5hqqZpnNB86nCsv/vM8hvUpCsWc0P1QbFSqNTDI?=
 =?us-ascii?Q?T7SCQbv1LDNHACssuKcoPsawgm+zXm8CqDRHVDHpv/vGjruOz7HnVg2BezOT?=
 =?us-ascii?Q?Af1kL+FwyQEth0w+t+tEmKmNEsHwtrVL2nXkLRFK6kTGeYxhLIQAF+sB2Dcf?=
 =?us-ascii?Q?D17QFi+5yZUk7h0NywsFw6ApjfxY9WO0Gd2+pDiEwql3O4LkVcKVVz4GCm3V?=
 =?us-ascii?Q?PL/dMMk+EZECABeMY3WepAWgoK3hpB/EMtBZVqRk5xZMmlwhXJj5f5EvqQKo?=
 =?us-ascii?Q?BkgK7r/2wFyOcw/RTf32C/5b?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 414aca66-467b-4c25-53e4-08d8dda5874d
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:48.4518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Envf9o4XIQs+/Gh3BQVlM2TY7N2ZCTYeb1YytoSk6SKOCMHwf7MSRO82vEWcfPdJRiJ7VW8tgPbroSvHDlH1Gw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=904 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:20 -0000

From: Daniel Axtens <dja@axtens.net>

NILFS2 has up to 7 keys, per the data structure. Do not permit array
indices in excess of that.

This catches some OOB reads. I don't know how controllable the invalidly
read data is or if that could be used later in the program.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/nilfs2.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c
index 082326f38..20053caf5 100644
--- a/grub-core/fs/nilfs2.c
+++ b/grub-core/fs/nilfs2.c
@@ -569,6 +569,11 @@ grub_nilfs2_btree_lookup (struct grub_nilfs2_data *data,
 static inline grub_uint64_t
 grub_nilfs2_direct_lookup (struct grub_nilfs2_inode *inode, grub_uint64_t key)
 {
+  if (1 + key > 6)
+    {
+      grub_error (GRUB_ERR_BAD_FS, "key is too large");
+      return 0xffffffffffffffff;
+    }
   return grub_le_to_cpu64 (inode->i_bmap[1 + key]);
 }
 
@@ -584,7 +589,7 @@ grub_nilfs2_bmap_lookup (struct grub_nilfs2_data *data,
     {
       grub_uint64_t ptr;
       ptr = grub_nilfs2_direct_lookup (inode, key);
-      if (need_translate)
+      if (ptr != ((grub_uint64_t) 0xffffffffffffffff) && need_translate)
 	ptr = grub_nilfs2_dat_translate (data, ptr);
       return ptr;
     }
-- 
2.11.0


