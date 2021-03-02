Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Oj-0006Fh-Ga
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34300)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ob-00066a-V5
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:21 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41640)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000FE-2J
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:21 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hws2u176902
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=kspJfdo6Hi773Ky0jDR3dxfbCt1SA79rcSzEkdwOyzo=;
 b=ufK8Vmveq1AHoG8WE2uGAf0a5lEYpwb7cE7G+ZBYLFpUvANNNfLi+cC9b4OO4P4k7N2P
 0LCz+2ZWTCQFlBpDpdphraycv31LsdgZOQM4z4PlMB+mcr3naTlxvLiAbckULB61RrE1
 CjShcJ+35hxw7UCEdaWbWRQNlvuhM0WZ/jp3hJTtaVIQYQd4qesIJZMXMjkfO3IJHGGd
 J+vhACFAZTDoUQ28mECsGagb0HtbTsFtRvhsrzZGHn2awhN9yUkuuYEIaexGv9UY1bGR
 rpvnH4YnF4yMY0w1pK2JyEgXvwRD/QNSurgQQ+33MBuWk50lIvrJ1GPGpibhA5gfj+tB sA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn0jyv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRm067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:07 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-8
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TpWgynznD+fDyc334hzp5XzMt/LP/bfj/iPEaU/MKeORHOuv6kM/o78ZzydNanjMqhhx0F99GrueLbcpLM8v5iy+vciSyGjt7g9bNuqeT/kBEZ8CNbjYroMgwFvXQuibojlQCb1bRm7LZPC60S4nVC94wLIOpIZ6xGfy0/zAQFvWobaQHHUGErwkFcBJJ1B7MfPgPKDpPf5ihJD/9yM/yy+wzqDmrkI7KtxjddI7wlW6vYTYGopmN3S5XEjt9heB8b33JIPmnq8CNLS9My6WxvphJLZJpov6Zm8jIachQbyYSV/P3zmYsb4gQThMRnagTCzcDA+y7PANRdV1dOjpLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kspJfdo6Hi773Ky0jDR3dxfbCt1SA79rcSzEkdwOyzo=;
 b=GDzfdcPbNv4hrykM9LVDfWawLmB3gSNiMw02WBj5GRhAfNgtnBPROdWSHkgFH0QaR6Prdm1o8LpkxRJBhK740PS2qUvwV0auLBnfpPgIaTmYpD9XcDGVKyCIinOZ2+yzDdA1A6aziKUM23GvW8JIdBv1c7OO4UcJOQB5BhflB1928jWbSZzvdEd28edUWuC56It9RiS0uz9FM618mIStpi3nPMYehLBZeyjDe6VjOO4r5XMH/1TNCPbwBm94eHtJDGcjtp2HsThGh1cArDjzvgqxZVekAGi6jS6PfG73r3JctpyNCWtEd7RIeCh20N0Bowu5jK8hZwuP5QVbrVWyHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kspJfdo6Hi773Ky0jDR3dxfbCt1SA79rcSzEkdwOyzo=;
 b=SlJr4AMEOkrBm0VTbBTGXfgYSygEHc91lSjP2z5G3C0e7dTUiAyizQ0nJ96kcmEZ0in6L8xZuG3ehNyYDq13FKlmQIbRC43EO8rgMotihq5XLwrVvhWIOoA6hnnNipJbGAtaWpPS8p/DVd6pau8HAEXzJk/RDrZe1L9iSq9+DHM=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:02 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:02 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 089/117] disk/lvm: Do not crash if an expected string
 is not found
