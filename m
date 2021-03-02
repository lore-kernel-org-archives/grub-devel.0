Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NT-0004U4-If
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33618)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NN-0004O1-2i
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:05 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53630)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NJ-000063-LE
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:04 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx4AT038956
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=dyWgQjwHihA/Bk5IYFwNPbiY27ntDTKiysMtSQBrBK0=;
 b=a//u5xGNOlMOsXlAvIWHGxq4H6Few9P1TR3nzK6IlF30XvQqAN0nWnDuKyPNsczjo9qN
 xVILgWCvYyru2BWQsPpHZRU6PBhpa2sqlZDYTtz0lfic9Mru7wLmLPDanFrrCBez9SXY
 w/V9j39GmWNq6C0xbzrvXPBDdtVIzZNQULooSBGr/cCRjrj+TXmJkSmcRensigWigS1j
 rthRdy+pJTwjD7Oef3kP5vPhs7WbrAizOvAnaftYf66ksQoBWlBCwTRktE9ZxMTmV5Z6
 85VjxD2zanETLcWEmXZK3wr0b0QWskFTSBRPnlWEMXLX/cIIDGyZBqGYJMM6f2ZfVs2G yA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r06-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:00 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12io177258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:59 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2104.outbound.protection.outlook.com [104.47.55.104])
 by aserp3020.oracle.com with ESMTP id 3700007xmb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ERvONJx0LSO255UHXeYii4cs8SnytuKjeCC2EmfvT7sySfiHY2JPnYL4yJaLd40eDpkekPSojE087hAp1VRRA7z7CsfZrCr7Zuf4PFF3RhUXjI5OeyhYf/cil9P/0rT6zaDib/agAANH7kYO1u2S0JIwKe95B+Am1/gwywYk1qSZrw5YRZguuFaCqTkTpxpNJmC9SN9z45ZYlmyd/V7R4EbzOAn9+DqlPT6OWiRxBJkCi24/GCwpwn4q23OAXQ80kGCQli38F/ahGkWb7h+D9q4BLATa+d/VzNYQuf484nw87BepXYe/sCgR+01lxY0umpGVss6kBP5VSsh6CdvLXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dyWgQjwHihA/Bk5IYFwNPbiY27ntDTKiysMtSQBrBK0=;
 b=HKqpmw3Dufvt5eNCxePJOa1mqXbJUjtME7IDVclNu7yoMSJ2zbct/YVP3iH77ncP0pQ17u1nt7ILIalCzL7eGvgKUH0w/RclD+/k+LaahBMr2cB8Yqp1Zd2jhOW1IBXtjAipdrDqbGYBG+YfogT5zjr5ZNWNcyiGyHhwAokW/yds+Z5E9XbdTX35C4ExB4RBLhPlbtnTfkuM0X2TfM5M10uDEjaIyiU1eprLKie/VS66SQb8BMeZOEGoWoD92snWmH9MvzVfNIdDzkKU6wS424nDEysM9ltT0AvrQ6VcyppLAghCRbFlCfqVVFDagk+TlaGfvEzSDshDNT3Yfv9otg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dyWgQjwHihA/Bk5IYFwNPbiY27ntDTKiysMtSQBrBK0=;
 b=jEmBu00apRbLzDQnlQEgtYzhdRIdzHNZAhCS2lL0I5lXCruxagcBCUgEm6aKX2RmjSl3zMSQ6WDdgNFvddjyA/1ZMKkfR+iyDlU+upge6yPOf2qkX+uU88b88By9j9F64xZqfclvcy8OfgbVclJEqH/FaAEaoBC078VW2vChBQk=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:03:49 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:49 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 055/117] loader/xnu: Free driverkey data when an
 error is detected in grub_xnu_writetree_toheap()
