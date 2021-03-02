Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9OY-00063q-QA
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34230)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OW-00060S-5n
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:16 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54130)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000F1-1y
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:15 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxDc9041352
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=wRreOygFM5OpxPNfR6wQMMNZ1IOz9zsLMtO6BvaurIc=;
 b=tgXHPok+161xiw8e8dCrH+z0n4Wx0k+N6S4qVHCEKYwQ/sFL0IU9cE+FvxEqcs6E5BwP
 0zsvVul3h6G8bVogEzCPfYqU/A7/4erNV3DNi9qHXdvYpFqkAB8mhikVHI5V3JEVhMlz
 6voEKfnrFdKa+Ar97GuL2jmVQ+ccq+ccimceZPYj78sE+Txntxe809X2e8oXIJjmGXYp
 AGe57vQtMqEWg/Yvm4CJFE7uUkHrmgilcX4u2G9+VK8ZUL7y/w8t42wHQGnqoOj1neZf
 icACZGygOPkOwzEI+a6GPv00TG3xFPk7AZKUCvSgN/8dZLyI+lGalGBwVm2zTgy8p+0X mA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r35-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:06 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I50JF189474
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:05 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2054.outbound.protection.outlook.com [104.47.37.54])
 by userp3030.oracle.com with ESMTP id 37000xc1ka-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V1sPdiRJgEucz8pYC7wkOb090SWFgXxCRihUuh98KcixtqCdwXkKieNkYx3zW9ZXW4rOw7BQIMePV1a3TO8gnAZK+j+H9vXCNKLBx6rJgUcrxCZzBrhPi7IeNOOtu7ALVQQRhhhIPmWY/CBzLxbf3HbdQ7afVmS0pmrqPW7w0MWHD2ZzOptfW/zifg/mBxIFHdtn672jrzxyR6/g5nNsrlG7uQGD9cZuhiIW52zzsg8yjLuoSIrPaonhcLNOwY1u+sMXxp7HocZvJWeYAZHeY7MsoigWx3QznddsZ/BLUcbMkF7Dvywo8qgKWD+DlyZhFpDTzOzY5yBQc8bnfSHjeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wRreOygFM5OpxPNfR6wQMMNZ1IOz9zsLMtO6BvaurIc=;
 b=RPnyG4UCUhSYil15LXzjaTEBqKQ89GawJzuV49uFtBC1CXyrE7rLl4RlacUo6QIRn/lDeiT16qiDBlnfy216t3djwDTRh1RAQRldkqrtyJyT8O/wGGrsB8OtaFj4cmVJuRV+seTTGpBk3G3yNDFcNj8U27a8aMZoKl+QxARVjlBb02P4T9VComeI7aQPzShOYWCl5hijUomGU/ObKe2HjC6Nxdn2Zk5N7AU5yQHShzfE0AhTGdruwS3B0W2SLVz/5lnmYkoDl+qx03vlzhZQMV0Nz+Fdd7mVMzCJQgnPFTtTtT+u0U6xNTeYTMfxcg7knTwqX614gFFptI+kSqNGOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wRreOygFM5OpxPNfR6wQMMNZ1IOz9zsLMtO6BvaurIc=;
 b=CY94+CZaK9BSnVLKNRZjvTgYqiraKY6zvMI05XWaS7MBdF1JW3Etf6cA/37JCj8DxE8Q52Caflc95tzGZZnjE7vGCPrq2+l93ZYbivMC2nWXKNeCjyqp1gKt97aSiyicFQdxIj6+Z0Pzf1vWuKCZuC6gXjOPEB5Jkt/lgt73Uc8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:56 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:56 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 078/117] fs/jfs: Catch infinite recursion
