Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfNzu-0000Hp-JI
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzs-0000Eh-Ga
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:16 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:14020)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzp-0002YK-Vq
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:16 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19QDxIY8017058
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=gA7QMsUSl4/XtUkhFbyA05l2/1nP77dElLPCuIe8Fps=;
 b=1Ia+P9oz4BKFxdxvLhqSXimDeVl4mzu+CGZFT1/Qjh1Mybq21RpZ2/i+TtZXYJQnt5Pc
 rVBQQ3zxs9bza5jlSi4r9cV79RhL9zD+W1AaqrlZRElIorKilEtrHWT6ripakVMQpgKV
 iIFvf/hNqGx70hMabVukAxv8IqtjlsOoVVYLz0CdIuWjlBIn1H9BrQaeGUhAFIuqDbKY
 8rBEOdZARcnP9SaHXzegfMbqTncDubTqLQxbIRtxBDGKUXh6MwyHu4HKNVJBsuzzwyCs
 WclO1IYTkxuebNWs4akQZxFoux4BF+ppEHxR4532zeObDjkS+tjUtthOkzTVFvRlbECy Hw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bx4g1494f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:04:07 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19QEjvH4008833
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:18 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2103.outbound.protection.outlook.com [104.47.70.103])
 by userp3030.oracle.com with ESMTP id 3bx4h0pqu2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=X4SlJLg7MVOXB2vo3oumDEreRT3nV0uNM+grb/SMJ8lPDD34fjz/N5awa+cgd2uCV68zm51mprMNwxlDbSsu3RUDTTydlpDvsrin1MdnDZGIfIbXcrABigc1i52AebrlRwMzmGQeHr8HYBdWVOLdmBtNmBiJcksGkerBxuYa0jOB/a2xpsAmSu8ZHyOyUd5WF70yUP7xwn8EDY7WP/Lq6J0XkfOK1va6RZxdxAmWAAh+I9A9P2eY5zEDV4Xtwe3LBHGqir/qL8DpLclqPG7DTFcbP85chqy777MCdlRwpt4sgmAS2UDbOtrN3TcMbG7+w62djRFsghPfxzUvH7RsNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gA7QMsUSl4/XtUkhFbyA05l2/1nP77dElLPCuIe8Fps=;
 b=IHB6JPMy+YQIjHFdY8J1n2J34W1S4kLdicOD+0Egnb1Fpc3lkTHLklU6PUH8akA3BI+P1+83M/ORYPbQnKbp1wduzQLDKJQDZ3Nf0CLhcD5rlhVwBuVASFCAtzIj5mGsGkkwJjXtQHW68UBE5gV/IOUI9RNJP0A/oosyPiLN+SSxSLlmArGbjeTPBacsK2xQ/F6cFLxt4ajQek2tnhMiHDgcrdLBoyKejIDLwebXYAVBwjE71N1s5Y4v9A9ib4q7/xnviCCjorjKm22U6V0JlH1l2mFGETfMR8wS14ykgc+yu56j6jIdTe0sxu1bbxE4fLC08aydpPfPiSZAab1MEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gA7QMsUSl4/XtUkhFbyA05l2/1nP77dElLPCuIe8Fps=;
 b=KSaggJuyfPbi1mp89AuC6W4ZF9KDDAkqq0rDyYvERGMmzenDu1JNngMxxHUjJaGAg8N8Y4AltN/PNJea2JazK66TalrmZbSBRA+xxElGEhotcOsWH4du8OpGuP8XrWU9yBIZALXdQoptBQtlAlun7FBXnbnl+FnwfDTKVrz+fJ0=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by MN2PR10MB3856.namprd10.prod.outlook.com (2603:10b6:208:1b7::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4628.18; Tue, 26 Oct
 2021 15:03:17 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4%6]) with mapi id 15.20.4628.020; Tue, 26 Oct 2021
 15:03:16 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 5/6] zfs: Fix possible insecure use of chunk size in
 zap_leaf_array_get()
Date: Tue, 26 Oct 2021 15:02:39 +0000
Message-Id: <5df3b82527eff14751ec0fb53e08de354c9e479b.1635260363.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1635260363.git.darren.kenny@oracle.com>
References: <cover.1635260363.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
Received: from darrenk-20210928-1216.osdevelopm1lhr.oraclevcn.com
 (141.143.213.44) by SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.13 via Frontend
 Transport; Tue, 26 Oct 2021 15:03:15 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 28d1de69-e331-4653-7935-08d99891bd44
