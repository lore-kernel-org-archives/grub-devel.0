Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycaz-0007db-Fj
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37290)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycas-0007Zx-UG
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:15 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:35072)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycao-0005QP-0d
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:14 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F93s6006530
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=/IPyE8WtWWghGDEcXYbA7W95S0e4OT1y+HT+zfoir7w=;
 b=mq1iHVSSF4OiFKkO9bjPpzE3HgL+UI7CiX/n6NbCnd5MZfmlJu85/aARXo7VEmOupYAq
 rbMC+gJy5G0Tl8dFNwX087El10KDSMb2Pg6LhOb6k+WC7XXkf280mdpwwZgdUzbllW1Y
 vU0Wlv2DlcjGSSBYVuwI+s2kqn9bV2iCaySjVO8x0Jj9i7xjqOs+OH8xOJMbRM7ggs8/
 O5SGhO9VO+AufjgSaJoXX/ATfwvmugwXGXXWP9XtGXQxRYo/Fd1YVTo5CQ6NGtcKiejV
 3k1pKhIDTKYL/pI711TDL+F1sRiymc99T787LOziX+eSl3YD/6SPOkiVi0z21OdmJJJ8 vw== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebrsk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:08 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0RPM012613
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:07 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2047.outbound.protection.outlook.com [104.47.73.47])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2pxvf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=K7B+wp891kw/aD2fnCVQlkGU1FW2C5cQjTurJrFXzgQuKqbhexP3gKkzCuyGMZDCg3wskQX3jrFNLm37HUX2sx/9fDxIFfM9c+7PPa+ITeHRz55eu+A5tsTDrRtsC6GkWTP+/3r0LytnGn3pn65FakSHgEljJfU0BXWwmKVLXunJ1zhS7Q8/X5mEcUz5Z+hlzKh3cebKY4M6LBwsAPuYfHDE/xjLkHympK2R4LI6x4p3OqaALFDBLafVKQe65Z3ydb6SB8bw2s/9DwGnzVr/X4zoAmrUTUfIcyzZ0hPdOtMTJpr0RgwmI5pVUzfsXhnpn3gGnTWVi+Bj5jG6PqMzlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/IPyE8WtWWghGDEcXYbA7W95S0e4OT1y+HT+zfoir7w=;
 b=oaAXAQaA3xpbX7oZPPOiuePzNwABYssykCjo4CC5AENzOQG3DOmRRY/k8LjYPLElILMCrhl1rs6/dIRkQT8+xAvpBOfgbJ4kMRHkkOb4vwpFXr/I0lVMeXT5/aVy7t42iJ4AxTArteCPUsoa/JiFMTv1/Dl5fYU4nk2xiQHIDXmfU0F6SzDjeEcu62nl9QkHcm75THD3Y/z0GyyCSRB3SwNlZTraHLRg8l8CTOQSnviZRGKV0eLBk/UNJERhvSmbERJNNixbZNgz9rhCW/WY6H3oggYjelhfIqJuCliXtv1GbQk5RQWCiwnS/NEXvUxm3Vpzn+C1EgANPHkJhJdS7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/IPyE8WtWWghGDEcXYbA7W95S0e4OT1y+HT+zfoir7w=;
 b=kKbrbaxN0n4+jxFZLnQDbriD4jV0FjPQH/lR8/8R7J/0Y517dNVprgLmwzICBJrhmI5s3faMvzSTCI9O5SSUoSqhBtAnCEQ/DKrJ0rqGSGdGxAKVEiSfSH7eV48Uhc4vrzzL4YdIilQxbEHskiZleE0AHZTzil0ebaD9dSLtqWY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN8PR10MB3395.namprd10.prod.outlook.com (2603:10b6:408:c1::28)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.13; Tue, 7 Jun
 2022 17:02:05 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:05 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 04/30] kern/efi/sb: Reject non-kernel files in the
 shim_lock verifier
