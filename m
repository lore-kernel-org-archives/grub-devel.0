Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NB-0003s6-6W
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33386)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NA-0003pM-3d
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:52 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53476)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N6-0008UA-2m
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:51 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxAmG041334
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=usCmQ/QtP/3cfRrnIg1sUhfL7IFGTKT4YKWx/mJrAaA=;
 b=T9anW9Hcw75uUTn9N5MM/uhQQCsmCX/08O6rfaE+maudZovVamtkpz+Q/CuIg4bWkup8
 LQob5eWXnIxzkIuMwTazhuFOAy07LJuqwrvwE/UI+3mYvd31ZTKv+plTISYCJ60W9elH
 vrLRezcfRuvvzGEf/zg6x1CrFp9SxBiCzVvxtTvYTcV0zQGJdJaehkkFX0RCY3nLsdZK
 gB+dX/w4wdY3TCkivl8Bozccvhkfmhz3vQp8XScdWA1ootCoY05xYGRc4x8YU5G2FBYx
 jVSrM8xoOCbnuVeSakhYb+mfqbO+u92bLsy2mFIK4tITXGKxWI97YVm5e/qnIIWlzosf jQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2130.oracle.com with ESMTP id 36ybkb8qyd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:46 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u4177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:46 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dSSErURT5zIoydC6BTFnihP7tgFRQClsXReaCLZMi7MlwqPK7pgIAiixwgckTQRvgeOptW3VyDr2ySqWhPHjhOkNm+Fm2OrGzLWr78ipaznX1GKieWNzNPdTiWEFl7DSfhq5M2Z9MhsQbTBuodZKCA+1pgyIPGOc24/h8CjcT2u9J7fQL48UZUFhUuDD1QZlLyqrXT2g9MhNlcZ8bdCL6+iNZ95LRDnmbbe/Q/8Avo2SYsG52T/oH95BcEZ784izDSIazX2+SxPDVRPfo8NeqM8pTAOHzd/02zJPq6wgzsvSapwWOx/y51h6owM/F9BgK3ZuvohLuHiv8pCujlvabQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=usCmQ/QtP/3cfRrnIg1sUhfL7IFGTKT4YKWx/mJrAaA=;
 b=j5vx4jQWma5L22R60JjZO0E9xmHYnGuxi5+1cSidcOjUwtq3M+FIPedWLHN/NacU149faxZXahLwgbUlWjT1HN1XhoAUgI/Gpcc9tcE0uTBdy2SpvMpqd49MFC3TOrRoOTCVz9JTvPqjfLBAvNhqWGCYUM6TOs5SpnE5+QTWjjGTb/3DSxBniXSHyAYeZs3kZykVnI1HbaatOylDxjd1S+NkuAwOU/cG/LQd6D6Y8KiLuwprRXiogA2m685FN7an9MjVx4eEIoAPZI9W5VRpFNigJnBpdDLMaD3F6/CoVeHdziTVZFP+7tasDj9fB5c/bOgIZNs2IuXR5l2nkxYqdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=usCmQ/QtP/3cfRrnIg1sUhfL7IFGTKT4YKWx/mJrAaA=;
 b=wxDkySRaihcBaU6xgZArsFS/2Zg6hGDa0jdseuW+VW+QQuBUzR2/2eDs+hnYznT3QEYHvX64kB+DQUEIRz98mQ4ZTdUpH+5xDqYM/7xzUuiZc8zX4sTjaLtjoQaiXHtNAWdSPQUorOkrx/xhP7i0y09D/f6B9it4eKG9iwJiuWQ=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:45 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:45 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 044/117] normal/completion: Fix leaking of memory
 when processing a completion
