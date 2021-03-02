Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ol-0006LR-Ha
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34410)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oj-0006FX-Ho
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:29 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57204)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OR-0000Fx-Sq
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:28 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxbu8180650
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=dNmZ5D3ZvkJnsoxfnZG911pAqm+5K4JP1LAOke7axQM=;
 b=Hs9v3jWtZAdTXeWCwY+YmxV/ZxUr27nq/u8C6Cvpr1Ixs65s26Ff4y76cyFXZpWWC3A5
 333cP6YOSHa6tDLZRwKyq5+thJi5d229Al0VHdi3CO4MqbOwY/YH/BeYMi/S+7luPmZQ
 hldK8lyiZt9s4xstvxi+kKIBDuN5eOZntJQrI7NrMG8I10eUw94XAH7socIcDuv5P34Y
 QpH69HHI5DNytDgSxRlHeY5Pf8hNY8KRfe77pcrCg1JzL3dGkh2KIm8JfzruGgZzPWjp
 vh2Y/fWmtFduc1uE+DUU+MHd7roN9gr6HSwEQaKFZXVHTDWLBU3x5HhhcqZ9208+MVYF yg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21t0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54Tp151176
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:09 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by aserp3030.oracle.com with ESMTP id 36yynpgqhh-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=iIdJau6CCPTh+ez5oBG5N58/sdkfmOn/CVu4MYOqX+idpl0ofgOoawpf1WjdtFEvdfUnqQlu0/M4zb+x/3B5Bhb6zGuKIaoSu2UT+r30Xa8o6BBEM2id7WhINtZS82Bq0r1gS53MM/R0+4IouDlNKjHej0+kEy0zmj36XhkpQBa2mPuf+uxEsG+4vN4V3eWUA/UvMuNmYhXLJSrrIFq6WaMkHeBih9Z35nl/o7h8z3Mb1OhhQgx8hMI3FVfQjGVju0xirxzEsFmDSISkjD4+sitL0IGHD9aByHIDtX7BT7aQu+BFNWvjZLGpTHBK0G44XSM1zxV9Jh5ac7sGVd+bcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dNmZ5D3ZvkJnsoxfnZG911pAqm+5K4JP1LAOke7axQM=;
 b=OwyrdpR0/fyZoP7mEbGgHX07dRRWwf1P9evL3PrXxlG64plpOmTM7MVNoJoefZs4R2V1lE2rZOK8o0vZKKeibrL6m7xkev3+arqLwd56jE4ctZt0mPHgssGP5Sv+zoD+Jl/95ywU9TGez3jZB+Kylqx3quSXfX+UBMTrmSz0RcSfdpu69zcZ3R+/z5RU9Q5TiwNummuAtmfO4q/ja7HTtgq83rkxXHElZ72k/+Y8a+gE/Q2N6/tF7bZiC4OW/EZcDlbzJBI2BHRMf+DJ2SbZABu1ZPG6gsGaK6yT7ca0aJioeLfIw8DJNn1s3wk4GHSgVMtGjCmW7VBG9nctLyAi/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dNmZ5D3ZvkJnsoxfnZG911pAqm+5K4JP1LAOke7axQM=;
 b=lSQbnMwGXx8BEH6uwHyfYUR+DO2rJGQtYWU5WbZfzPYkkYRzwhYa7s803tBUshq9IDuhwvqpNTuwgTdpWP0S2pjDGv4tjLeHWY/7S+TLDcHYNrLG4yJ0IEvGlUwTEGtrKwfNKst4fQvVFmiXdJnYJl3pbmkhUY5H4PZ2jXv8UKw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5256.namprd10.prod.outlook.com
 (2603:10b6:408:12f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:05 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:05 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 097/117] kern/parser: Introduce terminate_arg() helper
