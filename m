Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MX-00023O-HS
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32956)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MV-0001xY-EP
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:11 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53092)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9ML-0008Mf-Vv
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:11 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxJtm041379
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=MngzWIHzL+gdP9o6KrXGRicssuTHCLaXYE1IV1Z/D1k=;
 b=cdaKkzsKhxLzp12uIjzHTZ2ZJn8NoEdSlJD2fjXjrBNkHxwkLUsOg9/iZ67RLHciMqoL
 pwAwQCNySRjsnCOPsHrDbj6Pr6WHsnaNkx5RSEe0vAPddfmmh06dlG62zzCaElR4s6qP
 utflKKmaVDJtaZi3wP7vrlzQ5XDxGBVj4WakBxcSFpXleGkldoOK3lIpZEOC6NbjrDVk
 /6RKqbHYBXEvzWDWeqmSkySTFyfnntxZwVtXuAd2SEO0Lq6uNpwgYXuT3nhtKoGvrW07
 i9l5kThNo0Yjk7/ka8elmtFiPKj7pzy+/Kw2u6dEfLahGB9M983IfFSBNO2nIwwG+C+m Rg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8qvs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:00 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11bs135065
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:59 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2048.outbound.protection.outlook.com [104.47.66.48])
 by aserp3030.oracle.com with ESMTP id 36yynpgn1q-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mSpkYLpwE91uj73TYaKwhBPQxH0cGqsWqvL3V4uBMrakqTMzgzc4OitPeYqiKjBFbEhBB7q9ExKPJBS4YA3q4lhrgfwpcM9GMgkUVDvfykZ35y2YBkDaplLuosNRqkghOuuwomiMDUg9jnT2IbKGwXBu4NeBcvtCs6GaJdAaqiEvPYXkGHGYqacfjI/u1HzQmotJSSrEIDhB8gJ9CgWCf2yyk8KoY6GwcGBbYfz+IalKDR3Oz+Cy9CpM6yUIpVSd/9OKo8pkBqzBnciTXpgsK8GYiCjxQ/OcPgPKBlLJlrJoY/tz96chqAVB+HiKVWzNvDVbg5jZvCZCye96N1fCtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MngzWIHzL+gdP9o6KrXGRicssuTHCLaXYE1IV1Z/D1k=;
 b=AzNEXV5hKRKqemi8X6bCiWMf4jwitydFT0NBJoFgy2OQVocLPfA+qEiXlC4jdpuzJX2aCdW4f8VPE08IcEg0fz+IiWyIKOAdjR9alVJbEOdz/2VO0COVpp7rS4rz6nJzckLKss92rhiZr7RErdHQKYRhnfvuZv5Ny1wxzmpo1Bq4wO4awrx4ebNVnoQzXdiO6tvab0xobOIZH9xnN4JnrnamfzejxM/2V5we1Yp0so1TLfXYT4EkImt7VLPBx+CVetMYcSgF1BB8/QVHO0Awb2ZR8OTIITVIC8wY1svTRiY8nC5vYGCHFLmHmbCd07ZnA7mdwEWZeUfPU7J37EzjPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MngzWIHzL+gdP9o6KrXGRicssuTHCLaXYE1IV1Z/D1k=;
 b=RXF7ckLa4Px+pmmGjNBAkPnxyEWQ+EfWkEQTXB29nTy6KfNVCTHCaKpli3fmwwSEunV2jBN11e/wR8VKJf7lO+f2Qu+6DhEWT0nFTYCBJm2GwBoV4N4gl62tbQt/vkL1hk1ZqssxNIHs2C4Cv4e/MJ+WlhkwOxktP8KQ1uNnmhw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:58 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:58 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 025/117] gnulib/argp-help: Fix dereference of a
 possibly NULL state
