Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MY-00026s-Ve
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32990)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MW-00020D-EG
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:12 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55386)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MO-0008NG-Nk
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:12 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxb3V180660
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=BH3AuY6wCbmHAHuIbHYDH+Pps53Kv7CkM3I6rotuvOg=;
 b=uHff1XKUia/IWvOcet1DxgXewFThboWzcXeigwnte4qYJv8oJn5KFaZojkGtfXogckp+
 Dj05q+jtiRy2mSn9k5MuSNC/OTW+OErXEKlGZtNvFGWaHEiaC3mQj7Tr6DTvtbo0GyH6
 7KK6OQkxm20YkOUwqFBZM4f13XbhQltarm32uEGSDpQUphRxvVh9/jXWT9G6AHHXtc32
 2kWgSRNV5UT5+i3o9/AD9T8KH+4/8fl1naW3euj59mZsokj2ISA3UwbNSDtkWC9E16Iu
 ouJgLwHM7sj6YipuGvpkPWJo44Gg4i6rTiBcV01mEBIaEeGoKgvy9jNEI2XKg8bd8w4v Vw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21kq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:03 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0ZMl067632
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:03 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by userp3020.oracle.com with ESMTP id 36yyusccsk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dcTQsvb+3J1HWyd2RntgGmDD50yoNLQMtpjpEX/G3dcLhQNdvu4GVscZxmgN+uTZHmylufjZTQFijO824QtzLXQumKpFKRMr3/ZjQhxU0gnBn6RPhBqGc4AjKx0D7I8zhgnGSpPxy/42aVbjcwSmb+HMHWwalAK0Ds1Q53SMkAb2n1SlAx/TPaytUn8YhYpiHPx42xQsu8J9cSWlEc8YsrZV5SGNDRrP2rDSiYu54hjdn3/x+gYtbWbB34V8VZFXFgonkkFBRytsZ8XlhgB0OF23qnWaqcmDXt+7xkJVRGxe1CarD4kjEsh0prNc7Uv+8QlGie77G4c7E6NTtfH7rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BH3AuY6wCbmHAHuIbHYDH+Pps53Kv7CkM3I6rotuvOg=;
 b=B/HHtiNmq1Savdlof5Km1rej/JA5MwhjcTaoN7gy/ENwFpZSo+f4QHDwjtmQ3Qqq8DB01rxG7iP2qtOWMUEKcHkvsePWtqDNv+7dg5z5MOrW238CumEZzYso/rC0pJyYss2IMeCCZLNOZesbKAn0zb3+IJeDleOM2lE6aUZaAJwtip2qJKOUp31PNy62Rs8v+3IkbOInHlVQcWSj8R1ilqLajextYZZn4DIeghW3L4Qvvo1K5I50Se/RnVpsEXsvDLxY21om3CgM7nRlevfjwjhQxR6peY/gXBb5xEHU4SskOfDusThEPuSrIP/I3Kwsx7si9j6og1tMDMupTP/2RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BH3AuY6wCbmHAHuIbHYDH+Pps53Kv7CkM3I6rotuvOg=;
 b=w26AHFYWJKOcGUK8/cCsHrpth8f+e+BQg0hQxFJoqcaDNl5H1KeXGqwtC3D7UGp61OAZqs9q0E262n4xvZ5SnogmxUrXXRgX5psn8W69oPvgmnve+p4iAoXN1RSc2yPamkPlih9YKQ7Xx4O4oBYFDkNtxAUHDaBHXG7i8aR5KUQ=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:00 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:00 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 026/117] gnulib/regexec: Fix possible null-dereference
