Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mb-0002DF-DM
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33012)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MX-000228-4U
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:13 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40664)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MT-0008OB-BM
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:12 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwpaB176868
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=8f6pvsq5mgKqMiasa0EoWLebvpnYRyyD2wLcv0le69w=;
 b=mPDP0J1sUbpnyjQCj9OloX6y3q5qJumrATwFbhhlgFqwak7qbA9XerWAu3MixgArAP30
 qZyUwj+zzUrCCNE+JfmoEb3kasfMPuVq69jKqmCxqzF2NxmreYe+yyyQxPEfFQK3BbVC
 zeURip5qlxKwt/4mkFVxUZ5lctXiypYQM9y7uRXQ3sPtzbbzZSxEx8nnUAqJ/v+erxKv
 O9bwFYdKIvFMKcoOuwbiI1wvds8R9sNygg7+6SlQDuthiQWqLsqFtziWwxPm0V3aTOfB
 Yc4wm+AF9OjUWTEFhRQX9m1yIUfz7WJXMefoss3NXqPfo/GecK/6ZsoPq7ukRGI/hkkG OA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqn0jsv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:08 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14lk135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:07 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by aserp3030.oracle.com with ESMTP id 36yynpgn5q-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=c0w/wSwavNxPB96JL1msOTiARbsAxkHbg5GeeS+hIilVkiJ3zk8YWrnWf6CKRp+oosUwlDQNAHW4RtpaDCUbYa2EO/cYAGKiI8CyzGEPtsKniV40wcKU6VyeW81miL4t0cPbBXwEE8RwaP8Xjq7Vsn7EAz+rHgi5QMAwb54F8iS+UKqof2WUrKSux4YYvqQp4NgIF5TO9QRB31okfAU9xl7SQ6UEcSXXh2x8JkXSH08Ue5VI/jjDskrxV5r5Bam5vjgKvJlYMzapxnoexJHd90aWttJ/xIlPEWEbyAJfWPNv3t6+tW77+Ko6QJdgc9DerQmoD/q+A+Lphva+HIYpYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8f6pvsq5mgKqMiasa0EoWLebvpnYRyyD2wLcv0le69w=;
 b=YSURKDC2vQcKo9LmtG/rjuwny47bYKbYWraUdcJ2ccogLLo+5OQUQoDUY7Wo7IwWwC7CVh9sfl7i4jkl5huiGQFo8us8Hu1wUOE5Uawmf6Xm9/NfqRphx+WeteHbtmKvZquFTQvDf7XgoCaEOZH+VaJ+Kvwthx3N1z2YVXeVR6r784gsJ0tb1/pf46nox28dg2x9ySjf7+BNs2UQiAu2ZMqVFa+K05WfiuyOorGGynSmWqN06nblNdo7PwxUPyTPWBIkl3DmgYVzzFcy1m8G4u/EQ6ryO6wwus3HwTlpXrr8H3ToQ5MYFcaEFsSDYjEOAbo4qN8VQMEV2d6Lq6U+TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8f6pvsq5mgKqMiasa0EoWLebvpnYRyyD2wLcv0le69w=;
 b=GGsC/tPGlfnJhFOa/gzAr9SzvM5Ent4t24kgapVKyIIzYvwfOjtCl7imeHlVTWgJ8vg4N4/2b3aAXbDqQVWJffGHnIaFnkYof+WIqCH+P+lwab/ltWBVVjDkZQBPlVwr3/BSt/W53P+vQ7i0gxI97O4ir2o2Hycuxw14IEcZ/hA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:04 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:04 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 029/117] zstd: Initialize seq_t structure fully
