Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFPgM-00049P-48
	for mharc-grub-devel@gnu.org; Wed, 02 Feb 2022 19:09:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58698)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nFPgH-00048e-De
 for grub-devel@gnu.org; Wed, 02 Feb 2022 19:08:57 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:41014)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nFPg1-0000yC-Vy
 for grub-devel@gnu.org; Wed, 02 Feb 2022 19:08:55 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 212KwYux003694
 for <grub-devel@gnu.org>; Thu, 3 Feb 2022 00:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2021-07-09; bh=kjuXAx2c6yXq2LqtQXZipWWs4cmo7ZcyE6R1/Z95iHE=;
 b=f6pnoAZr89ufSNuiEQwz5XANSgLV9WaSOQbDnjF3IIU9vPki8cajphqvQERdSGNck//v
 XFycGqRtB+GiQs79+YQMLRQjaDcA8M2Lst4gC+0Xsav5GDtxDTeV8ubpiwJLYgKArIz/
 G+5OByUD0wub2OCmZpfeiyqUzTEiv4QA1qDl1uVhqvjxo3xHa3Da060twYwhlXCMuE4f
 px89vUiGGQBCTzb2Zt1PLE2vn07QNKsbWekbbmVnVEFLfE7YhGzovnKFOHAv/SYMA+4l
 q6EKV6ilgXbUAtSAwp3O8pTheY5+7l95vlmb8mGpTwpyVU8f9/xe0B0Lltx6PzlXtsC9 Nw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3dxj9vftjn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Feb 2022 00:08:35 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 21305TH2113868
 for <grub-devel@gnu.org>; Thu, 3 Feb 2022 00:08:34 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2169.outbound.protection.outlook.com [104.47.55.169])
 by userp3030.oracle.com with ESMTP id 3dvtq3tude-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Feb 2022 00:08:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Vu1j6vXx2qxba8NAJFEmuxEwsul6idsnNkgWmysxopzVBW/r2GLkynk4TPvnfC391taL9SJiH75BSZBX7yjtQkIH+olamxidvEUPPPZW3lOOlwRNz6VbfaVAE1JUc1600qn8yzp5Ys3fLeWR6mZSvwZV9W+J4G8K4631J+NI1utw0aOoUwLLbfAlPrS+3lHFZyrd0us2id+SXxpL7XR7YEP4uTrRlIhA/vzYWfKkUE2m1DcGpKdY2PL0McnVXm6LcOtShyM7LdJx8vwYnzw/ztSdWIBAG4UTc0lITe0r8scfb4oFBLblXvIkZKY83tEblEA9cssOaxEUImaFW8fmJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kjuXAx2c6yXq2LqtQXZipWWs4cmo7ZcyE6R1/Z95iHE=;
 b=XFtdl9aIj1xjivoK+NM8DyQSOckD9ajFKlfz2aIVFzaG+mAIkBJH28yvO8jwGshqF67YEBh0jvueMKcr/Ph3NGJzurmBY3cZmYC1fHevESTkkW8+EM96HnBbeEXTvxzHjPBcANQTxYleLBXx7FFCkRTYHv2GKdqq7VzVAP5AhpKoSPxv1AbttxCF93aIi55GdOp6N0Qy7uzGTVbVVhE7C4CBgCQHkufl1vX+pRP9DUxSZumh2CpkP+BwMfUqBkUaqWnwi8zqOMpQxexFq56lZCXUYHyGyRk48EaToXQEhC98BlKkFDuGXuBMx5xm6PMe7TJo0T6lIc9GZd27QipT+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kjuXAx2c6yXq2LqtQXZipWWs4cmo7ZcyE6R1/Z95iHE=;
 b=RuRWq7A/GRrB78suieKxDHeHUVyMuuUfbm/vDwtyCEqIkhm6WSIMAEQXzk+ScRAlC+TcxCvmycZb9zLuC72IQpdHwo7VKwzODTVSPaoehLeRZRZon+q+njIiq+Y0Phfe5crnk/zMo7oKnyokoyM8KrFE9R2STpYJi6t1OUfXbCs=
Received: from DM6PR10MB2986.namprd10.prod.outlook.com (2603:10b6:5:6b::26) by
 CO1PR10MB4516.namprd10.prod.outlook.com (2603:10b6:303:6e::19) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4951.11; Thu, 3 Feb 2022 00:08:32 +0000
Received: from DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::29f1:b031:153c:c9f9]) by DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::29f1:b031:153c:c9f9%5]) with mapi id 15.20.4951.012; Thu, 3 Feb 2022
 00:08:31 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH] affs: Fix resource leaks