Date: Tue,  7 Jun 2022 19:01:13 +0200
Message-Id: <20220607170139.19968-4-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 68556264-ecd7-4feb-128c-08da48a772f1
X-MS-TrafficTypeDiagnostic: BN8PR10MB3395:EE_
X-Microsoft-Antispam-PRVS: <BN8PR10MB3395895A004D645C0BE6B2A6E3A59@BN8PR10MB3395.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: sf3vyg0XTx6UNAzj+x2OWlrIWn0FrGRiVasvXEisbnLj/0aH02ZGMJq97hbaYEQ0srkfG1aw+Tm+Rjr1L19Me8uK2ppXWhwFHiQeIKxTPhzQwMZv+5kL5KNGcKg1qu2zv78ccStz+31YYy3/jcTH0zha4HdVe0K+3GBv9oAHEhcDP6kvwRc9Av2QIQBqoVV59ajWfxpcY0MG7V7wxCfAnCDAGQjRcpYF18n2fdOQdZOmwfF8zls3DhvyupZ9VrECP5nFsLUVOrDPEpjKdC+gnEQEVvYw8NmcbeMzHVXVWzJCJTomW3Ex/wHVjhjKpCaC2YtYoPuab+DZfqd770FyPDAeLsuiHBUDVVMqFO9vX4zyA0Tavy1BsrSTGNw1+RMAwM2zje56cEoiYym4EmMuP0T1XjlajhDsMvo8BvewPNAiSrBtgbjZVxLvuAM3P7HtCK3dtDbrr80KGbQnqtgwVJEGt+8fvZYPtkVZwBt94fIUOGqBEcO1Gi3UNrV2xrb7yVxKthQlO/dPdc0i5E+zj6FFAvCScVScmK3Cxp7/r7uWMzyxwyK1o/MMRJ36JOi+9t3tMbDjkoYvnvfnq8Vr1p/VxHpu35J6gCKDjW254aYwbDuVhPJThjgTu/wSWAkc84cFeiZY3cb/iC4WbuY2Qi4lxDvbn0NRcGCtQqMoLxM0h4UcBBjMcpgXD9i+29Uv21FAIF0gx73JmXqTS3xj3A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(8936002)(38100700002)(38350700002)(15650500001)(66476007)(5660300002)(508600001)(6486002)(86362001)(36756003)(44832011)(2616005)(6666004)(8676002)(66556008)(66946007)(83380400001)(2906002)(52116002)(6506007)(186003)(6512007)(26005)(316002)(6916009)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1z2R+X6i5kq605lAj//g89UYyds2j80yuYr/CQ+XklRjIH9KXUTRAcqKG2Iv?=
 =?us-ascii?Q?fL2Tny6jMhiORx1xCPo4o5ozg67WtglYFjkNEfZS8EzI80Rtmbz4fgr8ui9A?=
 =?us-ascii?Q?2Amie3/23Hw55V1YX1IliEpHjscFinPB42Mg0mdtGyMCGkjnbJtcPGzf9D1H?=
 =?us-ascii?Q?4v1C+Fy8FfRPE45Yr+pRt6YZQQgYGBqPcmKv8e5+SyZpuVBztV2w/2jJK5iZ?=
 =?us-ascii?Q?VPF/4oLv52U2QXH5neidCiYn7DXxpEck6QAooiMdm6VJ7W+ikGnJIvnPcmZg?=
 =?us-ascii?Q?jCEjAwDSgCATLPis7cwETGpJtxbbwRW3ugiBXt+P1y0Izw20nH1vzXDe3lOT?=
 =?us-ascii?Q?LIBA/0D9HtJKzNfZGkHV0rvT0SBA+lZbIAmKn17kGGRqOl4gxat1BzVHt3cZ?=
 =?us-ascii?Q?yqA6Z7hHfjGFlx2CeJNdsFReSu1epaCPOC/FTf/T/Q5phwFM2v2ZiXAf5oqA?=
 =?us-ascii?Q?xdnIXDP4zGyNQxhwPKyBlhiQctkxvAuVLcetUNfGM5YYw0qjzhQblnwSXrRn?=
 =?us-ascii?Q?i3DJcNuaaL4ahg4mH9GJZADNYQVwCYcVfuHCeUBnbGNPxXHESVGceAtj7z8C?=
 =?us-ascii?Q?Wq6VKD/wwl1AUChbEm2yljtw3pXegUvA+jVGBs2ySFc5vIW9HIzYfbbDCA5L?=
 =?us-ascii?Q?Ab3Jh3hL0GgPPJZmkTpIL0Xi+AqkG/vQp+m9lQVMsOyMpOTsaVX3wBuLILk/?=
 =?us-ascii?Q?Pi1PfVhO2V94GxPSHX74KLqix8xSovcm55WTfgfeqQHFuJknSJYSi4vbXAnW?=
 =?us-ascii?Q?jJQ7kGBNWK+FDvsCLXpZM7fTgoGZCNIKC7n6430IdaR0rdwPWymeQ8B3l5Yv?=
 =?us-ascii?Q?0+91Lbpl/vEA1zOZKy6ECkJlxOy5VXkeE6BZORNKDCQ+abz3SwZ0Ls5njLqi?=
 =?us-ascii?Q?BD7hbP1QOzz+3irzutAWPkOkEf1C4g69gGUTtthCGIxIHZx7qb0vMqXRWA1K?=
 =?us-ascii?Q?+cMYGVOB2eahkPY6wl5at+MmuvuWmhVFTvASXAQDIpayuHRUgI68/rw7gdmz?=
 =?us-ascii?Q?N0t/VE3v7hq4Ips8e/jSOxbNiBJOt9YUeoXZUYzIQlkIFtjnxUF8cVZR9LCe?=
 =?us-ascii?Q?LMQQm/6fXthCKDeR7hzOXKvltJmWpATqoOrMi4NEFSaZKZpQtM/QdDGJ+0VQ?=
 =?us-ascii?Q?i0EzIUNabH8cIz/LXf/HXCuUWv52sYKZ8ozGTjvAks7v0DgdVaf6XAd5FjXc?=
 =?us-ascii?Q?IDJJYtn+E3MBerOMGTb3lun2NE9PGC4koWGk51w1ql0n2xyF8Gg3RN5O+KbE?=
 =?us-ascii?Q?mRf5lxQpCSoMZCo6LfMW0xOZ7DuxSiRgwzptqRESlHbfksotxakR4Y7VXwPg?=
 =?us-ascii?Q?SvmweVcZQuCNENLfWoL4QiUF0fzQrHVSuwBGgqc90QaagCa882ZotmCZ67Bg?=
 =?us-ascii?Q?J9RG6PZn7Api+H/XJAdnpt824c0QmsYCGTVcF5YFlF40HtyycSF7vgqz2c53?=
 =?us-ascii?Q?AJvHkQ4sKU7RlCIEawh4JxEyOSIHdoW21TwRquyYCid6cdjK69lCZx/lTakW?=
 =?us-ascii?Q?7CbJ/luRcYm9akLzAhYNF3fg2Yq7Z353oxOIrPJ7VOmMQACcW+0Fg9XBKW1d?=
 =?us-ascii?Q?05empXahzrP5y6FFMvUVpaCiZMOpiZa4d/3LczyXZbUcx9NEn6ts+q3VDsEt?=
 =?us-ascii?Q?ow5aBXNswBfpL4mlP+PsfBH3RkjT7Awfa+XYcMg/JekqSZwznr3mQlK5uUJp?=
 =?us-ascii?Q?Ck3sTwwJ+LjdwvfmV6zSICzIs2RFDK8kyxs2x0brBTtyg7fJGottSSz/nN+k?=
 =?us-ascii?Q?bwIXWq8Eiw=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68556264-ecd7-4feb-128c-08da48a772f1
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:05.2579 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ExGLzymH9k65Tl2ZgZDw7W8vrAb626JpgZGw/U5HaIrhOVNl0SPH8cz1MLJ+P8esgsKa6KbropkRLMqtRkUu+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3395
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: 04VlnbKReDmDNvTrbXZsm82LCHogfRbu
X-Proofpoint-ORIG-GUID: 04VlnbKReDmDNvTrbXZsm82LCHogfRbu
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:15 -0000

