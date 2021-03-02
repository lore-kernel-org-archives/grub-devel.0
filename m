Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PT-0006xY-T8
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34812)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PE-0006nt-Nz
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:00 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47604)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ox-0000Jk-Tr
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:59 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14ld102484
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=T6qFzdQCPTrkIXeKebj7baIB7+dvkREe5VtycLzgQaw=;
 b=JNuc5mjZeEo1mhfqLk+XxSpErHTWbhhPDYpHKJOFbQko80rFWmhvvdZ8dm4VUkh0aqY7
 E+XHSIMCrFFkym2qY4ItA8pc7OobpLawg9DBtUpXCvxdBzaxu4d8lLIF7aJNrqk2kM3M
 RuinYmaFobsmndBB+YjqCEBwHacBPBtVGggzOakn4NmCgQYmmf0LW3shwkQZ98+o/OIR
 3LidmTovkwyjXFwzzc+eG3SzpRVIjtBCBfOn8gKfldhSJfvWdd4j307zj0KuBfrrnLPn
 YbiUZPCi6eohzOL8PBmcMhli2N2K4OQv6xC7tUhfPHSX6cXwurY6XCA0tolFv8RLkqFh cg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8krg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:40 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zib067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:40 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=csCEvJi4wYvJRqJhUGpBrcQLcGBsh1p/Ot6qUgBMN0I+eHo87BBs+I/qCmjBqxhpTU26/XXcvcjvdO3N70rFnr74BC0MHDcHsHRzmYIlqsd514OzfEAcIC+FImHFs90xSdRAxhGPRAew9O2oPI8IE/NJqMKhwujQCsCTwcDUUE3lA7C/T2F6CSv523krZV68y8/1NLdiToOzgg7zCYyZIvi/QANMZnlPJe0v1WnqtfL7jKl6QowIQkYclymgKeLoGA15ZzLTQVgzA7Q/EwTH+NWgrrCL7jokbv1OcUX6BAJjeA/XqICQeVIJIXniF3f+lLyLNHX+fCkpe0L53VQRKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T6qFzdQCPTrkIXeKebj7baIB7+dvkREe5VtycLzgQaw=;
 b=CIgFJBeq3EsSwSyb2GshhM8TgetVOETOPyYSr5RYFVPIMichjb+dKkOEhnGbov9YEsBFZj0WZOeAobDL209TNLnalvESaRVUf6oT0XlEWcXE3NJFtG5QloZilcEivgZjJVJx+J3c5lWImW6Gbp7VKvh3v+AbkJuQzoknzX3JOhorPdrhwFUbx+bXr2Ez9ikCtqHEG4ggy6Of5lOqqerWb882j6cBtizQltO2DelJ6cbO6sb8drYZrVfDfvNSw/rubx0fgitjqeVuERx4L/g0Unrqj+dHuGgbRTxeLoVtQ3qR6Y/Ajf+1KQsgp0xk+sHsvcNr01xrxWyh8czkIU/5mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T6qFzdQCPTrkIXeKebj7baIB7+dvkREe5VtycLzgQaw=;
 b=wXiirTgH01AWRxuoH1IkaVFwkIq2HN/V4twWcHWtWg+LjbHQM87Uh4TtbWUr39rsDVuwosbLLUmq2lmNyg/BP2r7gyUUeWaHIbMh+0WRWdSsF6JgC1yjWpDcpE6yZl9r9dwi0EtIinvkDbs4aZr8vw72UhEX2yJ3MmVG95/Oiv0=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:37 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:37 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 101/117] kern/efi: Add initial stack protector
 implementation