Date: Tue,  2 Mar 2021 19:01:02 +0100
Message-Id: <20210302180204.23887-55-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:25 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c7e2e6f3-b48f-4c96-7e13-08d8dda579dc
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB13140B8E01C3585989537221E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3044;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: hH7UhLuAwHNVu2zJ/gTNYG0690SHSiF0YDX4+2iilLUjw1p9t36ZJ+WIe80L0lrwK+dscwGFMKUlahE6EjgI/ajAlEOUgoV+fPTu6dF7W1QQwYC/mGG0QiwIdsZvQFIV/7b6jlonJ36wxY+gdEt5vbGqNf8+rR6GWUm8wk3H24wqiy7AjUPPQO805W6UmYTIjExWVo0xjomIRvevn9co+9tbF6S4S8zo3cPAZcaI2U8p6I1lZEuoNEUp8Plj6G9y9kJ68UebQaPVF+nBvfKwjueDXJKLjck2Gf4zbYqAIyaBDmMV5TxgIlwgSLS9fQvFiCXH/o/hZ2GMb4cZKu4dTeQeNothetfkMn2L0xZL4FBqCTusJKbJq5+Jh1toBupkYoIdNKq8hjbbeDzTGBLRAq+4wVsJ593s/osaLmaTn3FfbOEr/gmI7wRJu8gSleY9IWN63grYgKV3f/8Xj5WlHt2nz03ZNhKzF3k9lFYciTjXMvvFFbn+I70KbzMdlsKRxkI/jF5NUTPURfwuEvm7bg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(376002)(39860400002)(396003)(346002)(6666004)(86362001)(6512007)(66946007)(478600001)(83380400001)(5660300002)(36756003)(66556008)(1076003)(6506007)(6486002)(2906002)(44832011)(316002)(8936002)(186003)(52116002)(6916009)(26005)(16526019)(8676002)(2616005)(66476007)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?BkF3yVwdFR/ua+LpMlMPOTpQU6XYZjNDyxRRMI6rMpWc/BmxkMLaRojnoqtQ?=
 =?us-ascii?Q?4fDGd6GVml3XeBUDaJB2HazLq3tgx73LX96536/Cka48nfCifB1dOG0Nwy1t?=
 =?us-ascii?Q?tqjexFpAbqNwTUn/85H6KhOwwX7wzyU0gVvh30gvFHzo4rDbyzyqwXmjighl?=
 =?us-ascii?Q?y2DHGzVilwQlW6/Yh3DkzNw/ZYFgZv61ZJimuNyaR8JrmrbyK8eZbIp1DWBQ?=
 =?us-ascii?Q?084Zgi3Q3dQlnOEFjlElBx6cy37/ci6OZgeekZ4QrI+G8Lm7XWkLNPm0yKDq?=
 =?us-ascii?Q?aYBDFvJGCCwYXNbTkBW/FnzUiy9YimQpYaBYDYLWb/E0Eo9YMTF5G8ANQNk8?=
 =?us-ascii?Q?MZnB7el4mo7D/7ayuWLyFFth9swXsVGSwf3OMBNAdJgZswgB416UIhfCys1C?=
 =?us-ascii?Q?YgSMtpc3i8kDpB6buyCAlCYebYp/VbPnzq+nyrHHkbpwaBve8VSGeDC0J92S?=
 =?us-ascii?Q?MZ0wZ0w0LdtlmkocO2Xt20/uIXhvn8eT/vC+tmM3iuq1ncdvd5LXqQunv6ZX?=
 =?us-ascii?Q?/3px3SDCKKMC1gIAnYr9YyBAVNT3eSJ2s+1kK+5BbEvbnRueJKxQ0ARvfMVa?=
 =?us-ascii?Q?mc1y921d4njjyHdQrjjOGdqpluErQ8bWFE3/UVjqmlib8jyxxY9Adra0BbjS?=
 =?us-ascii?Q?l8rL3FKPPw2KVMg5b3NJM02xTzaDNf7DdVz4S1UhIaE6Ke1YpvHKMy6zGaW9?=
 =?us-ascii?Q?TktfLsN/aSukAg5YdMXNxkTN8R/3e9d00CMuI0Eux81RXoXkFnZpcFLFnG76?=
 =?us-ascii?Q?bEajSfGs/Iv+xBe5eqsI6HtQhNouM0ibnukLamkwydCawyqSQP3CdiRrnbV0?=
 =?us-ascii?Q?iSrGcERXqq7NwxnfbWTWNvLEwnz3p0vL3YeWCbahL+MYhARqcSpcRNx3ANDn?=
 =?us-ascii?Q?eoCjeVSNrMHbFZmurl1xCf4rHNjPb0bZLwoFh2vGoV09tRE5GEJXkhq5peUR?=
 =?us-ascii?Q?0eAqnO3pOxgnL7UZqfPRdYCE/g2SIWTSBsFyzeWsV2rAuzHOGZdmUUG1/CRk?=
 =?us-ascii?Q?bnSM8vFm4/ccFfbIK2evsFf23ZgGFRQZGaeLVW/V9oePe5sV2Fwg6Km0mla+?=
 =?us-ascii?Q?GTKcKcuxnyumNt+57GraRh3Rvtlct4ZSkXVWfFDDhZ5yRFCC+52XcisDhFhO?=
 =?us-ascii?Q?J59146Qm18k+kHriEECSAunevcKwqa+SWUIM0fpQ0T0UcU9ce0/4IVzimpIj?=
 =?us-ascii?Q?y/bvVF5FNsRmYoYWGGJwWcy/1yKthhn4bUg/CjDbIX5qrNolSI1FgoSPzIDV?=
 =?us-ascii?Q?MTdSP1bPanA29LjEOrUixKb+ANBHbxoO+OvvDIYJBSlpilaVPU5Xpwz2dQ56?=
 =?us-ascii?Q?bXEV18By0SSbeHsbLcm0dfby?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7e2e6f3-b48f-4c96-7e13-08d8dda579dc
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:25.7850 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ksI++5xIsN8i+cFAdXP/nsk3JoRm6GolRIg+iW45zwQsUCsOuoDwgreE2vhvAFq8BNlS3Q0kJpWMLjPxXWKhiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:05 -0000