From: Julian Andres Klode <julian.klode@canonical.com>

We must not allow other verifiers to pass things like the GRUB modules.
Instead of maintaining a blocklist, maintain an allowlist of things
that we do not care about.

This allowlist really should be made reusable, and shared by the
lockdown verifier, but this is the minimal patch addressing
security concerns where the TPM verifier was able to mark modules
as verified (or the OpenPGP verifier for that matter), when it
should not do so on shim-powered secure boot systems.

Fixes: CVE-2022-28735

Signed-off-by: Julian Andres Klode <julian.klode@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/sb.c | 39 ++++++++++++++++++++++++++++++++++++---
 include/grub/verify.h   |  1 +
 2 files changed, 37 insertions(+), 3 deletions(-)

diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index c52ec6226..89c4bb3fd 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -119,10 +119,11 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
 			 void **context __attribute__ ((unused)),
 			 enum grub_verify_flags *flags)
 {
-  *flags = GRUB_VERIFY_FLAGS_SKIP_VERIFICATION;
+  *flags = GRUB_VERIFY_FLAGS_NONE;
 
   switch (type & GRUB_FILE_TYPE_MASK)
     {
+    /* Files we check. */
     case GRUB_FILE_TYPE_LINUX_KERNEL:
     case GRUB_FILE_TYPE_MULTIBOOT_KERNEL:
     case GRUB_FILE_TYPE_BSD_KERNEL:
@@ -130,11 +131,43 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
     case GRUB_FILE_TYPE_PLAN9_KERNEL:
     case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
       *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
+      return GRUB_ERR_NONE;
 
-      /* Fall through. */
+    /* Files that do not affect secureboot state. */
+    case GRUB_FILE_TYPE_NONE:
+    case GRUB_FILE_TYPE_LOOPBACK:
+    case GRUB_FILE_TYPE_LINUX_INITRD:
+    case GRUB_FILE_TYPE_OPENBSD_RAMDISK:
+    case GRUB_FILE_TYPE_XNU_RAMDISK:
+    case GRUB_FILE_TYPE_SIGNATURE:
+    case GRUB_FILE_TYPE_PUBLIC_KEY:
+    case GRUB_FILE_TYPE_PUBLIC_KEY_TRUST:
+    case GRUB_FILE_TYPE_PRINT_BLOCKLIST:
+    case GRUB_FILE_TYPE_TESTLOAD:
+    case GRUB_FILE_TYPE_GET_SIZE:
+    case GRUB_FILE_TYPE_FONT:
+    case GRUB_FILE_TYPE_ZFS_ENCRYPTION_KEY:
+    case GRUB_FILE_TYPE_CAT:
+    case GRUB_FILE_TYPE_HEXCAT:
+    case GRUB_FILE_TYPE_CMP:
+    case GRUB_FILE_TYPE_HASHLIST:
+    case GRUB_FILE_TYPE_TO_HASH:
+    case GRUB_FILE_TYPE_KEYBOARD_LAYOUT:
+    case GRUB_FILE_TYPE_PIXMAP:
+    case GRUB_FILE_TYPE_GRUB_MODULE_LIST:
+    case GRUB_FILE_TYPE_CONFIG:
+    case GRUB_FILE_TYPE_THEME:
+    case GRUB_FILE_TYPE_GETTEXT_CATALOG:
+    case GRUB_FILE_TYPE_FS_SEARCH:
+    case GRUB_FILE_TYPE_LOADENV:
+    case GRUB_FILE_TYPE_SAVEENV:
+    case GRUB_FILE_TYPE_VERIFY_SIGNATURE:
+      *flags = GRUB_VERIFY_FLAGS_SKIP_VERIFICATION;
+      return GRUB_ERR_NONE;
 
+    /* Other files. */
     default:
-      return GRUB_ERR_NONE;
+      return grub_error (GRUB_ERR_ACCESS_DENIED, N_("prohibited by secure boot policy"));
     }
 }
 
diff --git a/include/grub/verify.h b/include/grub/verify.h
index cd129c398..672ae1692 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -24,6 +24,7 @@
 
 enum grub_verify_flags
   {
+    GRUB_VERIFY_FLAGS_NONE		= 0,
     GRUB_VERIFY_FLAGS_SKIP_VERIFICATION	= 1,
     GRUB_VERIFY_FLAGS_SINGLE_CHUNK	= 2,
     /* Defer verification to another authority. */
-- 
2.11.0