Date: Tue,  2 Mar 2021 19:01:48 +0100
Message-Id: <20210302180204.23887-101-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:06 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 66314cb6-1c3c-4810-7b3f-08d8dda592b2
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-MinimumUrlDomainAge: gnu.org#9230
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4887E8E58C24CAA02B75E8A9E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3968;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NWfGviRHa0OPWqP4J4PLdCOPcCCpHBxvPkVEejvQVBctJTiL3fgOlr6WPeW7GvzvHUdpPXoXvpotsKLEFraC3hgV4RIxPPLP1mEb4cKl4vQx4IyLmeVqujYi83ETf5RFXUSwuwMDouv4fZmEmazqYVCGxTiM72jAnvaUI9WBXXonHhXxjHy8JvWwWBBmTw2hTix8RZorD+pvLVPmSNeZyriiRrh1M2HkqFLeiOv0uj7c4Sx3qPwmApBQ7gEcDN7qqPLTyWhudWJ9BsXzLC3neFHkBo1h6fVVk6gboaV3n92cxj43VEn7HJF3t2K0uQQZALtJb/4NymyJvmazsF0rYmxo8N/ut2XuoJYkvkDiNnsa0HfvC6FCAUJd9Nkm4CJPYup6jNPyQyjcPq1n5wEUeyE0RTSXOOe62uxE5qxewhat+pnBc3NYuVIqOD/I2NsDydwGoMaoB7Aw+4EaT4v7mVTSvQBEE1nd5TBWdga5q1KFDqWpM9544I2vkfIIUPdidU+XUWGs0F/XG5AgX/5lI0CRUK6YeB4CS5g4cSXXMOmvxrgxhw4eFu1MpcMnyP3sylbr9VhqeBDMMEmwCiJc76Zh5Ot/cawGQSeSAi4Xzj61yIUMdmNZ3dIL0Jvre54cDbTlHLkZRKgDKN0KTl7MJA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002)(15650500001)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ir6Hn4kxxA8Rp416PMpnoDWb9puuAmBzLJhSuT4v4Q2k+3TzTooK4AmerRp8?=
 =?us-ascii?Q?90roqF1Nh9d3o7+EZne8lEWOasIqP6cAu0KHkkXf0rIn8Gtc4PBrffn4dU7v?=
 =?us-ascii?Q?StlmXNqJGjR4e69IzJR6DX25WWmVhvPFzjqTh4D4KQDEX12YCCC8ZkFVuxLL?=
 =?us-ascii?Q?BD5I4I4UFZM9KH7pE8fsljFW2L/IR9QEkSxRlCEXA/KQnxya/8HLkGsVa9ox?=
 =?us-ascii?Q?wbhqeaKJ4FoTxzCG+UXG4IWK+Oufu5vdbh8cuRlfCuNkTC9r9iRB0A+BvfhG?=
 =?us-ascii?Q?4cK5iL8fn6kmzboJLWtXxi46Lm20gYrcSj2mRpV+64bHoB/q/7exwk+HnUmS?=
 =?us-ascii?Q?u9D08cXmHqEy8yP3yjIqCWUMy+d5TA896uQeqB54ufZ9VlR92GvSR6cUPPGs?=
 =?us-ascii?Q?zmlybBB/uQAJH4biSBQIG/X3/mkHvcHvMruyrDgO0bzUwf7Mu1sw1k1R1onO?=
 =?us-ascii?Q?Usq1QyrymMmOeVqPsRPjKR7XMKj8zzzSeurJxcpQKUDZv9JXL7xDTxlImwzk?=
 =?us-ascii?Q?okD1ESc7NuGGsk7dZ4zJ6hZLbsSgs6P7ecWwuR6+ydvy+TOW3lBaBSGn83AO?=
 =?us-ascii?Q?CU94XONISS5N2kvNrRreNtB2czmj5pPNrJjumOw150KSxgZGNLbMgFNtENWC?=
 =?us-ascii?Q?HzWAg7Q6iM8E4rlXdHaSAdJOM4T3PFTk4M6+0qbvUNudMJeKYjmp8f7HKgOr?=
 =?us-ascii?Q?qKN3u8jJfOC1DBlCRoDTQkYBnt35DNgJsMv9TdlDEhkML8eslb2S98aDis/f?=
 =?us-ascii?Q?NRtD/0EzMQInupMaH9iNVrOh72VYJJr+1SWHFWgJSxewQOMV12qIBl2Eqw4C?=
 =?us-ascii?Q?W8jIzvQpVieSv8vZhcw13N3hHXiemPePsTWmb6KUT6usVTIOmPJPAwAHoUVO?=
 =?us-ascii?Q?v2VPpvbEHC10QA5+OnIZbUEG8WkTsfcJi7tCTSu7vk25HcYiKvCH/lFAP1X5?=
 =?us-ascii?Q?YSmPWcx7F1k0T7lKdgTF0E/cCFJG+QFCYgXxclNahYWJbtO4LeYIvhnuLwqB?=
 =?us-ascii?Q?RJQ/fKaGirVfER0fKgqlYmZT42q7ZEh51nwlWmZOOs5XPh7kfmCPKK1LyR8N?=
 =?us-ascii?Q?qxTZlrvFuTPXSCYSjk3DVcdPNbgpqSngBo6PWJyEanT5EX9aGHox64M8n0jy?=
 =?us-ascii?Q?buFEMXXLkwmhlAM0qJcLbw1RjiQe0voncH3T1O9tM2uGxCaJVZMvVwp1vg7W?=
 =?us-ascii?Q?OIHNop58pHG/H2A+JPHFRnp5T+OPKKNCBZUWx9L2AMBIR6185FAv5NmrMrkT?=
 =?us-ascii?Q?12quC021oUbG0VZtYCoSLECWPsr0IrGlMAoEffxhl0xBD1USttJuTNAa0P7l?=
 =?us-ascii?Q?++jGWticj618yix5BieBAkcA?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66314cb6-1c3c-4810-7b3f-08d8dda592b2
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:07.4587 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HZMqcBOsCunRehaVHaBad0dNV4xYGpdSW2ccjktDhF+hsRcZZcCJ7q8szRcak2KBE2SZgkm0HGqI8HMFztyU+Q==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:01 -0000

