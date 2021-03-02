Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Os-0006Va-Tm
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OY-00063Z-Hc
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:20 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54062)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OM-0000Ec-Hs
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:18 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx45h039682
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=N525OxkHj8zTwIQWgfbXkLOXXq7E3j8zeP39wDCUjrc=;
 b=XKDiw3MfoUOCbA8gwU0MRx9d1j5Biu/z9mBjF5hGopSk+ZrAPYRmZ5ArJPzgp3KnNpTY
 zL44sY5hL1bl9EnUwPR52nMLcsk6AEy1mQ3rcuQUVj67yZvJupFx25ICJoXg6b5ONsdk
 rf3nQJvrNqaGR1XOqPLLuJ2Ktjd+CzYN398Vw0ku+MdrBd//n6x8ylXrq3Wat0Bb+gN2
 5m6RxhWW7Pffio+oC9+ztKMjrnW/g/WVBteuP9gd2T66gD9ieaIIQv2artRoh306CCSM
 K3qh8BU2AIrQadbg/BPap+0pV8jA/z5f6LYrvOhPJWe9s+jZEe++nSragToOK7flSarE kg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r2h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:03 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I50J8189474
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:03 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2054.outbound.protection.outlook.com [104.47.37.54])
 by userp3030.oracle.com with ESMTP id 37000xc1ka-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I2BCo5M7n46W8Y8wowugqAA7lmNDsABcIUP+PecXWDYEW7UW0Z/kMpBfZHV84S+LHZppdLaVDJGcdlzgaPVWbHDlFXq4sYryJnt9BPlheVszn1YtQNoCIahl21znU9KdhgS4sSiliCzy9tNpEK/vpNYwiWqgskpo2TLrrgpW3ROmHRw3RHe1ubwqgCjG4xYCVgoUArZpGuyvIG9g45m5bTaDYYq6cLtPHEtVFspogCrI9L5XGLHLQUc1R05rc6g+CEGMG53xuW3G+Gt1jX0UmMsQIboXI56jnswq2tOBejP2TK8RWD9uXHeyw6oZtMBIYpk7ApJo1rhF/wApM7DaRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N525OxkHj8zTwIQWgfbXkLOXXq7E3j8zeP39wDCUjrc=;
 b=ZKSSVSAYbzOWKvLOr7TpCqykYyh7xFdVHEzfT8eMAFC1gp0zUyVR5CKo/sk5gryCUFc8vaoTNdeEPvkoYrwSbRRfTSJd7JgJVRYTDJIVBftubY59VSt4Ea26b3mxjgT0qZcD1rWqVePnxJsd3sfmN9qwRgGRzoY5xs/l+rTB4lqetMYHBv7GSD65EdsUKgFHQXUDyPFh/PqnSr+qJNBd43IRMqPPNL+P9N2xBej3a2x7epRNZOEq6p+pjxE3rL9IbuPhY34NzE/8+/ai3hXBfImFo2hkTfixJpgzreCJBXkSLDJajnq8spZttlJPcMSgimjg82FDhLQQ3AgDjBCGRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N525OxkHj8zTwIQWgfbXkLOXXq7E3j8zeP39wDCUjrc=;
 b=K70Sf7PZjCJuvZ0Ri0Ptw9Xtm6zOGgmN8WALT62QHNadd1LSEQHdAr2njS2/LAxjuvziRRynK1VWy8uASgSSc/HI9ikuLaOqm8dordrOVH9f8JZF3bJ0zqqC0ExLd+Oz87Pdt8yqQTMnC/4HgFzAKsqijnxCl9JT7ccesNqDrfE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:52 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:52 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 075/117] fs/sfs: Fix over-read of root object name
