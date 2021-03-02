Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mc-0002F2-1k
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33000)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MW-000214-Q0
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:12 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53126)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MQ-0008Ni-LJ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:12 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx89X041326
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Z2ydWmqCQsEL0oOCoyYvs1GhhsR20cOcKms6XMXAh+E=;
 b=c48gfkNHu7SwN3u9jCYagPT8QAtAwmu4pBpYSD0bCX88SmJbPgmkgpTf3dSkOXNEFzpE
 JS/J/Yak1ONpkvhhSdde0SY1IINuBlVHLtcI0lZtFn44j5AEmvfTDresjIQnhIUcJIjb
 wNfOCYOVJGic72RXnouN0m9Fho03JDw0YSmJ8QocI+UDEWJfYMM+6O8kWCRD/ay/IPhw
 yVYm4aR1TTW76S79w1l9rLDP+yMj+573OnPUikKh2NXI2PmIgeIDGZB+zLhoOWsczjj9
 3ISoy5H0cdqM62pwLVAg+iUrnJ5ySLt9Gu6fAJDqvNRp/+szoeCVm7/r9UrQi1wqQrsQ nQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8qw6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:05 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14lf135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:05 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by aserp3030.oracle.com with ESMTP id 36yynpgn5q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=D2FQWbobzGE1Dr+YR4TJ1NIAsDN9eHb68eAi7G9rZ1sf/m+UkXfEm56uZanluhD+uu4ayrrIBP/RTZ4k5ttLhTiPCVqmYfSOqcAoQmXKnFYMqnAjJoWuGoHOIate5hpmqwfXhoXJhzVt2fkg35ORlC72r41/RSszxygC411fOre15kNCnjY6D6alKOAutu8vAlQ1IxwawL0+BHythTZ+XRtTD23BxqoSbSeYszUltRp5r77CDrTLWSUeHqsSR6knuUZTuXcQ/M+lu7Oo+N/CiB15tm5IKlyRu5FRfEhADGfUa4ciBCH+BU3h211p5x/Q7oQTZW4UZDkLHZiJby5nEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z2ydWmqCQsEL0oOCoyYvs1GhhsR20cOcKms6XMXAh+E=;
 b=PSkgZYCXK0HxSWXeF5ivBaHzj9lwo4GfM83GFrZRWQh/acOhvUjXn0LhKkoVqmIfiXccmj0vIru96WtD9XCgta2grk9AfEhl33Vrd+Yta2wn4pth6LgQV+Dm7wS/VLJj+mgXj5CrKew9xojPjQ6cXuWw2txqo/3qlXDbZQxSAnahc57HqjXRwDF28rghD/sF0ZtJORvzkFSr5hEmnXnwH/rYoi244B2Y10OM2fY48OzzFxAOtKxvNLR11uIcq+OZrYl8Q2H8DLG3lT1dbGHgeOGGX9f2CQIyzD5fyeaTBSXOQueJ4pcS45boi4l+ntInBk/v39nDNvLikYDpOuO3+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z2ydWmqCQsEL0oOCoyYvs1GhhsR20cOcKms6XMXAh+E=;
 b=Dqlw+ix/xIirRcvVRx7kNoLhVmLKPAfbMuBTgibnVsE8zw9LXkJNsws8X/vZ/J8pmQdx03ukDQw8BeamoPEWUMUGav4RkAXeORQL9YmIXJFJuF6twErcEg+p1nlgQxkvGL1oKVhUb42VpXUafcuEM5uBaL0kv/w7wqaelJxE8Dw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:01 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:01 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 027/117] gnulib/regcomp: Fix uninitialized re_token
