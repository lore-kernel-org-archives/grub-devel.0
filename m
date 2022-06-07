Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbb-00083y-2W
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37600)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbB-0007lR-2U
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:7548)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb8-0005T9-90
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:31 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9R4q027364
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=IoG2kjQjDaLaLy8Zckwz2VQHb34TXYG9ENMv6IDIMWA=;
 b=bCiPFMKlpkjNVYVA6zozuDC3n+i5VUBMDLm1Oru26/G7B0zAwifi9Y3oAoQewOJyDVQy
 5BimBwJh28oJ+jLWnTDKJX9vh3SwfNktcny3mkzeFJA3CLrBJNu4s4uG6NVwOkuERxeX
 y9r12sNlcFLl/1jNNuHnAYez1Iqs3AsLrYmCPCt/07afkcU0TTddhROTkTxo/SdICl/P
 aaE/ffaUAOG7u00SplQhlHpBXEIdrhiv9hms6cA2/I4nouV6g9FzpBTBfXJ/1GrsX2eN
 7R0sc+JTopQpznhH7hU/3/rUqJU1yv5Yc7ZYZn60TSpgPZ1pGQ8ZkgX9mqOu0RBg107y Yw== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfydqpb6v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:28 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0WYj035766
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:28 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyfu-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EcisjnWuVt00VL1wK0vAhmGuqSbW8lpZBNvpikCFBsFmmRt6TxsdXKQhD6ezI/DnXpsHXATn3g4C3Z7MEJEZ5VUbkmoguuGbOqFizj8/lV190CNv7jeeMuWuWghVC2Rw0RbW3sSxF1H4OyfnzRBu6Vncu8aSlC0bFgwElvVnJUXeFEaQYjerPkduwFQ3SaPRZCDbmm4UC1KmFfszYGqCTuw3boEJ7bYUmaeRmj8DJhZoV/Z8LNXj1eT6D9l+tvuO9JwZ37oqg4fx/s123lo9isAGr+ZzMS0NN2iiYCqrErC+PEiDvVEqTK+quYfafzEYlNr+6mzQAEJ/icKJX0A+Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IoG2kjQjDaLaLy8Zckwz2VQHb34TXYG9ENMv6IDIMWA=;
 b=oOi2ucuPHjiu+lWVwakdUY7jzFCcRQZbmtdB5o9Hpz8f063SX/hYjDaaeq40RO1FtDGkNAmH0Ldm7jn0xAMUG5AAzA1Mhhu3AEtwwqike5e5LJr1vjFNHd2s0xzt5A+D83GLPRL85kBou8HQJYvtqzLB6HX7HhDIB9iiSqXFoWCh7qiP/Q5v9BVvml9K7D8u6/Rda3/okEqkOMEOpfTZIdW/Si79U5oDBKHyArd7dEtHaHs/yE4tAMhTwFFol3olHoj2bJ98XPCeUWZ3ubm/J+DwOCjHYOOEt13LOOmVQD+8U/Rh3BIfKFdFMBZfG4gcr+UrTOoeU91a5CwTUTvPaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IoG2kjQjDaLaLy8Zckwz2VQHb34TXYG9ENMv6IDIMWA=;
 b=k3d0SKEyHcbnrIeh0cxTkAneOw7vFm6xGz+NrlaYqy4dzcIRPj32dfh2MgEZ5HHxY1LD5I7jKJmbiPQmmTbNESuFjXo9U4J8VAx8q90qLHyNJzwRJkVSgT68OhFWQUF/qfBEnUc6oKRi6taNj9H4/SRhshOds4gzixg6a9hSYnM=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:23 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:23 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 25/30] fs/f2fs: Do not read past the end of nat
 journal entries
