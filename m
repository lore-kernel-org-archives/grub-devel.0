Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbf-0008Em-DW
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37774)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbM-0007uv-FI
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:44 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:14494)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbA-0005Tn-P5
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:44 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9e91010480
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=Dk84HAoL5pgKGidHfbzotCX7FXnYkPAGEZfJUg0nPpE=;
 b=yt3VDZVz6IYVCflkAEfrf5/KMVNhMODjwh570+5oJOidV08Y6QesV7C1jIPfZ/UnrebN
 hsZ93FSiBm/Pr0uTfdYpeKaGWN1gQ5d8VHvLwANw6Pbpwmo7i5bB3f+FNDBOP4C8CLL4
 bs/G/CpG6FSIQ7eGpnvWIeiJcKtRTqE3TD2i9aM9Pm/YDAaPatm8LpbcvtFbJDHIC5sJ
 89/AcUyze+6K6RtJLfXUhs6OaeaNu3/OYZHpx+2AK1aSRbsDHI+GC1ulY+W03fS0KmVx
 zRdFwT/inYwcD51WEvMN/NE8hpSp0lLx0FLkDjYU729mTFZAgf5OEYnWWsfw0irgXB2T pA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyxsegeb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:30 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1BQh026510
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:29 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2105.outbound.protection.outlook.com [104.47.55.105])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu9vvgf-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jnC28sYG5O2iNHXXQaap1Fq08epdOCf7eY6ZMc0eTHgzVthO5XHCRB79KfS5Y2L4TjAbbQ6RZG56/IzQmclIny9vUsXMFDV1zE0m8EQf3ySOjk2vAxRvk8HD+EzdBhUdCxR1CQJwO1ggkDL4cgTIB7SFrqFF7m8A7gtcAdXSEX42jQlS121xTemCH3+0rhZzW1TImZWmGk68pGggKW810IgSGgUgpp4g8mMp+Ejx+226xrP8YMlteP7d6Thxw5rL7rAWZtuW7fMThdkeGbS9XIjroUKp/A6sth3Mv9akN4Qo2VOwNpsVP0vaym84EhiQAdozUhWijkHnNV3UMcZN+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dk84HAoL5pgKGidHfbzotCX7FXnYkPAGEZfJUg0nPpE=;
 b=cfY5IEyGC5SoLSqUbD1GxmABq3+V9plaRdIppwYZAnIK7nD81knqa3KzJUMpYIUr+P0SvX5pKoO9mTRPI+XyB/s6+rfHjZYmDZ4DKr14AUPD4yc9R78QmhkplwWzirNfnd4UnKoVMGVB5fzYuTndgkumwJ7wq1t09AbnhF0n48yBDzX35CyhxtZhrF1wdArViRTujP3eIMbxeJCy57i4RdFqmOznYylUUXv9ujp8NiVPAilVEvatYBMBixJfVWv1RYgR5+6U2k4kav3cV+6BmHM2zXREBzWOx7zEgGYmF4S6gXZizgKO1BuAXel9Y+3q1AMgKpLf5izgdh06rjx2bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dk84HAoL5pgKGidHfbzotCX7FXnYkPAGEZfJUg0nPpE=;
 b=SL68YAsYzk8w/BSNZnRRj4oJYtIClm06TO5eHt+hC+dAUuXgNYorjqTR0KeZNzXivwVY7qQBK/sAlqYSCbF4z6BV2hNaheWvIJnU7qH6uxeU6rFNC20OuVfhU9PEgO9vn0B2ASJjH+r0ulmffRIzra2N/TiNmbx3AAG1v/IU3AY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:27 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:27 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 29/30] fs/btrfs: Fix more ASAN and SEGV issues found
 with fuzzing