Date: Tue,  2 Mar 2021 19:00:33 +0100
Message-Id: <20210302180204.23887-26-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:00 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 4d800ffc-8b4b-4b66-7c17-08d8dda56ad4
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB27232B05A2BC5A849B11E29DE3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2DPZSi6ICH6igNe5lMXO9esyUScwIuTjLe+Sb1XLjWIvgdFo9edQSkr4eHfTVwOmiDmqvypygnbuRfncC+PPUXelHJ/IjwErIi7Eqz45WFJ4HOHmMtgkzLyJlt/qnvmED16g+h959IejxnwcnVp0v/AXjYGXXhPmD7enQb8khErCh6IC+P2X278OydUrRC4xeLs8m8RReXyO1q2bYNFCQaeyVzSHrnREUmiXMYcxJtG0NPDIBzLEZ6I8+4MxjAnZR449bWTiac22mN+IZcCWtPSX5+mIj/ISZo71R3uwJvQIHUMVMJeY07gms0CHeFRQljGuYns0y1oQLmya5BhMXmYqqiiEQIzZEuQFC9gv+xBJsGlWcAJsxAznu3x+u6X+88gpJiQIDG1pXS7EKfLWCIfIsQkleXgguxjSLcowBN+ZPebwah8uS6EEURL3FqP6P6frRwDSw/O3OKGr0cyX6yip5K2aSahePTs0l4b6+FvC9VweZSDjBEHueGMBsDukTw3v2BM1uezfOZ3tsKhfTQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(4001150100001)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?SUUECCsh/DINXb+U/aEiZjDVZ/2tEcNtaHe18M4Zyv6UOJBzOOLFrVGeG+OH?=
 =?us-ascii?Q?Nd4apTqz0aWEAbyfvcPXSIEbROtKiAOaVc/XOUbb6l9a/MdgM1fXdVBrNaIY?=
 =?us-ascii?Q?MMLekO4MqDXH1nDZ/pNwYfOFnJmSWm9hdc4SLzWS4h5gw7bRsQeXylW6IEgJ?=
 =?us-ascii?Q?RTX5U3lIiRYs3GbjFoZdv6p9rPLdTGnO0SkIlirfXxygM6/Ifc3l8Hf9m7pP?=
 =?us-ascii?Q?bNLR7D6OICTvj56KiEjR7hPkasFh0uMGujBLeMDdvigztygmsE3T74rL3DR3?=
 =?us-ascii?Q?HBATXKQASlgUAGiJeHZIV1YPmMtbufi86CmV/+JqUWh5Cn2XdnaW9rJCIHQ2?=
 =?us-ascii?Q?9XaGMbuIVIBhbGJPKJT4ke77H43IqN0DBFQZTiJuqlafzXq1hYJY1JCbcgZT?=
 =?us-ascii?Q?p6iY0U40GGVo1qZTPNl/wNZqgwA07pVSyBnS2wX80CWkmnPVH9cVGO5MaGL4?=
 =?us-ascii?Q?f4lOmMtn8JXSStL0sBevGQWyrBgXpZJ1CVMWeZ0pDeYl4cHoCDrP4LjXNhP1?=
 =?us-ascii?Q?KUVTAGyp8SFDxXDc4zjQbuVYr8mt3C5au65elZJ8n1/p0sWAndgmvbwArcas?=
 =?us-ascii?Q?JhtTZu3ko2zSvSCZ6dMtOs/P/KKxDb+bQGa1zz8ZHa4C1gHVmx1cmsK18vDQ?=
 =?us-ascii?Q?5QTUNlOVK0Y/GW+1gusglptu80qH7e2uAtw5ZtfPFhYhlo4HOIvH3NWmIY0g?=
 =?us-ascii?Q?kggfE2PTf17j/PG9oXfo0ZueUgUJhDoHzbqn8SIP0smg8Qliqcv7ZSEcDQlc?=
 =?us-ascii?Q?JFpxX9mFKU5t/zKFroDNKd/iYV1LCnq14w96oCdV7di5KDfYs8v/A7CrrPit?=
 =?us-ascii?Q?eFt7iDCBA7VaEV6aVsaj3VbC9vMlpzMT7XnvYCKpC0W+bO7ISqHIHaH6G/s9?=
 =?us-ascii?Q?zfPBskEg256D/2FlH9bqiT51iI8b19DKV8XkVfldDHmUq6tz0Gf96qoJwyVG?=
 =?us-ascii?Q?nXD7oobMLoW05OAZntcVzd2fjqZH60JQpAzQMcU7KkywXl5+gTZR4VswOZFT?=
 =?us-ascii?Q?ebkE/9IJXpgSo6aCApLdm8wGMTjwpAvapIOayNtQS8XkvtudBBUsqHXB2AfC?=
 =?us-ascii?Q?5UpdEy/4vx1JoMgA8QGRCLUd29soDBm3aVGm7ibhyRU4mqx+k9I+/DkuXBp4?=
 =?us-ascii?Q?wMWheS1IvJqTad166olaS8xeVAMFr649Dv4NZLhcll2rx2ca3FL5729JGlIE?=
 =?us-ascii?Q?ZzJBN9Kt84LOKvr6lmOuTBA9ofn5YYkv6b3LNtUiwodd6IPih8bi6b3a4KxT?=
 =?us-ascii?Q?Bx7IVLon7rf4RXZD3Q4O52/ktwHAjbcQQmnX+c+eC2UZ8BOa0g24aGePubrY?=
 =?us-ascii?Q?nwRe+e+Qwc83t22GXTUmfUm6?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d800ffc-8b4b-4b66-7c17-08d8dda56ad4
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:00.6276 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ugykHQnY47QMWBV5G6RbYrit3ELYcNeRB0G0H9SCeasMeEi9kNVjBl6LK+oO3QkSs28Cq/2Oun17OU7tA7N9Gg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2723
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:12 -0000