Date: Tue,  2 Mar 2021 19:00:36 +0100
Message-Id: <20210302180204.23887-29-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:02 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b2b458f0-ca71-4f9b-4d5a-08d8dda56c68
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB272392976E1CC247C596E60FE3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: cRFah/Jpbmdl6wA+B2Co0EaY6qgAd77AdwD9xBh79/r0QpKyVzGTy81QYrj3Vvi4T4AxBnW2oB4wqG6cvtpV+Gd1XuXhgKw6W7Uzxh0NOANvSVtu8sxhy9eWj9/7RC5XdX42Fwu4PvSTfxfHs94mYlb3ABVMcELo9fyDneOifUGdxNukoyIbhIK+47nAWm2WIlA41TXVo48AQia/kHAQqLPXgBit5gdAYDJjKMMRTGe561OsENMPzpGhCNmUN7nzyK6ItbOuv+AaoYRbnU12C4Bqi4te+ISFJgv7KVrFfZAB06iDro2wQLI004eiii4ihNpIN1qaaw1iIdYm/j+pW8Vz4wzDV4l7CbfA6OxNN5KBNvQRvSDkWecnAxxbDKwXG15JhIR5gm7584o2oBmsjQ/fBY5cpuHBN7sfYNPb/IHNeyjlrDqMayJEPECMUidmGJ4uih58cVa6MAX54dp5cY1lv6SaDMIfaLEdKqB8H6dPL0Bd+lv8xd2SFmuIgcdPmYbhhPOzzzL2G8bcvoRnFg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(19627235002)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?O2k8+8OiHBOQLP/fAU+l/AMBeOR5e+jX4cuUvaB8PiPywRrGLef8vkZg5mI9?=
 =?us-ascii?Q?7dvPHmcX16Aplhoug6PQTlQrbVf3VTi4VEtjGLAggu0dHn0OND2qEcXT/P4b?=
 =?us-ascii?Q?Wde3+bxz0zTjRmTtImir7L0QlfQiy7T74PPK2P8FBPSLTjmFqwMRlFcua6Np?=
 =?us-ascii?Q?3fF7tNLohBejmcQvzrAHYviXZ0Cn3hPcpbgBeqjltBZWp18OGk3GRgtdbsVe?=
 =?us-ascii?Q?ch1i4rmKZ12B16szik7cAvTBYOq7J79S1sCHIxSbf8kOG96AgAzQ9sG8sNpV?=
 =?us-ascii?Q?hckshPLEMnxmNPxgr09oruZy/F+2jk9qZiyaTScj5xTL1qGyvgR3ERcPkYiR?=
 =?us-ascii?Q?m4GQU651WhureV1eczOpwMm0vKCpNWFX9/pAJmPtfF0yFseJT4alUAbTFe/9?=
 =?us-ascii?Q?w40g/HbOqavxLx4AmcVvsz+VmD2aVyA2VYm5n6YmqiUadfwYhyv0s/uafkv0?=
 =?us-ascii?Q?oSLqs7a2YOIwjz72fPP7mVw93V9sqJFV8wh+SJhJF231LICWssB17/FgvF4y?=
 =?us-ascii?Q?JnX06nrgv5F1bochrDUNNpAl4e5OYgO7EIzb+juvWZ1vJKJR7dA7mkngxM0Y?=
 =?us-ascii?Q?4P5HdAHikMMwV+QLik1iMunstjitc0A1kGKqSTFDXMJ1RpHI5znIR83Lyq9E?=
 =?us-ascii?Q?e2Q14uI5yuXoAU7IVap+fMnWSwBdWvNCEKWNmiNK+nSPavgu/QD8kiAsa/Tv?=
 =?us-ascii?Q?seK9Wx07mgILoJj/O3lT/sLazyOvhjSJUmqrKMp84Mdgg9yTPzrtJkSPD7q5?=
 =?us-ascii?Q?U+Pl/7P3bTpOqFE6rL4HvmWAP1xbmi8i58CK80msd0yscDevmg2NnuMaHo4E?=
 =?us-ascii?Q?62+ByZpds+n46RIxl8d11buDsD9w2LJDaciOicFjjYJqWGRGUNnhNKtmFKMH?=
 =?us-ascii?Q?rDFw/jMbpYs9M8EVS0wBXh+iWkvbTlAmSGIxyHQZ1iI6cs/5HH4xdR3QGU/o?=
 =?us-ascii?Q?HKGywrKAXyrslhT2bhhbMm4+G/97KxVQBkw+M+34aj+uqNT41JrIxTuBeTxE?=
 =?us-ascii?Q?OiR7NMAl/4tOtiLDgQVjWbXIrsObD+1Qwxt7jicjZmmZ78gOB4HGjM7GMuiG?=
 =?us-ascii?Q?ghYo5dfPSMG076c/8bhfJrbabsvJPgS6b6bnVvX2KgiOfIjEZu7ywMbaWbnC?=
 =?us-ascii?Q?U4hS0kZKaV3SuxP1K37gEanO3dDWjvZjYUCziNU4p1SEJD2so1msoWziXDRS?=
 =?us-ascii?Q?0yseHCyanvdKxHxwDTmJehrC5Oru3h6CHYn+vHinMtoAeG83UDtmtE07r2Lw?=
 =?us-ascii?Q?7EnWCyyQH+NZDPOgeXk54BdbAa8vV3C1diliaPIvndodvldzSguSFkYagbAB?=
 =?us-ascii?Q?OsewkczgZjaGkJmM3ac8G+iH?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2b458f0-ca71-4f9b-4d5a-08d8dda56c68
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:03.3181 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lrvDJ7g0fam14ZzTZMx+oBdw34OibC4+0lP5woHbWa6YGxN5nqLDJ0W5TSCDy9diHAjCM8fhD0gzgs7s8d7YyQ==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:13 -0000

From: Darren Kenny <darren.kenny@oracle.com>

While many compilers will initialize this to zero, not all will, so it
is better to be sure that fields not being explicitly set are at known
values, and there is code that checks this fields value elsewhere in the
code.

Fixes: CID 292440

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/lib/zstd/zstd_decompress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/lib/zstd/zstd_decompress.c b/grub-core/lib/zstd/zstd_decompress.c
index 711b5b6d7..e4b5670c2 100644
--- a/grub-core/lib/zstd/zstd_decompress.c
+++ b/grub-core/lib/zstd/zstd_decompress.c
@@ -1325,7 +1325,7 @@ typedef enum { ZSTD_lo_isRegularOffset, ZSTD_lo_isLongOffset=1 } ZSTD_longOffset
 FORCE_INLINE_TEMPLATE seq_t
 ZSTD_decodeSequence(seqState_t* seqState, const ZSTD_longOffset_e longOffsets)
 {
-    seq_t seq;
+    seq_t seq = {0};
     U32 const llBits = seqState->stateLL.table[seqState->stateLL.state].nbAdditionalBits;
     U32 const mlBits = seqState->stateML.table[seqState->stateML.state].nbAdditionalBits;
     U32 const ofBits = seqState->stateOffb.table[seqState->stateOffb.state].nbAdditionalBits;
-- 
2.11.0


