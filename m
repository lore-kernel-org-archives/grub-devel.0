Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PZ-0007Ee-SJ
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34876)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PJ-0006s1-Ex
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:07 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47654)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0000Pb-Sh
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:03 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0QOc102005
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=mtrl154tRUzjGZAMXo8+7Q1iCdEEwHxEj2b5kH2nF3s=;
 b=DsPK7LmPBvJMtOowptxOePhkx6JEG5cr9XR9cssS74mlSNeNl5cLqFr+7+y1avYzc5UH
 1xN8USO7Qq2Uc3hB4PsTJaos96R2az1lvvCDzlHC2l7Px+4Z+OVItVB8lPJC0tvZRtDi
 pmL8lDExbwzW8cyfs2Cvo/ofCzMQElIGLuXmc3ESSwZ3Z5kYFxeYxG2CIDHMXUHHl0v/
 Z6eDs2lrzXRzj6MhqF/s0oeGdHzVJ/yhth4Aksqc0/45FLyTyWvutmzm5zMO+wPGZFfI
 /6qp0AMB7n25cxLR4JqbQDJTnKFvqc8TXPlV+WWCYKBY3u2igEadoBkKgBIWBph2i7GQ GA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8krq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:46 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zim067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:45 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-11
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DpX9hwPVSQ4GcsumlrRBGv0qaiKq6MHSwSY3vnIm3bhzfQ0atB5npnUBD8ZALkB2LXFrfRM9XGPPA/UWJlR6kXICmIfwu4gEzVfKRu64yeGG3WiggGACg6NWj6jgqKllcg9OTa8BBoGCUOXe1vnWbLGFvPCfMFX26tN8laR9Xb+mtjpOJsVcX0Kh8gi5YmvtQqq8CZgTI60Ljqqpixgla/jq/0KgWUUquJTGGGNBxttRyzKMbdwt4Ikt2Gm56KscF9EYRGSodHQ6QN0S2zkE23km4+ibHsGg2qAxN3k9nB8BzjbG3iXSfDs3yP52UsJXFcTYLncVp1W8XOnvMCoNNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mtrl154tRUzjGZAMXo8+7Q1iCdEEwHxEj2b5kH2nF3s=;
 b=nLr72Il38NYYKIMikWNLLP0EtzuqFkXDi6d5gwiI03x2RXRLAr8HMd0QbPRMesnA8EwtHW9gGlFD3E2ebnlYQ0D8hFmVMz7J4lmWUEzVLdg4Kd5B+XDLurpCynQFk7+Mh1diaRj/zd8cO4a/jlIKcb+psg36JOAP2dtnm3URcbJb264oGkiF+0wueNLAV8VYXQiTnQ3qJULkUv+xzQdmzgC/6iG0u/XjoM22wAA43FvrLztTXkFuIrW1CDp73ZxcnhH04ebmwQQFH039c6BqdgxqT4UYUDFGU455zSjRh3WmkHsYIczMrIvrzh51oJU98HKLoMwRsIvbVUrk7Z76qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mtrl154tRUzjGZAMXo8+7Q1iCdEEwHxEj2b5kH2nF3s=;
 b=YV8HapSn7txwx/Wzogf9egVQ34574+9ZZAXdpEnCjyuXF1E0eeypB9CFgWzpuV786hOHTOJL80ylR6tjxk8fay9nPwU1htP1npHHdAnbQNSWUIpSkJdX/LhKXfG/cqh5cn8iKV9OYGqNRzK9vnuApZ7XVHUgobjOH29ozhhFDAo=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:42 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:42 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 111/117] shim_lock: Only skip loading shim_lock
 verifier with explicit consent
