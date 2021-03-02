Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PX-00077z-Lo
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34930)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PP-0006uS-C6
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:12 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47662)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P4-0000QA-3W
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:11 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0N35101973
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=RUVV6PlUeoyiJERipPaNRG863wtxNZuytgiGFuOjv2s=;
 b=ht/FdCAXAIgeLF1kxV4FGY6hbdp+NVIX+dKqcPSWcJVxcgVVuUtCzaQqicDfBQMs0Mdq
 ueTX6F4SjF3r8UtK1/z7bz4/lnEZZMczLcviJL7BZj+5x7Y47edTSET/mlOsu+JiDkBK
 5kSDzfnmnXo+obVaJR/fMTdg9BqXMd5WQTx2bhBooOkgIUpkahS7K9MgHCr+8C1U0W9A
 1vivLTsWVj/6GOGGfgbC1tjQ+6pNPuI4PiJE3pLVKrQcm/qSBVXx5jgJ16d4hWjhwznu
 QvEI9FrmvKTXPOpAZILhrZqi1NhXtrjIKwRZHY7tnoDDQrRuNdR1awFdkYMKmDJip4/E 9Q== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8krt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:47 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zio067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:47 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-13
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Wse2/7FpETrHwSwt4WBf5//Es71PUqYv5R+KY1uc9XY70/SzPDvWoyQwMIjFC4u76sHP8cT1bn+hr/ZN29Zb+KCzbEXfkP6oGGENT3S6o5lvKI6CnXXH1mIkVZnHo7Arfq5UKme41g/3nUC/YaGR7WB16YskQi3BLDkD57maLxdEfAl2/q+mAM4m2wjnwMCiP3oWXnwvyQg9WO/OKv34kusowDJFwTueGVHawiyyryK0JYJniqe+aTS3Rkl8cUg/jqS8A3or9I8HyFEKxAgF7GtYor40LSGaQDIJx7H2DzOA+FG00yjtawjUcGppEKsO1gyjwHmOr3j4jfbPXNGPMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RUVV6PlUeoyiJERipPaNRG863wtxNZuytgiGFuOjv2s=;
 b=J6xnk0rDkmN4y7hq3mwPn4zbXVOLLSwGhHsz5QDWn1SbcTFDgx8GHND+yETFCpt7ObsoH3HvGXHltw0s7ca+wKTkqacIRlfwoSEJa33CukH1IOIhnwGaOchzfU36lFZil0OP+K7QLxS/y1Yy0iFNMBuERFZ0sIsRfMJPJMXpEpqVSFQ6/gX6SpXJ770WeBGqS91GVW0RtAP3YxvQ7pTcJVbHhOgmeHNpFgqAy9fn8XwAjImQ07PkeGGn+OAiIYNA9sh2mx+8uAHyFwM0ESFRpezA4A2Ybh1ciHAn0bMVPBQ9uTOAMcjmt6PPEYwT90Dc+ST5IpShuR9i0lKlrnBmRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RUVV6PlUeoyiJERipPaNRG863wtxNZuytgiGFuOjv2s=;
 b=omAxyaC7zvFplR/T/3LPL3NFIE/0oDycIjcOvmA7V2r1ASMsW54UxsCUSA5qeIjJ2jvt+zxvyqtgp2yMRqo0+r6h783cD/VFtdOKQQxNfvirEPfg2G1/cK7Vk1G94IyWqXPrziOqBLZq9vAOl3w24AVK8+RHbxdJW0nfQxasGj8=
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
Subject: [SECURITY PATCH 114/117] kern/misc: Add function to check printf()
 format against expected format