Date: Tue,  2 Mar 2021 19:01:22 +0100
Message-Id: <20210302180204.23887-75-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:43 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 28636d35-d4a8-462e-8831-08d8dda584ba
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2225C81ABC7E731E74BB148EE3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: tnyPXNcl7YA3gfpnlDtevch6/rGdWtT0IA2hOUQWpv0iD4Js7qJq9nQfWGNeCguahutHCBaukJfP/yF0rMb0swpE7615NoYhKZCqWIcGhGLI38liLUlRV9U5S5TiOZh0yCbAC2iR6+A9yi/lNc+li8FbzShVXOrk5WUe+NHfB3VYSQdQ0dWpJuxl+e9ZCK2xm1A5wcsx7l3yLFv+vncwSOiJmDgXTDmVILMS538dY6fBzQ+K+hotVkO/iOBd3FtqK/InX1lyV33vhTsiCvpThNSzOIixS4/cPx0eckZQCUl84CDR/WauEGgXLsiFHdOw/vjwz7BK008c1yE6TjABcOPQqE46v2QzU2iPn5ofW3Uhg7eTrEt9ObJOmCOC6YfI90J1mwUz1EuoVFRvVBYsV/v5Fk4Lr0OVifPL/Gel+H9Zx+hNtSHu+yyH7ksWgp6qB4uHJwPnudkRaslALcbsEhAZ9Cbd7v0df5Cm2qNZUVisPewwtKiFSI0np4+e7izcdv1AXG4h5SJKbgmXZWNxtg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?q1VtXrgrhi+Q6zxPPBsS3L3l14ELWQPYml7hBcn9EJwLPLYHJF5c5ieE5/b7?=
 =?us-ascii?Q?oDro09/bSRTJKFWFJADHeLyXyBJHiHzEB5JVCXQA7qb1GARqnC3ofHxe93DV?=
 =?us-ascii?Q?NOFc0MWRt9Z0nNMXcPRcSz3zNymcKoN52LRV6qDmshMcwdgDe8PiF/O7heB/?=
 =?us-ascii?Q?f7S9FiqfhPk6aPHEWYFlLMWe7na+p7wF4X95Ujmq384PDaWcQHxh1cH2oShZ?=
 =?us-ascii?Q?Hv7ICzbYNlD0OM8Z2MtTjGWxxsnaD8nnqVWY8IvE8jA7NR3PZXYZ/rTpkXlU?=
 =?us-ascii?Q?PxLBLJ2pI8J/9oIk4FC95vO6IPlm4EE1wp1XTcGZ+3de9K/f/0cEs8o4LkOQ?=
 =?us-ascii?Q?dV4cnsQGYCdrKPmVLsJF49fgE3WKcz/j0fohFLQBzBb0EOKL0xrF82XyvHNz?=
 =?us-ascii?Q?PB45VfYJL6F1vVEdqW513vYv19KxgSlMxNFreLVEHkT+8ilFbT2bU5dD7KfM?=
 =?us-ascii?Q?EaGpIyLZ9PQ4OcRRnTqViYLdSCDj7FCdwJhfa/vPJd03OzdW1SZFQqHVvNma?=
 =?us-ascii?Q?8uwH45Dv/FP4sYt+vhu5KfmBc9T4aHsNkHkn757NGdaLPCWV6W+5unr4AV49?=
 =?us-ascii?Q?fYxC66YSwWUY1YUHGzBhh3kyuUfEjv2D6vdFpE698TmaZ1J6vU6HaXDceOaN?=
 =?us-ascii?Q?lMe7Ppk+1dicHyIJ8GWzCPEhIMiwpqzO2bxytwdvqFhqZWwx2Pv/dNzeiFz2?=
 =?us-ascii?Q?j04vQ5BQqEklKfAf7okKsvWcMSatZ4F+HBY4bI5rdi3VdrLnpVDaU0g207t7?=
 =?us-ascii?Q?ilrXuVZv8ul2GRVFRWjV9NnUEJ9xBSuMyPY1gawFrswPFo1zcaZ1RF0rQZeW?=
 =?us-ascii?Q?CbVIoxWQpVNG64zgcAJN9/njEF2sXCZx7tPFZ4FcHsXPupyFAy9Cy/zhjIm7?=
 =?us-ascii?Q?s6YbgZblwp1f5HY2fowO0CM8dMHfDMe/qdssxctf6ocumK2WD6yxRJhhBMAn?=
 =?us-ascii?Q?tpFpz72FnKBQgq45kLNshn+iGly3IXNgrbyV6WiwSlOHX4oJ1NzlewkEGAFJ?=
 =?us-ascii?Q?b5g8PaT/wqFWAWoPLcPPDTj2xHRs2Od4C9QXh2tzZe66ny4RxZ8YCrkWdCCs?=
 =?us-ascii?Q?E6aFSvYktWboRl0fM2AP4OQtzjTow5AQHl+xeswX9a0CAXL01zzLSnHWDnwv?=
 =?us-ascii?Q?1YBF29pLXrin1mkcer0ZwC1npJGUuJe1lGjYqO3Lh0lbicPgJvilHS7TIuiV?=
 =?us-ascii?Q?61itkjn7eK6+37i8+orqyLVmTY7SLrOHR9GiMiWnW5DuNkCQtbmyqGSaT42o?=
 =?us-ascii?Q?y444/beliHag9qCmgTPFJx6p1VxFqgWp1oxHWrrs7aPNRl30VyYt5C+401ar?=
 =?us-ascii?Q?EjOqG61tzDcu3IOVWf2CHyaX?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28636d35-d4a8-462e-8831-08d8dda584ba
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:44.0783 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TSDMuotVaapzO20D/JVGoQraIUpx/9yh+uQG2aq4IbCrXioUm/TZht0kfmkbW2xmVws6TGlaw2bxNS+0qOJ2hg==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:20 -0000

From: Daniel Axtens <dja@axtens.net>

There's a read of the name of the root object that assumes that the name
is nul-terminated within the root block. This isn't guaranteed - it seems
SFS would require you to read multiple blocks to get a full name in general,
but maybe that doesn't apply to the root object.

Either way, figure out how much space is left in the root block and don't
over-read it. This fixes some OOB reads.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/sfs.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/sfs.c b/grub-core/fs/sfs.c
index de2b107a4..983e88008 100644
--- a/grub-core/fs/sfs.c
+++ b/grub-core/fs/sfs.c
@@ -373,6 +373,7 @@ grub_sfs_mount (grub_disk_t disk)
   struct grub_sfs_objc *rootobjc;
   char *rootobjc_data = 0;
   grub_uint32_t blk;
+  unsigned int max_len;
 
   data = grub_malloc (sizeof (*data));
   if (!data)
@@ -421,7 +422,13 @@ grub_sfs_mount (grub_disk_t disk)
   data->diropen.data = data;
   data->diropen.cache = 0;
   data->disk = disk;
-  data->label = grub_strdup ((char *) (rootobjc->objects[0].filename));
+
+  /* We only read 1 block of data, so truncate the name if needed. */
+  max_len = ((GRUB_DISK_SECTOR_SIZE << data->log_blocksize)
+	     - 24    /* offsetof (struct grub_sfs_objc, objects) */
+	     - 25);  /* offsetof (struct grub_sfs_obj, filename) */
+  data->label = grub_zalloc (max_len + 1);
+  grub_strncpy (data->label, (char *) rootobjc->objects[0].filename, max_len);
 
   grub_free (rootobjc_data);
   return data;
-- 
2.11.0