Date: Tue,  2 Mar 2021 19:01:58 +0100
Message-Id: <20210302180204.23887-111-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:15 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0264bee7-33cd-4528-d356-08d8dda597bf
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4887875F2A033099EF1B7FDDE3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2512;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: BYNw05ynXhc7Co2E2+BT8lkrq0euJ4n08rh25xz7BylBOYZSMgopvQeg11rE61RyreOMwm92Nl6hbGSY1ztcobgCbYdFFu95Pn5Uys6tIF1wSSdJXgNBchdxVZe8oYxs+0gmvca/b2jopeSeLUkUJiJ4Dm45FwJUngnlcW79rSj7XUhWaqc3jPYoYf/Adye/e1cbAy5UiH4b8hbfEgOY98dq4rwcBlNDVQJKg5uHfXQiPV5hNGsSE361sMUPdWmbI/GrzI9Xpi3P3NM4E6j+/hqODti3NLMNwHarYLmO+tSyzQSOE7hNcMSoI8/6QK1apP3dp/1pE89KvA8xIcSP2tNssF85A8frwB3iOSQ5d0nh8ieynb6/0peXthU7aqgmSHZLHuZwRcuylf7btxmao3qqeZrYrJExWtjv1SUimYe7fXKUa0P+xm8tZTv3TvYeLQAzUh+oFfJfWnHJr5+fKboB0onX/dmdP6L5mqWpKlj/be6XfFEGBO8QCmyt4FklMpR1AmMnnLQWuYm6GVAhqg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002)(15650500001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?HTYy8LJ8cIdGQo2Fxgn1Bc/5x7ohS+w3UcSOl54ULKhRKHZD3istknP5cy1W?=
 =?us-ascii?Q?00oiz8UL4QjkVe0zjB7obiNg/xAMgmWx8oqRQTN5LCDvvMs8mCle6yxlS2w0?=
 =?us-ascii?Q?a1CpDqofFp64r5uFZjFzXzCIbJwdl7zFIxlR+nNrSurhP4fhX1pfPGk03N4d?=
 =?us-ascii?Q?AjRCL1MXkgilrjd7O6aMTokN8vsE1m88idvWlnd2C1Tw/bn7trVtXtDnmaeE?=
 =?us-ascii?Q?ZrczQphXm8OwlIObopt30lmw3lwv5uClwGjpVH1SC/lP0C1d+5/cymYizzgL?=
 =?us-ascii?Q?raR1niyzK2f1Vi7W+4jLDYF1veO3qA3ji349aNOhnAKQIlaoSI7EXxCNOpbL?=
 =?us-ascii?Q?Cwp+EsaB0YoSTD0wrZHO8i81oEa0Ggc8K2dTFBpUx2xWZSZSVkzqFVou6Xu0?=
 =?us-ascii?Q?N6m1oJTn67l8xIdIM1ih0GnGYRm4N9Zb8PLPQ7uVE94GuDDu90dvN2BLMau3?=
 =?us-ascii?Q?ghmq2iXMpvY57Y5wvfxh5QOHIol44D086l8Sj8b9BkSDtcfsgOiEhPGoAYmI?=
 =?us-ascii?Q?vdLxxvb7lVOaHHrVzmV7abgWkr+6bRZkjVFrV3k6ZW7E9hWuXbWE7trY7LaW?=
 =?us-ascii?Q?pVUbJklh1epO8zZWswSd95TUPmfoGmT9xiOtlDg1nzUjADf29ewcaf1jwa/o?=
 =?us-ascii?Q?V6nQANLJkr9thUqh5X2tVsER2cRbKbN9mC6TSVG9ze6SrcSAsh0se+nDBz8S?=
 =?us-ascii?Q?XTEWm/k7g9JolIaLQ3fkrWBVmC3Gck5fjnFUkX4Pr4KSmI2tWzCNVzf4GKz2?=
 =?us-ascii?Q?+QdoLYsjrnIRR2xo/7gvuPJxExe9QGJ57qUsr827PRFuYzjaHL5Tk7JI48r6?=
 =?us-ascii?Q?2cdDZLvEU3GlH7tOejVKtUzvztrYZpsaeif8+OgBuF1+BuEVXtwjzRvQDiL7?=
 =?us-ascii?Q?zXSQW+zCuv26jX2B0hhmannqS2lZb/49F36TMVeDfdUOSPZMQ7PIN37odP4z?=
 =?us-ascii?Q?SBlDipavJQzIFvZdtLJJ8CUsayaQz39P0MCBLz/Zi/r1l7yqHOf2CGquirkl?=
 =?us-ascii?Q?XiZ3j+2RWygubbRzSJbAgoEAhvSuUAs4ST9vc8Y7LoT8VH//lZ022WiSpKEx?=
 =?us-ascii?Q?sYeX2UCPqQe1fuTyWhHLRnRTBNys6O8ujHcljXIqQGQuiFRLRMvP4O9STL76?=
 =?us-ascii?Q?1TR0kMUpNbEZHyM6l5iXfMTY7corw94NVDpen1b5zy+AVtt0swwf2l7t5q7J?=
 =?us-ascii?Q?16tpNtBP5s8Ry36EujmIhRZgzdoD70qcH+xu+dgVW0V1bfoeb2RC6W6ZoToB?=
 =?us-ascii?Q?wdmK1R5QT+65kkgTG13l2RjD5L9XWF3ESiVJvAB2jTKx8wV4RNj8vknpvLux?=
 =?us-ascii?Q?AW4mrNmGMIGrpCY2Jdp3mtKY?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0264bee7-33cd-4528-d356-08d8dda597bf
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:15.9487 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0VJcEmxA+u4hwigBu2aMSkl+05rmCR1MdRH3/NfrqySZ7gX9VRWQHDcmoK21tsknNgEuTnpIM2xz1QZBaj2KUQ==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:09 -0000

From: Dimitri John Ledkov <xnox@ubuntu.com>

Commit 32ddc42c (efi: Only register shim_lock verifier if shim_lock
protocol is found and SB enabled) reintroduced CVE-2020-15705 which
previously only existed in the out-of-tree linuxefi patches and was
fixed as part of the BootHole patch series.

Under Secure Boot enforce loading shim_lock verifier. Allow skipping
shim_lock verifier if SecureBoot/MokSBState EFI variables indicate
skipping validations, or if GRUB image is built with --disable-shim-lock.

Fixes: 132ddc42c (efi: Only register shim_lock verifier if shim_lock
       protocol is found and SB enabled)
Fixes: CVE-2020-15705
Fixes: CVE-2021-3418

Reported-by: Dimitri John Ledkov <xnox@ubuntu.com>
Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi              |  5 ++++-
 grub-core/kern/efi/sb.c     | 17 ++++++++++++++++-
 include/grub/kernel.h       |  3 ++-
 include/grub/util/install.h |  7 +++++--
 util/grub-install-common.c  | 12 +++++++++---
 util/grub-mkimage.c         |  8 +++++++-
 util/mkimage.c              | 15 ++++++++++++++-
 7 files changed, 57 insertions(+), 10 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 81b90947a..2f2ae2228 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5950,7 +5950,10 @@ secure boot chain.
 The GRUB, except the @command{chainloader} command, works with the UEFI secure
 boot and the shim. This functionality is provided by the shim_lock verifier. It
 is built into the @file{core.img} and is registered if the UEFI secure boot is
-enabled.
+enabled. The @samp{shim_lock} variable is set to @samp{y} when shim_lock verifier
+is registered. If it is desired to use UEFI secure boot without shim, one can
+disable shim_lock by disabling shim verification with MokSbState UEFI variable
+or by building grub image with @samp{--disable-shim-lock} option.
 
 All GRUB modules not stored in the @file{core.img}, OS kernels, ACPI tables,
 Device Trees, etc. have to be signed, e.g, using PGP. Additionally, the commands
diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index 5d7210a82..41dadcd14 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -21,9 +21,11 @@
 #include <grub/efi/efi.h>
 #include <grub/efi/pe32.h>
 #include <grub/efi/sb.h>
+#include <grub/env.h>
 #include <grub/err.h>
 #include <grub/file.h>
 #include <grub/i386/linux.h>
+#include <grub/kernel.h>
 #include <grub/mm.h>
 #include <grub/types.h>
 #include <grub/verify.h>
@@ -160,14 +162,27 @@ struct grub_file_verifier shim_lock_verifier =
 void
 grub_shim_lock_verifier_setup (void)
 {
+  struct grub_module_header *header;
   grub_efi_shim_lock_protocol_t *sl =
     grub_efi_locate_protocol (&shim_lock_guid, 0);
 
+  /* shim_lock is missing, check if GRUB image is built with --disable-shim-lock. */
   if (!sl)
-    return;
+    {
+      FOR_MODULES (header)
+	{
+	  if (header->type == OBJ_TYPE_DISABLE_SHIM_LOCK)
+	    return;
+	}
+    }
 
+  /* Secure Boot is off. Do not load shim_lock. */
   if (grub_efi_get_secureboot () != GRUB_EFI_SECUREBOOT_MODE_ENABLED)
     return;
 
+  /* Enforce shim_lock_verifier. */
   grub_verifier_register (&shim_lock_verifier);
+
+  grub_env_set ("shim_lock", "y");
+  grub_env_export ("shim_lock");
 }
diff --git a/include/grub/kernel.h b/include/grub/kernel.h
index 133a37c8d..abbca5ea3 100644
--- a/include/grub/kernel.h
+++ b/include/grub/kernel.h
@@ -29,7 +29,8 @@ enum
   OBJ_TYPE_CONFIG,
   OBJ_TYPE_PREFIX,
   OBJ_TYPE_PUBKEY,
-  OBJ_TYPE_DTB
+  OBJ_TYPE_DTB,
+  OBJ_TYPE_DISABLE_SHIM_LOCK
 };
 
 /* The module header.  */