From: Chris Coulson <chris.coulson@canonical.com>

It works only on UEFI platforms but can be quite easily extended to
others architectures and platforms if needed.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
Reviewed-by: Marco A Benatto <mbenatto@redhat.com>
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
---
 acinclude.m4                   | 38 +++++++++++++++++++++++++++--
 configure.ac                   | 44 ++++++++++++++++++++++++++++++----
 grub-core/Makefile.am          |  1 +
 grub-core/kern/efi/init.c      | 54 ++++++++++++++++++++++++++++++++++++++++++
 include/grub/efi/api.h         | 19 +++++++++++++++
 include/grub/stack_protector.h | 30 +++++++++++++++++++++++
 6 files changed, 179 insertions(+), 7 deletions(-)
 create mode 100644 include/grub/stack_protector.h

diff --git a/acinclude.m4 b/acinclude.m4
index 78cdf6e1d..6e14bb553 100644
--- a/acinclude.m4
+++ b/acinclude.m4
@@ -305,9 +305,9 @@ fi
 ])
 
 
-dnl Check if the C compiler supports `-fstack-protector'.
+dnl Check if the C compiler supports the stack protector
 AC_DEFUN([grub_CHECK_STACK_PROTECTOR],[
-[# Smashing stack protector.
+[# Stack smashing protector.
 ssp_possible=yes]
 AC_MSG_CHECKING([whether `$CC' accepts `-fstack-protector'])
 # Is this a reliable test case?
@@ -324,6 +324,40 @@ else
   ssp_possible=no]
   AC_MSG_RESULT([no])
 [fi]
