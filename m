Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ml-0002iD-HX
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33204)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Mf-0002OS-H7
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:21 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46400)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MZ-0008PX-Le
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:21 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0lva102336
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=vraEyzihRlxbUfVzeCsjA17liJGXIakM52wZfwhqCZ0=;
 b=GeYzJphYItuY/RcsGxPoHPBYP/JeY2/xPPKKQrn3rZQ3Mqg5fb4Gn4AobsZecNItr0Y3
 Zz0ACNGSkdWfvNGLn7ISAlhWqWh1xszCZxFRoNUodH2FXzX4+Uaet0OluV+LjSRuFLa/
 TiHrH7ZKmY1hdiW3JvaXeh9VCg2tm9azSHIpAk0gCMNkyKxcyP8EK+jaJpAFp1z5ow2R
 +lFO9hdXP5jj3NUCvNBpsyLfGm78eKRXelq1wwNuZOJPJwhbhfeYQlbvr9mIhScMiQOT
 B97XI63wn08XO1LGywr2/moCjr8jbxSeEcj+fHykbszichb8lSP77AvrNGLRGq4i56lX KQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8khf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:14 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13DS135214
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:13 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgna0-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VBIcI+Cu2lK1oICdvR8dRBbSTUZXpg3xs5fRxQlXUCvjveaSBIXy2eIPaNkBI7xswfPxKzhZljnldQJSbEyfMb4KYhVQkql+m6nvseeHKU2lSHXwOWR5ed4VM2I2f9Wy+TtNYxsROC8W8TZpXECFPiChtNdDqVZY8WN7jXW7BI7kXTTk3DJ0SG7C3eNKmRBSmVv0EqLF3hx2LLHFHy0xzIO9k6dO0b+YCIo8YHpcKX0kXKpWA/Kt7cPPmvamuXcZ8EDT54+d3FtB8p/0FEKHX9v9J40z67F7+HrUqAQ6Cx6qbEhrJEuq/o1X6ajU3FAMiyk53EsuZ5OOja32OhXEUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vraEyzihRlxbUfVzeCsjA17liJGXIakM52wZfwhqCZ0=;
 b=J8nxvXKYES28LFVel2HgrkXAk1HAMtHhCBpJr+mT5ug3stexVifpzGU2hkQYIsg5KBlkBAKRdc/rRQTlaEeHLMwSxd+XINNzrMpN9g2DDa8VJ3TPtiQACVv4a3lP4kdyIBl2zjVD7GF4Z0mhrZzRot0JLp7LXiA50M4sMifWlr+wKUUflN1z2lI6oymQDzCTwgLrESfo7p6208P88wscFNEe2g2u7rM+ytAub7fYrf1F2nPQkPdYJbE2wv2enMj7fqkZuKhuIQkDIxOQpYfxD3gPzS/KgP5E+c2zq9uuQ6+a/2Z9+0e154lTa9n8VKoSvPBB8FnRmsL5nLo4YaAaOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vraEyzihRlxbUfVzeCsjA17liJGXIakM52wZfwhqCZ0=;
 b=MCp2GscjfQ7iTLalUnU50j4vE6RdlIpJwPSXD5K57uciezQqdoxJVexGizycDq7uVViM69T/FEbKpMauSBHUEKaBiC7qNApks+SrTq4QPDcp/Vjwi4AHpgklVBgSeTeyIxbQZw0KBNnXSazFE/PwouLmQqTkXh5faOeAP4JB0EE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:11 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:11 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 037/117] zfs: Fix resource leaks while constructing
 path