Date: Tue,  2 Mar 2021 19:01:44 +0100
Message-Id: <20210302180204.23887-97-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:03 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2775327a-b867-48ca-48df-08d8dda590be
X-MS-TrafficTypeDiagnostic: BN0PR10MB5256:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB52568933C23CDA0F554FCDABE3999@BN0PR10MB5256.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3383;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 91l8zBwrwipvc676XPMl8Uho2c8ilAaEhsiNIZbFub4MqNRzIxk1CDNGd/QIrVdb7hB6OJFPA36xWgPOVHMpGhLgAVDLXFU5iWGojGVFHgyi6DZxgJOZ6z1pZ3l2+70orNSAFZjGjP9CeJffJLQd9tQPOe9Wr3L6du8LWWQ1EJpP8zv/YnvO3ohhbySiciKetJpGagsbceAXarKrLLKQzZamTvymOiJwCoJ2U/0wDiZVWdGfRl/2qxY7T8SdE0J50ZrpwNcho4DZWl6YkiErvpj09azNyZvCtXWa+vuLBas0fnQM3Z3non4ths3KwlB4TaljDQZS+bNBwbVWs2AlGR/FOymaD42XBjwWetFZkt4h9jFOrzLiEFzQJ7ZoUT1chL2DMA2hWlc+lx7K+xx+qsOwWgdyxKsm0JS8G9/BRorMxmSFfWL96IWcWVKmMi0A9PE5XdK3O//pWfUGP4BXzN1lzFuG5WJHPitV6ow6YdLqr4e3TpWPQZB7/Ae8xCRfZSGmop2NjVBPFzxPktvb6Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(346002)(396003)(39860400002)(136003)(5660300002)(6666004)(2906002)(52116002)(83380400001)(36756003)(6916009)(316002)(6506007)(1076003)(86362001)(6486002)(8936002)(66556008)(26005)(8676002)(6512007)(2616005)(956004)(186003)(478600001)(66476007)(44832011)(66946007)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?anVLNpES59yEF3UiAM2A8v1HolLNUi6K+BWxWdpZe2vwAhZcawvDastdaLb1?=
 =?us-ascii?Q?E26G+o9y3iP/02EfZhcmGktLgWTsULC24fRjSfOfHymIYUY5t1S+9wGGDcsR?=
 =?us-ascii?Q?6ZhBnjl/OLEHKvXWkKehPEW9jhtWql5LmynJSHAV/5QRcpCVXlaCXBQ+PBjr?=
 =?us-ascii?Q?BU+KsMyKKPYqzkn7114w/GAE27UjUqcok/6MExq1Okk/8QvgY/Ku9hYiB9Tk?=
 =?us-ascii?Q?++4aMjE7uTcL3frgnbTjlRCURp0Vkbz7CZc/tcn14nF0qrkfXKvUsYCQeOaL?=
 =?us-ascii?Q?mLrsJdZ/rVL45ATOgVRDmHRFQyaPzxuKu37f0/cPV6GQWGNec5ndHvgSeklA?=
 =?us-ascii?Q?7lqPnEAcwa+7Tdum9SkSjTRC+vSgoXaS2ZIwskca2X1DosuGJoB2QOmVbosO?=
 =?us-ascii?Q?fBVh2Zmm7Z2bNDhetfy8WeAtBynRmPwi4rUrY2saBJwKyk5QVM/rVhu8PdOL?=
 =?us-ascii?Q?vswKPoVdSF5yw5S/gkTqLn91N4bbHe4r1aq89FKWoliX5Utc2OQQTY7OCYoF?=
 =?us-ascii?Q?74NLP0rpPnWt46TlC+5s2CqvGrJXpLBtGykGPMKWQKbJpU1Wp2/WJSzc/c8t?=
 =?us-ascii?Q?XiJApDwPKLXnkCekGfbeK+sDxy8koxoOmkv+FXIuHwdLIGLWDvAiFTOy6rJJ?=
 =?us-ascii?Q?drp+pJIsj9seBCVj/FrRZ7WAwLzqeAz7odtgqA8ObhDDfGmbIIsg8Go5qzmh?=
 =?us-ascii?Q?7bgL9w4FDbry1GdPAYf1bglwTG4Z1oHhSJ+2nRQAqQPXK9C50YwDuqkBVTzb?=
 =?us-ascii?Q?TrzXIsxwW++DqYY5irAI2fPUdtEUM5fzxtzyK0OZ7V744AVctluVblz/ih0e?=
 =?us-ascii?Q?KN/bcbpSbgKF02xpvos78LxsafOrFew4+4s7sNaILAYQ891KzlbeN87Jq+wN?=
 =?us-ascii?Q?xS0ImVaZ13EDM5YSJU04BthbIIo4TmdJYp/jqALPcEvvLZQqQ8WzeUKTVST7?=
 =?us-ascii?Q?u6shz55+fuPBVuivvbPR8SsQTlpERtZFVdZaThXCJv6KCmJVAxRlIsMDZUl4?=
 =?us-ascii?Q?Z39KTUX6LEhH7zommi2T0541MBvWr2nw1EJFTVs/RkubnTsm26+LeyLtF9Qd?=
 =?us-ascii?Q?0RnjdmyrBTwO1nJDSJLsJWSsou2fJ8XPoHzipoA7QNN1+v75N+0dNkHEkVBg?=
 =?us-ascii?Q?/1jahx+6T8gVyE0TVcakYtK3wAWfa7boj+M3R3Ic8b+eOvqZpsxnM1XbKLOB?=
 =?us-ascii?Q?y3ufgbpDZysCEezi1Zq1io5zj/o/qp5ii5O4XGVJCf0gJOyHsW5bbU5gqloo?=
 =?us-ascii?Q?4krNlj45r97Dmt76ycJ8brqESuuY0YTBoaFS73UiVpxEbciD+UHq7qN4yzK8?=
 =?us-ascii?Q?2DMAfzE1TrkeZYF2XX9yh/Sn?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2775327a-b867-48ca-48df-08d8dda590be
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:04.1766 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZbwfsyQc9Dmp6Y772U8O01d6czWIQwnLZKlszyUqZOrMJdlTmhb359Cby0kEdQOBQwH4S8gIXoMXRM/xm74fsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5256
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:29 -0000

