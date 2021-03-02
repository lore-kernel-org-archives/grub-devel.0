Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nf-0004Z0-S4
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33680)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NR-0004Tb-P0
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:11 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41110)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NL-00006i-Th
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:09 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hwps7176855
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=DU0zAtLGFat00B04L0tnN/oq6LgnCko1XN2oiA9y5gA=;
 b=G/sswOMQb3xSEDpRm0o2KjcCicRYtwe3Zjd2vwN5/M6CEo5trokvRnY07efYrpfR+/B1
 Cs5FqJWp7CDE8GdvYVfZxyZPlbCtM04rqIumZ6/bU09UHujrjaT1X9+4hu7OLgf7uUNz
 HpY0FjsrA1Uhbu+R79Ksybu0kdvpdd3L9MoPyl7MtuhSnzeCb6KeB4/leAh+xUzlTcl4
 9OsLg9ydg0qK/ZZ6LhQW7lktNL/tpMNYYAwbQXjzg9FQS1mAWcLR6sNYOqdBXW65Jtf7
 iGNgo1yyVA9cQuQG7D4zMqL7xV1DcnyBtqlSBxFfXMIhmM3wfurSv4rRvx4N+S6j+Nda sA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2120.oracle.com with ESMTP id 36yeqn0jvg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:02 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12ir177258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:01 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2104.outbound.protection.outlook.com [104.47.55.104])
 by aserp3020.oracle.com with ESMTP id 3700007xmb-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ByMFZYZKlHoS/BalvWxkno6ZwCsP1jkJwCagaS9mXB2lYLJs37rhF2L2WU21GUIgK+JdzlQHBl107ytA3NNezyMrbrX1nYIOHfWJqv7vHYBrIyGg7rVsDcADY/jqSfCD4alO3LLERyn1ZZA+Vi7KxB0acU20dSvJ6XJF385FuQcwm3Bct8FY1ZGzYb+q2rwRxCTveOTQqe6r/geQix8o5umM7pmHuScqU7mPjdF+B6mCQl7t3lOvKhBPUD9YrPYJZSlzWTau4MoSgLPS+r+5TsJK2ShfzQGptcS3k/Ry40Ha046Dadll/OF3xFR8Bb+tE9BMyrg/QUv/rE8FU8ELWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DU0zAtLGFat00B04L0tnN/oq6LgnCko1XN2oiA9y5gA=;
 b=KSGE76r9+FWYjdz1t6E9zIkT+EY+q+z99UHjgJY9nyVFn+xoZ04nxyvXUcwcoXDRCStmm7Qy56r+CuQwEyghMi9Ydg90qaQalaH6Y6W3c4aR/+qPjfR8v/Df6SaOu9rtbcqDrJTMLqdRUvmPgbzG6CRqapgvhk1YgLqnxYWKBaMn9Gw6Msp7lgTH5HGjnhV4M7MMZbfUbwLYAigw8XlHPio3B2CuzG7fo3tAjcTnVG0jsMEshqj4nhBICNVM2leE9Kf0Qtl++NkCctlfTyq2LqeOWbgsT/GRsjK9Y3OIDENc3NwVFRBa1va2j3jwnKxB5N1TUFa4ZpgdE2GnAKbRLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DU0zAtLGFat00B04L0tnN/oq6LgnCko1XN2oiA9y5gA=;
 b=JDDrsu5fCMhgadFTLUSIr8pL0JfITLa+JYYdNOML96Y4o9cS3vpBIVtYur7N74bLzPDGFiM5yzcOakt6NwK0/4Dz67VttdkhGpUcLtqWoTnwKAAr4Hd9jb98517ztORfPDef4hZfFpe7thSab1AHnl9NkM11emLIubbH6eXwavs=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:03:59 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:59 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 058/117] util/grub-editenv: Fix incorrect casting of
 a signed value