Date: Tue,  2 Mar 2021 19:01:25 +0100
Message-Id: <20210302180204.23887-78-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:46 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0eb34e4e-7556-4c4a-6968-08d8dda58661
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB222574CA75A4724DBA440BBCE3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: wA+gVl7uHSsKS0KLBzk6Fg7Sq6ygkfJQ9IJJcHIhUbfYSbGrtPOcVHbeba6U06qINAoGi3zzIh+U/wHbJEey3jGCiNxFS3Yo4/JTE6xmmC53a5IlINAN5358dirowRaqnN0SceG5lOfWKRx9C7UaOO7OBe7FEpWPZQQSoK4FfXEFvEulFoVqkdnLSb3GHqoH3niUnpJpohXOpfhmu9YeAHML/0PoH1MEaO//23E5wcNrc4DbEn2o1bUQP4J435O96OvlVU9tA2/ylgVywr8rcUWLMYYnB2319eT1GLLtPQFfhAvW7MAyDBkJhYd75ygpEIiqe7eKVXswG1CrP1yrQGlGRasQgV6B413vZ3kO/y59OQ93xeAp8Z+gd6TvDiMKFd7/hI8HUL6GZsxyk8XxIA/e48Hfz2oxw8tdIWpmXm2OwmHOU+4eXQ2Xq/ILg3Pnddm7lW5CCt6bUIbTwAWtL6Nl2UN25qKUQ2oyWRS6031/yJvephDVKrQVNvBaR8k2q8tNOGn2cNCLcBTXtIKwXQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?p2z4U3AmdDh/wQOjfm2gljFBrhMzUnXdkoRiVeCWFJP+KaJeYWBL0Hl21QUc?=
 =?us-ascii?Q?YAvmrgTSvFVNb4rnxvSQR657/6VbD55OQ/Idg3i9SVaFcendIxe8x/07nHbj?=
 =?us-ascii?Q?lixafa+V7y564MwNsAaz3wfbUMnxUv+/7KY4OK2xgYoDs4bG06vSwkmgVRYr?=
 =?us-ascii?Q?y658KrHB+/UAVfjrqxEvBAyXGClRuJ8JlRPqZ042s9KlLZCg6jtdvaqoBGhp?=
 =?us-ascii?Q?I0WyFWrI7Q3hsRBD7ql4mDC3rgKmY5mKQ5jDKACN8duGX5s82nzCkEtQqrK2?=
 =?us-ascii?Q?oBdf1jp8jLspNLqIsNhU+hj5yUrfhuvnjC4EnZYQVg0VV9lnSJcrJTp5AH2O?=
 =?us-ascii?Q?e4ljmQvFf3b50bSwwj0EOdC4q61ppNX1u9XTkCnqXNoMxXaUrz1z10grxgkq?=
 =?us-ascii?Q?s1ixHUOcKiAkEpths5VlptSqO+fiOZt6ryC2cs+TWQWib2UQmFYt9S9gEMYP?=
 =?us-ascii?Q?3EoxYxUWOTBtguwzEpDwrS94EUGIBURwYwOtJFCw5Yed0CBl06x20y5VutsN?=
 =?us-ascii?Q?G/NuHhtLHem5s5NqaQ2Ts1I6jOUWBnKl2AOGJ7Z6EZhraZhmWF7d2vK1xrYT?=
 =?us-ascii?Q?cg6um+nP1YuUdkwYiTtuX2nBpPejbJceCSEhE/CQ+KVwdgDySCNgMulWEEZh?=
 =?us-ascii?Q?qUzqN1lUsgX6TERzJdO7o8nuEP+7h884vIejVMl/+R16d/ncX8wTszz1M4Mk?=
 =?us-ascii?Q?fYQYhQjaJs81/O+n/Hv9M02gHPXBPpTZrahwqAmCfpeWyAcZx3R3XjN3oUux?=
 =?us-ascii?Q?/XmKGCIY3rQ8ZtfU4YDqTzc+tRL1nYL2mDgFJz+mszhCOh+U6oLTg+UNGDzh?=
 =?us-ascii?Q?Wvgqwz3b4Sc3bjE4mfZ0Gf4PKbmBGbBfHErYn0IpMOApNMcPz4bV2010bjt2?=
 =?us-ascii?Q?+cEtXCrEZO4VxuwFid+ZFAZH/nFvwdSBvW+ZlROhVqJJJswecAyQ7TPWk5lJ?=
 =?us-ascii?Q?/F1WlYFBIMf6po6CNtQdNoqfGFx+0nRqXt1UflCUdyyQqHTphat9J4Fp0Dou?=
 =?us-ascii?Q?l6uP7j+xfyuHm+j/b09jEGaCLU6tDsAz8tVrYQcZtOM77f+IcHY8wEh+CGFF?=
 =?us-ascii?Q?oqUClmIFdJSfPv8vprpidkY0I/jr75N8U7//Pir36aW6qZN5Pt5HBsrCqNUK?=
 =?us-ascii?Q?1cYg72WRKi3f4uxf4VlfKquA3fIXsiTuxt+yAD6eMVVlWJYoSnyv2p7dQkPV?=
 =?us-ascii?Q?gcbY4jpM+HdlS+R4G3fD9dyWD8DgUyetVAGxYc2d+nrI09yc8ru+S3mlPUwc?=
 =?us-ascii?Q?1gTD401eEh1IYpqpUYGfHF4b/UAcm3xMeEwV2P8uSyDm2yr52Kf3c+/+jyRS?=
 =?us-ascii?Q?zjG/sqqH1UliD0UR8+wzcLRA?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eb34e4e-7556-4c4a-6968-08d8dda58661
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:47.4713 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MVqt6mkCrvHUKZo4qN4P51iyIBt+LQBjt7sZYaLBDoMocha6goD/Chk2Fxm6FZJxoSJsDP4UHrMclndTTCqVqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:16 -0000

From: Daniel Axtens <dja@axtens.net>

It's possible with a fuzzed filesystem for JFS to keep getblk()-ing
the same data over and over again, leading to stack exhaustion.

Check if we'd be calling the function with exactly the same data as
was passed in, and if so abort.

I'm not sure what the performance impact of this is and am open to
better ideas.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/jfs.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c
index 804c42d31..6f7c43904 100644
--- a/grub-core/fs/jfs.c
+++ b/grub-core/fs/jfs.c
@@ -304,7 +304,16 @@ getblk (struct grub_jfs_treehead *treehead,
 			   << (grub_le_to_cpu16 (data->sblock.log2_blksz)
 			       - GRUB_DISK_SECTOR_BITS), 0,
 			   sizeof (*tree), (char *) tree))
-	ret = getblk (&tree->treehead, &tree->extents[0], 254, data, blk);
+	{
+	  if (grub_memcmp (&tree->treehead, treehead, sizeof (struct grub_jfs_treehead)) ||
+	      grub_memcmp (&tree->extents, extents, 254 * sizeof (struct grub_jfs_tree_extent)))
+	    ret = getblk (&tree->treehead, &tree->extents[0], 254, data, blk);
+	  else
+	    {
+	      grub_error (GRUB_ERR_BAD_FS, "jfs: infinite recursion detected");
+	      ret = -1;
+	    }
+	}
       grub_free (tree);
       return ret;
     }
-- 
2.11.0