Date: Tue,  2 Mar 2021 19:02:01 +0100
Message-Id: <20210302180204.23887-114-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:18 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 1bed4ae5-6d8a-4b91-5ce5-08d8dda59973
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB488760CA91FFED1EE30A105EE3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3826;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: pmictx+xfWzAJwzHr02QYcZZhfAwJYu0jxWG6RI+4JnuxkO37SRdiMmowps7iSejcTcAUc3ezgO04T8kd91+BXtlWvThMR47norl6Dw4+K7vxos8t2uev12ldwoaJaDmXyAkBjNrcchYzyfEnhMqMprY1aAer8kL1/GGRM/qrwvGJIIdUKNeijDvBWH6XJJiEWjBW/+2eiyXB6Uubo1EyIy3gPyjXMBY//fUc5nhX6+N1Rhq55epCNOiqvYN9+Zbt6OI1ubfgtG5cdbIVSDyJBXk4elJaMha4gil+owJl9zy9uFzkOvdp0NQRv2WebqIzRNMsrCPWGKBmOP2f4NOQWt2TIUaLGWHktq7EkyXgcb4X5Pg5PQ4CBBKzkEWes5sdFfgq92mVRs5Dc6auyQ4W6YZmAGEfXyZ7Ooi6yFbFV3B9NokWaayydLuxt5qqG8J3+GbYVMQFwou85QAk9LGjXDNAHOq+LBAfFPPW9SSvLhsf/1pJh9JlJfEMtslpo5qvqVjbaa5T22qSKBnqF6X2Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002)(15650500001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?H9qX13CmjKJK0orIkWqqlJtPSCsbJOw/Jq58uN5ONKVhGWX92SqSl2KEnL0X?=
 =?us-ascii?Q?0UlrEWlTokcxKYWZLkKMhtlFeNRXkcdXOpq67e/5Fn89TP246tzUQcy/9tZw?=
 =?us-ascii?Q?HFOBunvRPGY5JckeJcWX1JAHiEmlMvk792q7XZnIR8ymwgHQPCLqtCXl3oMh?=
 =?us-ascii?Q?wPWBA1whrVkEywLKjHzxbG4dRlu9fTAqnT8wcRZwR4UxmHw5au4u0tU9gcXg?=
 =?us-ascii?Q?xVz0DX9kqo2L76DEh7TrKqpGzvvb003ZbLmdV/2TLQegTcCYqOY+UOAiisJW?=
 =?us-ascii?Q?VOrHr8LIYcwmfduwyHBoCBOhSP3zL73q/XzcyCYvYRD/r46scgLdmRLUvTcP?=
 =?us-ascii?Q?u2jgloxUmK7xNRoJhb1O1KRmM1bolAeRpw7ryNL7AowlQKid1s26+bUX7qb4?=
 =?us-ascii?Q?xx4/yYZOQtCjA+DllGL94ea66YDCgEoNbtDOpRNjxSsACBVjK7ltP++mZbR6?=
 =?us-ascii?Q?AwsrYb9JjtXVFfaksb8DGB1sL/F3UhBQ2jNq07OOdYNARbcDziJnRzxPOoit?=
 =?us-ascii?Q?1LoTx1x9m3rz5VnQ9TBzL4ny1NutK8H7WOPVo2VEIxlQUB36obT/rNBueDc2?=
 =?us-ascii?Q?WvppPrCodVoEbSQt1uxK3HljyL4lC5ZhDrYnGtekLqBUU/x8l6y2CVfETsmp?=
 =?us-ascii?Q?yfgDi9h5bdrppgrUObMqrqIPq9OW5TgbtMi27SbNf9PYKFYkunT+oPoSneje?=
 =?us-ascii?Q?k4o9/sfQ7lFk9j4D9MgO3bn60I7kP9j7nHiHNNmiDpbUq0/W/Febowk9qXmi?=
 =?us-ascii?Q?REbUw+UVE/dusrVsgwYo9jKf1TYfM7ZGgIspXwIxOPP7PtSLmdCfd/9fxcnk?=
 =?us-ascii?Q?9ZGrdZvwlhm0RIR4vUjwGa5L5Ou4WOqYY45Yehy1pq1IIeD2npNgQylNrS6S?=
 =?us-ascii?Q?fmG/C4QteH8T4zeQlKOwRIu8qRcO01x/usgqkuzr/dNO9EOi31fylbYWMHJP?=
 =?us-ascii?Q?sqvs763LtnT0e+zsKmnAVlnCpNL4eE0XVklXtZC3Ru/ovxzrFebZIGQ9sRXw?=
 =?us-ascii?Q?yNWIIfaWfh8kGIQiby1A3KnIaSlg3jRfX4OtwI3tHCai6pA1iAUOxECM0U92?=
 =?us-ascii?Q?Gfirp7EeJW2PYaMdwCYii+OvbJ97x90rXR3Gad1vv3k/Ty4NZpDjLVez88jy?=
 =?us-ascii?Q?xaaPSf8lxeBCbfPqtUrynkkYLSYl+ePwu6pTSrYiw6ZkJvUBbbNbdDgvggmG?=
 =?us-ascii?Q?H8ktB0f9u637G/2Z80NyidY8aH9gBQQMFOh6ftvDOutFZGWUAZ+yOmdctQOw?=
 =?us-ascii?Q?YFzlaHoeNnaod6UOA5UO2OXnG5WppB+04HTiUMwMZyuvCrvbiz6/SMhadC1V?=
 =?us-ascii?Q?VlTPgrog9MchpVi2QM6EVKCG?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bed4ae5-6d8a-4b91-5ce5-08d8dda59973
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:18.8021 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hZobMwH+OJgQo5bp/g2pWVe0fqf+csiMnjD61vZGpl1Ol7g6Fqz4RrBgGqNSV0nRezqvnXU52BPffUEBWEHQeg==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:13 -0000