Date: Tue,  7 Jun 2022 19:01:34 +0200
Message-Id: <20220607170139.19968-25-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 53349ff2-58c7-41c3-6898-08da48a77def
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180400FE100A0B1EE9C991EE3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: AZmL9JTeg2WJN2LpmHL9EMyoMUETGGaFcLb2GtYONP3VeN6EbgrnzbiLGdDX27qW5icFf05s0aXLH01l2BDRLZp6YskYd/0v4fvx5UIezideWElBAiltNQW0VG365Oknoax/Tw4iOBgG0EbzFBmcInzuuTcwNqNmnFhgn8uVrhMFH7vc8s2K/Q/DO9N1fgmRJ6B1Z/eSKkoqLPbDlE66uU+T1qWdhrCfIGnO2vz5AXrBkVzgAdU6toKg7nf6/un6lT0B0t7Lba4O7K5HnG8gtKQyIuDS6PHM1j5RyUkDpoW5xew8a1cYMCs5EqHDtxyUDnH8J5k8OtRwJPmcY3I6STze0AH3nvZPDhB9jT8ZhIcKU2yvrrJut7Ci58n5Uw28wzAAGm4o60koME7kQzKEGzqz82v/A+iQhUNJWhzK6rc5pCSMDjsdu1NJkBfAYW1sB7KZKg6QUfn0P91adbOSy85wEu0Ux8eqHMArjq30ijsrMwlLS8qUQnRqURTlo+LyEe6Eym91ENAqjtD4Vd/13c+QVeA7ARq4S0aGRoaanzCw4w/HqQm+VTPWnQ1rJrOlJ7i0cIo1XNZEUy+YANdev73YNSimc7qsjqYCwSJLl8wVjTY2TfQ/Rpf9HUNt3lnLi0p1PQIeOrC1JOz4xqPyL/R1U38RvN3VB1X/YM/GDw3D6p5SoyyLGJglj35gpJo2uh//KjODLk2szCQ9KJKYdg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zNrhRAKaZHhv2TFgdS5SzEArg/LT+rE0NvhHcnBNQc4ZYqbutrBnmli3B8A1?=
 =?us-ascii?Q?v2Rk+sk0mGbazXEL5Wn3R2AQgnjviVn3ZGJl27Z17PzD7dz6iptpfLafLfol?=
 =?us-ascii?Q?+SurxyK1iJnvZkzouBitChFVOLiK0JGBy3ZjeSX9QAOfQvcYIRfYamdAcYI7?=
 =?us-ascii?Q?tlwnKT0VLFvA7IeC4l06DsRBmY6pK3mtEMbfW/cqbcfBDItuSBDeSx083JlS?=
 =?us-ascii?Q?iDl1/iUwi4fia6CpcQ0wtbPNRPcICkImk8B5WhjH2FaJFgChq4H3UqFl54if?=
 =?us-ascii?Q?CPgL0ITouI/+9Z7wrRzRrrBuN3dwADfntQ22gvyNQIQFSN4fI1XUCQg4XMQK?=
 =?us-ascii?Q?FOaxczVBImy59/NTcGWQOgq2/IO3uj69g687NRMBF90ooxG8AB8r/FcPXZZI?=
 =?us-ascii?Q?qfwuSRi1yyb4BUxUvSXTiMz/oR+F62LFny+GYua7Zx4QYKLttL7eq7khGbTF?=
 =?us-ascii?Q?vhIToRFFkvhVFrSwSiVyItIb2P57lfBfySxVEEnS4OO1PxaR5cULVs21gQ9j?=
 =?us-ascii?Q?4lp0S2Jj+42zOCFZXX24P18w+zYBUzBX+gLxK1WnI5MBGAFsjH1zX5zY1PC7?=
 =?us-ascii?Q?U+e3HkORrWAwKZwJfAMaCD5JGWB9s81DM5UH15oSYQLGboM6pj86zr/xRD9v?=
 =?us-ascii?Q?lydHy7aGsiXvEPHXQ4qeezm4zCihZBdAemBcR6SncB6pw3j0kRPtStqnPwdv?=
 =?us-ascii?Q?vdnHyhF19xbszR3f3f8ZzoUf1BuA17E+Yq4PeFib4oiy3A4lNTbX5J8jfPOx?=
 =?us-ascii?Q?alKSGRbE76kcN0UL8y0izTkeJvFM61VSmROUzQOJr15yFU/29V0/iYAiR/ie?=
 =?us-ascii?Q?A90wMYOeD+QnkkvTV0dx6aRWCL9iqEFHGCwbolUob4EpsTcq1oGCLngc/ybk?=
 =?us-ascii?Q?DaIueHD0rpc8oWWVmGJhdVx0G2tRyrVTPEPahfIT1AW19N3nbiPi5r9oCb6Z?=
 =?us-ascii?Q?J/1h6ls3lThEBxWPXmERQv+zt0Jgvb2zarwSEwdqNESA4+WM3zaTQcAz954v?=
 =?us-ascii?Q?pP2+B4NwtVDNf+O/zB4ke6Or4HrnLq4c4lK0R/s/eqhiJLo075CEKN7dwJUT?=
 =?us-ascii?Q?hry3yzrgrLpT7NqlfBUgHex8DnoTn7pgM18CJSR+OQ6w/GiKFoTmXNMc3eWJ?=
 =?us-ascii?Q?/5J0nmynqMQV4I5C6viKik1bPyK+pOeoh3wdaMA3TgW/EGhk+qY1rdH1FAIY?=
 =?us-ascii?Q?bc55aATZxfKPtaFn3rUuZsJwS4q4tuqFrXYC9w+AIbB1nXsI49HSYK8BAtrh?=
 =?us-ascii?Q?Ujs/wo6bm6REHkcPxOpugDsBr4q+xur5iIAZklhrwjIHyEgACQgGIIVz+l6Z?=
 =?us-ascii?Q?Z7KvJ6PBoHlKMxdUffxSRJGpxjITHpHMLrDb+6P5X6iIFpk6eMVgHpbjmLOp?=
 =?us-ascii?Q?IgHFriFBSsHxmHg3xdZSo+o11A400kvVA9OS9Ts8+5imAf0Dex9DOj7BUM7z?=
 =?us-ascii?Q?IAKeOjzf9yrDvBsIhMVDevNZoPSGIbv67OAkpqnpX0b/bw4HuQsV5YEsKhvP?=
 =?us-ascii?Q?Kh6sDNhuhUYh08NfW5eyiCMyNWv0MwhilmKo+N5l8v0vNp2YTaIu7wSp3CrO?=
 =?us-ascii?Q?1aTmWvJyoc05dKOBBhht53/+ZdfTkCOqdJnde/cl2260pa9QFGeH+xELJTKL?=
 =?us-ascii?Q?KX93HIMxX3ILmN4wXIOz3UtlBYqYPAljEb3q0nud9sOXoY71ZIPA/kkLrVhg?=
 =?us-ascii?Q?++7OqRw8deOSbHCETC6RYx0df1gZCHsEvGPCN6wxx2WwLPmFlHfEEOn4v5NZ?=
 =?us-ascii?Q?FAquYYf2J01o3AdXCvLjLNPn1Z55m7U=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53349ff2-58c7-41c3-6898-08da48a77def
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:23.7332 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R35Q2+QJQihpWSVtSKxan5MsdnLqgRXlDQMWtNBlBV0R9MMOVoKXJDZm07yh1wLlgzx9BsZ5rWoMXbISQs/Q8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: VEmNNtqS47BET_YXeelyB0PmTXqSIx-q
X-Proofpoint-ORIG-GUID: VEmNNtqS47BET_YXeelyB0PmTXqSIx-q
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:33 -0000

