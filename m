Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycau-0007aj-3D
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37276)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycao-0007Yj-BH
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:10 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:28318)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycam-0005QF-5H
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:09 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F91Qf005933
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=zCOONA0k0iOrZ39FnG6BbR6cFYi6rhM6QJ8FvrW3Q6s=;
 b=l+RyI0yHkkhCU+6O/GHjGMlfeJ3zoQapdl+dc4bvnDtr893HtREcXw4RB0kN6XqYkggE
 qvTSwLRAivPbvm8mNehYi1vhtanF0KThXNJaHfe1FNxRXtjfBmVp63oWj7WVxwBzi0fX
 3nagsBVWy+7DsCx6gjggVR/Vh0DkPgDh+VqiUg1qqHE9pOXE6rAhCY75ve0Su53O0tX6
 wNInf7yUI4alDp4Sehi567siYIjPrxvEi+P/JVfz6LclSU4LaSmFUlzPMXBaVz+IPa20
 6Gacg+0Dk7o0ppK6xhRAf0Gc6miuL+4McgKBkE7H98LeCEDdNComm+jr/nLgni+PEfbs Nw== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebrs8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:05 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1npf030103
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:05 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2108.outbound.protection.outlook.com [104.47.70.108])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu8u85t-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HQijWoPP11PNQYJNkRBY6vKkuaQ7cs6fZ8FCFN54fqmZGq0H/2wD9J4Kzj5d0LoGzHXPPPPR3p8XSWkseZO4dL7xd5CmYch6kJ86R22SOBZp776Fdx/uYe1/SGrN09ODCik2gvZ1MJ1khpzGLoHRvne1V0BepXeFqCsK4UEX1J8uZ3j62eOyGayfiXdsmv6bDLi3kzIOiWPzbGaTpx5FQFIU407jZzDY1HP+OqxA/jXTL3qv2p0eF8TA0GM1GyJyDIWKOH7leQhgX5qljevFFTj3dRPN9yVR6Er0KqsjuD+hzUtIGnc3dQ8AURCOaz9lGtZTUjEHUpCgP26y05TlDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zCOONA0k0iOrZ39FnG6BbR6cFYi6rhM6QJ8FvrW3Q6s=;
 b=RRUhznxVCtyFW2z/9ITosDGw8niMgMgV+vdUMmY2fluYQD3oRMCS9b4P4EMXph/jaND4eLgXvOGenw0sCNoKqhd8RJzGqT93KvYb7xyZQBKRaWa3uAjXhkwnJv0tlcKkcpuYLB9ZI4qryUpXB+EWXpVt5F3gNBseeP5jv/lTs8V3o1FO//hWqZf/91Q44yfPA+wPxJVp17HmarrLR8fcFxvt8W0L1n/AOyZXbLBmH+BL/lzAoOJ0SP0w086Ziw3c2pgpn5TAMNPN0PVKlFucsCSpNscHzjmrcPb0YyHfvSMSmkwsC8Yx5sWIL+p1Pk2AhzF4SK3AjjRYc+PRA0OaJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zCOONA0k0iOrZ39FnG6BbR6cFYi6rhM6QJ8FvrW3Q6s=;
 b=ICsNuFp14q134DyOYZdy8qlbmpMMCEVTW+dlW1ulV+sCqk8dsvaDGNzQWmqQq0TB6CZfPiPJkvJk4N5dq7h8GDE9kqH7NgM5vYzgJa+yHjOSyVE5syDYzvW+rj4avF2fDmowbq9n6mvyv5TkSyfwV6Y2YRA8Dqma8CnN33LuEvY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:03 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:03 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 02/30] commands/boot: Add API to pass context to
 loader