diff --git a/include/grub/util/install.h b/include/grub/util/install.h
index c14985858..b93c73caa 100644
--- a/include/grub/util/install.h
+++ b/include/grub/util/install.h
@@ -65,6 +65,8 @@
       N_("embed FILE as public key for signature checking"), 0},	\
   { "sbat", GRUB_INSTALL_OPTIONS_SBAT, N_("FILE"), 0,			\
       N_("SBAT metadata"), 0 },						\
+  { "disable-shim-lock", GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK, 0, 0,	\
+      N_("disable shim_lock verifier"), 0 },				\
   { "verbose", 'v', 0, 0,						\
     N_("print verbose messages."), 1 }
 
@@ -125,7 +127,8 @@ enum grub_install_options {
   GRUB_INSTALL_OPTIONS_GRUB_MKIMAGE,
   GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS,
   GRUB_INSTALL_OPTIONS_DTB,
-  GRUB_INSTALL_OPTIONS_SBAT
+  GRUB_INSTALL_OPTIONS_SBAT,
+  GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK
 };
 
 extern char *grub_install_source_directory;
@@ -187,7 +190,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
 			     const struct grub_install_image_target_desc *image_target,
 			     int note,
 			     grub_compression_t comp, const char *dtb_file,
-			     const char *sbat_path);
+			     const char *sbat_path, const int disable_shim_lock);
 
 const struct grub_install_image_target_desc *
 grub_install_get_image_target (const char *arg);
