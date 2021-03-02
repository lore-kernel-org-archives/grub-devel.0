Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PX-00076Z-4g
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34834)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PG-0006pH-1M
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:02 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54488)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0000Pq-Sd
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:01 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx4mP039989
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=snghmhqJ/E97cToO9MIdWof+4I9WLzGXf3/tN9kxGyg=;
 b=L+qkYXiPfsaCCHlK9rWrmDSMRwcYBTx8L6/vqrk3oR+FDdc4BbWbgwSSdyqDFsc/zRFB
 EUuLKGOBSfGZ5kx4cMFRoqkY/Xk9E8PrMSvq/eZ7/rQAm6ZOMrjX2vgxsn4dVVLXIu3p
 0dHQN1t+ulk1K1WoUIv3UkI3y6+GUT4ooxE4bSyWolzRjS21EwnmuiPRZEUGPbBzlA4O
 X0KKyF+lCZI4BOWYBTHZlyDItoQF1PxyizQGRueh+41Cm8/yGzvznn/3Zu+ORHYBKaVD
 5TLl5JuL8RrB8zu9HmJt7YlD6m2B7MtUTsHGzShLBwHQIOputl+88rqggrOHcBHNFWxZ Ew== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r5q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:47 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zin067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:46 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-12
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FHGXf3h6zYmJXS/OfNqBn6bOoXW2K3/JQaAbr4IT+dObBWpaDRYx9qLsgU8G05GbVlqN31RJ5cldLarqarWvNFXUA3GPCctMLw/DKcCQVWZ04aP8VUNjmqLxpxvb89EklgcnwREmzfGrz0Bws4fkViSmGOA9jgq0UnhD9j+8EJaPxWz+R76LbbJWhxwMs8qdpNtRgF8q5f0RhnCvkomWQvVf52qpcQZk6EfWHyzVgdcRu7PYYBjetv0JbBPy6eQg357ZkTSi/mmdvEColKVf/o47DyeCvZlU0m4sFN0R88FrC89hXoPuRoHvEMJd6rDP6ip9hH+trfAjHm+PiQ4nFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=snghmhqJ/E97cToO9MIdWof+4I9WLzGXf3/tN9kxGyg=;
 b=UnQr+epL5iHzQAq4pyoFHWxpEoCRw9DnnvM0hzaGeL2KLaHOCzBeBG451JQyxmkczmd4SgSBIG5FobbYjBBSDUyFGWMoTVzqisILAZPwwSwvhKcemhyE4e4HfUiOoSA6ns+n6b+QJD1PUWbTVi/SjeDGpBpR0W/YoY4s20Z/4CMKvCOJ24QBT88DCjUaIlFVSFnibDFdlCfXGmkX5mL9Q8NFw3dr5plEt5f+1et5m7qnGvNQEz7eDRQtK8H5Xr4txf85SkIXztq7mN6JBfDVe+3/LkbSuLHRx6xwdVEZ2xRkYm+egQA3Ekqt0V3k7rBhg5IU7J3vCKAbIx0r4W57lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=snghmhqJ/E97cToO9MIdWof+4I9WLzGXf3/tN9kxGyg=;
 b=Qi1D1uOmF5Viy5j5eiHafMKW23Rhp1I55tld2bbmrYWkbkb4Gm8RbYpEU+tsiBDfb2zWD37vKXlyLHHOE7Lq88BxcQ8uiBwHzG9/NKTg8VURuQ+AL2jQeyJ9OOTrGMlX71BQrfxv8mUhdgbNDdSfAQfwz8c6g+e5Dl1rd3Y3GXw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:43 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:43 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 112/117] kern/misc: Split parse_printf_args() into
 format parsing and va_list handling