Date: Tue,  7 Jun 2022 19:01:11 +0200
Message-Id: <20220607170139.19968-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3d14eb46-d13e-4f70-ce16-08da48a771d6
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4020599EF7609A251F6C6A4AE3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: IJsl87R84oQY1N3ZgtQ1w36rwzDmydjjaNHdnY7Gb66+PLwoBhje/wubAq3ezHyfpmPRVpqOtheFF5DxkfdUT0VWdc0hfeVEoFHZhn62I3fEW/9qaGPUFScbZHDIM53Lu9D1H79mSNh/GLCmKyoER/Xh8ijwtteUFd8g4TYA8vlnwkc+7d99OwVWriaBG1OQdWfUHmtNP33rvUGW8J6I3GnVfr0D+0i9cjitajdDWXVviQs9uj8ceCzpmhlLlj7nppuix/4ApEgxRnP/ZbN6jDL1VAmVpHyLGSPzbylLA69Lill0cRFrq4Lmd7h+3bPSUjPjguBLtDxYq+5ha15GlLMJ5DGsDO5wgLZ5jQzYTXLz+FZnpwkBNiQLTG9Acbj0jDFk/+tqAnGdWomsMd8lowtwF1UUep9qeDq1La3W6zbIhiYjvFz97+YWBHYTBPHt3iX+gdFXD03loFwbnTdrFMhYxjFsmEOwF8NJ+GNWipkTEINnQvTyqg8ZX8Sa4Qjjp+4krNx9vzr5K5joxRWyMmxUbOqHbWGuJYX+UCRvrEyLnUZbFCKbGPTWXYEnEej9a8J6jurQWEYuI4QriqLcegpyQbjrLLJOHYvwIFUNLhXq0RQnO0eWNxBvFF4x77bGd/rXwbX/hlhcnOINnMy4xelnTIMHbsUCFcB2qSVMpLK2Uc3WaT+ysYgJfTiJRA1EDKtTDszSjJP+ZIz41haNJw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(15650500001)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(186003)(36756003)(8676002)(83380400001)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JihcXnpsZNrH63PvfUIEF/7/AhjKDjyVit1eErA7s4qAkbFcq3H2GScAWlSJ?=
 =?us-ascii?Q?YawwdLsn8nDxQd1UuKEj+YtkPh0oVmX8mcORX4LaQg+/XgqAzUsIb5rAwfUP?=
 =?us-ascii?Q?2UzDuhaANQtElxWOdCUQqqXhgk4DLbT6MiAelpPZBK/69DerNqm6IojUiZIr?=
 =?us-ascii?Q?LH4CMozSeyoYbmNsT9wEdRBm0q8RpUeXcnS1RK1+jUy+3xEGq4yRV5jGzQCE?=
 =?us-ascii?Q?gCLi5x3eE0DEYsGxP3dVOakS1WWKGkiZ7R64jIIt7wQhQ0oQhy5L9tmzfm9Z?=
 =?us-ascii?Q?QiIgubLKtpg1mqsBmFMf0zKYYHdV8RuQAhOpitcd1nrv9S5yTUkZZxe9dR7d?=
 =?us-ascii?Q?jKfrfEZ0AYF1n4ld+haGeqz9ZOXK6fQTxKlnGpOZUCiW0Lq21ySS+4M4g8Z7?=
 =?us-ascii?Q?uyDYYDPH0UbcGxDn6eWntUj8OPXFHW8HORunFCDhBXLVk9AmhiVhaKCSJiYG?=
 =?us-ascii?Q?yroBfBzT1q/qAmBoXIJMKCC8gbbNhlmSgHeRYXpSHmb2A6tbq3AY5nqSAPBL?=
 =?us-ascii?Q?8jFb4JPIYx1KxeyFD/vj+gyz4YtR9jTUFXIm+0LoWD6qkrvbA5vQrEljiebQ?=
 =?us-ascii?Q?298fzHmRiC+tBvek/zGWEOcos6Lr8OBhyzpLW7ah+AeKnhpVDx+3XEZkDZ3h?=
 =?us-ascii?Q?9ZtQI6gtRheqg6J3Po4nNmF8ncFhGSSDN44JZ9cyGgrMA7YOZttIs6DsrkBc?=
 =?us-ascii?Q?JXbbcRXE8TaMheKUpXkeYpG+HR0vK3ZBamItMHrZcEu3V5zfjU9c7zLRfFiT?=
 =?us-ascii?Q?hs9mDbz8A0yBEwhCAnKK7bJn77/uvYaeTfIoqK4Cq/85B3U45fI2vlv0cCa7?=
 =?us-ascii?Q?1HlAqfHT3s88OEo4BFsthOxeBqXRyEqg2b3NhkiFgOIhZTYDQtxSOM4zZATJ?=
 =?us-ascii?Q?WGkhEATJsgc1U0al3WQyG9wNVKaz8l1tWLQ3VVaMQcvufPPIsCY2Jql5KsKE?=
 =?us-ascii?Q?p8mziYlNTHHzTd1x2qzeZG2BJMrqMlU9RlsziSNv2qul36lnMTNOTaFkLBT3?=
 =?us-ascii?Q?nbdGb4pxpTgvhFvxT9c4o4ntDY3qgDwM1aOlc0Spc3DuJqoV4E8JaWJRjNxj?=
 =?us-ascii?Q?NoVNTz5/6CF6VztjE0f9jx+GLKqIDWtbVIGv097yzP59rNBQNVynUFa7j1l0?=
 =?us-ascii?Q?xrKblX6YIlConiYVgBHkLNdlGnahVy/KgGJqDpqbqrWeaJHToOp/kIZdDdub?=
 =?us-ascii?Q?YkOnQMQ/9+tn+qY3MK6xrEJNQM4CwQJhT+B0GF2aUK9gVLgMLw7d64WYQWX7?=
 =?us-ascii?Q?A9mHm+VMVcG9Up3qriVw74GorhSrfEvQcxCAXFvc5FUKUx50Bd6BiJpu7PPN?=
 =?us-ascii?Q?vr35IE++4QxdXYaQuIlzVAVVifTV3haAZYacn9EUCMkDbONE76WpVR1KfFmR?=
 =?us-ascii?Q?MANmbIk/+sJzSA06LlLzbkXv42wnEEjCSPECMURRCWjxjznxH9mnQlyvIkXw?=
 =?us-ascii?Q?1HlLS2Omz1/WxFrX/Q5GZBf8DFd+bU7/REK8g0eVtSHNZWmcJ5iKnEqncJf1?=
 =?us-ascii?Q?tjiKB1HSZu0EnnwWaI7NS3oj6cXtyVpdNR8KkdB9hIC/xhqEWGuB1dgZe5rf?=
 =?us-ascii?Q?WQP+LHFs0CqzxlHYGHyU0l1ytKrKHXyqjWGhy8K9fXKztoFslCLf6pl+yM1z?=
 =?us-ascii?Q?AznF10Ws7nciWt8vBf72nCs6As6Pps7b7W7sfnCP4Ba3cdcO61J13VQWd+73?=
 =?us-ascii?Q?kCEUCrYgRYmABBjLo1QrDnw+xq360ly6CC9hW4Z52lscQYjbyHUS34y9D1k3?=
 =?us-ascii?Q?ZZbOuW+Edw=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d14eb46-d13e-4f70-ce16-08da48a771d6
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:03.4393 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JUz91kUXzI7zAQlls6NvINynXRuZipUZHFXjG3NgCa0UBX0D8wGmccsZIy8UkCAI1fXDUqHy1B+AWxiFnHFImg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 adultscore=0 bulkscore=0 mlxscore=0 suspectscore=0 malwarescore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: NNODcd1seR_jYj_0AiLLBk5nly8CT_ci
X-Proofpoint-ORIG-GUID: NNODcd1seR_jYj_0AiLLBk5nly8CT_ci
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:10 -0000