X-MS-TrafficTypeDiagnostic: MN2PR10MB3856:
X-Microsoft-Antispam-PRVS: <MN2PR10MB3856B94A83D5A0AC9C2E4FAEF4849@MN2PR10MB3856.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4714;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: h9qVnD/uwtuSZ0iplN9WTIk1DWEELVIWmdF/kdxoB8bZMDHEijoshV4zHvysxKIaGzMS+48bO9z0JRtmr4tK4sFEO9fVwCuQlOPX3ezswOjgbp3eK+1LsFcXARkjgVHrXiXcrxEDoQZ8Zp3kgrYlpwfYbA8740zQx0PNS4/gzTf2I0w6Ihi/vEdTiYmLgOZm5tyTlnz58+XF942cHonu+ozmABgHFfZDfGP5bOiqOnhAkKSpjciaDRuyeKl6nPmZB7Bt4Mu7rrUyCOlxUDh4rt+j+82Pq+XdzvR3MpjSCXfah6WMI22WcrRKPejPaLjw97rCbcGUBy7rgYEjeX9Wy31/E9Q2Wyt5KKbhqrRMcx/pES6yQKfrubeNcXn2lz+UbVU5wdkZftT9clpDNenXpK82jThI79S2jWd7PeruhoeOwLx441cku5ZHJSPPN7BombGdoSJpcgOiZHEQ1OS8FENw46DLvuhSOoin86RztX+cmgc/1N4PhRmAp8Ru55dC/dszTntJ7AlHsYtFr2ja1f1dgzakVWVSZTKjylqVvptyV/yDpgTbPTWELMZQPTimkD6VQXZ1BpucKNnVrWiVrVisOSdkk+9Wg+kDBtLHOiR7LZHOEtNmIme2llDiz4g7nPNhBxZEnrlLZTNqAkOz5oNHgdi9YpMIyWjw0z/395wwKcy1F8eGBv7pxW7axfZr96UpS7U8c89O7HFeRhNpHw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(4326008)(83380400001)(6486002)(2616005)(66556008)(44832011)(6506007)(186003)(316002)(5660300002)(36756003)(26005)(8936002)(38350700002)(38100700002)(52116002)(2906002)(66476007)(107886003)(66946007)(6666004)(8676002)(508600001)(6512007)(6916009)(956004)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZMiMZUptmpqdTzu96KCy4j3aQjw8ckHjbYeV1VXTOwjxPrz26psABvPYT25s?=
 =?us-ascii?Q?Tgod+DMQzHjDxKWKN9nNW1yXYgA4H/LxIIfUffohYpXSnQRUqcLhXWLxU0Uv?=
 =?us-ascii?Q?SthFr1EXe9zpF4Rsv8MiJ1gGi0nFVCKnPZ7gzkSbppndlUJvNwCs1ac4MMZI?=
 =?us-ascii?Q?l730gdwH9XlNrPZumjFYZp53QndlhvsFCK6v5ITFsDbnTJlleGM5D334cZcd?=
 =?us-ascii?Q?Litu37x7rKaNjngv2PixuxZGnlSnSU2v2nc49jgkdHVuUuOqjqmgfuesHgyp?=
 =?us-ascii?Q?A9Nv8QUklmpopJQiNhZ+poqLqNYLAqGtm60FQQmCtV28U1ZqCrkUM4+UVBVS?=
 =?us-ascii?Q?yp7BGQ2NPIMhMtE3bHAB7wOoxHTTMAzFHG+kJQkD1e+ABNUhQmzRjEvdoOeK?=
 =?us-ascii?Q?vBNeYgTj43QxY/9SzHoFzRyQ+u2okJrWoJGmM2Ct3ISYa6KoX8u4tHv8DIqh?=
 =?us-ascii?Q?b74bjnX5/3xl93T0a4H26q/pFjbzXJ9jv1IUYSBGnKIYgv7fbBW7jBmITwrh?=
 =?us-ascii?Q?fN+RsqHvAXTfBwb1JXttN/LaGlEQ8hZdEO4IVIrzhPt16vnz+Boii9bfScuj?=
 =?us-ascii?Q?3rXIH3nKjgp8ObJAAnc+VhfSvxe1T0j6RZ7O6d3j31KN3vy3SfGdjJVQDJ7g?=
 =?us-ascii?Q?WF28grvAt3mffM9jF6ChzG7ld3Lfkk40GDYi7zdvtWAcnA2QQzSfDJke29yT?=
 =?us-ascii?Q?QrdiaCNonSOwjlCJBdBJPvtc4htN6z4PuYS54bxPVmPqQHFoZmf2RVjb2RJb?=
 =?us-ascii?Q?x0ISDHgbA5+07s/Lka4ReCjpFWbtcDyKTKDCwaqsj4a85VUbdryLZr92dr+J?=
 =?us-ascii?Q?uj0QOkxtmrQz37YLckKhpq+5Li1N5KJdVM2GWcn7NNwQNELyJry3mZzkbRCB?=
 =?us-ascii?Q?sMAOLCql6rQvx8MczqOxGdZvL2crhANeFjhYts8ebNYhTeyIy1GP5+62282y?=
 =?us-ascii?Q?garkutXOYAoGQTNvMTPsCmeyliWqrms4CVUBtH8v9Ko0Tn10nERIWF2O6loq?=
 =?us-ascii?Q?A0xO9rZp0VEBtkq5l1ah0BRwp2prjxaE04AuHray8e5hmpR3/TpFssOGiOJ+?=
 =?us-ascii?Q?7/FoHD2YBsLWTc3oEe+68nytB7D6ImrNN3AEJ1E1x7scPfZhz5QJ0VpJAGrV?=
 =?us-ascii?Q?VuWJlrf0jJQ/PXUH42Bnzpolz5ArEabpZ3/0vDsVzYf4K/aVjdh+FteyzQL8?=
 =?us-ascii?Q?fn4EfhsBwfo4JDlrWG2BYQrIxJCbGm7vEfIC9TYENXdwVMJ6tulAo3sTwBET?=
 =?us-ascii?Q?uegyP7w/+OiHxKAMqz70YYoqcngcfzSF4LV8MkZmWR/IlcUyWes/1KyS9HKz?=
 =?us-ascii?Q?YnLhCTkEHR5xCZRV2BscWUi1QMtaw5pFNvroylWqaNppNbtWiAXfzYwU/fh9?=
 =?us-ascii?Q?pifL99zPnCvAxi5evhKSpf8jLLmiHzGOntMyZHY/4FscAc2ozS54l3jjR2lk?=
 =?us-ascii?Q?tYHn48sC02KUH1OBMTkNdV7jE6hIRglbnTpSGKveXjYJRKJZIXMsXLe4rj8m?=
 =?us-ascii?Q?VCEWLFcXUgErIxoLOfLlgcKuDqTVs9UoTdGwMvu3T+W9u5AIAFxKKdHl9B6p?=
 =?us-ascii?Q?RGupBGW6FtNvCnz7mhPTUA7Pj9X3m3xMqzlVGQaPEMWUTRm2Sooi4JKAZFNV?=
 =?us-ascii?Q?gILQG13i043gURE7wKhas8o=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28d1de69-e331-4653-7935-08d99891bd44
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2021 15:03:16.9098 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qg4tHd+cRdfOMK+9iYZYnmcnGvOd1hyZg7VA13//hdxfpM/R7kSSWUyg1nNku6+xpzR8CQY11TqZ6pkQspbdcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB3856
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10149
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 suspectscore=0
 mlxscore=0 adultscore=0 malwarescore=0 phishscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2110150000
 definitions=main-2110260085
