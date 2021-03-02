Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MW-00020j-Lb
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32898)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MR-0001o7-Ru
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:08 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55324)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9ML-0008MY-0K
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:07 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxleX180726
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=uzGFDwt38i2Bud+s7kyJZlpuvFW8gPD/5dgwqkLwtx8=;
 b=zQVaea12F1iwSJjDDaiGBHIA1AsXNTWdZvAStSKxgK4O8JG8P7QlOKsO9uD7XdAmatc/
 vAykCuH0jWzYweFknmmG4fvZWQMUTfNoOuCKbI+2ZueGM9Au7aHqdVwniL0tl4dl1c57
 6zL8ze5yQ3ZDV80801ZJeoEa0draTCD/SIsWtGs2FbXUf4KSTUn5Y9FFKD3/MCgcsriB
 +vOjYaVmJPKoAXjv67RJOE1OS1SBDzqAgi0qmw3a7oawSdwTQOGaEspX654bqiTZn3oU
 HilWQhh0WnSvD1S8iNTJa5kU0Jsfqow69F3hb3krURfwzucDk31hVXCbGg8Z3rPHAdnB Uw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21kb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:59 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11uA135066
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:58 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgn2g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fKlm4UFz6xuT22RO2+sBffs3xv7D6qYleA8igD5rhUPjK4Y3gAtDtvPQ6+B+WOCgbUDJzb1JSPZSIsR834QewgU84tHJtyNxkisxHmLrf9sYRiJph2lPcZ1p+TKn1Ld2WXmbcQUqCZG/RPiKOW2KwXYE1mNhCVk7b8uJ1spFEivzAcabn5zn+tTJYoLpd1htzTuEWMwbS6trdMsbmXsdVLBiKqU+TquT3t8fyQKcGVg4cDAllAjNnP9DL58ER/Q33EDnVcBYS+PSIDdZ4ODtOfgo5vOKNW1f7oZUQHmEdNwHwA6uta/KDBPzrrNItjZF5Jvf14JIP6P7CCVuayS7FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uzGFDwt38i2Bud+s7kyJZlpuvFW8gPD/5dgwqkLwtx8=;
 b=OerH/fg8Ch38CK0/mMAaMFks++ko9r1nytP98XyCo/3Kqxhi4fP3w2Ei4mCj8E+EKz6X2IZ/zN3jEiOvQJFaUEu9dg6W7q4Pq9hc2cO8S5G5fxP8lQ31elOVHxy/xr3G8MAcSOq0dz43335nUnSIcxtS9h9JrdUseKL0OQeeXvRp4gF5xlWwaE4I6wjmbcGcbATe60REpxyR8EMCkZbtj2Pnf2NDHzDLg7q5Up5nSduQ7/1Co3b/U7fWyYP1dSbgcd4dkC/oNVadVg+GQDnpdIxL+70LCDWUxI5D40WrtXIbSbFpaGwQUTEtNtJiUejZ7fnIRQX4IZnr+wJ2ndTP1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uzGFDwt38i2Bud+s7kyJZlpuvFW8gPD/5dgwqkLwtx8=;
 b=QslxC4qZdhRJlIZebfJZCxDsYtwg+8AOuTQooLC4osq86rOQBvg605t5Vp4nxfL80e3/ZHFuzjs/ULbe9RKCEedzTYaub+3gDMQvkKJxG+n3Jd9PwMcHFPOYtj/LTOcW8vRxeJzYpsWSqPNhqlKmosiuAhI3KaE1jEYI8PbGH9Y=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:57 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:57 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 024/117] gnulib/regcomp: Fix uninitialized token
 structure