From: Thomas Frauendorfer | Miray Software <tf@miray.de>

The grub_printf_fmt_check() function parses the arguments of an untrusted
printf() format and an expected printf() format and then compares the
arguments counts and arguments types. The arguments count in the untrusted
format string must be less or equal to the arguments count in the expected
format string and both arguments types must match.

To do this the parse_printf_arg_fmt() helper function is extended in the
following way:

  1. Add a return value to report errors to the grub_printf_fmt_check().

  2. Add the fmt_check argument to enable stricter format verification:
     - the function expects that arguments definitions are always
       terminated by a supported conversion specifier.
     - positional parameters, "$", are not allowed, as they cannot be
       validated correctly with the current implementation. For example
       "%s%1$d" would assign the first args entry twice while leaving the
       second one unchanged.
     - Return an error if preallocated space in args is too small and
       allocation fails for the needed size. The grub_printf_fmt_check()
       should verify all arguments. So, if validation is not possible for
       any reason it should return an error.
     This also adds a case entry to handle "%%", which is the escape
     sequence to print "%" character.

  3. Add the max_args argument to check for the maximum allowed arguments
     count in a printf() string. This should be set to the arguments count
     of the expected format. Then the parse_printf_arg_fmt() function will
     return an error if the arguments count is exceeded.

The two additional arguments allow us to use parse_printf_arg_fmt() in
printf() and grub_printf_fmt_check() calls.

When parse_printf_arg_fmt() is used by grub_printf_fmt_check() the
function parse user provided untrusted format string too. So, in
that case it is better to be too strict than too lenient.

Signed-off-by: Thomas Frauendorfer | Miray Software <tf@miray.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/misc.c | 82 ++++++++++++++++++++++++++++++++++++++++++++++++---
 include/grub/misc.h   | 16 ++++++++++
 2 files changed, 94 insertions(+), 4 deletions(-)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 074728b2b..3af336ee2 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -645,8 +645,26 @@ grub_lltoa (char *str, int c, unsigned long long n)
   return p;
 }
 
-static void
-parse_printf_arg_fmt (const char *fmt0, struct printf_args *args)
+/*
+ * Parse printf() fmt0 string into args arguments.
+ *
+ * The parsed arguments are either used by a printf() function to format the fmt0
+ * string or they are used to compare a format string from an untrusted source
+ * against a format string with expected arguments.
+ *
+ * When the fmt_check is set to !0, e.g. 1, then this function is executed in
+ * printf() format check mode. This enforces stricter rules for parsing the
+ * fmt0 to limit exposure to possible errors in printf() handling. It also
+ * disables positional parameters, "$", because some formats, e.g "%s%1$d",
+ * cannot be validated with the current implementation.
+ *
+ * The max_args allows to set a maximum number of accepted arguments. If the fmt0
+ * string defines more arguments than the max_args then the parse_printf_arg_fmt()
+ * function returns an error. This is currently used for format check only.
+ */
+static grub_err_t
+parse_printf_arg_fmt (const char *fmt0, struct printf_args *args,
+		      int fmt_check, grub_size_t max_args)
 {
   const char *fmt;
   char c;
@@ -673,7 +691,12 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args)
 	fmt++;
 
       if (*fmt == '$')