X-Proofpoint-ORIG-GUID: MSLo57uJ0KTBTCHNdLoPebwQk5kosVR5
X-Proofpoint-GUID: MSLo57uJ0KTBTCHNdLoPebwQk5kosVR5
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 26 Oct 2021 15:04:16 -0000

In zap_leaf_array_get() the chunk size passed in is considered tainted
by Coverity, and is being used before it is tested for validity.

To fix this the assignment of 'la' is moved until after the test of the
value of 'chunk'.

Fixes: CID 314014

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 44e4e18147af..e9d7a7d0e4f6 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -2229,7 +2229,7 @@ zap_leaf_array_get (zap_leaf_phys_t * l, grub_zfs_endian_t endian, int blksft,
 
   while (bseen < array_len)
     {
-      struct zap_leaf_array *la = &ZAP_LEAF_CHUNK (l, blksft, chunk)->l_array;
+      struct zap_leaf_array *la;
       grub_size_t toread = array_len - bseen;
 
       if (toread > ZAP_LEAF_ARRAY_BYTES)
@@ -2239,6 +2239,7 @@ zap_leaf_array_get (zap_leaf_phys_t * l, grub_zfs_endian_t endian, int blksft,
 	/* Don't use grub_error because this error is to be ignored.  */
 	return GRUB_ERR_BAD_FS;
 
+      la = &ZAP_LEAF_CHUNK (l, blksft, chunk)->l_array;
       grub_memcpy (buf + bseen,la->la_array,  toread);
       chunk = grub_zfs_to_cpu16 (la->la_next, endian);
       bseen += toread;
-- 
2.27.0