From: Darren Kenny <darren.kenny@oracle.com>

It appears to be possible that the mctx->state_log field may be NULL,
and the name of this function, clean_state_log_if_needed(), suggests
that it should be checking that it is valid to be cleaned before
assuming that it does.

Fixes: CID 86720

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 bootstrap.conf                                            |  3 ++-
 conf/Makefile.extra-dist                                  |  1 +
 grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch | 12 ++++++++++++
 3 files changed, 15 insertions(+), 1 deletion(-)
 create mode 100644 grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch

diff --git a/bootstrap.conf b/bootstrap.conf
index d71d1b51e..22feff5c0 100644
--- a/bootstrap.conf
+++ b/bootstrap.conf
@@ -79,7 +79,8 @@ cp -a INSTALL INSTALL.grub
 
 bootstrap_post_import_hook () {
   set -e
-  for patchname in fix-base64 fix-null-deref fix-null-state-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
+  for patchname in fix-base64 fix-null-deref fix-null-state-deref fix-regexec-null-deref \
+      fix-uninit-structure fix-unused-value fix-width no-abort; do
     patch -d grub-core/lib/gnulib -p2 \
       < "grub-core/lib/gnulib-patches/$patchname.patch"
   done
diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index a46fc44e7..c0ac65ec3 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -31,6 +31,7 @@ EXTRA_DIST += grub-core/genemuinitheader.sh
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-base64.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-deref.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-state-deref.patch
+EXTRA_DIST += grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
diff --git a/grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch b/grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
new file mode 100644
index 000000000..db6dac9c9
--- /dev/null
+++ b/grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
@@ -0,0 +1,12 @@
+--- a/lib/regexec.c	2020-10-21 14:25:35.310195912 +0000
++++ b/lib/regexec.c	2020-11-05 10:55:09.621542984 +0000
+@@ -1692,6 +1692,9 @@
+ {
+   Idx top = mctx->state_log_top;
+
++  if (mctx->state_log == NULL)
++    return REG_NOERROR;
++
+   if ((next_state_log_idx >= mctx->input.bufs_len
+        && mctx->input.bufs_len < mctx->input.len)
+       || (next_state_log_idx >= mctx->input.valid_len
-- 
2.11.0