Date: Tue,  2 Mar 2021 19:01:36 +0100
Message-Id: <20210302180204.23887-89-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:56 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3415249b-7b01-47f9-8583-08d8dda58c8e
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5094092A5E5A116C81B980D0E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3968;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: lEDi8l5UUtLqJP+BjBAES3C2qhCDNuQMLPtp0TWWnYhdgPKtxz9K/5PV1oUlbOvZKtb+cO44esUS7+N6FRuBnJEYkBW0JhlA1EIhb3sAMFTUWAhcHLGkucwzFtIJu7Yv1yf0/MYwAYjo+9HxjelRwD3QXIUIziT6jhuzHnazsBuMdekxTchpDYLWHJ4JmF0wTixViHM6t0Jlo6qg9EG7Fxf3KvphZ2liKrtCL/BmW+KUuLSkYswzGxyod71ONsO8sZ+r7fBkNxEdhjU2qNtD93XbaHTnuDTuaAOu1in9/e55BkjjvpaPs2cBiaFz6venOWfoRVvr3QUk7JMZu3pesUlkuoNi7LF0o2UHWun58JZQ+g1B+lQ/MJkF2vTrFf5aBei6Ox9fNsm6SUUY8nKQjTtrfZ0BkBm7iuD5ab4UGqP3tFWsWvqNuYr+Z7f6QFQ7z/MvJl9x2ES0LyVNOmHAYY4dSX9MC8hNSWdi7w2MmzvSyHm9SJF4yy9fy+TTjWofQFge3ngeokY6RV21ev6Mrw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?duBNXeYhACaGnV/TxD6bTWEgMlo4zpRuMBAdpi7RpnBGbR6+HHlOAXemfFAf?=
 =?us-ascii?Q?JWN+iTwpkmJ7MiO+AuWDxEO6j0X1UfFnXV0m1myZUahCmB6uwlmeSHp65Wfj?=
 =?us-ascii?Q?NnMeX7j+zX5X+2Y5teTpsiwolF5yOrlxtkWUqvx36xCDT2DKcRdBAeL3lYTy?=
 =?us-ascii?Q?NtTjaFZ/4DV5meIGUzDa8lzbmt4G6alJGpRJcloNLWJOHByFGAMtQ7z/JDkI?=
 =?us-ascii?Q?dPPJX4AuGp7gS1UO3aobt6Y0tmyESCoB4NaKEfDn7V9I5EaZK0IUTiZqzpqT?=
 =?us-ascii?Q?lWUzTERKlEUF0zqqBMF7jMuzqZP9b8yg1okdVyFD5X6fzl40BWB+rAPj1com?=
 =?us-ascii?Q?8nfAkoTLC72unpxMhp3QwLCJrhy2YmZCwM33/T7p1RjdlG7Akm2e7xoBL/YC?=
 =?us-ascii?Q?KTpKaSLNG/abQbfdWOXpYpDV+0blsRdCWARO+sMx6X0lmP5oibRpLNtMn1zd?=
 =?us-ascii?Q?i9sC5bVxTHCcR3pj5fEWNMhov4ThzavzBmUq9/R/7pckimxHr9ieBfuHJQsf?=
 =?us-ascii?Q?LlMj2XGXtZn6yStSKtqFJfH4HdvvZCK7pDq2R2ttXr0WEVwLWeBHBN2WXibS?=
 =?us-ascii?Q?XnrQtPw2nfVeGBSDSNLqRKRmwZ1XCIVULcPVsaPzRe/OSMfUMalPfADdiG/y?=
 =?us-ascii?Q?jO4Ot4NHU37h+yz37FjXDY/xbeEpbZvjE7fhn2mzk4D5S0LC2a5lbiivKSEt?=
 =?us-ascii?Q?/Kd4yYBUfTH6f72dAU5w8nlMw2iCat+k+R63ZFSvsFv61RLPk+1PVnrkldfP?=
 =?us-ascii?Q?1RLj5h064zmpUtROa0JFMix/g56qaYlGHao5WNkxy1IELyh7YdWAx8EaWRtz?=
 =?us-ascii?Q?2GW/aXSnDjD9yzgL9r6ztaONW9M1FrazQN94ZQVDiV/JH4sl+RadQe8V+kdL?=
 =?us-ascii?Q?CUC3mbTwj4GKOMchfP8URD/O8vZAfeHBOUVNKQ8URM3s86zDxQMdh/tNV2MD?=
 =?us-ascii?Q?RwFEoB1wNzfiKakquT66wB4vMcOpdhSN6H0N5h1iZlw7A8e08R+L+bp9UEFK?=
 =?us-ascii?Q?2LgfCkXMPIieQzpqa5eQVH5o5CliRI8+TuFLwytUlznLdOAmnMPc0fMX8IL3?=
 =?us-ascii?Q?rqUyGriDRHum/6LhCuj2SqI4sa5KqfNmbFgP1j33ISuIX6ZZCbDKpu+90uRT?=
 =?us-ascii?Q?/u/7M2gOuG/iC/1MUOgJ1zkMDkPBbLwxTc9HjEebMOssW0Qi4dMENRl/8sPH?=
 =?us-ascii?Q?pOONC9gCQO2+aW5A0ssoXEMkip8s9WXNTXX/ayB0VOLYjgvcs/9zeW6mAobD?=
 =?us-ascii?Q?5jEyiRkfk7pVIJeHdMu9PuN4EZm4LsS2SXVy6M1mNcbGjSDvqn1dVfChqN/5?=
 =?us-ascii?Q?QpZmKHZP2FKSb2rZiSgu+V9O?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3415249b-7b01-47f9-8583-08d8dda58c8e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:57.1407 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FCoe5xLwM8nsY0sugEi2XVn9K/TMohgc/LdpvZcCKcf+VD8ICb3d/h5SEegy40cgJsQs0CEUSNtPNfQo2XlDWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5094
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:22 -0000