Date: Tue,  2 Mar 2021 19:01:05 +0100
Message-Id: <20210302180204.23887-58-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:27 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 11dc2c8b-327d-4ae0-aa2e-08d8dda57b73
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1314C969EBAF02E3C9A5242EE3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:245;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: y16L1kA3fybEHAm9LA8K2yqQe0k9pz6oW1RxwtpIqxmxBTlUvJA2nH1c9gGWNywdMQ+L6mY4ZMZb1y0o5cQZ/zLPYRzVOS8k85Gx9U/aWkZ5YeYCpD/fWVDMqHPyWJHHnL8JO0ne4+S0XLOqhr7QBip1GnKSFM/jGIunj8DQObMzssPWVD7p4GZHmUgyO1D5vLVd6LInH63IIU7RAxh2f/TBEAyWhEI8f2OuKWFDsOWioqGPAgkUgjd25c/jfMI7JP/hZBbFa4QUAV2cLc1YqM6vNMPnE/mWVpHwb3ZpVPqVdUAXi5NKiIQdRhmYr4rL3h8L7405OBIkGdkv+FAHJMUtzyt3276+vVwxU3ksgawSi1D3kGitsGevY7CYr7mUegGdRFcbvY9UqwXiZ1RpXedExe8ETpv3CoL7jfXHf822RgBEayKupGImEcSiZ2HCF13mGS1w9fP/XenjRdQViTQHreef5hlUBuk39PC7qyS9/mQ636zs9KnBc/VTxaJyu9qNtxyi1TpYVQ3BlMhgdw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(366004)(136003)(39860400002)(6916009)(26005)(52116002)(16526019)(316002)(8676002)(44832011)(186003)(8936002)(66476007)(2616005)(956004)(478600001)(66946007)(6512007)(86362001)(6666004)(1076003)(2906002)(6506007)(6486002)(83380400001)(66556008)(5660300002)(36756003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Q87zU9ULwwFsk4lIqf7BU0kbakVbEruXUEXKo0l+lkDbrc8ct2kwoDT+hEuH?=
 =?us-ascii?Q?CrdI8mxlzzR0zXwcHCj+7Fwy13P899fPjdL8V3D/0lB8olqKOt/Z9Ap0IjVK?=
 =?us-ascii?Q?JdPuh8I1LLD/FbB2lJ3qdGtFJ04qYBMFjlZaW9aJE6Hm9cb7UlZsdirsXqgk?=
 =?us-ascii?Q?Xse1CkzvTm5cqIgwxrUQV9iyK79X2hAs09/F0f+SVoTgDD9EzVmM/MOdcSHn?=
 =?us-ascii?Q?IpvLQzkEooiu7/BOcsTfXxLJQFidMAdBSVc6nmn+UnJlTto0v11XQmD6uLRk?=
 =?us-ascii?Q?U2qmEYPZrQydQNHJPQJbm6pa5rVhlEw4XysB/RSG/IY+CzeHwtqmg6USn1uy?=
 =?us-ascii?Q?b5GSWIWNTasNGEyoQC515nk6E/jw5IzRpMqXoFCnmgD+qEoYlrZ6s7p3jF9X?=
 =?us-ascii?Q?UV8I/nsaSC+5u2h64iHAAkHQXecWzj2bIb2rpRmxJBtUZ3cZ8B4URjHMjHu6?=
 =?us-ascii?Q?28t0/oDnw/xPc4bpWu9MhRGMKvoiKq5AiJo01PjYjIQaEv4t0HWzLsixG3aq?=
 =?us-ascii?Q?pdtYTER4yo+PPQVTIKtC1eKVDNEo4JbmlSVnsFhRcGLZ01M9YYins7tpfoFv?=
 =?us-ascii?Q?51clLZEF7sMXMwO4LAy5cRyAXPqEkvhliyAweEXQSP7Jd8M46xO82Dwu5BRZ?=
 =?us-ascii?Q?23HYowy+qQSGfVnJNzrVCC9W4pyzq6Aqq/17oXkQz5kYvrvV/WP0EzXNLpjw?=
 =?us-ascii?Q?5clxpehbMJWIYYuZB08UwLuRjJHFN6t+Kyl9rfBTcH5Sa4pIDf42pvGrNDXh?=
 =?us-ascii?Q?GWcqmccJiMsDFLTaDWk3b+FFRkkVJnBKyPftp7CNfVoNxBQnpuiCJ3Pt8l9O?=
 =?us-ascii?Q?2NVwp/BD0QE1s6C9WZPa8Bf9/RjCjRNpzGKC/UW9KX+ekL/oo9qjomK8XsaI?=
 =?us-ascii?Q?HUX99pxRt94DrBJFMm7zzeXjG6A+xT8uphJrEvMa9LB9EqxNDtgHHrA8spJX?=
 =?us-ascii?Q?U0ey4FuWKp7UfJl5D6oQLfmgPfBhoqBUo/48gxOCY09mlX0FOC4vqsOPOx/i?=
 =?us-ascii?Q?yFFjUDQ4TBE1BY2WrALV5sbjj1jidK9WPQS7lC9lsHtCFpEzEXOEp+sVh18F?=
 =?us-ascii?Q?RNBILtPQ8f3U1jVZFK0dtNRaL8uDSJQoRRNO8Klf3plBMOxb0knqQIgdoQfz?=
 =?us-ascii?Q?uvbifo42HFbti8oz6Ibg6X6dttTJMzAfSJDrNf8aVjcN9DVQBpmodIMHWA0F?=
 =?us-ascii?Q?w0Oh+APpbijwa5ob8UwamFBS2N0iJZZTWaJzsa1SINXxTcYV2FPDqVv4ONwe?=
 =?us-ascii?Q?5m2JSauo4yvF4siJ2St3o06apc6KF+RPB3riwBkXgwl7u6+JNTWQahEFUGn7?=
 =?us-ascii?Q?SUxtyl894yPZj1JSk/eplppZ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11dc2c8b-327d-4ae0-aa2e-08d8dda57b73
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:28.5524 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rZb6Nv0MmIQjlSldNJ7FnN2W2ASCaLEYCvtwvnw/W7RWRqgvx9OFkdif+pggetVGkJJ7GseS04BW3HbFoHsr1Q==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:11 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The return value of ftell() may be negative (-1) on error. While it is
probably unlikely to occur, we should not blindly cast to an unsigned
value without first testing that it is not negative.

Fixes: CID 73856

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/grub-editenv.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/util/grub-editenv.c b/util/grub-editenv.c
index f3662c95b..db6f187cc 100644
--- a/util/grub-editenv.c
+++ b/util/grub-editenv.c
@@ -125,6 +125,7 @@ open_envblk_file (const char *name)
 {
   FILE *fp;
   char *buf;
+  long loc;
   size_t size;
   grub_envblk_t envblk;
 
@@ -143,7 +144,12 @@ open_envblk_file (const char *name)
     grub_util_error (_("cannot seek `%s': %s"), name,
 		     strerror (errno));
 
-  size = (size_t) ftell (fp);
+  loc = ftell (fp);
+  if (loc < 0)
+    grub_util_error (_("cannot get file location `%s': %s"), name,
+		     strerror (errno));
+
+  size = (size_t) loc;
 
   if (fseek (fp, 0, SEEK_SET) < 0)
     grub_util_error (_("cannot seek `%s': %s"), name,
-- 
2.11.0