Date: Tue,  2 Mar 2021 19:00:51 +0100
Message-Id: <20210302180204.23887-44-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:15 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 8d94d633-8d65-4b47-8f20-08d8dda57449
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51922D081DD41E324AF70A18E3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4941;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 8QQuXw/hL/ZgGKyb2Py7/f4/beJuWEYMXGP/9G/zVS91Nzq+ZObjP+2Qf62Sm4u6lVj1wdCWt/3Ln39+f0ZLVv+IehJK/HExpoGkq8MgyuGZlXaVeTXRW0PTk02sNlkWtNLgoRY4aOwFZjpCk6VeYh/H9UZWoi5Ga3toK3v7zgXsO2KH8ya/c7axFF6f5S9H9OOimInveMU2DZvsBZgSABhcGt3+M/4ACxmhP6o7pdvyaOGsQMJk0GXRUYbkf59yGN72eU/2DEKQtj4IFd2AtihUyqdyONnxlQHK633DwPRW76pZN5iwRbNUEY3BuynCbWuWnRNmdVrp5gWNU9Rac/utJEKeX2WxoalPiVRXzhDPIq94yTn0hKod+OJu/u7C9el8/5lOWNQZjCwzSzMXA2ffopSMdz1x70HlFp0GKVo61IPyh6l8QMkoRfBxivZlADhheSuz4+GN51S3jdvqZ0cE+nPCQvcyqLlBZ9E2bMF8XauD1hpYcS2Jz94IZbiis8+YqdNKlDDr4yZGNEa76w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?b66dNl+uW/9RZX+g5PRYHUfehVhVh9gcQJgY1aN0yio3FzBAJl7sUUAoKlJz?=
 =?us-ascii?Q?YuxAuNXdBgk869FWwPYj0cT5PpWbUmr8WkSz4ow3iCH6tfyQawdAhrmREXe3?=
 =?us-ascii?Q?lK4QgVJOGAw4aDsoDhV+B3JEmUb5RnXpNnoba0cM3K/KomCicvVHi6IpQW6p?=
 =?us-ascii?Q?8WnoIQuIYpnIo17W9M0G+d5/5ep7OHkVilI/u1ykg/ChX19Li+oJc1kZyrMB?=
 =?us-ascii?Q?GR1BI5SbVCLMd3HDwzUBKKjYsxgANkvK83A7OqmugZDComjn3iVNWkKSmmEz?=
 =?us-ascii?Q?rEUyF12U/XiUwf+L+6Um1R7ZITRW1nun38rj97Ajn2zN7FpsmNnX0EKziUe7?=
 =?us-ascii?Q?grNPoQTFTz0fqBy7ouiyO+vLuHN4/n6ma6kfshkyUwEDhwtRCE9a52mLDKcN?=
 =?us-ascii?Q?OVeWIiR4//mOWuoOiRJTBecWhiQ5FzzttLP0jEtKrAV37EcC/CI+SD87P4Eg?=
 =?us-ascii?Q?Bov5o8tj6NpISPxSuQt5defpoic80PadHn6HXXUUFxzYIZQGyt3LVktpj7B/?=
 =?us-ascii?Q?aJHxO+cMInBzkqfhwi5xvjzX719LZ5U5C3pPANyhmhYHUXaVJG1pw0KQyVbd?=
 =?us-ascii?Q?XwHUNBiPVR5u5BWSdwqq1dG8nTMGOGuEXbpghD1qbFZhXiiQmzi0Sw0Hc3Ev?=
 =?us-ascii?Q?+7LRTi+Fib8W2xZO/Bg2pFRK457ALGQVGdVauPnrT0fDD1kfllD0ZdEAxdO8?=
 =?us-ascii?Q?xnP36U9SlPzMHOuArgcl8xrqI//kPxdq0fkhwPPR0HeNtwTnmzmLYD2pSO8+?=
 =?us-ascii?Q?6qbegZd6jUeP4JD0XFkvNaGAevarcrQCfYOQgmruE3vby/YBIpT773Ks+LFQ?=
 =?us-ascii?Q?Eg7tsU6dcUTOPYg0mj3kX+hRAoGpzuLzG0hgLTwQgqVwbFNnOKr+fkQ0L84c?=
 =?us-ascii?Q?os8XKZull2z5l6Cn71s+El54CMXqfxMlAHQnRFjQ1rx6M/2hAdspEyKbtx4I?=
 =?us-ascii?Q?OcclkC0qu1uDNKOh6KZt/1s6yfgO9a3vnH5DdlFt7oNpe62cLjBbpYhK0ho0?=
 =?us-ascii?Q?aDiWJhYqtyJBhezDJLfq8KyE08vUtNFpfyU43nNRukiN6BptYh+Hd2SPo/B8?=
 =?us-ascii?Q?icm00TWlviC7ORT/Nloxg6ED7sbkjyr1aBVJNiyanV/MbaXtELD6LWX6ubVC?=
 =?us-ascii?Q?WRELicWGpBu2WgkmR6GakwQwR2Hx1Bi5qvglXzMS5D0ZAYbPWCr1KtEuUEMG?=
 =?us-ascii?Q?c3z1ChGW1VdKC5wDzVHJj9uVnnbmobIiVyFvb4pstnxFx1bXO37sG9V1oGPg?=
 =?us-ascii?Q?b7GCV8VNli6dU8x/D9EhRsUUBcI9JbBM/KGysWbvn+Uj2AvS0u5dvEEkmEf3?=
 =?us-ascii?Q?rhiEp9eE1pUTsqmQo/AQ979M?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d94d633-8d65-4b47-8f20-08d8dda57449
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:16.5274 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 60SU4qmZh1ONO7YLDVkbuHBw4b45qm4af6dcfzuNShV0z7878lNkvWhu9gA/ntXwiCZ6uUCiB0gHgs+qzVG3vw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:52 -0000

From: Darren Kenny <darren.kenny@oracle.com>

It is possible for the code to reach the end of the function without
freeing the memory allocated to argv and argc still to be 0.

We should always call grub_free(argv). The grub_free() will handle
a NULL argument correctly if it reaches that code without the memory
being allocated.

Fixes: CID 96672

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/normal/completion.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/grub-core/normal/completion.c b/grub-core/normal/completion.c
index c07100a8d..18cadfa85 100644
--- a/grub-core/normal/completion.c
+++ b/grub-core/normal/completion.c
@@ -401,8 +401,8 @@ char *
 grub_normal_do_completion (char *buf, int *restore,
 			   void (*hook) (const char *, grub_completion_type_t, int))
 {
-  int argc;
-  char **argv;
+  int argc = 0;
+  char **argv = NULL;
 
   /* Initialize variables.  */
   match = 0;
@@ -517,10 +517,8 @@ grub_normal_do_completion (char *buf, int *restore,
 
  fail:
   if (argc != 0)
-    {
-      grub_free (argv[0]);
-      grub_free (argv);
-    }
+    grub_free (argv[0]);
+  grub_free (argv);
   grub_free (match);
   grub_errno = GRUB_ERR_NONE;
 
-- 
2.11.0