Date: Wed,  2 Feb 2022 19:08:21 -0500
Message-Id: <1643846901-7889-1-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
Content-Type: text/plain
X-ClientProxiedBy: BL1PR13CA0112.namprd13.prod.outlook.com
 (2603:10b6:208:2b9::27) To DM6PR10MB2986.namprd10.prod.outlook.com
 (2603:10b6:5:6b::26)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ab4f9444-1f95-4942-1d7b-08d9e6a94fa0
X-MS-TrafficTypeDiagnostic: CO1PR10MB4516:EE_
X-Microsoft-Antispam-PRVS: <CO1PR10MB451665DAA7324BBA8AB7D1C0BC289@CO1PR10MB4516.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2331;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: jOjIRVkFoz96rE0lxO4FEnoA7kcLaohG1jSHuT+Qz+bxkCtg62NZKqnEj9fsoldTjYQjrc8Lk4y5JfpCVHKJkem/QxJqGnl5jCgseG66GsCtTjSHJ1MLdLuuqEcgIgIbfjLosN+rPfyGs3H5TKv5aQm7uWYetapI/sAMZlJ+mU0zhislNzoRLWJrLAihM3BAr+42abSPjUyRSqwU9pXXrWzWRIlSYXo/DnqjhWXWXw91gGKif5VdM8SP0XT94M9kNHM1+8Wg5zKtvZNSqhWg8jiVlgdx47sEuR96qK0bmvb42DJhYNK9ii4FWsrYyQuCHz3bJtkkhTDj/UgekLmFN1DImTWiTNE3KE6YA+G+6MWWQe8ThBYmWSc/Ap6LcI2NVOnoxiy8dErtcQ6D+XgY2D54N3gpStZlcwzpf5luRi1ceI6b98f7Scs3EFmEUXLhuk/WTv6inkr50Hzhqsi2hHDb8m9QuQthO2FHziCjyRJmoS05SplkxvFhmRuKAAbDNq8HvBJU3zK5LKuBEz6FpVcDFwZJP9dgM2l8hubu8GIwnLFXMrCT0cglxZ1TkCjBxKQbXUyvg76U3sLpvYb7UUcOtRLXMyOC37RKWihQsK1uLxfT5YMYXotzyqnhkznA
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2986.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38100700002)(6916009)(107886003)(2616005)(316002)(6506007)(6666004)(6512007)(8676002)(2906002)(6486002)(4326008)(508600001)(26005)(186003)(5660300002)(8936002)(83380400001)(36756003)(66556008)(66476007)(66946007)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JLUagdOV3VadhpbqH5X6fbjJ+c0p8VHdnBM3tN7F6trMaW9Xtw/k1HKERArJ?=
 =?us-ascii?Q?XWCzJgOPCfwf8A89vtQf1xVXPmDzG5QUdHJYYIIqp1A81uoVekP2L2WndDu+?=
 =?us-ascii?Q?AajJcO2dp9ACZn08fU/YMT6ZrwXirgsdsaLHCq8nYqpeFslbinNkYf0FikVS?=
 =?us-ascii?Q?iZM2PLVKQLL/c2gnW67bFZGJmdWY1Z5jNYjrXCE42O5S8vrg1eoGhbJsSwL3?=
 =?us-ascii?Q?IxVGorVTCuyd3QCo9rv6LdcJvCROwNsMxh6gqxWEol/1E9YdpMWz9PZmQO+F?=
 =?us-ascii?Q?XaqrNyWK8Z9lIMrSy3e5rCl0MXw2MHkZtoX9UoSsRRSgcEJVppjkngAbUQ5e?=
 =?us-ascii?Q?H7KikyumIMWyyp3BbXQyX3ldGx5oX4Gw98nN239GAOTLYjIZhjXjwUfiZaE8?=
 =?us-ascii?Q?3CTI4Ufg4Cx0gjXMgUfvksdlTLKLguZCx/0FSDEBADlUfEQuiLTXJ+XMm0Mb?=
 =?us-ascii?Q?qMyk0uh5fxoDNYYeQkuMrWFT5N92CTRlXQCqEnyFKwyf+Pht7IPoNupU4NxW?=
 =?us-ascii?Q?RBduzKlNukz+G8kfe/zaQazeNBM0P7oIMzUTAqKS1k/Zu/mm/UnvzxT2TB8z?=
 =?us-ascii?Q?xEb4rkXMfJBZF/lVktvAjUbZZ5FEb8pRRWF+h/iAG6RHUgjyKRs66dHixaHX?=
 =?us-ascii?Q?U6BiXcCsWPm7TvdYwp9xH1tQejQUp24V3oPLjn3SwyOBqlfjDSmpb+BrBCXz?=
 =?us-ascii?Q?Kqxyv8nkDc2A2/XgYCi+1yxFw5gvXyib0Ge2fBPQSZ3VFIxLj7MxdFUkrarz?=
 =?us-ascii?Q?kB2/jNREH/Lhai8/VZc37NoMqQ4qn4otY+If+XTEssqBT78ZO4jUyOGFrxBM?=
 =?us-ascii?Q?bAKBXFeMQP1D0ctvI5fON0Q8OtplrKWz7DQBHZewdPM4MDsfdiwozbtiMKu9?=
 =?us-ascii?Q?FUAPM0w0KVV+FqhekjQaRgtBp1mrYrYi5qV5QI8gTzPk6Vc0aURSuokA6qsu?=
 =?us-ascii?Q?egwOlBLEzN1NnD8irjpiciGNs08NtyeO9zhfIxgKsC6BB/wv81T7MPrem/yy?=
 =?us-ascii?Q?WGOgmdVWuCRuvUKTbibQT3vgeB+TO8LcyYLiLQlgj3ZzVcy/zvY59miL8Dc8?=
 =?us-ascii?Q?n0MQRQi+EHT5g3uJkYoL3iiXhTnlXCaak+QFDqubMUVxUM1cHnmfbg4Uavhj?=
 =?us-ascii?Q?1rYJVAzKbuqS/MjTDY/T+pI1uuHIE9INWMbuy8VyCQ7tPj0osGQ/081psHYH?=
 =?us-ascii?Q?MRyjWumw3Yv8c7Xs9iX+YOCmc0g+qAMGsZCdQhPDri1gnd7LjsewxST12a3J?=
 =?us-ascii?Q?Z9EOGgqHj2VrpsSDLd2B6froJzcrekElYZwF6tUkIjVlyHTKyuJRxjT2r3ic?=
 =?us-ascii?Q?mgROi79cnuVOsE4fEESqvZ101xuMzcp1FOSqA53jko89dImmvUXtRZxtVjO+?=
 =?us-ascii?Q?eisn2acl3WeBAkZIUW4AgAmxUHC6uKu7cWXX2q2nVDSK4tFMvOZto2K7MSGj?=
 =?us-ascii?Q?ScoWAhxGOX5AJ93hib9Lhi1GlgAu6chLJaLUr1zB41Sg9MucnCXxbxJWW9CG?=
 =?us-ascii?Q?rchLbJPndCccbn+F2gPqavxW4Rf8MSuiDKsr7Yj4HK1NlzN4bx+W+dPMXaIP?=
 =?us-ascii?Q?zIsV/HIp/+OiYS3CBuNA9JCone7sJ9cjHL9kFuUXIUOityCTvmg0BgLkCEYh?=
 =?us-ascii?Q?/m7g5QrB1/+hdWobFZ8P9GI=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab4f9444-1f95-4942-1d7b-08d9e6a94fa0
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2986.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Feb 2022 00:08:31.3609 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L4X5no7nqzwRWz3NPwKpZBDBE/wcWs1s4SieJ2582HdF6/jE5pDQJwpBSDtVEiNCWbA/KvYPUbuTrvKX/MvOAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4516
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10246
 signatures=673430
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 adultscore=0 malwarescore=0 bulkscore=0 suspectscore=0 mlxscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2201110000 definitions=main-2202020132
X-Proofpoint-ORIG-GUID: bRz3PWYCSGvR0GHdS4vHdHJVv6_5LuX_
X-Proofpoint-GUID: bRz3PWYCSGvR0GHdS4vHdHJVv6_5LuX_
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 03 Feb 2022 00:08:58 -0000