Date: Tue,  2 Mar 2021 19:00:31 +0100
Message-Id: <20210302180204.23887-24-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:56 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 030cb2fe-5523-40e9-9bba-08d8dda568aa
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB13805E40C991811C5E5B8622E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2Wif+qSrKNxlgzn74Yurn+p7/SkxV+QfJlabjksicXAv87DoLJ7M8hBAcWtxAo1Ht3YAnHmyp5GGcnuyCznLj7D8Fu7aSdVuXmcUckaFQ0HnHCD3N0tQsBIy2Q38QCmR6Bl/u8Us7t7q/xmtgfX6ChUQKuPg+egW9Qi9GCLEf0P/ZtXf6FvjKTvG9acTLsunxMjaCuQZJsFz/g3bdWFWxooK1DsLIeq2qmP3MkgklkpPJucU45MLUn2MpQHVSx1y52v2VmJjImtlpZiQvP6RZ0auvl4jU/KvTMwl4Vca6FdCQ22o4qd/PMN2vNfK84CT6XE4TzE6h2Ha2bRC4B4cUkywL2NPukgN925CzX+saq8gVrcXi8KF3k5GSlff9sf0VMKTBW3YlCp9VAoMhlMp1wUzNnbHI7yWY+b9SBo7JBeCIpTg5t2+CMQUW9muGDXxz42M5aJcbW5mlVfvh/OWdEHaeNhkvCqi0C0VKO8joBOrS4OvOuaDC9fgaU/tCLijaKqx0+/pzEtTLERjNrW8Gw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(4001150100001)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?N53/3X5OiV/tpHlQ+E0tvM9wO3IuBTbQtF6A8LiT4Ppl+1/XtS8IGjzRhG71?=
 =?us-ascii?Q?dXMYuc6F6Xyh0ZLemSowsimaGMM8kbpQpon/i5foL42NbibksV3rmx+d4eWJ?=
 =?us-ascii?Q?heICTxRrRNCefU74iSoCYF7zLJfbLC6XNQoH0XgrY1/ZO3YMzFFMbDG6z3Ls?=
 =?us-ascii?Q?grMYqvpeHOsrbh17Frvobid4eINRwQJIMEVweibdiMF+EDUxE+6VKLoJn/HG?=
 =?us-ascii?Q?AeZIbVo2G3n8TtKhSoPzkjf0SLLCeWV9/E9Jv7TbddM5KARj2LZKVaD+TDOa?=
 =?us-ascii?Q?UxkgH9CnbFoiojJCUprkQb2Omlei9Jj26p2aNyBJjGMMEp4hUOwumImnyYGL?=
 =?us-ascii?Q?APs24E5ElYkEFo1dodB98O8vT+RiDDsym8X9kYjRM2ZKoL7521HpR2xm1+kg?=
 =?us-ascii?Q?fEduYeXWnm8Yh4B0IPBTjYI4uQZJ6RALjwwbkkzNiANUnriLv+aclKfFsHCE?=
 =?us-ascii?Q?Yx0NhctMjp+5Ipf9Ewk1EN7Vk9iDJ3QQAOT0oAqc8fstqhEnQ5wiqC8FgtfT?=
 =?us-ascii?Q?etrLtDXvuSFbmamiRrf6AB2KiC7apR+xz99X+npNwctBATAF5BAUX1MfrFg2?=
 =?us-ascii?Q?gRIESDOBAh3T2w0Nc2NJx02uzvBLVW/VJfiH8n3++sQLNHLMhmExonxNUN2T?=
 =?us-ascii?Q?8V3pcSsxemG1/nuxqE2bULukwF7/d+Vpcg4gM00Bf26tFT9S7fOpuOrIpGpz?=
 =?us-ascii?Q?5LQXeHg6mWz87SWWd5A2bLpI9jD0Va5WYujqgY5ZZ/s+3B46uHCtKMHuVQk6?=
 =?us-ascii?Q?HGPnjjNJE9yuL2kFVRbprJ9+xpYSCNHLHaHYjubwW60+ETpNYkm1ms4bRkS4?=
 =?us-ascii?Q?xoIvrsregoz1iJufqXGVU+upHfqHxeuFEAQRWxf/yZH6q2bHHigAYrH7yTPO?=
 =?us-ascii?Q?vH241bfxEtHg1RJkvwg2wHMRs0GZM2XU5wHPyCMZE5tDAblTR27kqT7rPaET?=
 =?us-ascii?Q?j5MhFtyLXoMI/GHOYPUrKV3PqrJXiIjJb3ZtfsIvKCctEbHFvv7+ibEV655i?=
 =?us-ascii?Q?PR28wrn9v0O2/nv6Ne0lu+dEi2HNXABFEwLEHywx9/DEwjMyT6Nar0YJutzc?=
 =?us-ascii?Q?Y5gv6pgGvJbCxipO0YAz1/n8oZo+CrmPruCFv4TwoKgnU/bjB2kU16iPYsee?=
 =?us-ascii?Q?5H5u4iz5sw2PM5FlgCox4NG78DHHLfFX3wq8uW55325H/b8/K8U5RICQ9/xy?=
 =?us-ascii?Q?aH5DcSNK7mpGgMe2b3q838mirFsb0/489v/hpvIo9UYMqzuyo60EZ6Ai5LhL?=
 =?us-ascii?Q?WTsFsAO9/+DvPP9rKnr6mCUNZDoBj0jBYWZ6HL01oR3DcSfX04dP5SmzIYJK?=
 =?us-ascii?Q?bCRd0SDQJ8KMyox3WaLLNTi/?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 030cb2fe-5523-40e9-9bba-08d8dda568aa
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:56.9977 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +GPu/Y4b4zsIMfbQj1Vyee8/4QG8MG+TB+N62JkxyeSthFN0u/3Kd/P/XzvpBg0J8Ckbp3+TdqaOZt/5uejyQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:09 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The code is assuming that the value of br_token.constraint was
initialized to zero when it wasn't.