From: Chris Coulson <chris.coulson@canonical.com>

Loaders rely on global variables for saving context which is consumed
in the boot hook and freed in the unload hook. In the case where a loader
command is executed twice, calling grub_loader_set() a second time executes
the unload hook, but in some cases this runs when the loader's global
context has already been updated, resulting in the updated context being
freed and potential use-after-free bugs when the boot hook is subsequently
called.

This adds a new API, grub_loader_set_ex(), which allows a loader to specify
context that is passed to its boot and unload hooks. This is an alternative
to requiring that loaders call grub_loader_unset() before mutating their
global context.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/boot.c | 66 +++++++++++++++++++++++++++++++++++++++++------
 include/grub/loader.h     |  5 ++++
 2 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/grub-core/commands/boot.c b/grub-core/commands/boot.c
index bbca81e94..61514788e 100644
--- a/grub-core/commands/boot.c
+++ b/grub-core/commands/boot.c
@@ -27,10 +27,20 @@
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
-static grub_err_t (*grub_loader_boot_func) (void);
-static grub_err_t (*grub_loader_unload_func) (void);
+static grub_err_t (*grub_loader_boot_func) (void *context);
+static grub_err_t (*grub_loader_unload_func) (void *context);
+static void *grub_loader_context;
 static int grub_loader_flags;
 
