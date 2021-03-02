Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ok-0006JV-OR
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34336)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oe-0006Ac-19
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:24 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54078)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0000Ej-2M
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:23 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx5Ir040632
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=wcCEoAnm2iTrCgTvLdqj9f5P0x0G+dQ/+YvmCBOksnE=;
 b=e34ZfEFPl4ZCTxfuJ0SW9qbHRqbUy2PJYBQ0Mfwv7D68r/RNRHDgl4/QF+cQFkwA/U8V
 OotWhn85bVgyFL4n2GMwW3T/AdKg3h4RIxzbvnU+3pA51lQdnCN49432LefCyl8IeUbZ
 WxGdDt9508DhQhATzcwPIgmPDtz/zofZzd6F6HFDxFLtA9dFqfTkvcAU6Rt/XklgfVPP
 VWknmpANixcImSXPdnN2P3BG0XZP0oyGhDU6Odnv/RIRtc0KmUosaQ7XavD/17VuE+3c
 QJb66qrONgcZCuFcCY/hXEVgfGftqD3U/JkwwvCzzM2o/jA5UpRtQ0IkGmdOnyhvACya yQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r2q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:04 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRf067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:03 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PCRwN/svR7+2ZBjN58rXMasA+nkEX2HTOOkJupNZ+M8CQUkRK2podBlRQF5OjHMbMYrrFEJ59CY4ibz5a2ZqzOHpZZ8h/NtR+NglniSEYggDj7kAgulhFP12HB6L5n4BAhao6WmC/vBb/mkgw+OXvk+xNgOfFTkfcHyG0vxtsZ1U88CVU2DUAAew0/ykz1WblXCZa4iOPmYkQGKh2ogHQVtQu5SBbU8Rc/QVk5/MaBvenmZSJ5zILXJS7WT3ox5wLGzmL2Rw7268YiQEKJ3ze/CPXjowP4vZubBfh8ElEOO8tk+pZ9x534Aykq3+QifFuuXwigwt1nVh/RfZmuFwjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wcCEoAnm2iTrCgTvLdqj9f5P0x0G+dQ/+YvmCBOksnE=;
 b=j+m/+HBc/6jwAtKYHQO3g1M+cl5a4s0MEGK2KiuEUjp4uMv3LOmKcbnW/aA+TYBJc+2JahyJi1rrdoy+85dawC6Th/rPT1LvLmW4A1nXixP2IuKwj7aJQKrXGkb07csUUBE52Er+xoZsQm4j10Yb3i9xkE6QU0O52q7HG48fscwTCR4X4p3p0NuLKMWX9tth6rIntIdfPZOC7nyPYtaiw+Vzpodo8T8OHA7Q1Ex1/I41jbdm9O7KNVyoe8gvvdrJDXjQ1XR5AhhwL493SFXrFUCznmA818cV8MWnvYhF7q/DcqIReyXrf8w1Wx5NJx2c0OoNh77HOIu4ZmQ5AYaFvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wcCEoAnm2iTrCgTvLdqj9f5P0x0G+dQ/+YvmCBOksnE=;
 b=KlbQys1OV1osYF+bVStKEwqzyPmeOq0TTNk3Y837bVGkKKL8PxT+JL7nND56E+qv0lqSbfo5I6R5ofpDVe9ZW6RgP4Z4vCRZX9OmWDWiDyuexRVObITT702xpFpkuAhisBzMzmHS6F8FgXrRReQuMH0cxLJzV6clXebfo6vi4Gc=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:04:59 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:59 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 085/117] io/gzio: Zero gzio->tl/td in
 init_dynamic_block() if huft_build() fails