Date: Tue,  7 Jun 2022 19:01:38 +0200
Message-Id: <20220607170139.19968-29-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 78bf6ac1-6fa5-406a-a48a-08da48a77fed
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180E384FCBBB26299FAEEF5E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: d3pJcCffjeSexxJfaAeubJY1a2Z0RiwAknt4z9zQqXpVftbD5HGY4T4EWTc2WrT3p6f9YUxf5AvsOBuPBEHBy5SYkb+oCr19+CoiicRZSKQXUgJygJ6YbCn7QYgznhsobtDUYVC2VSm6Ii1OmKhBvzaKyw2o0do7cqR+9bv9GohiwGFdi6rHi4Qepyqbz5FX+jckQQwI0EyQdVLB2KAN1VUD7JpQM5ZJWz/GMybe/OhVhyI3rOavkMLpdMtaP4F/WbQ3cQaW2su3d4lLjN+L1hSlfOHd/DmEpFh3mFW8uaUeNHSqzsk8IiwVTZNX5JTo334F1PXwM2ZezuYU7UGGCu4Iz/lpn4POJ0diaduHdP2YDCtwi9+hzpzGZNMdyxHgW6q4gXDMmO/yxdJP4tDSKBBFyNx3Vj59XVvdeWPmYrcHiIv/ojJaO2lGvAhveL7Hk+yz+JZQ/dK1klHUKgl1r7GfcW/Pq8Er8+1zgMO3GyrOO28GVnfVZb6DdI9Vb0M/n2+G9tUnXa687zLqmf+f19K31LsXT/X/ngvnTov7Kyz17DaElGQrxlg2HbPMYnmlmA+aMaMCubXYcmI5HBJx4D5X3P/5uXLrvRqOhstegEhO2fhlIRrpPdGNJpI/1J+B9FpWrnJTO2jg/IqT7bzoQNAeLQwS3OIRp20EozxnomMCluFLge+0PgFchVkxTD6EycBHtkGcenxEbUpnZsE8gg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Cu8Z4dMjZCKuXYfZzg0j4OCBdzCRG1NBWzI7EnYEuTGgZbuu7FmKR8GihsHr?=
 =?us-ascii?Q?BcXmAX3w7zrsA81CAElyylzTxUqlEn49IZIsKdaOxkOu1qAaJRYJsP8ioewy?=
 =?us-ascii?Q?Y0/l7x512VTXHOnXYjfAb8Dc7UkMM1THiQg7hrQLa+f35U1ChlQvFnls3ryI?=
 =?us-ascii?Q?6PkuxD6GKFQ01a/iKVNZgjRTWkqB7gvJb2mHClvQ6ISzr2ZLwCDH2IZrTR1y?=
 =?us-ascii?Q?0DSQXYuGMF68mxUivYT+EbinXrXoa76KKWc0sLOqN4yJf+RQOCdq7FsVZhf8?=
 =?us-ascii?Q?p87W+TtKgGu9gbOe11Pn2KJiDZ8s5a2goo70jPSIDg30sU7hPSbZ290qxfnl?=
 =?us-ascii?Q?Y3gZ/HovOVStU1OXHh9TPASGOoZmaTEqbTf0PWk4IS7FzqH1z42r7scY7i3M?=
 =?us-ascii?Q?oFVGhyFkctH7iaWRFG2uo01FoUJtzJck+AZqdF8v/akVDy5pQKnEH18hRtTo?=
 =?us-ascii?Q?Q/KETWFqalDQ1djPOuRux3FPQpGkEeOT/4AhvnF3xdIDV2xy3Hp00yjwdCZZ?=
 =?us-ascii?Q?LxX/aayeuxPPOy4t34HZ3xyrGvymFH6isDAALXOFUwdiaN8yTut1m8qAtBf2?=
 =?us-ascii?Q?YbRUKJ6+dmKZBPFMYF4QL4iSJ++KmJAMNajqBlt8HwucxsN2uOVt5NRhQs8E?=
 =?us-ascii?Q?xpPpOEHURRFI2Nd/F0mpf0xantBJQpTdE2ONkOWpFIX7gZq+/qMB4LY4071r?=
 =?us-ascii?Q?zOWxBepP0+sMVPIzqs4eWFk0xWikLWvFrqHBOPVISZPKT4iHqB5MFtyYM5Yo?=
 =?us-ascii?Q?GiYhy98J1res0UqkOusoFdAh+GD4Q0oQEwFuos5tMqOxjH7LpZOsDatJC+8J?=
 =?us-ascii?Q?+horzdqiaIdMd6HNBvEW3QvrZD030P2tPYRgjlpnQRRLUBzBz0l5R82wGGqU?=
 =?us-ascii?Q?SB5l34IaEOHDz0A6OEhj/9uRd6FmTH7fm3VaMWfhIeN0DWarlgNp5d2bUoSR?=
 =?us-ascii?Q?BWyXpnciUpA2IgcpCdB/4L+0srvTvEp/tRagj8XBRe97VXtn4ehN7C4xqxih?=
 =?us-ascii?Q?ELt2gR5+vHM92MEoHK7lddsHL1gervOngLalU4xl/coAgGpyTkU4xg7hAPQL?=
 =?us-ascii?Q?+8oV4DPaNBGX8d9+DKnlHBw8yNhmc542IeBsmVU84bltJ0EQYHYJcC26Suoh?=
 =?us-ascii?Q?clGAwfW0Pmlen/WX5YKBlzNL2pWouELRap6KNTiZwShk0FfQh32Tp7X0xp4W?=
 =?us-ascii?Q?SazXivreEYo9oW48KFypSc1osBT3hxgan41zWfxr5LwFMM/08xKSsDmd9x66?=
 =?us-ascii?Q?IeJdMLZBpRV/3i020kMDbKg5NCzqghoNWIeoiIx5X1KNFyzOEXz3Fb6PdM2G?=
 =?us-ascii?Q?U2pvWPpetChYxO8lCCO2Lonw4Hlz9x+dHb+PvGmIukqHzVYPLvMqQRTNITXx?=
 =?us-ascii?Q?2Z5dN3xgdvRhIY1WIgS6PqnHBmVGOHsrES7A3q6vaohSsR0IHHpeQBuEzOy1?=
 =?us-ascii?Q?Hg1TjcYs7nk7KhFyM2lrxjC218Pqfg7eAzFW/xQM6cLobGkJuzpcOEo51oKu?=
 =?us-ascii?Q?825Tvc5ofbQdi2yr9Zu1+AmsnHkKmFMN8HSN4QMjTPc1+rA3P5OnRDrXHl9q?=
 =?us-ascii?Q?ni13SJaLB5JKQng0pfh8DI0ligr7O+Zza8xLQNdjBkKG0Be4eRZkH3iJghxQ?=
 =?us-ascii?Q?KNSs20mB2vpVyy1J9kuab7ANRryCRufN4O3LFEbXE5Qu8ysFZaGcbyN9yt3m?=
 =?us-ascii?Q?R2h/HDaTEqBLUB9HQ/jH/IvfIpCY/Mfq4nTikfwGM7t7kVJB7/UAjbXz+VTN?=
 =?us-ascii?Q?sJnho2e/ZgRROXC3M86yiSKz0ZAuRsU=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78bf6ac1-6fa5-406a-a48a-08da48a77fed
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:27.0927 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2AVgdYrnhtj5+KgtWC3hguNggZd8ikTrnzrnwXy4J4w3AQ/mHTrdvnkiLsUGMuQZbolZ9N0TNIy5sYNZPS5kTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-ORIG-GUID: YjOndVdY5LpDGVJFs0lQQfOU8lrU1JTW
X-Proofpoint-GUID: YjOndVdY5LpDGVJFs0lQQfOU8lrU1JTW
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:48 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The fuzzer is generating btrfs file systems that have chunks with
invalid combinations of stripes and substripes for the given RAID
configurations.