-	fmt++;
+	{
+	  if (fmt_check)
+	    return grub_error (GRUB_ERR_BAD_ARGUMENT,
+			       "positional arguments are not supported");
+	  fmt++;
+	}
 
       if (*fmt =='-')
 	fmt++;
@@ -705,9 +728,19 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args)
 	case 's':
 	  args->count++;
 	  break;
+	case '%':
+	  /* "%%" is the escape sequence to output "%". */
+	  break;
+	default:
+	  if (fmt_check)
+	    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unexpected format");
+	  break;
 	}
     }
 
+  if (fmt_check && args->count > max_args)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "too many arguments");
+
   if (args->count <= ARRAY_SIZE (args->prealloc))
     args->ptr = args->prealloc;
   else
@@ -715,6 +748,9 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args)
       args->ptr = grub_calloc (args->count, sizeof (args->ptr[0]));
       if (!args->ptr)
 	{
+	  if (fmt_check)
+	    return grub_errno;
+
 	  grub_errno = GRUB_ERR_NONE;
 	  args->ptr = args->prealloc;
 	  args->count = ARRAY_SIZE (args->prealloc);
@@ -806,6 +842,8 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args)
 	  break;
 	}
     }
+
+  return GRUB_ERR_NONE;
 }
 
 static void
@@ -813,7 +851,7 @@ parse_printf_args (const char *fmt0, struct printf_args *args, va_list args_in)
 {
   grub_size_t n;
 
-  parse_printf_arg_fmt (fmt0, args);
+  parse_printf_arg_fmt (fmt0, args, 0, 0);
 
   for (n = 0; n < args->count; n++)
     switch (args->ptr[n].type)
@@ -1121,6 +1159,42 @@ grub_xasprintf (const char *fmt, ...)
   return ret;
 }
 
+grub_err_t
+grub_printf_fmt_check (const char *fmt, const char *fmt_expected)
+{
+  struct printf_args args_expected, args_fmt;
+  grub_err_t ret;
+  grub_size_t n;
+
+  if (fmt == NULL || fmt_expected == NULL)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "invalid format");
+
+  ret = parse_printf_arg_fmt (fmt_expected, &args_expected, 1, GRUB_SIZE_MAX);
+  if (ret != GRUB_ERR_NONE)
+    return ret;
+
+  /* Limit parsing to the number of expected arguments. */
+  ret = parse_printf_arg_fmt (fmt, &args_fmt, 1, args_expected.count);
+  if (ret != GRUB_ERR_NONE)
+    {
+      free_printf_args (&args_expected);
+      return ret;
+    }
+
+  for (n = 0; n < args_fmt.count; n++)
+    if (args_fmt.ptr[n].type != args_expected.ptr[n].type)
+     {
+	ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "arguments types do not match");
+	break;
+     }
+
+  free_printf_args (&args_expected);
+  free_printf_args (&args_fmt);
+
+  return ret;
+}
+
+
 /* Abort GRUB. This function does not return.  */
 static void __attribute__ ((noreturn))
 grub_abort (void)
diff --git a/include/grub/misc.h b/include/grub/misc.h
index 1d6124a7a..7d2b55196 100644
--- a/include/grub/misc.h
+++ b/include/grub/misc.h
@@ -459,6 +459,22 @@ grub_error_load (const struct grub_error_saved *save)
   grub_errno = save->grub_errno;
 }
 
+/*
+ * grub_printf_fmt_checks() a fmt string for printf() against an expected
+ * format. It is intended for cases where the fmt string could come from
+ * an outside source and cannot be trusted.
+ *
+ * While expected fmt accepts a printf() format string it should be kept
+ * as simple as possible. The printf() format strings with positional
+ * parameters are NOT accepted, neither for fmt nor for fmt_expected.
+ *
+ * The fmt is accepted if it has equal or less arguments than fmt_expected
+ * and if the type of all arguments match.
+ *
+ * Returns GRUB_ERR_NONE if fmt is acceptable.
+ */
+grub_err_t EXPORT_FUNC (grub_printf_fmt_check) (const char *fmt, const char *fmt_expected);
+
 #if BOOT_TIME_STATS
 struct grub_boot_time
 {
-- 
2.11.0