While some compilers will ensure that, not all do, so it is better to
fix this explicitly than leave it to chance.

Fixes: CID 73749

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 bootstrap.conf                                          |  2 +-
 conf/Makefile.extra-dist                                |  1 +
 grub-core/lib/gnulib-patches/fix-uninit-structure.patch | 11 +++++++++++
 3 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 grub-core/lib/gnulib-patches/fix-uninit-structure.patch

diff --git a/bootstrap.conf b/bootstrap.conf
index 4c8c37c16..a7fc34eb3 100644
--- a/bootstrap.conf
+++ b/bootstrap.conf
@@ -79,7 +79,7 @@ cp -a INSTALL INSTALL.grub
 
 bootstrap_post_import_hook () {
   set -e
-  for patchname in fix-base64 fix-null-deref fix-unused-value fix-width no-abort; do
+  for patchname in fix-base64 fix-null-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
     patch -d grub-core/lib/gnulib -p2 \
       < "grub-core/lib/gnulib-patches/$patchname.patch"
   done
diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index 0d3b74e8e..d83cde427 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -30,6 +30,7 @@ EXTRA_DIST += grub-core/genemuinitheader.sh
 
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-base64.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-deref.patch
+EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/no-abort.patch
diff --git a/grub-core/lib/gnulib-patches/fix-uninit-structure.patch b/grub-core/lib/gnulib-patches/fix-uninit-structure.patch
new file mode 100644
index 000000000..7b4d9f67a
--- /dev/null
+++ b/grub-core/lib/gnulib-patches/fix-uninit-structure.patch
@@ -0,0 +1,11 @@
+--- a/lib/regcomp.c	2020-10-22 13:49:06.770168928 +0000
++++ b/lib/regcomp.c	2020-10-22 13:50:37.026528298 +0000
+@@ -3662,7 +3662,7 @@
+   Idx alloc = 0;
+ #endif /* not RE_ENABLE_I18N */
+   reg_errcode_t ret;
+-  re_token_t br_token;
++  re_token_t br_token = {0};
+   bin_tree_t *tree;
+ 
+   sbcset = (re_bitset_ptr_t) calloc (sizeof (bitset_t), 1);
-- 
2.11.0


