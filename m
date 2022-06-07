Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbb-00084F-7r
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37788)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbM-0007v2-UR
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:47 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:16926)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbB-0005Ty-8p
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:44 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9e92010480
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=Xm6eg55c0p8dG/eoPfiRaxcvQBuU/AiE+XV8vm0MVRo=;
 b=vnX8ncnjyCKenagPfkQXC3rlVlxOdUvVRZ+7xS0WVlwrsRAZV8S018HG4t8PxEtch5Z7
 5Y8vzTAsgaD1LGO1Yk8DLPimKTNUkN63bezn9bqthrTMMi4q5x0p7UG9jCR7+6Ebu9Bb
 bXdFyC5L5G7+IfEyFEXNeGqevyMAelCI3qdW1eAX1ryQNk6XFzAZOmPuHvX0KdO1V6X+
 uKwbli6BjfqzGicmTkzaEU58jy4tTfttgtp1lHRxxBquOMNNjCYKJ63SFImf+4b3/0qV
 uOBBq/tXckrmy5mTeSTUWSs6HvG9R94lD+YYmQqPGmjpmZKDGPfVJ5PNnv9wJ4hKSKXV rg== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyxsegec-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:31 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1BQk026510
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:30 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2105.outbound.protection.outlook.com [104.47.55.105])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu9vvgf-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NZEUHs72dT2orYl9wyJV5K2dcgkIA/fb93bKDy9p/qhz4W+0ci/4ZV0J7NqDHQz3PygJckSCUTLyqglgulk1US4xJ06bZacr6kEUoF8XInAbte7GdQ26kWYpTPmqQpUur6jypfAb2+0trVmdnqOR0jX8cZnFDjQMtEX/6TeSvQGLOZTdVUu2DTiE/tOUFzqNH++kJCAzBzZbC7ls0s53+dczePeHAMaHBQPQ52gIa3XZ0EBvPkP9mIS62/Qrh5B2Gc24VA9G4XAQF1mgtOrmYgbIZEBmEl9MkMKNfUc3VwgsTGlPJEftYKiaRy/217UUjhoG9n9NKlmYWPyTZmi+tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xm6eg55c0p8dG/eoPfiRaxcvQBuU/AiE+XV8vm0MVRo=;
 b=bkHfDkYNTZmGy8fnCss8zMKGUYGssIhO2u5tVK/C9kU22H22W0hquBx+e0ursBh4hnjYzd6WvRwgX0GiLmbA8aIpN0ryyFpC6SbNXum2Cq1e2/YJpWz+nIUSOJdppke1aDHGGQmti/H+5aJsyAsok1RXj/ybljZ+YCQP/i6+IqJVrn9mnQ0AnpyCGlep1a653tlYsXAawab/iJOQ5SNx2Bl3rI6vnp9y6eu0nVto+i+XfOtkxYx7Rx2U7/tzXmCLCfvmc3aPsTL1wgdKt+wSTvXne4BnoC72Wkgq52IfFNYUH1BN8JTN2yf2ao3sSnd/TcFKRrXJHFSaUCs/hVyL4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xm6eg55c0p8dG/eoPfiRaxcvQBuU/AiE+XV8vm0MVRo=;
 b=z4gAswsrHq45SgVCyhVzTdwpIhOH1puO1VS9Re6JmF+/lZaZDZQi3sx/ZFV3K7W1l4JvnxLklId6Pvrq2Jv2ohw3o/uFbiZn1qk2gDuXY6nN/8G6M8JD7uNUk9Z2hK6j68cXVKZtbDEhewKEA40G5HBvKWFjmBSpS+AVAgEfUW0=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:28 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:27 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 30/30] fs/btrfs: Fix more fuzz issues related to
 chunks