In commit 178ac5107389 (affs: Fix memory leaks), fixes were made to
grub_affs_iterate_dir() to prevent memory leaks from occuring after it returns
without freeing node. However, there were still some instances where node was
causing a memory leak when the function returns after calling
grub_affs_create_node(). In this function, new memory is allocated to node but
doesn't get freed until the hook() function is called near the end. Before
hook() is called, node should be freed in grub_affs_create_node() before
returning out of it.

Fixes: 178ac5107389 (affs: Fix memory leaks)
Fixes: CID 73759

Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
---
 grub-core/fs/affs.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c
index cafcd0fba..7b9e62064 100644
--- a/grub-core/fs/affs.c
+++ b/grub-core/fs/affs.c
@@ -370,17 +370,26 @@ grub_affs_create_node (grub_fshelp_node_t dir,
 				  GRUB_DISK_SECTOR_SIZE - GRUB_AFFS_FILE_LOCATION,
 				  sizeof ((*node)->di), (char *) &(*node)->di);
 	    if (err)
-	      return 1;
+	      {
+		grub_free (*node);
+		return 1;
+	      }
 	    continue;
 	  }
 	default:
-	  return 0;
+	  {
+	    grub_free (*node);
+	    return 0;
+	  }
 	}
       break;
     }
 
   if (nest == 8)
-    return 0;
+    {
+      grub_free (*node);
+      return 0;
+    }
 
   type |= GRUB_FSHELP_CASE_INSENSITIVE;
 
-- 
2.27.0