+struct grub_simple_loader_hooks
+{
+  grub_err_t (*boot) (void);
+  grub_err_t (*unload) (void);
+};
+
+/* Don't heap allocate this to avoid making grub_loader_set() fallible. */
+static struct grub_simple_loader_hooks simple_loader_hooks;
+
 struct grub_preboot
 {
   grub_err_t (*preboot_func) (int);
@@ -44,6 +54,29 @@ static int grub_loader_loaded;
 static struct grub_preboot *preboots_head = 0,
   *preboots_tail = 0;
 
+static grub_err_t
+grub_simple_boot_hook (void *context)
+{
+  struct grub_simple_loader_hooks *hooks;
+
+  hooks = (struct grub_simple_loader_hooks *) context;
+  return hooks->boot ();
+}
+
+static grub_err_t
+grub_simple_unload_hook (void *context)
+{
+  struct grub_simple_loader_hooks *hooks;
+  grub_err_t ret;
+
+  hooks = (struct grub_simple_loader_hooks *) context;
+
+  ret = hooks->unload ();
+  grub_memset (hooks, 0, sizeof (*hooks));
+
+  return ret;
+}
+
 int
 grub_loader_is_loaded (void)
 {
@@ -110,28 +143,45 @@ grub_loader_unregister_preboot_hook (struct grub_preboot *hnd)
 }
 
 void
-grub_loader_set (grub_err_t (*boot) (void),
-		 grub_err_t (*unload) (void),
-		 int flags)
+grub_loader_set_ex (grub_err_t (*boot) (void *context),
+		    grub_err_t (*unload) (void *context),
+		    void *context,
+		    int flags)
 {
   if (grub_loader_loaded && grub_loader_unload_func)
-    grub_loader_unload_func ();
+    grub_loader_unload_func (grub_loader_context);
 
   grub_loader_boot_func = boot;
   grub_loader_unload_func = unload;
+  grub_loader_context = context;
   grub_loader_flags = flags;
 
   grub_loader_loaded = 1;
 }
 
 void
+grub_loader_set (grub_err_t (*boot) (void),
+		 grub_err_t (*unload) (void),
+		 int flags)
+{
+  grub_loader_set_ex (grub_simple_boot_hook,
+		      grub_simple_unload_hook,
+		      &simple_loader_hooks,
+		      flags);
+
+  simple_loader_hooks.boot = boot;
+  simple_loader_hooks.unload = unload;
+}
+
+void
 grub_loader_unset(void)
 {
   if (grub_loader_loaded && grub_loader_unload_func)
-    grub_loader_unload_func ();
+    grub_loader_unload_func (grub_loader_context);
 
   grub_loader_boot_func = 0;
   grub_loader_unload_func = 0;
+  grub_loader_context = 0;
 
   grub_loader_loaded = 0;
 }
@@ -158,7 +208,7 @@ grub_loader_boot (void)
 	  return err;
 	}
     }
-  err = (grub_loader_boot_func) ();
+  err = (grub_loader_boot_func) (grub_loader_context);
 
   for (cur = preboots_tail; cur; cur = cur->prev)
     if (! err)
diff --git a/include/grub/loader.h b/include/grub/loader.h
index b20864282..97f231054 100644
--- a/include/grub/loader.h
+++ b/include/grub/loader.h
@@ -40,6 +40,11 @@ void EXPORT_FUNC (grub_loader_set) (grub_err_t (*boot) (void),
 				    grub_err_t (*unload) (void),
 				    int flags);
 
+void EXPORT_FUNC (grub_loader_set_ex) (grub_err_t (*boot) (void *context),
+				       grub_err_t (*unload) (void *context),
+				       void *context,
+				       int flags);
+
 /* Unset current loader, if any.  */
 void EXPORT_FUNC (grub_loader_unset) (void);
 
-- 
2.11.0