Date: Tue,  2 Mar 2021 19:00:44 +0100
Message-Id: <20210302180204.23887-37-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:09 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 58456066-8c0e-4e67-db8b-08d8dda570a6
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1380B6F1E5C8E0E50E6646F2E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 4NiHP8aThwrpydfBIKqj+s0C0TShOMMHSRD1w8sBzUpVLk9dTwade/8wANxZVzZsCVVkJeh5T8lnI6wboTsQpu/AKUxVAjgYEssu06tc/3saU83ulRALOe1LVckTL/9v0+OSMGSyayumQhUdhnBPuI/g4a3LJQ7GPpSSoIX0TN/uKZXZDxuVxvMASEbPBfqPni2zBm5fLWSNLa6LkvwCNd8i6kDQtjsGfo/pNcahEqC/dSirz1nzvOkLFnVICxeez63QCIncEw1tBLh40574ZBhMEtnsYXqlkTfGDQ1hmXvbaF5nw/g8BPYo2Nz2eZUWmfbnzkHacy6o6imvb5nc5CabU7/E0Ix1z0Rzx5Sr0KJlV8zrQF0SDYmDLjWAVZeKxx95uw3DazLGfa2aCb90yhBUsJEhl6tVAERxKS7jyIHmE4lAzTYCTfTY+/Dnj7BmZedgT2AsetH6KrjtVUN/2wzbL5jnmsi0Bq3EP/TwiA/fKjJPLNhZnBkVagmLSn9up3an+9hAgFCJA5txBTDRZw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?EdC8935RNoR5fe6ckgcROkBWU3mkp+ipPcbRVwBP3M33nbJdKmAwUkJoH3Dp?=
 =?us-ascii?Q?iO7yW+KdGEiAFWJbSbbeD/MjzkKoRVnr6WiZUl1mUL74BLKKAGZWN8NssoeY?=
 =?us-ascii?Q?7gpwcaUB3+/BdEAPZDnM+SktH/sY25unQu2AsgulthlzqISbVJ/LezA4iqwk?=
 =?us-ascii?Q?CLIqXNxbqfILbQxcRZJNoR0Ya42VMdDmj0CqyKyV/K0N2rJlfAsAXWgMbluU?=
 =?us-ascii?Q?BngOs6MBqvQHlSUtprnItVpCQAw2+KjpEEcYmxc6hnJxF0zyfDaEuymcaG6f?=
 =?us-ascii?Q?dJvNJ9Rt4tI06wBcJePkPawB5w6uv1OM8nYfR/DQpKrwl7qyZveVZH0Jj+/x?=
 =?us-ascii?Q?mMWtWu1FuecnlGbfZp2ZyvjmOn/c9G0wd9ZYUDbXd+5OpBDteUyXpNZn5bd9?=
 =?us-ascii?Q?VwDRWbXYHoPWB2gsDa5ndkX+6L6FwN76SDR/u8JTc7inLObYv4rQ/fZKvB7t?=
 =?us-ascii?Q?Gmq7O0/4Kuvo7M4E0HD7R/EZcbNzY4BOHE476ETSqpXh+Sno1bSl5JnoqVhE?=
 =?us-ascii?Q?cL+YdJGtMODftSM8u4ckyh/BHsFZvoZ3l8cdIQBqmi0yxEiVLdij44YFcXaH?=
 =?us-ascii?Q?Fsbc+eTrDF1rz2vy/VZ2kSQ5uKkcSL4jDTq27bqDFnVB9xBNZ4vYoYwDO8Xk?=
 =?us-ascii?Q?qRq32uRdPS5uHMwqe0uupAWfUbUt5rlTxMB+i9w9Wjr8xXqodwq0sLZjnTuc?=
 =?us-ascii?Q?BgQvpOmc0+G6nL/Gyvj7R5SrQhE8qlZZYBLnf7UcWcjqfN2Ng22t1QEdTEYe?=
 =?us-ascii?Q?fBfVBA4Rc0ZxRovRtjlFUZ1YlocOL3d+UA/BfHuGlytpWWzxfiDNwXe3T3av?=
 =?us-ascii?Q?eELL+u22dfZPJ/aAXehmTpMlgRliJcJ/o0tA+2qTVEiuGvgxaGZVCtpgOvZt?=
 =?us-ascii?Q?9b6ktXz2ryOGMOkJWLqhsx43D4yaPFuXKHpc4DkgWnhlJRxwIer4extWYXMS?=
 =?us-ascii?Q?R+V7q7G4UYv7S82y6e+7FDS+2RRacZWzKsrNIpcGyg/l9ZWqOYkVT6nofYH6?=
 =?us-ascii?Q?wRxBBgmCi30ejtPnd8sn5CBGfJvxqtD2yCVt+twKy5fzRYj7LEQMFYJLdywF?=
 =?us-ascii?Q?xzplA1dHk7vCQ+kHDpPyPGE4rNQBoMQUO2cFnOSATHq7wAhG4UeHDrfTHIiR?=
 =?us-ascii?Q?BFdQKIXZytUw76DhK0j9J/fsIZzKWfa5zpeRbVYqkDMucN2VGiDJx7pt2Tl+?=
 =?us-ascii?Q?CzyvMiFhPuep3BGSUDqNGOU7s+Ktsl1VUQyPpZFi0LIDFXKjIoqYMQ4kKIYl?=
 =?us-ascii?Q?+DzI7466egtFNN3qC6nYWowbBsHEsyEQxmot+zZubXO5vIK/Pfzw5Jdz/6BF?=
 =?us-ascii?Q?s+nQ0hIlgJa2lQ3fenxQW3m3?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58456066-8c0e-4e67-db8b-08d8dda570a6
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:10.3320 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nV1NQgJsf7eTwLk8ZIX+AkHOtoT9V0lFRGCf1bRSqT7RY6+WVlGHNOULZwojaniazAf4CpiN5jIxtdr+uoK2Pw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 suspectscore=0 adultscore=0 malwarescore=0
 mlxscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:22 -0000