Date: Tue,  7 Jun 2022 19:01:39 +0200
Message-Id: <20220607170139.19968-30-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f1e4f770-e3f2-4623-e549-08da48a78066
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB21807F70BBA91088930ADE95E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: b00XsfOPnPYYIfRmIzbuebRJpfWgL+LAjQtjKSYIzBPoNY27QLRVDbfN+6CAD2QTicxbQvauWgIgSEMh8OeHm2q0Mo1BSJUZ9ZztTQSxWzJNzt0QYgUR3+qdnRcYjks99DmfX6Ti1ONWxvMN7F/cHwqfxn3JxOhwxPgVb/V2jGcmS+AtZyI8joN9BPuj5R4xm2whHhJaKV5UvhJYy2ktra9xd+i/bPzcUb4KIe9Nf8lDMXjIWPJz/609ayHoyt0tp48+nPsMm0jxZgbJJYIOU1aakdNB16xSlst7U4oVHCCiudcEuYHTEYn8sPVvLU0tZI1s4p9YXF75kFarxZXBMuL7nOIxZN/abUqHkOr+y1aL5lwgr9w40O9uLttPCI5j//BEGxuKun7dWMAl3KKcftdUEA9avXSFbfIy3JHmsNZJIsycDnnQA7dhBUFLm7BTJImMf3wXwooiU5ihigEAw9OxMgM7Q1vTFKlm+EdhpGqz5KdKNxCOJax0PXys68KgimmTxtpENAN3jEpnxwWkBCEYFqW+LglBeqrme43cBjb0S8V6+5PQgDlGarnV1tpCwYPttHHYAObqcPSoGluwt+eohr7yBS1xxsKAUVn6hwq8thcyHHSM9x2k/KnbVUk8tgGpjkHfBzC2VQydz+B2Nt3ns3NYijZwzIAa+zbSBddtqVnxgXiw2hnXRmSkTp5HaB4zLBJ6FCP7RBfGOmVCag==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5FWWI0qGiog8TNGQAP4eSKT6PDsWsbJQ1knyc2It2yXTUU5aBOCQCdw6DP20?=
 =?us-ascii?Q?TvoH7Ho9hXpUww8lwCly1w5KRNyegfQ8iLeIz9n+C3lGkZVMYAB6IdeLfgpE?=
 =?us-ascii?Q?UvXllrUozgMBBjSADJ6mg7i4uZwsKx6jh07h0WnSym/aF9xVxReMSivIy84W?=
 =?us-ascii?Q?rO/MhoP+HXWlmMnlJtQcYMqveyH4cD0s6PIxFmB3FjGeUlkufIRNvfajR9Rc?=
 =?us-ascii?Q?VGG0o/Y2tVtUy0o0NCbTbiQzItUWOopRw21c8ldJiIQIlxiAXuIs08/pWlvk?=
 =?us-ascii?Q?Hhjt8QE9Eki9uKSQgpmhn5tYMUfOI3TmzO1IsHvOysAV4Kh7MLOgxxz0sPAB?=
 =?us-ascii?Q?OjmA5Q2ui2yXadMagJoGeG4WqPJ5RhxmYS22CQCgAmkpcrNL1+bvDWZ878+L?=
 =?us-ascii?Q?L1DoWp4dqbjM03YsaUZ0iBsaENV637tYL5JrRPWqv4dAW8XVBoyAhL18vy5d?=
 =?us-ascii?Q?ruscYUFqgQWKeu3Q9vHaeUzh7ZiiT88WCFiJnCXtzQGHN2g+PVoPvuAd24PQ?=
 =?us-ascii?Q?uLLXcqvqbohyDGRHGv/NGXPRP1VnnBtW7bF0b5RajPfZTBo8BJ3H3IGDJkUI?=
 =?us-ascii?Q?ztGxj5sr+pq3tvEUF+q4SHDyDW1U+5QYriX0Pe9Orfo9xzVR7d+E7Kd7ODPy?=
 =?us-ascii?Q?L6hP8UcorDiBinjvw+PMPpEQ90T1EzDFigNAa7mQIWhwW2xUGUB8rx37Q5lE?=
 =?us-ascii?Q?YFhAX/VhJQ7RCEGHYQnihjvrlg9M5SLj8Ufd1NU4SzBZQD3s5E6aUZHUVGRn?=
 =?us-ascii?Q?PeYSp7o3bCuZFNPC1s+L+Mx1soC3zwzBLB1Ii+wQRa0HsYiZeeuJQJfD6Thu?=
 =?us-ascii?Q?ap2jxGQdYx+h9NCLNq7ceYCxKUZVSK75UhHeFZ6koMvM6c61l5Rm3qLG9M1p?=
 =?us-ascii?Q?+ENSIRK9/hzuyD2d8ZaDKcoOyoNDjb7t9PCJGMnTJu2L6y2x/LMvpg6ykgt+?=
 =?us-ascii?Q?B/O8/nBY61wo9ZnpB8lFE7cObxi/WNPGgfhb9Qfu7Mi1je9WF7Wlhf3ffmcy?=
 =?us-ascii?Q?A6g0XKAw3diKBNmEI+118Jg+brgemawNP80u5DsW/hnIHtCmM/bf7wkjseGF?=
 =?us-ascii?Q?9OnJVK5ymiL4bKx3G5xO4NGxlSFzEMSi9hLPutCvWlk+ZuC+Z5mXiIz4B//H?=
 =?us-ascii?Q?Kys2yRuT1dqxnpmeNkUNIMrlNOkkxuNY2ofGVccELkMcqtyLarIeLqR/Xz4s?=
 =?us-ascii?Q?EQdcK7j4C1q2m4NdlOESoUc7x0hr6iWqKuEvs9RSdZ1zA+BaXXKkgtL9gnqK?=
 =?us-ascii?Q?ltKlZJduW8wZWcDRSRb6KAZBf+o+4xO+S8aCSP9BQ+DP6qoDLLsPm3RNruoa?=
 =?us-ascii?Q?B2RTq4/WNryw1fRKZkwkaD65tKfCtm/XcCbpU9KmevoQ5mi2sintKzi6ZNqz?=
 =?us-ascii?Q?Cj+QQ/j3K6YPcJ40Low1OBr7ZpYo5H6zEQkFPp5Uqo6LcSkAy4tpi/LAkzSB?=
 =?us-ascii?Q?1vzSBxHGHwblcmLT6C8HO6Z+CcyXFNqVWzbuehGI/1UnHBLBoIL48SEXocx5?=
 =?us-ascii?Q?pT1B7KTdbCFsu2M/ChYUV24/aDSUZEoPdXYFQPp0yaTEUaM2Apw8bpDexUT2?=
 =?us-ascii?Q?4yOD3tPdSHZR4TBvvwxppnB2hko0zucYQIUHlsKhWHorjSzer0Ta2puHyfbI?=
 =?us-ascii?Q?GKciCWJ4vwe97Z4D93Y+Kr68PhOgvILh8fmdq4hWgOyPtf2dptQWbNkwlUc1?=
 =?us-ascii?Q?xeXs3G8vpNliRsrfJJKaW0qS4YnKhDt5rH2qyKq2n5IQcdqhci1Un6/nMD7a?=
 =?us-ascii?Q?0pzez3sGxQzB9NiAoBt8KjsHZWD/0xM=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1e4f770-e3f2-4623-e549-08da48a78066
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:27.8887 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m587j04CrHA4vcXXOfSLo8bwI0zQQQhuLr9iUrAEYaOvo1BKDz8K6gPWVNPQQnQyrBny34H1vZPGKMplamkZtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-ORIG-GUID: M173962QaM00-bzE0_-TZm5n-m9vL4yk
X-Proofpoint-GUID: M173962QaM00-bzE0_-TZm5n-m9vL4yk
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:49 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The corpus was generating issues in grub_btrfs_read_logical() when
attempting to iterate over stripe entries in the superblock's
bootmapping.