diff --git a/util/grub-install-common.c b/util/grub-install-common.c
index 89af26c26..b4f28840f 100644
--- a/util/grub-install-common.c
+++ b/util/grub-install-common.c
@@ -333,6 +333,7 @@ handle_install_list (struct install_list *il, const char *val,
 static char **pubkeys;
 static size_t npubkeys;
 static char *sbat;
+static int disable_shim_lock;
 static grub_compression_t compression;
 
 int
@@ -369,6 +370,9 @@ grub_install_parse (int key, char *arg)
 
       sbat = xstrdup (arg);
       return 1;
+    case GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK:
+      disable_shim_lock = 1;
+      return 1;
 
     case GRUB_INSTALL_OPTIONS_VERBOSITY:
       verbosity++;
@@ -531,10 +535,11 @@ grub_install_make_image_wrap_file (const char *dir, const char *prefix,
 		  " --output '%s' "
 		  " --dtb '%s' "
 		  "--sbat '%s' "
-		  "--format '%s' --compression '%s' %s %s\n",
+		  "--format '%s' --compression '%s' %s %s %s\n",
 		  dir, prefix,
 		  outname, dtb ? : "", sbat ? : "", mkimage_target,
-		  compnames[compression], note ? "--note" : "", s);
+		  compnames[compression], note ? "--note" : "",
+		  disable_shim_lock ? "--disable-shim-lock" : "", s);
   free (s);
 
   tgt = grub_install_get_image_target (mkimage_target);