Date: Tue,  2 Mar 2021 19:00:32 +0100
Message-Id: <20210302180204.23887-25-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:57 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d3e0000f-83a2-4b46-5471-08d8dda5693b
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB272300A2AC13240640EEE894E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:639;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: z2sXD/dRgO/VG6wMKeX9iolqOUsB3Drs2280696NtYFO2oavJCsVrkfg+nqt3Ze4KLw3sIyJKRdt68MhzHL8/PIjI2UArnvDi3h+c9UWoqE2zErun0KyGpSj+FflPEySVTrDEuyjvyg1fyvDBYZkQChsEvMdYuc0TwWy8scc0rVrzwy0k5iiiGC7hEa+OnxvRWxACaXCQI2R4TGO1nVzkwLmaR1QjqvPX3T9VOoMV3kWscrf5aYYy/jofUGdMURHrjj3ONTXtfZn+vBcsQ9WBf4fSDps0v/GbZNhZ1R49Xve6GTdxDxJNJTd6sVcydKBGacyPgvUCKcv4ffPrBi1+qr70XNJ64CG6+jFvwlITP/cl9UPjD6PjWGKMhsG+mU6BOOoA74O5yfjbdHLfrwSy7yv7wshimE71itx+YvhtdyJzmhTQYZq4OT8Jn34Pkz4B1to5RvZvze4BoXqCqpAMWAOa8iFW6YoPTVFNs6wwsKAJZZt7wg/okosSLVXo36U+17QoKQwnm+tdwVRWH62Og==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(4001150100001)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?plhfxSlsChyGu4w8Wcfgp/KTJ3yPxOBFmVkb39CQFnzMBsaMmn+gfBSY3wQU?=
 =?us-ascii?Q?nuybiIiZ5dfBtAjGQo1STKN/moRePn0epIjROGj2wsJubI1lAU4v0aGoWr2N?=
 =?us-ascii?Q?B/LSilOtwhedXaLCAGD0ZJnsb10jwGwe2/EgBjqinMx+6qYuroGqRXKQ8805?=
 =?us-ascii?Q?UFu9Tg2gUNidcQ9q+bJskFtvt1bnq+t4685kK3Rmx/cTJguxSGSCY9oAU6pI?=
 =?us-ascii?Q?OLsbZFOwDDyu28NiNPNk8YVt3Tc/p15XdSjLK0HjOncKvmBrjQ9zAh6eISIS?=
 =?us-ascii?Q?xHYMlfSWN4rVeTXvFghsDstoLcYv6Eo/wtvvGzcLC1Z5X7GE4M2vaXco3mYJ?=
 =?us-ascii?Q?R6vLFFeiAyY13q7ANTng/cYXWXRB7ui0zzcLT53tvt7nFsJ1APpb0GRLFvhy?=
 =?us-ascii?Q?PknUW53dhLFwCpo6A+ZFlapK3ZmRlwTs6YgsD6D9RO45FshW/5zbFdran29d?=
 =?us-ascii?Q?85g4HehaMrSoASThIh4fJRMtYuL/9feGlQ4Ztfpm5yXydWIc5O3GDtAfBvZN?=
 =?us-ascii?Q?CoNFlq/foQnnjZjCVNpEumX6J+laUm9irHKjcDC8LBqxUF3o81A3KtnFK24b?=
 =?us-ascii?Q?wQ6+TKgB+22jPL5EkWO8XKpQIAlLkdo/r34ZMBc/OJuDIkOsDY56/5EsmA+X?=
 =?us-ascii?Q?9VsF4p/BHfRfAPTmfu47YuWuotif9AYcP+hzZWtbxPYjWC5iFlOt8YpdZU+D?=
 =?us-ascii?Q?hQ2ITt+cLkLNDjjec4mmpPI9S5N/DX2ayGYtWDObYBbdGzXkknQAZc+2p33n?=
 =?us-ascii?Q?9Pjr7wWoIp9LwlxIRzdL2bL32QUeVwNf7lwdYfeh+w6s+69yX3Egkor28FS0?=
 =?us-ascii?Q?6wUn4imMcnD25do0QLwOUQ9vTeM2ryb7pldjMBnO1eDO+ZvQuELjHP/UboJr?=
 =?us-ascii?Q?FdgK89b4VtMvD4wd9V0mCEXTWEo1oc6f9LhVQCwz4XCI2Kf5zst11CfjC58J?=
 =?us-ascii?Q?Kn73HP5h8Kf7Lem/0LSky/fNRPUtl5L3cwzFPgPNGgZcf44fJqHbnxleHfXM?=
 =?us-ascii?Q?TZ5BmhcAb8jjvGC6FCKrJRNMCgKdZoGUf+hhvWpQR9A8ohwK90Y7Y71PDRVm?=
 =?us-ascii?Q?e2IJqlf3ZzN3AMc3C/KAYnSjbKlRXL1po4To5fbSXdHrKlCicHDH44+djb/+?=
 =?us-ascii?Q?jaVWs7QAA2YBJAWzvB7lgijtZDVhlfXIu7KBOAjELsbMMvI3emt17E8MlOij?=
 =?us-ascii?Q?vF/OZUvAqWY/kJY7ZscK8cFa4lfw5l80UJSW6WesDhEnkNgz0gZYln1lAbTv?=
 =?us-ascii?Q?uOKiyu9YYDjutehjRuAvCKHC3akB6adyik35b0yjB94kGme+Md6GX+bZLEXK?=
 =?us-ascii?Q?A0Jhx5EEjzopJyAXJmoyQeqF?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3e0000f-83a2-4b46-5471-08d8dda5693b
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:58.4109 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NWKBuOZDVwG1P0D3u8mq6UJRKcpflm0RKR95+oxySXrxtaUaSkCGyiKzmlVlRbNCou46gNftfaA0MdQL6gDjRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2723
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:11 -0000