From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>

A corrupt f2fs file system could specify a nat journal entry count
that is beyond the maximum NAT_JOURNAL_ENTRIES.

Check if the specified nat journal entry count before accessing the
array, and throw an error if it is too large.

Signed-off-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/f2fs.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
index 8a9992ca9..63702214b 100644
--- a/grub-core/fs/f2fs.c
+++ b/grub-core/fs/f2fs.c
@@ -632,23 +632,27 @@ get_nat_journal (struct grub_f2fs_data *data)
   return err;
 }
 
-static grub_uint32_t
-get_blkaddr_from_nat_journal (struct grub_f2fs_data *data, grub_uint32_t nid)
+static grub_err_t
+get_blkaddr_from_nat_journal (struct grub_f2fs_data *data, grub_uint32_t nid,
+                              grub_uint32_t *blkaddr)
 {
   grub_uint16_t n = grub_le_to_cpu16 (data->nat_j.n_nats);
-  grub_uint32_t blkaddr = 0;
   grub_uint16_t i;
 
+  if (n >= NAT_JOURNAL_ENTRIES)
+    return grub_error (GRUB_ERR_BAD_FS,
+                       "invalid number of nat journal entries");
+
   for (i = 0; i < n; i++)
     {
       if (grub_le_to_cpu32 (data->nat_j.entries[i].nid) == nid)
         {
-          blkaddr = grub_le_to_cpu32 (data->nat_j.entries[i].ne.block_addr);
+          *blkaddr = grub_le_to_cpu32 (data->nat_j.entries[i].ne.block_addr);
           break;
         }
     }
 
-  return blkaddr;
+  return GRUB_ERR_NONE;
 }
 
 static grub_uint32_t
@@ -656,10 +660,13 @@ get_node_blkaddr (struct grub_f2fs_data *data, grub_uint32_t nid)
 {
   struct grub_f2fs_nat_block *nat_block;
   grub_uint32_t seg_off, block_off, entry_off, block_addr;
-  grub_uint32_t blkaddr;
+  grub_uint32_t blkaddr = 0;
   grub_err_t err;
 
-  blkaddr = get_blkaddr_from_nat_journal (data, nid);
+  err = get_blkaddr_from_nat_journal (data, nid, &blkaddr);
+  if (err != GRUB_ERR_NONE)
+    return 0;
+
   if (blkaddr)
     return blkaddr;
 
-- 
2.11.0