@@ -544,7 +549,8 @@ grub_install_make_image_wrap_file (const char *dir, const char *prefix,
   grub_install_generate_image (dir, prefix, fp, outname,
 			       modules.entries, memdisk_path,
 			       pubkeys, npubkeys, config_path, tgt,
-			       note, compression, dtb, sbat);
+			       note, compression, dtb, sbat,
+			       disable_shim_lock);
   while (dc--)
     grub_install_pop_module ();
 }
diff --git a/util/grub-mkimage.c b/util/grub-mkimage.c
index 75b884710..c0d559937 100644
--- a/util/grub-mkimage.c
+++ b/util/grub-mkimage.c
@@ -82,6 +82,7 @@ static struct argp_option options[] = {
   {"format",  'O', N_("FORMAT"), 0, 0, 0},
   {"compression",  'C', "(xz|none|auto)", 0, N_("choose the compression to use for core image"), 0},
   {"sbat", 's', N_("FILE"), 0, N_("SBAT metadata"), 0},
+  {"disable-shim-lock", GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK, 0, 0, N_("disable shim_lock verifier"), 0},
   {"verbose",     'v', 0,      0, N_("print verbose messages."), 0},
   { 0, 0, 0, 0, 0, 0 }
 };
@@ -126,6 +127,7 @@ struct arguments
   char *config;
   char *sbat;
   int note;
+  int disable_shim_lock;
   const struct grub_install_image_target_desc *image_target;
   grub_compression_t comp;
 };
@@ -233,6 +235,10 @@ argp_parser (int key, char *arg, struct argp_state *state)
       arguments->sbat = xstrdup (arg);
       break;
 
+    case GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK:
+      arguments->disable_shim_lock = 1;
+      break;
+
     case 'v':
       verbosity++;
       break;
@@ -319,7 +325,7 @@ main (int argc, char *argv[])
 			       arguments.npubkeys, arguments.config,
 			       arguments.image_target, arguments.note,
 			       arguments.comp, arguments.dtb,
-			       arguments.sbat);
+			       arguments.sbat, arguments.disable_shim_lock);
 
   if (grub_util_file_sync (fp) < 0)
     grub_util_error (_("cannot sync `%s': %s"), arguments.output ? : "stdout",
diff --git a/util/mkimage.c b/util/mkimage.c
index b354ec1d9..a26cf76f7 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -870,7 +870,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
 			     size_t npubkeys, char *config_path,
 			     const struct grub_install_image_target_desc *image_target,
 			     int note, grub_compression_t comp, const char *dtb_path,
-			     const char *sbat_path)
+			     const char *sbat_path, int disable_shim_lock)
 {
   char *kernel_img, *core_img;
   size_t total_module_size, core_size;
@@ -929,6 +929,9 @@ grub_install_generate_image (const char *dir, const char *prefix,
   if (sbat_path != NULL && image_target->id != IMAGE_EFI)
     grub_util_error (_(".sbat section can be embedded into EFI images only"));
 
+  if (disable_shim_lock)
+    total_module_size += sizeof (struct grub_module_header);
+
   if (config_path)
     {
       config_size = ALIGN_ADDR (grub_util_get_image_size (config_path) + 1);
@@ -1065,6 +1068,16 @@ grub_install_generate_image (const char *dir, const char *prefix,
       offset += dtb_size;
     }
 
+  if (disable_shim_lock)
+    {
+      struct grub_module_header *header;
+
+      header = (struct grub_module_header *) (kernel_img + offset);
+      header->type = grub_host_to_target32 (OBJ_TYPE_DISABLE_SHIM_LOCK);
+      header->size = grub_host_to_target32 (sizeof (*header));
+      offset += sizeof (*header);
+    }
+
   if (config_path)
     {
       struct grub_module_header *header;
-- 
2.11.0