From: Chris Coulson <chris.coulson@canonical.com>

process_char() and grub_parser_split_cmdline() use similar code for
terminating the most recent argument. Add a helper function for this.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/parser.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
index 0d3582bd8..572c67089 100644
--- a/grub-core/kern/parser.c
+++ b/grub-core/kern/parser.c
@@ -129,6 +129,16 @@ add_var (char *varname, char **bp, char **vp,
     *((*bp)++) = *val;
 }
 
+static void
+terminate_arg (char *buffer, char **bp, int *argc)
+{
+  if (*bp != buffer && *((*bp) - 1) != '\0')
+    {
+      *((*bp)++) = '\0';
+      (*argc)++;
+    }
+}
+
 static grub_err_t
 process_char (char c, char *buffer, char **bp, char *varname, char **vp,
 	      grub_parser_state_t state, int *argc,
@@ -157,11 +167,7 @@ process_char (char c, char *buffer, char **bp, char *varname, char **vp,
        * Don't add more than one argument if multiple
        * spaces are used.
        */
-      if (*bp != buffer && *((*bp) - 1) != '\0')
-	{
-	  *((*bp)++) = '\0';
-	  (*argc)++;
-	}
+      terminate_arg (buffer, bp, argc);
     }
   else if (use)
     *((*bp)++) = use;
@@ -232,11 +238,8 @@ grub_parser_split_cmdline (const char *cmdline,
      variable.  */
   add_var (varname, &bp, &vp, state, GRUB_PARSER_STATE_TEXT);
 
-  if (bp != buffer && *(bp - 1))
-    {
-      *(bp++) = '\0';
-      (*argc)++;
-    }
+  /* Ensure that the last argument is terminated. */
+  terminate_arg (buffer, &bp, argc);
 
   /* If there are no args, then we're done. */
   if (!*argc)
-- 
2.11.0