+[# Strong stack smashing protector.
+ssp_strong_possible=yes]
+AC_MSG_CHECKING([whether `$CC' accepts `-fstack-protector-strong'])
+# Is this a reliable test case?
+AC_LANG_CONFTEST([AC_LANG_SOURCE([[
+void foo (void) { volatile char a[8]; a[3]; }
+]])])
+[# `$CC -c -o ...' might not be portable.  But, oh, well...  Is calling
+# `ac_compile' like this correct, after all?
+if eval "$ac_compile -S -fstack-protector-strong -o conftest.s" 2> /dev/null; then]
+  AC_MSG_RESULT([yes])
+  [# Should we clear up other files as well, having called `AC_LANG_CONFTEST'?
+  rm -f conftest.s
+else
+  ssp_strong_possible=no]
+  AC_MSG_RESULT([no])
+[fi]
+[# Global stack smashing protector.
+ssp_global_possible=yes]
+AC_MSG_CHECKING([whether `$CC' accepts `-mstack-protector-guard=global'])
+# Is this a reliable test case?
+AC_LANG_CONFTEST([AC_LANG_SOURCE([[
+void foo (void) { volatile char a[8]; a[3]; }
+]])])
+[# `$CC -c -o ...' might not be portable.  But, oh, well...  Is calling
+# `ac_compile' like this correct, after all?
+if eval "$ac_compile -S -fstack-protector -mstack-protector-guard=global -o conftest.s" 2> /dev/null; then]
+  AC_MSG_RESULT([yes])
+  [# Should we clear up other files as well, having called `AC_LANG_CONFTEST'?
+  rm -f conftest.s
+else
+  ssp_global_possible=no]
+  AC_MSG_RESULT([no])
+[fi]
 ])
 
 dnl Check if the C compiler supports `-mstack-arg-probe' (Cygwin).
diff --git a/configure.ac b/configure.ac
index 7c10a4db7..676137deb 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1312,12 +1312,41 @@ fi]
 
 CFLAGS="$TARGET_CFLAGS"
 
-# Smashing stack protector.
+# Stack smashing protector.
 grub_CHECK_STACK_PROTECTOR
-# Need that, because some distributions ship compilers that include
-# `-fstack-protector' in the default specs.
-if test "x$ssp_possible" = xyes; then
-  TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
+AC_ARG_ENABLE([stack-protector],
+	      AS_HELP_STRING([--enable-stack-protector],
+			     [enable the stack protector]),
+	      [],
+	      [enable_stack_protector=no])
+if test "x$enable_stack_protector" = xno; then
+  if test "x$ssp_possible" = xyes; then
+    # Need that, because some distributions ship compilers that include
+    # `-fstack-protector' in the default specs.
+    TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
+  fi
+elif test "x$platform" != xefi; then
+  AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
+elif test "x$ssp_global_possible" != xyes; then
+  AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -mstack-protector-guard=global)])
+else
+  TARGET_CFLAGS="$TARGET_CFLAGS -mstack-protector-guard=global"
+  if test "x$enable_stack_protector" = xyes; then
+    if test "x$ssp_possible" != xyes; then
+      AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -fstack-protector)])
+    fi
+    TARGET_CFLAGS="$TARGET_CFLAGS -fstack-protector"
+  elif test "x$enable_stack_protector" = xstrong; then
+    if test "x$ssp_strong_possible" != xyes; then
+      AC_MSG_ERROR([--enable-stack-protector=strong is not supported (compiler doesn't support -fstack-protector-strong)])
+    fi
+    TARGET_CFLAGS="$TARGET_CFLAGS -fstack-protector-strong"
+  else
+    # Note, -fstack-protector-all requires that the protector is disabled for
+    # functions that appear in the call stack when the canary is initialized.
+    AC_MSG_ERROR([invalid value $enable_stack_protector for --enable-stack-protector])
+  fi
+  TARGET_CPPFLAGS="$TARGET_CPPFLAGS -DGRUB_STACK_PROTECTOR=1"
 fi
 
 CFLAGS="$TARGET_CFLAGS"
@@ -2132,5 +2161,10 @@ echo "Without liblzma (no support for XZ-compressed mips images) ($liblzma_excus
 else
 echo "With liblzma from $LIBLZMA (support for XZ-compressed mips images)"
 fi
+if test "x$enable_stack_protector" != xno; then
+echo "With stack smashing protector: Yes"
+else
+echo "With stack smashing protector: No"
+fi
 echo "*******************************************************"
 ]
diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
index 30e23ada2..ee88e44e9 100644
--- a/grub-core/Makefile.am
+++ b/grub-core/Makefile.am
@@ -90,6 +90,7 @@ endif
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/mm.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/parser.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/partition.h
+KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/stack_protector.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/term.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/time.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/verify.h
diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
index 133346509..7facacf09 100644
--- a/grub-core/kern/efi/init.c
+++ b/grub-core/kern/efi/init.c
@@ -27,6 +27,58 @@
 #include <grub/env.h>
 #include <grub/mm.h>
 #include <grub/kernel.h>
+#include <grub/stack_protector.h>
+
+#ifdef GRUB_STACK_PROTECTOR
+
+static grub_efi_guid_t rng_protocol_guid = GRUB_EFI_RNG_PROTOCOL_GUID;
+
+/*
+ * Don't put this on grub_efi_init()'s local stack to avoid it
+ * getting a stack check.
+ */
+static grub_efi_uint8_t stack_chk_guard_buf[32];
+
+grub_addr_t __stack_chk_guard;
+
+void __attribute__ ((noreturn))
+__stack_chk_fail (void)
+{
+  /*
+   * Assume it's not safe to call into EFI Boot Services. Sorry, that
+   * means no console message here.
+   */
+  do
+    {
+      /* Do not optimize out the loop. */
+      asm volatile ("");
+    }
+  while (1);
+}
+
+static void
+stack_protector_init (void)
+{
+  grub_efi_rng_protocol_t *rng;
+
+  /* Set up the stack canary. Make errors here non-fatal for now. */
+  rng = grub_efi_locate_protocol (&rng_protocol_guid, NULL);
+  if (rng != NULL)
+    {
+      grub_efi_status_t status;
+
+      status = efi_call_4 (rng->get_rng, rng, NULL, sizeof (stack_chk_guard_buf),
+			   stack_chk_guard_buf);
+      if (status == GRUB_EFI_SUCCESS)
+	grub_memcpy (&__stack_chk_guard, stack_chk_guard_buf, sizeof (__stack_chk_guard));
+    }
+}
+#else
+static void
+stack_protector_init (void)
+{
+}
+#endif
 
 grub_addr_t grub_modbase;
 
@@ -38,6 +90,8 @@ grub_efi_init (void)
      messages.  */
   grub_console_init ();
 
+  stack_protector_init ();
+
   /* Initialize the memory management system.  */
   grub_efi_mm_init ();
 
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 39733585b..297a17074 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -344,6 +344,11 @@
     { 0xab, 0xb6, 0x3d, 0xd8, 0x10, 0xdd, 0x8b, 0x23 } \
   }
 
+#define GRUB_EFI_RNG_PROTOCOL_GUID \
+  { 0x3152bca5, 0xeade, 0x433d, \
+    { 0x86, 0x2e, 0xc0, 0x1c, 0xdc, 0x29, 0x1f, 0x44 } \
+  }
+
 struct grub_efi_sal_system_table
 {
   grub_uint32_t signature;
@@ -1705,6 +1710,20 @@ struct grub_efi_shim_lock_protocol
 };
 typedef struct grub_efi_shim_lock_protocol grub_efi_shim_lock_protocol_t;
 
+typedef grub_efi_guid_t grub_efi_rng_algorithm_t;
+
+struct grub_efi_rng_protocol
+{
+  grub_efi_status_t (*get_info) (struct grub_efi_rng_protocol *this,
+				 grub_efi_uintn_t *rng_algorithm_list_size,
+				 grub_efi_rng_algorithm_t *rng_algorithm_list);
+  grub_efi_status_t (*get_rng) (struct grub_efi_rng_protocol *this,
+				grub_efi_rng_algorithm_t *rng_algorithm,
+				grub_efi_uintn_t rng_value_length,
+				grub_efi_uint8_t *rng_value);
+};
+typedef struct grub_efi_rng_protocol grub_efi_rng_protocol_t;
+
 #if (GRUB_TARGET_SIZEOF_VOID_P == 4) || defined (__ia64__) \
   || defined (__aarch64__) || defined (__MINGW64__) || defined (__CYGWIN__) \
   || defined(__riscv)
diff --git a/include/grub/stack_protector.h b/include/grub/stack_protector.h
new file mode 100644
index 000000000..c88dc00b5
--- /dev/null
+++ b/include/grub/stack_protector.h
@@ -0,0 +1,30 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2021  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#ifndef GRUB_STACK_PROTECTOR_H
+#define GRUB_STACK_PROTECTOR_H	1
+
+#include <grub/symbol.h>
+#include <grub/types.h>
+
+#ifdef GRUB_STACK_PROTECTOR
+extern grub_addr_t EXPORT_VAR (__stack_chk_guard);
+extern void __attribute__ ((noreturn)) EXPORT_FUNC (__stack_chk_fail) (void);
+#endif
+
+#endif /* GRUB_STACK_PROTECTOR_H */
-- 
2.11.0