Date: Tue,  2 Mar 2021 19:01:32 +0100
Message-Id: <20210302180204.23887-85-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:52 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a2886b3c-cc20-4189-bae6-08d8dda58a63
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5094C9F86C0137AAF7227B55E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1227;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GsBCPnUxWnMQEqQS/hrMbVyg/buIHhbIN+58WYtGcNpspRrM1xuE7jYHgPAdTeN8fDgTtBe+ZwBY24Dog3ichV6CFOceXcHi9GXovxkesWxf4Fd5yQI8xrHB3w9364EeksoJbC91VxAmLMzh/5eCYl50KrPKOF4t4Z4kQ/ZT1gQD0oUfw+mQjUZ8Ez05Z35Ptnqcwp3r6aPNF+C5u4/RaIQXEg4tfxONrIxjdCjzzuhF6b+IHZSvurCkr/s35DemS/UK33648H1/W1tbZS5XGlo1DmVk0Y4IvU107BVWR5BDwifmNLPB8KzPXJ+DO//+XbHgm8/nkECWNlWvRsd57aVc0ltteRE2mOTeCTkDbwd4mydPHXu4sss/5D2xAJ1yOcpoSNIH5simRnWt7k2rBH/ov9JyIE8e1U7CMBhXhgWCnwvDIDdVw6sEkb49WG18qHfVbfBoTZ1cjry40OKWhkT04rNHAtK58PXWGhHowH/2EOI6QqYd67zpdY1odnAWwO1O8wDK9KU8Psc1K9yF7w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?/aQlTsbP5SG2rxKCkDyBsm08arDyT03m3fx+SjMV4GUg2GuLXCoWBtQKFs2V?=
 =?us-ascii?Q?lwlES/0fJ09JQzPlpG0UlFK4jKKGhjpb1bM0YD4xQruJtGo55dlZ+WJAlnTs?=
 =?us-ascii?Q?DGBGX1Ng5ogrLV6A6ZntdaMLR0XAso844a0T+BKlhVY0f+9GyjRnjSOBrBaw?=
 =?us-ascii?Q?4sLBEG8cKgoFloZVHlO44uZnT7WOD0mFJrMBh6yeVH0ScOtPcIj67sDAvFaV?=
 =?us-ascii?Q?p82z5eu8euficFTpKefOS5UWKYdPDL7wT2UbNnBgU3Mq3Bu9l/wTDrkbxC/F?=
 =?us-ascii?Q?oeysg3kGc0Fq7vmt2Gfev5DMAhd4O2r1HgbRWXcRGBKlyLfhkpa57nFYD5Ka?=
 =?us-ascii?Q?/JFL07kN5VyPid6J1IlwcmOO/NNT5x7l2t3zTR8kRqkeV+EqP/x7gb0HQr3b?=
 =?us-ascii?Q?xplYy/9j/UzUfYvFwArh8IRTZZYf+np1Nw2ZZ/zVYDACq5snox5s7xYdSw3m?=
 =?us-ascii?Q?Av2UTY7YXQ0wCAeiDtbo/ux+nOq4Jdt9IfVQQsYDDR/oELs8wcDmhLs74/mi?=
 =?us-ascii?Q?rnGxg0/+254J3pzu9uC4/VlWYLl4CHgiNHTF9NGH5TYPcGE24LUDkUH3RKE3?=
 =?us-ascii?Q?bRQPRxt6U/yAQ/QwCzeDmIm+v2tT67thS/pybUS4uRbtArQVSUfZTpkBnWQv?=
 =?us-ascii?Q?r4i/hF4U+bZy8WykNQuA7R8aQSnIQ6e1rm27yYaEFjezeSv/KbNVIHPbeD/Y?=
 =?us-ascii?Q?y21lGZmeEj65rKwOC7Tbdcr3K7gEBwgEK6f/uRdZwn+a70hPD602lurn5wOm?=
 =?us-ascii?Q?TqPD2/EtX5cnPW9bT9o6RkaJUKnzLOs2b7UUA607poVHyA/bF0jbOf9h6679?=
 =?us-ascii?Q?5xZPaBBEvkMHOKuV0NbUNQWzjriOHsncGYNBdbSHapVC9eBZcFG9bTv9rMCO?=
 =?us-ascii?Q?RwQglZlaAWWox6QUfgi2bbxOb6C/GXQP3UCjSycCEgmQXXhy6/VnDukFSPvO?=
 =?us-ascii?Q?t5byyNdrI8oZ55HQ2jeoNtTOMi7kqVIvazF6CZ+K1lvTYNMHikN760bCoZ3I?=
 =?us-ascii?Q?2I7s2ys9PQebTlZRPqwn9vukCQxR4GieLNEFDPSos3jZEb8Y8/H99c058E9J?=
 =?us-ascii?Q?tXoZwKnC8dlV/CW1KsNrZtPkx1x6YkXxYh3PFjxxRw4ZwiH4VUBMISo1bNbg?=
 =?us-ascii?Q?gFGZFONopPnMNLNPNyN+BSeP7JArlUAADjuQmeNNCklEDlvmz/UAfnLAAA3y?=
 =?us-ascii?Q?OhDuqf0RTd7ru6vTd7bZtHIb3ov7rCnx64A/W5a0rhUnEU5M1gfEdQDxqqle?=
 =?us-ascii?Q?SQxSJRZF/uBEeM+i7i8imvO9BBbGTtBLx1lQs1Dn9TOsLnGMhoUoG4s3Vxv9?=
 =?us-ascii?Q?mnsrUCn6pRGiiv36tIKaQUnU?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2886b3c-cc20-4189-bae6-08d8dda58a63
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:53.6297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AZqia8CTQqhOBh7e+zxBQWiHSR8G+JzsXwNlkIaUxlrbMLizMcq5tZMbUU1gujrHprZREP4PcyeSr3Zec9EcmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5094
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:24 -0000

From: Daniel Axtens <dja@axtens.net>

If huft_build() fails, gzio->tl or gzio->td could contain pointers that
are no longer valid. Zero them out.

This prevents a double free when grub_gzio_close() comes through and
attempts to free them again.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/io/gzio.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 19adebeed..aea86a0a9 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -1010,6 +1010,7 @@ init_dynamic_block (grub_gzio_t gzio)
   gzio->bl = lbits;
   if (huft_build (ll, nl, 257, cplens, cplext, &gzio->tl, &gzio->bl) != 0)
     {
+      gzio->tl = 0;
       grub_error (GRUB_ERR_BAD_COMPRESSED_DATA,
 		  "failed in building a Huffman code table");
       return;
@@ -1019,6 +1020,7 @@ init_dynamic_block (grub_gzio_t gzio)
     {
       huft_free (gzio->tl);
       gzio->tl = 0;
+      gzio->td = 0;
       grub_error (GRUB_ERR_BAD_COMPRESSED_DATA,
 		  "failed in building a Huffman code table");
       return;
-- 
2.11.0