After examining the Linux kernel fs/btrfs/tree-checker.c code, it
appears that sub-stripes should only be applied to RAID10, and in that
case there should only ever be 2 of them.

Similarly, RAID single should only have 1 stripe, and RAID1/1C3/1C4
should have 2. 3 or 4 stripes respectively, which is what redundancy
corresponds.

Some of the chunks ended up with a size of 0, which grub_malloc() still
returned memory for and in turn generated ASAN errors later when
accessed.

While it would be possible to specifically limit the number of stripes,
a more correct test was on the combination of the chunk item, and the
number of stripes by the size of the chunk stripe structure in
comparison to the size of the chunk itself.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/btrfs.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 139c6616d..73b230632 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -912,6 +912,12 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	return grub_error (GRUB_ERR_BAD_FS,
 			   "couldn't find the chunk descriptor");
 
+      if (!chsize)
+	{
+	  grub_dprintf ("btrfs", "zero-size chunk\n");
+	  return grub_error (GRUB_ERR_BAD_FS,
+			     "got an invalid zero-size chunk");
+	}
       chunk = grub_malloc (chsize);
       if (!chunk)
 	return grub_errno;
@@ -970,6 +976,16 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	      stripe_length = grub_divmod64 (grub_le_to_cpu64 (chunk->size),
 					     nstripes,
 					     NULL);
