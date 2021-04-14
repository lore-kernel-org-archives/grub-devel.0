Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWhld-00062X-NP
	for mharc-grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33626)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlb-00060v-25
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:24 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:47744)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlW-0007if-0M
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:22 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFZDjK080126;
 Wed, 14 Apr 2021 15:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=rzzpS1Mu1N2+1DsMXdkgMl9ORL+SZfkL+NmiImJvpfo=;
 b=Y+3EDaLXGvCjPLkv6i0PsFNvPNRqZxH1Z0BfJgD7tqKkrNi9J9BhAKxblAWlAI9x7sMO
 QoNH8DCfSJBimqlX233QnJUoHojBP6u/EHlkzrtYE9q5frhU4ZsmoXWb1s8VCVokzyos
 8vSJdSQptFP5FPRpLEty0ki1itcPYedkBLImdTKeVReEU5Pwgf9Zqiy7Rh8TY1hXsydw
 XXpkoDLpiOYXpDNtDHmmNG/ufpnzsaPWBXLdWOxJSC1psCrEzDCOxDRfZfMia6waBgg6
 OGqR3/Iu2uGjaYsUYsi7xlpl3IEx10g3sjGuD3XR4tRdCmTb9oc8jm51+gjwcZw/Yd/q 9Q== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2120.oracle.com with ESMTP id 37u4nnjwaf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:09 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFZi2t088450;
 Wed, 14 Apr 2021 15:49:08 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2169.outbound.protection.outlook.com [104.47.55.169])
 by aserp3020.oracle.com with ESMTP id 37unx1gtpj-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=agDXoj8IGcHkNukTu7y1Xd5oK2dN8qR1EFdVsd+j2Yd0DYpGKP6sBszZEpZrgNY1SmWqQSZX7ko1KSkVHQH7ecX0SI/puERklf/BvYMCeQhCKzEQpnVRyKuUnOQnoU0KuSMBUoghg4mcvXlmM0p9n/qYSju7jf2tWMV+CcTJ3EYSsMnKLRenCQCAdwtyQZa/owQ17gQHUmStWxwRTrxE0+m87B1gxxUWwp8SsM63UO05LIAh3ycQMjVWWks3WSapC0rJ7ss68f/m09OBBNfxCLgPmmTTCali5S19zjYFTCF4RTBwlWBZv5AQ2944o4RA2ibPouEIGlCtAWsDoNI2cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rzzpS1Mu1N2+1DsMXdkgMl9ORL+SZfkL+NmiImJvpfo=;
 b=XHQeprs9bAfLlWcH2pJDAuCUloHbqCgCO23D1xiYs1HRLejVafooAmaWo7BDuZZ51RCIYXScifiUqYNCeFiuSx3bu0dCPI9Dwau2xm5xAOoqabhqC3z4Wme6EFEUGQXFVOgmfn0by+KvCq2Uj+xoX8WESqmGIf0/qXmtiNnEPvakY0qidp5V6kf/d1koFnS5LInwPCFd4Lbd1/HaQy8T7RBm2G0uW0Li6T4C/afkOzZLuN4ZlYydbzuLSUKee1XicYrBgaQpHs3n1/fPXghMArzZ5SKMAwduQPXw/SOmquG3k/ELXXVXDRw4hwpnp37KKuwSyxP2XsWRjf39dWbS9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rzzpS1Mu1N2+1DsMXdkgMl9ORL+SZfkL+NmiImJvpfo=;
 b=TKdVNNXpGPI1lAw+EtesV5Px8+TUT9LCZEfWB8yq8Q8wOuNBR/+neX2eT+LoT/ZhqcoII0XC3PesqBGLoayRZY7wdKgel9OVxNwa7vn6skblyggM3pizldlubhg9OBlKYdXCPUi93tI18pdiW7WSeKDWme/HYYrAk6Quri++ZzA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5319.namprd10.prod.outlook.com
 (2603:10b6:408:129::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4020.18; Wed, 14 Apr
 2021 15:49:07 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4020.022; Wed, 14 Apr 2021
 15:49:07 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: javierm@redhat.com, phcoder@gmail.com
Subject: [PATCH 2.06 RELEASE 3/3] term/terminfo: Fix the terminfo command help
 and documentation
Date: Wed, 14 Apr 2021 17:48:13 +0200
Message-Id: <20210414154813.11103-4-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210414154813.11103-1-daniel.kiper@oracle.com>
References: <20210414154813.11103-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0101.eurprd04.prod.outlook.com
 (2603:10a6:20b:31e::16) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0101.eurprd04.prod.outlook.com (2603:10a6:20b:31e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4042.16 via Frontend
 Transport; Wed, 14 Apr 2021 15:49:06 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 14015054-735d-4007-256d-08d8ff5cd62a
X-MS-TrafficTypeDiagnostic: BN0PR10MB5319:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5319766B02B2FEB6D78F81EDE34E9@BN0PR10MB5319.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: K8oKy/7rIXrOMkiSLaLc1coArdUBhUOiMmGcoh/VUTwPk9R50qeoUp+w2Q91jz84kXr0R/VVwr88bKznRpdOZ4LBpI1UVcVduhhCYQbWRonCLTW/FNxgwkKMDHqTumuOKyzUHwgZ194zycq+lEKp+tj4/kNdeERLfNebCU8ggicvB6eYRdotUiBXMip8O4RwwZCd1KOHRJi5DaH1kz3Kj8AWuGF75Irw8nfcOb0alNTCbH9OiYXUwqopOhtI+NjfIpC/Cn0zoFAFazt7w1nVN6jWr0eRtgQOIKbJDwRTh949urB8Bm1oafrJM9a78jFhf4UlPsi3U67/CF2mfzHqUvHtrFRg+LcXfqApQlZhZSCoIn/pCu5InC83zqUbBzHZm5SyIQ/SwJbBZ5fofYtY9VAvBefYh6H/i+uTQmlJStxootn6yLcQcAq0w8YngLMkVBdSBnKmYoTYYOPQQhZxJzus3Xv75DEjhhUpEJRBVbiPD0iGmW9PZSoVHtybh2SCM+WMfBs5kVutTJ4u9lLNQSGxv3YsbZ0PGkvhbgA8ca+L70Cd6kPkWVwpPC0Uut5abYgCSuGH76jEptFr4i5HRIfBMUv07AdiWuv8q4Y9sRehFITse5PufqfQ6fvUKyqNRShdmnJRiUwSdDAv7neQSw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(396003)(136003)(366004)(39860400002)(346002)(2906002)(52116002)(5660300002)(44832011)(16526019)(8936002)(1076003)(83380400001)(186003)(86362001)(4326008)(6512007)(6486002)(66556008)(6666004)(26005)(36756003)(38350700002)(38100700002)(478600001)(8676002)(6916009)(956004)(66476007)(2616005)(316002)(6506007)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?F0aWtnAxN50/KNIGXwTsS12RingXya+yO5d82PBpCRGswQYepif7VW3pGOOS?=
 =?us-ascii?Q?U6A1KFKbAHm5SCENL1xezV3C+nYEokZ0J+NIvu8rD1ZOOBEdNRX5YhPPk5Dt?=
 =?us-ascii?Q?h7iP4OTUPAIwFBL7LXJq5t80DSTfmdKN7wX2C092Rvy8+KvW45HDIDFBvKsQ?=
 =?us-ascii?Q?pCKAwBzqMc51KnUX6rdAIiOWrRaDUEskzxqQCUrpvx5fgCwSiWbTFdirWBMP?=
 =?us-ascii?Q?BI88a5TlPy80OrqbvC4Gkcpr+sQipUwQcKWOowg6LUIyzlSQBXje0p7GjN6L?=
 =?us-ascii?Q?QgPn4kE5gunp+m8wBVfmExdn1f58RiUEWAPzdvFJPk7FZ5UQb0xp+vijvIqX?=
 =?us-ascii?Q?pGc/6ij3f1WEbj/RquoTlkOh/fM+UXt9pv0Dps8f8xrCZO+bcpZ6Rf8eGrD7?=
 =?us-ascii?Q?cleTJ3uqmWyMRSyALaohqyYk4QJ7pjqeuzsm5Q2ZhnfkQ+PfyoNPVqGNqlos?=
 =?us-ascii?Q?ABOiYx9feQWmKFoFT790yqxYz5EzYBzAhee45oXMD+5xK/RfvZe5cF8EiRZt?=
 =?us-ascii?Q?+cCSlAjDB74gUHbmiLGve7lVtf+CVa0MKYXxF2wylLdb/uXTYEQmwJXkme4O?=
 =?us-ascii?Q?piCRIuOxpY6Zcr1C40pNGfOhOUSpVi256c5D6gYfranKLa+GoYrtUsirMqwp?=
 =?us-ascii?Q?BD0ujQ6jUDihXB/pkTsPQSnUiueFx2PTaZ1xX5+YME9IVenybIVfpxLfpZgH?=
 =?us-ascii?Q?E6aQJi9ot/vk3G65p1XpE95WHtc7RBWMnMRRVc30wt7n+bMEEREX2Nk0eFtc?=
 =?us-ascii?Q?OIMsskxhY39c5ukcoLF40PkOau9XdlLCb4WBKeKIp0gXlXSdZaPlCbyTC2T/?=
 =?us-ascii?Q?hbN7QNq8Mbzlyl53AeNix82RW8QxRfTyqKXdQGLMmr45Zd+b89He7q4sqF2y?=
 =?us-ascii?Q?lLNBcfNBbYl6eorr12iFUzxbxTjT38EOjal7ivxXzO4/1pavnN9LpMlHr0bT?=
 =?us-ascii?Q?RX0OM1P17Ki+5RdsSFTORkTDJEoucbFFDTgtdLqzBe/APJZuorMjnQ+KG9wG?=
 =?us-ascii?Q?ZIzxJNBl7LQeMZOrc2wvAQNFVY7sySdhqnJx65qnVY2M4seknpk9HJnCSddA?=
 =?us-ascii?Q?VOjJqdPJewp9SSnKBssfVvcSCIi1etL/C8LNJ2iLr1kff/2hrre6mQE1BTuk?=
 =?us-ascii?Q?aPqBF8PunkD7OYbcJrAha8iK0jmFPGN0yxnypOga/FhEcOzbaCOMv6qYARbg?=
 =?us-ascii?Q?qP0li0IMq1azQtIRAg8ldvuKJedtsr6vbUEDKkLehr7Q1yVU7K5VVe9QKLwX?=
 =?us-ascii?Q?7JHPYm2bzYazYQ15Kfi98tDJ2+FLF0QtwAYRhDJhIm1tiI1IwQBZLepMd5wU?=
 =?us-ascii?Q?j2bHlhAVzuu/4hj8JKSS7MaM?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14015054-735d-4007-256d-08d8ff5cd62a
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Apr 2021 15:49:06.9774 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bmsZ1ive5+FATtlSej7YHaLC3C2pWpx89QGEHiIgrGf6pmjR+BjoL6DuEqhzIuu7EximjznuIof+99mU92D0lQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5319
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 mlxscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104140104
X-Proofpoint-ORIG-GUID: VsNytxLtUw5W4Qo7j5o_RwDwcfATG6UK
X-Proofpoint-GUID: VsNytxLtUw5W4Qo7j5o_RwDwcfATG6UK
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0
 phishscore=0 suspectscore=0 mlxlogscore=999 priorityscore=1501
 clxscore=1015 lowpriorityscore=0 spamscore=0 impostorscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104140104
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 14 Apr 2021 15:49:24 -0000

Additionally, fix the terminfo spelling mistake in
the GRUB development documentation.

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub-dev.texi        | 2 +-
 docs/grub.texi            | 4 +++-
 grub-core/term/terminfo.c | 4 ++--
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index a834b3a9c..6c629a23e 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -820,7 +820,7 @@ Of video is loongson (kern/mips/loongson/init.c). Note that terminfo has
 to be inited in 2 stages: one before (to get at least rudimentary console
 as early as possible) and another after the heap (to get full-featured console).
 For the input there are string of keys, terminfo and direct hardware. For string
-of keys look at i386-pc (same files), for termino ieee1275 (same files) and for
+of keys look at i386-pc (same files), for terminfo ieee1275 (same files) and for
 hardware loongson (kern/mips/loongson/init.c and term/at_keyboard.c).
 
 For the timer you'll need to call grub_install_get_time_ms (...) with as sole
diff --git a/docs/grub.texi b/docs/grub.texi
index e2c58415a..f8b4b3b21 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -3934,7 +3934,7 @@ names active.
 @node terminfo
 @subsection terminfo
 
-@deffn Command terminfo [-a|-u|-v] [term]
+@deffn Command terminfo [@option{-a}|@option{-u}|@option{-v}] [@option{-g WxH}] [term] [type]
 Define the capabilities of your terminal by giving the name of an entry in
 the terminfo database, which should correspond roughly to a @samp{TERM}
 environment variable in Unix.
@@ -3951,6 +3951,8 @@ specifies logically-ordered UTF-8; and @option{-v} specifies
 emulator without bidirectional text support will display right-to-left text
 in the proper order; this is not really proper UTF-8, but a workaround).
 
+The @option{-g} (@option{--geometry}) can be used to specify terminal geometry.
+
 If no option or terminal type is specified, the current terminal type is
 printed.
 @end deffn
diff --git a/grub-core/term/terminfo.c b/grub-core/term/terminfo.c
index cd7200803..85ecf06b4 100644
--- a/grub-core/term/terminfo.c
+++ b/grub-core/term/terminfo.c
@@ -785,8 +785,8 @@ static grub_extcmd_t cmd;
 GRUB_MOD_INIT(terminfo)
 {
   cmd = grub_register_extcmd ("terminfo", grub_cmd_terminfo, 0,
-			      N_("[[-a|-u|-v] [-g WxH] TERM [TYPE]]"),
-			      N_("Set terminfo type of TERM  to TYPE.\n"),
+			      N_("[[-a|-u|-v] [-g WxH] [TERM] [TYPE]]"),
+			      N_("Set terminfo type of TERM to TYPE.\n"),
 			      options);
 }
 
-- 
2.11.0