Date: Tue,  2 Mar 2021 19:00:34 +0100
Message-Id: <20210302180204.23887-27-daniel.kiper@oracle.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6f34d908-ca41-4165-1243-08d8dda56b63
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB27235F506F3D6D47AAC8B600E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: QQmhyJixBnvq/esxEogTuCDlneBhiLjWJ6yKokdBju5MjH6PhwnLMCtTvrDDntIBu1v/+N3Q747Fx0K3l3tWevz0lWs0W2f+bpuG3A5b+Q4fYT6HiqKlmmxRbm9X1rbVPYx1npfXaG5vziGgvfP7wX8g6FtLOUHsbwEmZvgZjy4AvnuK/NzGouejP5r+gwPaA1Ubs9fT4UyTAZ3HXlFg3yXLggnv7pYxw8Toyv6C1M5yEJuT6rwfDe0DZjHqy3iIkkaWfSZNjuNP7dUFeMFYwu9jd+CZzxx8nPdcsEG/Ujb3t3Tu3pD/D1BjB/g/0zTN0iv3RXCaUajj+8eQGpZJJLrdZG63NR3Yk6oXDE0aYP1EtN3pnShztBc82MkeqkfzgFaReZ6PrH+hqqZCvGIFdY54BIKufa6R7VcD0sbIB5K0vD6NuYl5ti4gVkE4zL4Qw6qPMD1N53K9GgGDWuJOryBJoPzDahfhx3JuCZ/g1Zmo2nHOV4SD0MfZcbLjRSiZ9+niKoVnxlDM2BG01V0ZYQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(4001150100001)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ok7Mi0lRTj7p9EoEh9r7SyXliD4EmGTBF6oZNmFR6zDvfBF82iyejFeFDwKp?=
 =?us-ascii?Q?RRfkcBAl9HP/CI/O1+5wyWwZ2fzYmeDYGfKtiPAVQ4AnNcg5sNGwQnlQhga5?=
 =?us-ascii?Q?42T3ckBLx15hWWEtpCNdRJCSdd6hawqdA9nf85KuOc/e/hjHUpgHtzuLTXOM?=
 =?us-ascii?Q?H3p6eroLx6t9zRjeXIfW3oh0DNDOMcGblcYOrx76TJBLudodATN0cakH4dHx?=
 =?us-ascii?Q?KAw0RNElhP/Fce/xKa6hj2KhZNxM0bIIuXV/tWvkR5FFzAIcVgFFdNZsyxrP?=
 =?us-ascii?Q?7IjFZ52yZs0sAH3iH0nZ8wGlI+8uHvbLUyQttMFV3UYW4gupguia3IJR9/1+?=
 =?us-ascii?Q?kbBgvghUTQ5mVdjmrOU+onC6Wn/egYdOR5YznyEY+GkMWoKWS5lTowOX1qMa?=
 =?us-ascii?Q?MX/C9TewU7YKULnNPAYzrTKaRrpjwp82ze41nQ+/PP56eo6OUyUTZ3GfrXHk?=
 =?us-ascii?Q?1fj+UWO0G32GE1r7Ukaa9w8V2uC9jtVjIToIop7lWN5YH+RDvwq6Bczc8z2k?=
 =?us-ascii?Q?wl0Ky1MAgMwmzHZiU382UvRXU+c4+3/60zcvL4c4BCfL7ilucsKd4PuKHAxJ?=
 =?us-ascii?Q?jDnGwwfv3rxM4EVHEdT3xW6YUA8+A25deG5d5aytCq0jI9NexDH1o2P+UCjp?=
 =?us-ascii?Q?Mlxa9xN4+qESr7ko84/JDpdCchNoHg8z3oUOPtM8PSLGOzuxVptMcZdFHXEj?=
 =?us-ascii?Q?Vt1/oH1D2VEyAnkb5SAqFkToK5vcprRRNwNh0PwtFc9BUORK3DdL6JX94HZw?=
 =?us-ascii?Q?FdZmXxNNRl6K/Mg6aVQH7JoRenBuf4+M450cvtwuugvxrRrRujNnqRP5VicS?=
 =?us-ascii?Q?fNsGMX7R76RqARsaN7gyOuA7JEFnzXLgE8CRdqws9hAZYpob2hl6NUNc0s2V?=
 =?us-ascii?Q?tRI2dMJWEOdfvleMQQ3LmBiR+u9vxcOzzofSqZLEHhbEpADg7AxpMbvr/PR/?=
 =?us-ascii?Q?0BNRo2IGco5yMfrwOnQqN9/86MOhX9cGmQwTOn+JZMpP717/7UcZpYYbTGZ5?=
 =?us-ascii?Q?7kUmBQWk65DSR4KrnZGWC/o45Z/0DM+PCxK7uOmARrsCUD7gAbegvcb7WeH/?=
 =?us-ascii?Q?7P0+6hWhGLb3NocuUTirYkBn0tvJ3yFZWXFUWwS3eiJICdkB+XR+mwCSB6b3?=
 =?us-ascii?Q?q/Hva3Rcpv9mgMfsZMrt6oLWVJ/Mwf4GS9Zx5DjY3Djb5bj61OPfWdTl59cX?=
 =?us-ascii?Q?+QL68R0B5fZ6gciv4XuU8agm1dotV5uoXqoPqNrUL8p1jUv51hUK0nITtIXZ?=
 =?us-ascii?Q?vIwBC6gC2tUHnPCAQ4O9K2GOMGyHQJ9fzN6iXdDsVPv0Afd9CcnQqiw0lLuo?=
 =?us-ascii?Q?6fKz1+MB1AnmHUsZiNvUyMaP?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f34d908-ca41-4165-1243-08d8dda56b63
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:01.5331 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N7YOeg9qvoLE0zj9HHw/0C6yjoXKoJiAe4bcvAQ1rQAuTprdEBZZFZEThtou+rQGBp00PwOC2cREKkRugHdbuQ==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:13 -0000