From: Paulo Flabiano Smorigo <pfsmorigo@canonical.com>

There are several exit points in dnode_get_path() that are causing possible
memory leaks.

In the while(1) the correct exit mechanism should not be to do a direct return,
but to instead break out of the loop, setting err first if it is not already set.

The reason behind this is that the dnode_path is a linked list, and while doing
through this loop, it is being allocated and built up - the only way to
correctly unravel it is to traverse it, which is what is being done at the end
of the function outside of the loop.

Several of the existing exit points correctly did a break, but not all so this
change makes that more consistent and should resolve the leaking of memory as
found by Coverity.

Fixes: CID 73741

Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@canonical.com>
Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 695e6ea30..ca82eb878 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -2839,8 +2839,8 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 
       if (dnode_path->dn.dn.dn_type != DMU_OT_DIRECTORY_CONTENTS)
 	{
-	  grub_free (path_buf);
-	  return grub_error (GRUB_ERR_BAD_FILE_TYPE, N_("not a directory"));
+	  err = grub_error (GRUB_ERR_BAD_FILE_TYPE, N_("not a directory"));
+	  break;
 	}
       err = zap_lookup (&(dnode_path->dn), cname, &objnum,
 			data, subvol->case_insensitive);
@@ -2882,11 +2882,18 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 		       << SPA_MINBLOCKSHIFT);
 
 	      if (blksz == 0)
-		return grub_error(GRUB_ERR_BAD_FS, "0-sized block");
+                {
+                  err = grub_error (GRUB_ERR_BAD_FS, "0-sized block");
+                  break;
+                }
 
 	      sym_value = grub_malloc (sym_sz);
 	      if (!sym_value)
-		return grub_errno;
+		{
+		  err = grub_errno;
+		  break;
+		}
+
 	      for (block = 0; block < (sym_sz + blksz - 1) / blksz; block++)
 		{
 		  void *t;
@@ -2896,7 +2903,7 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 		  if (err)
 		    {
 		      grub_free (sym_value);
-		      return err;
+		      break;
 		    }
 
 		  movesize = sym_sz - block * blksz;
@@ -2906,6 +2913,8 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 		  grub_memcpy (sym_value + block * blksz, t, movesize);
 		  grub_free (t);
 		}
+		if (err)
+		  break;
 	      free_symval = 1;
 	    }	    
 	  path = path_buf = grub_malloc (sym_sz + grub_strlen (oldpath) + 1);
@@ -2914,7 +2923,8 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 	      grub_free (oldpathbuf);
 	      if (free_symval)
 		grub_free (sym_value);
-	      return grub_errno;
+	      err = grub_errno;
+	      break;
 	    }
 	  grub_memcpy (path, sym_value, sym_sz);
 	  if (free_symval)
@@ -2952,11 +2962,12 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 	      
 	      err = zio_read (bp, dnode_path->dn.endian, &sahdrp, NULL, data);
 	      if (err)
-		return err;
+	        break;
 	    }
 	  else
 	    {
-	      return grub_error (GRUB_ERR_BAD_FS, "filesystem is corrupt");
+	      err = grub_error (GRUB_ERR_BAD_FS, "filesystem is corrupt");
+	      break;
 	    }
 
 	  hdrsize = SA_HDR_SIZE (((sa_hdr_phys_t *) sahdrp));
@@ -2977,7 +2988,8 @@ dnode_get_path (struct subvolume *subvol, const char *path_in, dnode_end_t *dn,
 	      if (!path_buf)
 		{
 		  grub_free (oldpathbuf);
-		  return grub_errno;
+		  err = grub_errno;
+		  break;
 		}
 	      grub_memcpy (path, sym_value, sym_sz);
 	      path [sym_sz] = 0;
-- 
2.11.0