From: Marco A Benatto <mbenatto@redhat.com>

... to avoid memory leaks.

Fixes: CID 96640

Signed-off-by: Marco A Benatto <mbenatto@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/xnu.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c
index eb1446251..1a590dbc0 100644
--- a/grub-core/loader/xnu.c
+++ b/grub-core/loader/xnu.c
@@ -227,26 +227,33 @@ grub_xnu_writetree_toheap (grub_addr_t *target, grub_size_t *size)
   if (! memorymap)
     return grub_errno;
 
-  driverkey = (struct grub_xnu_devtree_key *) grub_malloc (sizeof (*driverkey));
+  driverkey = (struct grub_xnu_devtree_key *) grub_zalloc (sizeof (*driverkey));
   if (! driverkey)
     return grub_errno;
   driverkey->name = grub_strdup ("DeviceTree");
   if (! driverkey->name)
-    return grub_errno;
+    {
+      err = grub_errno;
+      goto fail;
+    }
+
   driverkey->datasize = sizeof (*extdesc);
   driverkey->next = memorymap->first_child;
   memorymap->first_child = driverkey;
   driverkey->data = extdesc
     = (struct grub_xnu_extdesc *) grub_malloc (sizeof (*extdesc));
   if (! driverkey->data)
-    return grub_errno;
+    {
+      err = grub_errno;
+      goto fail;
+    }
 
   /* Allocate the space based on the size with dummy value. */
   *size = grub_xnu_writetree_get_size (grub_xnu_devtree_root, "/");
   err = grub_xnu_heap_malloc (ALIGN_UP (*size + 1, GRUB_XNU_PAGESIZE),
 			      &src, target);
   if (err)
-    return err;
+    goto fail;
 
   /* Put real data in the dummy. */
   extdesc->addr = *target;
@@ -255,6 +262,15 @@ grub_xnu_writetree_toheap (grub_addr_t *target, grub_size_t *size)
   /* Write the tree to heap. */
   grub_xnu_writetree_toheap_real (src, grub_xnu_devtree_root, "/");
   return GRUB_ERR_NONE;
+
+ fail:
+  memorymap->first_child = NULL;
+
+  grub_free (driverkey->data);
+  grub_free (driverkey->name);
+  grub_free (driverkey);
+
+  return err;
 }
 
 /* Find a key or value in parent key. */
-- 
2.11.0