From: Darren Kenny <darren.kenny@oracle.com>

This issue has been fixed in the latest version of gnulib, so to
maintain consistency, I've backported that change rather than doing
something different.

Fixes: CID 73828

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 bootstrap.conf                                            |  4 ++--
 conf/Makefile.extra-dist                                  |  1 +
 .../lib/gnulib-patches/fix-regcomp-uninit-token.patch     | 15 +++++++++++++++
 3 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch

diff --git a/bootstrap.conf b/bootstrap.conf
index 22feff5c0..6b043fc35 100644
--- a/bootstrap.conf
+++ b/bootstrap.conf
@@ -79,8 +79,8 @@ cp -a INSTALL INSTALL.grub
 
 bootstrap_post_import_hook () {
   set -e
-  for patchname in fix-base64 fix-null-deref fix-null-state-deref fix-regexec-null-deref \
-      fix-uninit-structure fix-unused-value fix-width no-abort; do
+  for patchname in fix-base64 fix-null-deref fix-null-state-deref fix-regcomp-uninit-token \
+      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
     patch -d grub-core/lib/gnulib -p2 \
       < "grub-core/lib/gnulib-patches/$patchname.patch"
   done
diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index c0ac65ec3..8f1485d52 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -31,6 +31,7 @@ EXTRA_DIST += grub-core/genemuinitheader.sh
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-base64.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-deref.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-state-deref.patch
+EXTRA_DIST += grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
diff --git a/grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch b/grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch
new file mode 100644
index 000000000..02e06315d
--- /dev/null
+++ b/grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch
@@ -0,0 +1,15 @@
+--- a/lib/regcomp.c	2020-11-24 17:06:08.159223858 +0000
++++ b/lib/regcomp.c	2020-11-24 17:06:15.630253923 +0000
+@@ -3808,11 +3808,7 @@
+ create_tree (re_dfa_t *dfa, bin_tree_t *left, bin_tree_t *right,
+ 	     re_token_type_t type)
+ {
+-  re_token_t t;
+-#if defined GCC_LINT || defined lint
+-  memset (&t, 0, sizeof t);
+-#endif
+-  t.type = type;
++  re_token_t t = { .type = type };
+   return create_token_tree (dfa, left, right, &t);
+ }
+ 
-- 
2.11.0