From: Darren Kenny <darren.kenny@oracle.com>

All other instances of call to __argp_failure() where there is
a dgettext() call is first checking whether state is NULL before
attempting to dereference it to get the root_argp->argp_domain.

Fixes: CID 292436

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 bootstrap.conf                                          |  2 +-
 conf/Makefile.extra-dist                                |  1 +
 grub-core/lib/gnulib-patches/fix-null-state-deref.patch | 12 ++++++++++++
 3 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 grub-core/lib/gnulib-patches/fix-null-state-deref.patch

diff --git a/bootstrap.conf b/bootstrap.conf
index a7fc34eb3..d71d1b51e 100644
--- a/bootstrap.conf
+++ b/bootstrap.conf
@@ -79,7 +79,7 @@ cp -a INSTALL INSTALL.grub
 
 bootstrap_post_import_hook () {
   set -e
-  for patchname in fix-base64 fix-null-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
+  for patchname in fix-base64 fix-null-deref fix-null-state-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
     patch -d grub-core/lib/gnulib -p2 \
       < "grub-core/lib/gnulib-patches/$patchname.patch"
   done
diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index d83cde427..a46fc44e7 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -30,6 +30,7 @@ EXTRA_DIST += grub-core/genemuinitheader.sh
 
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-base64.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-deref.patch
+EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-state-deref.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
diff --git a/grub-core/lib/gnulib-patches/fix-null-state-deref.patch b/grub-core/lib/gnulib-patches/fix-null-state-deref.patch
new file mode 100644
index 000000000..813ec09c8
--- /dev/null
+++ b/grub-core/lib/gnulib-patches/fix-null-state-deref.patch
@@ -0,0 +1,12 @@
+--- a/lib/argp-help.c	2020-10-28 14:32:19.189215988 +0000
++++ b/lib/argp-help.c	2020-10-28 14:38:21.204673940 +0000
+@@ -145,7 +145,8 @@
+       if (*(int *)((char *)upptr + up->uparams_offs) >= upptr->rmargin)
+         {
+           __argp_failure (state, 0, 0,
+-                          dgettext (state->root_argp->argp_domain,
++                          dgettext (state == NULL ? NULL
++                                    : state->root_argp->argp_domain,
+                                     "\
+ ARGP_HELP_FMT: %s value is less than or equal to %s"),
+                           "rmargin", up->name);
-- 
2.11.0