Date: Tue,  2 Mar 2021 19:01:59 +0100
Message-Id: <20210302180204.23887-112-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:16 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f7915d68-7f1f-4ac4-77a0-08d8dda5983f
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB488703E595B3CFB95964FF64E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4941;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: I3gK1VNulxc7dtU0RgHhmSDLM+8h+GAjV1bwtLCyrAahDpo4PISG/r+guk+n3OJ5zBv+O2+uQSDv+cE5sLbqf1Mzr49GtTjn9x3yaLL9ViLlEIAh7FAvNI7TODI2GyABkhx4c2eCYB/huz9Mrw2b/zbZz3bHPa3WdEuNXN4K8vNbs3jba0RscxskSNf4XzaX5+3tng7peeGLvJX2KAUpSXL7UeXENN01DyzVlzumj1NmJQ8EGvmfIXenggtgw5lfC3l1DKe15dbEbLEdkrZYxvLGHpiV9zL5U5Poi3dScdlKOKRh6EOmyjYS8bBqRugIceWL/odUm9yLNs5d9T+wBu3JRju9U8kIQTuJy89JQmbGBSQt5tk4+d2DBvXEYHUWNrVLU+CnCYEvyLxKVL0FcOGNF9N1h2fomLKpS7BiIXGdPsaZwgJqTwiS5iEGwyyziYi6sEn6i0o/OevX20P7eKpJD15IsY3K9dS8jpP8oAOFbCqnyuSRkGX9j2iVjTL/Xunh07OfoR1lovrPCy5DPw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?YM4nRug0H5/Vf/cX5LuuLrLceJW2Rscq1oal8LTDSzb3ApkK8U6vClMkhaXG?=
 =?us-ascii?Q?I/vaU0qK7iITA4hiDw3tc00OafJfPRo61zPO5gf/tS5BHtYdl5vf3zP1Rq5g?=
 =?us-ascii?Q?FB5MheG8z6msJ6isIAbELkgP+CyNTL1vriZaQ7egb1sQEn6G0N5XLKIODiJk?=
 =?us-ascii?Q?QH87sJ8q3BHkLTdhOV+O5GUNDWBAsGykgfjUdI4l4ND95z8ozXuHBaHHCdwx?=
 =?us-ascii?Q?FpbnDtaOyuemmTpg1WkPP7GuB4jwwVC4WAEeQD/xnv911+izvhxpe+e6WXur?=
 =?us-ascii?Q?7BmdyYYkyIv9QSJRqHYEmRpdYqR6x3xlHI8kIbJ3EI0dpEdwQxJk8pZwHPWc?=
 =?us-ascii?Q?1iqySiwjnRlcCby/i24or9qfxGkn2Hijm3GIQfx2AP8jC3n6EEYJbMWTwJJ6?=
 =?us-ascii?Q?6Ck21cea0l/moRIHr3TMbVHJfeOoHhsvkWrOjUjE+CyVwiXuwSS8xY7wU2Au?=
 =?us-ascii?Q?ILQm/8RLOYJp1BTXwChBba/wJLv3DNsmEuUCP2PAGUAH+GbUTiiEVK+9H7ld?=
 =?us-ascii?Q?4tY8m+DvpTOlcL6CQiKnCI42Q+YlnaeOzC7Tj/Vwa3ePyTRCmXFhCGSz2tJK?=
 =?us-ascii?Q?ESRw2AUzDSBdm4H9v5N1eEQvf8kqeaMQROXZXOofAZeKmmN8mgKaGQyKx+/n?=
 =?us-ascii?Q?Bv5WK4+anHsl9ND6pqZEEtiFr8bClNUufwDqgk5vrEl9KdD+N00QVAVIPLDH?=
 =?us-ascii?Q?MvM8n0kMtFYH+oYTuYgcqyQHpjdZvN6Xk15lsZihMDzAIL5HwALZwM0YVjw8?=
 =?us-ascii?Q?rnfTUNJt1954jXoqu3vw8UGp0O/+9CCnkpAs3Bv6HBbBKjaVGCcX2I9CSLsC?=
 =?us-ascii?Q?ztvxQRrP+4Buf6b9lFyyP5wqCXD6qQOCFjB01wt6DEriL0ug3RIDJfXI/bZG?=
 =?us-ascii?Q?u7KhOxQRHjSaTjo+0+MX+vqxEJinMv41yS8svH0kpQGDo0Tta1biWot3sWPD?=
 =?us-ascii?Q?ENPFtIRlLHbeJfvn98wIesmX/lnLMreDN7W8lc5IaubzASEABkt9NuOgVkyu?=
 =?us-ascii?Q?Y25AN8Ic+3AZlMU4WdqEt4Uk6Zzm0Ji2X+1fJQFnFB/DIZ2B4Al0UNuJfvSi?=
 =?us-ascii?Q?F0LYGgnal0krqGYRJhFN26Z0PckbiRA8JSqBZLair/yr84gCZZ2RcqYSrGhP?=
 =?us-ascii?Q?hTYAyHIkURopPHgwiDNRz78GX6wKq9pBFDQfe9wrvAX4CFCOJOjTGrL5f2TU?=
 =?us-ascii?Q?gaM2NZPNyWSc78rAJlTtK5PohEWR0ZZ/rXqOTSTNBeBm2smh5mPjgJtyvK1G?=
 =?us-ascii?Q?yoXu0JNEd2uGq7M2SLjneSg9koeDLB79Hzz4E+1sNH3ZceL8LaK7BwhQDuEQ?=
 =?us-ascii?Q?C5VYPLvVsr5e2m31/8ruKzRl?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7915d68-7f1f-4ac4-77a0-08d8dda5983f
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:16.8732 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +M+dj8NoMEBcBOdGvLLlvqTkxSy/q9m60ICA9kC3xWqbgQi8qCUvNXRGLC6qdt9dQq6c7iiW0/HJeK+GRjnmZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:02 -0000

From: Thomas Frauendorfer | Miray Software <tf@miray.de>

This patch is preparing for a follow up patch which will use
the format parsing part to compare the arguments in a printf()
format from an external source against a printf() format with
expected arguments.

Signed-off-by: Thomas Frauendorfer | Miray Software <tf@miray.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/misc.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 430e72340..c58857ca2 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -645,8 +645,7 @@ grub_lltoa (char *str, int c, unsigned long long n)
 }
 
 static void
-parse_printf_args (const char *fmt0, struct printf_args *args,
-		   va_list args_in)
+parse_printf_arg_fmt (const char *fmt0, struct printf_args *args)
 {
   const char *fmt;
   char c;
@@ -804,6 +803,14 @@ parse_printf_args (const char *fmt0, struct printf_args *args,
 	  break;
 	}
     }
+}
+
+static void
+parse_printf_args (const char *fmt0, struct printf_args *args, va_list args_in)
+{
+  grub_size_t n;
+
+  parse_printf_arg_fmt (fmt0, args);
 
   for (n = 0; n < args->count; n++)
     switch (args->ptr[n].type)
-- 
2.11.0