In most cases the reason for the failure was that the number of stripes
in chunk->nstripes exceeded the possible space statically allocated in
superblock bootmapping space. Each stripe entry in the bootmapping block
consists of a grub_btrfs_key followed by a grub_btrfs_chunk_stripe.

Another issue that came up was that while calculating the chunk size,
in an earlier piece of code in that function, depending on the data
provided in the btrfs file system, it would end up calculating a size
that was too small to contain even 1 grub_btrfs_chunk_item, which is
obviously invalid too.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/btrfs.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 73b230632..ec72f7be3 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -918,6 +918,17 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	  return grub_error (GRUB_ERR_BAD_FS,
 			     "got an invalid zero-size chunk");
 	}
+
+      /*
+       * The space being allocated for a chunk should at least be able to
+       * contain one chunk item.
+       */
+      if (chsize < sizeof (struct grub_btrfs_chunk_item))
+       {
+         grub_dprintf ("btrfs", "chunk-size too small\n");
+         return grub_error (GRUB_ERR_BAD_FS,
+                            "got an invalid chunk size");
+       }
       chunk = grub_malloc (chsize);
       if (!chunk)
 	return grub_errno;
@@ -1165,6 +1176,13 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	if (csize > (grub_uint64_t) size)
 	  csize = size;
 
+	/*
+	 * The space for a chunk stripe is limited to the space provide in the super-block's
+	 * bootstrap mapping with an initial btrfs key at the start of each chunk.
+	 */
+	grub_size_t avail_stripes = sizeof (data->sblock.bootstrap_mapping) /
+	  (sizeof (struct grub_btrfs_key) + sizeof (struct grub_btrfs_chunk_stripe));
+
 	for (j = 0; j < 2; j++)
 	  {
 	    grub_size_t est_chunk_alloc = 0;
@@ -1191,6 +1209,12 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 		break;
 	      }
 
+	   if (grub_le_to_cpu16 (chunk->nstripes) > avail_stripes)
+             {
+               err = GRUB_ERR_BAD_FS;
+               break;
+             }
+
 	    if (is_raid56)
 	      {
 		err = btrfs_read_from_chunk (data, chunk, stripen,
-- 
2.11.0