From: Daniel Axtens <dja@axtens.net>

Clean up a bunch of cases where we could have strstr() fail and lead to
us dereferencing NULL.

We'll still leak memory in some cases (loops don't clean up allocations
from earlier iterations if a later iteration fails) but at least we're
not crashing.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 31bbc9acc..201097fda 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -578,7 +578,16 @@ grub_lvm_detect (grub_disk_t disk,
 			}
 
 		      if (seg->node_count != 1)
-			seg->stripe_size = grub_lvm_getvalue (&p, "stripe_size = ");
+			{
+			  seg->stripe_size = grub_lvm_getvalue (&p, "stripe_size = ");
+			  if (p == NULL)
+			    {
+#ifdef GRUB_UTIL
+			      grub_util_info ("unknown stripe_size");
+#endif
+			      goto lvs_segment_fail;
+			    }
+			}
 
 		      seg->nodes = grub_calloc (seg->node_count,
 						sizeof (*stripe));
@@ -598,7 +607,7 @@ grub_lvm_detect (grub_disk_t disk,
 			{
 			  p = grub_strchr (p, '"');
 			  if (p == NULL)
-			    continue;
+			    goto lvs_segment_fail2;
 			  q = ++p;
 			  while (*q != '"')
 			    q++;
@@ -617,7 +626,10 @@ grub_lvm_detect (grub_disk_t disk,
 			  stripe->start = grub_lvm_getvalue (&p, ",")
 			    * vg->extent_size;
 			  if (p == NULL)
-			    continue;
+			    {
+			      grub_free (stripe->name);
+			      goto lvs_segment_fail2;
+			    }
 
 			  stripe++;
 			}
@@ -654,7 +666,7 @@ grub_lvm_detect (grub_disk_t disk,
 
 			  p = grub_strchr (p, '"');
 			  if (p == NULL)
-			    continue;
+			    goto lvs_segment_fail2;
 			  q = ++p;
 			  while (*q != '"')
 			    q++;
@@ -742,7 +754,7 @@ grub_lvm_detect (grub_disk_t disk,
 			  p = p ? grub_strchr (p + 1, '"') : 0;
 			  p = p ? grub_strchr (p + 1, '"') : 0;
 			  if (p == NULL)
-			    continue;
+			    goto lvs_segment_fail2;
 			  q = ++p;
 			  while (*q != '"')
 			    q++;
-- 
2.11.0