+
+	      /* For single, there should be exactly 1 stripe. */
+	      if (grub_le_to_cpu16 (chunk->nstripes) != 1)
+		{
+		  grub_dprintf ("btrfs", "invalid RAID_SINGLE: nstripes != 1 (%u)\n",
+				grub_le_to_cpu16 (chunk->nstripes));
+		  return grub_error (GRUB_ERR_BAD_FS,
+				     "invalid RAID_SINGLE: nstripes != 1 (%u)",
+				      grub_le_to_cpu16 (chunk->nstripes));
+		}
 	      if (stripe_length == 0)
 		stripe_length = 512;
 	      stripen = grub_divmod64 (off, stripe_length, &stripe_offset);
@@ -989,6 +1005,19 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	      stripen = 0;
 	      stripe_offset = off;
 	      csize = grub_le_to_cpu64 (chunk->size) - off;
+
+             /*
+	      * Redundancy, and substripes only apply to RAID10, and there
+	      * should be exactly 2 sub-stripes.
+	      */
+	     if (grub_le_to_cpu16 (chunk->nstripes) != redundancy)
+               {
+                 grub_dprintf ("btrfs", "invalid RAID1: nstripes != %u (%u)\n",
+                               redundancy, grub_le_to_cpu16 (chunk->nstripes));
+                 return grub_error (GRUB_ERR_BAD_FS,
+                                    "invalid RAID1: nstripes != %u (%u)",
+                                    redundancy, grub_le_to_cpu16 (chunk->nstripes));
+               }
 	      break;
 	    }
 	  case GRUB_BTRFS_CHUNK_TYPE_RAID0:
@@ -1025,6 +1054,20 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	      stripe_offset = low + chunk_stripe_length
 		* high;
 	      csize = chunk_stripe_length - low;
+
+	      /*
+	       * Substripes only apply to RAID10, and there
+	       * should be exactly 2 sub-stripes.
+	       */
+	      if (grub_le_to_cpu16 (chunk->nsubstripes) != 2)
+		{
+		  grub_dprintf ("btrfs", "invalid RAID10: nsubstripes != 2 (%u)",
+				grub_le_to_cpu16 (chunk->nsubstripes));
+		  return grub_error (GRUB_ERR_BAD_FS,
+				     "invalid RAID10: nsubstripes != 2 (%u)",
+				     grub_le_to_cpu16 (chunk->nsubstripes));
+		}
+
 	      break;
 	    }
 	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
@@ -1124,6 +1167,8 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 
 	for (j = 0; j < 2; j++)
 	  {
+	    grub_size_t est_chunk_alloc = 0;
+
 	    grub_dprintf ("btrfs", "chunk 0x%" PRIxGRUB_UINT64_T
 			  "+0x%" PRIxGRUB_UINT64_T
 			  " (%d stripes (%d substripes) of %"
@@ -1136,6 +1181,16 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	    grub_dprintf ("btrfs", "reading laddr 0x%" PRIxGRUB_UINT64_T "\n",
 			  addr);
 
+	    if (grub_mul (sizeof (struct grub_btrfs_chunk_stripe),
+			  grub_le_to_cpu16 (chunk->nstripes), &est_chunk_alloc) ||
+		grub_add (est_chunk_alloc,
+			  sizeof (struct grub_btrfs_chunk_item), &est_chunk_alloc) ||
+		est_chunk_alloc > chunk->size)
+	      {
+		err = GRUB_ERR_BAD_FS;
+		break;
+	      }
+
 	    if (is_raid56)
 	      {
 		err = btrfs_read_from_chunk (data, chunk, stripen,
-- 
2.11.0


