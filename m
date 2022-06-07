Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbH-0007sH-OF
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37636)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbD-0007n6-15
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:35 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:9594)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb9-0005TG-1e
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:34 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9duZ010428
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=kFWROYEB4fU4DcDeOwcLJVmSCcBzxzvHVHvRmEPDm8M=;
 b=gDUY3hOoUjOQONf6G2Si5/HD1fWWRUpdtdkwO7YlPjkoVNB+6ChTprpW6a77cFZeUREF
 /iSQcyEDKSCIVapX6RYqdWfPZKgciaN6urbnOcc+bxj2IisEZksUretu6nFkAOX06Sqf
 yec/0S3LAD5fu65PlnY0zF1HX+MVTUK+YPYtKqECKK826Ldastc39YmNmQDj/aYTV3/L
 1+DGyqHskTIuluLNFjZYOsU8hGthiI0/fBxLyEGu3HbXYfmRfpTYpKaHiOFfqY9v07GS
 YNpsSLEyIfxU3/WrT3+sf+iN26YeTahEWld+f/rIJr0hnSxN5GvEJUne8evahoQHWEkY /Q== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyxsege9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:29 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0WYl035766
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:28 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyfu-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TlMhQtkdNxuoABDcudWl3KXhbuZVv6sheaP/4nZDd6RNkxAqeLhYyhosDaaogbjlXxlan6lOYyA5s9/vc8A+T041nPi53YGmHFx4GOtok61Jj+xDUvYPpKkN1TA2Q9vlV2L9N7Sjhlwl6AbDW3zZkigmvvdoeN/48liLCKVGwuIivjxoP8186B/UWLkcXovN/2h9oJsdWCFfXk7S4q9vY2GTem9jAMMfqjvkipIt/+Q8FMxfpkLzgDSZPhbneqNepyewAcBacKJU22BMYvlDTpF9SUGXrjfoEZPI6ceDM5bYXHmtL7GPEgtBvSqzvpnB6/W2OHx8R8zhxm7xg5gaWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kFWROYEB4fU4DcDeOwcLJVmSCcBzxzvHVHvRmEPDm8M=;
 b=n6wNW8uMbPeYL3bGyaUFOzS2jRZog9Vb/XgsfT7gSAo0BRPkMLy4V+TdeK4fQYkbI+eZprz34tm+8lXB+qwgrdM/viIk0V6g/d5TP2JoHP6CovUmITNH8P2hfdMIuwUwNTPC25nD3SjppwpxcyKd2AY72q2neUFI1VVw8rGQz3Ua0naWMVSNE9bxEwBs+4fOO4zHv88BDxhQzjPUJk+ECMPe+GfEAvfV+JuaX32fHgLhnUubuk3qDjPd7C+oFrO2MCKATg7/Txs3VhYvGZg08uKCORTar56TdnZTdZSSRbaHpqHdZkqQq/R3+Hz/yDwj2oPC0NHFT2ZzZAKvPWYHCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kFWROYEB4fU4DcDeOwcLJVmSCcBzxzvHVHvRmEPDm8M=;
 b=yP11boAzsuZ4EVjfPt32wL2VupNU3A8DV1B7/OzzV8e8ZDYv4anliGyg1aq1ohOSt1KJV38u2SnBzjwEFn+5n0GLkZwQVxwSO0KLU6reIJWlz5WVOZpxuaZRXRVmR+lHyjK3yOnkjpa1hsHY/C4mC9dkZX1hNq+Vffq9WQO1QAo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:24 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:24 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 26/30] fs/f2fs: Do not read past the end of nat bitmap
Date: Tue,  7 Jun 2022 19:01:35 +0200
Message-Id: <20220607170139.19968-26-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a0d591bb-d6d8-4a71-cba1-08da48a77e66
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180B88813190E61542BF040E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: IJT8EidSMLpX8vslP2FNueEGDxufRSuKkPZh8LCneVylGcm/CqjcwENgZeqMKzjUrTRAbWn2KE9bDy+eDonCAnZc0fUh1kqulM1F/TgQ02xC6wQdkw09sO+AVo+q8wJ0At2k1/wE1jyIxazLJa4ptGIzNrw5uokpYXviLkTDdM70xqxL8Wu1JTzAY27soAJcSy/KcKi+AbTdvQxoUoVM7ibVhQ42H7sX/az68+MX8DpFFsr45Yp3b7e00E4kgR4a/jLXEWGtxTYwHZBMTH7OlmSDkN3RHpQNoG8f9+EeeZCR8jkv1JgVmxhn6/48W524S1Sou7T/sB9z9rIPeP+SzsIbE1h6yGH8w6ker9Vv5ZUbUDSZMPYr+XU6/VczCi8oWkrkjfJ6jg/xM/S3S5i+ScI7xJzcy3c/9WGIJgZAq2YpA1NhQjUdTLlJllVQ6C1SE19u1anFpa9NC3f9OzJMS4BAInuaRvLp5Bfz19QLKcZjf3R7+YmtL2XtFupGuDeN3wcdv8YNoLvTkKg1bxkfY8RZ/Nz0RfLIrS071EzScNle23Ust/gJeVMBD9UShp1P209jFTm4tALpk9cEmHs1gh8Od4/mEmrfD2WIkglpekn18TJ7QHFRMShHpPufIj8QHtgoZbwswYolwTxZ1KguADJSmOOnPvF21163sOoWFxUlDzKixVu8x/vXaheKO8T3C+aeKjuKJb68eo7cCdS8JA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+5pKcLbYCjqwJ1AbEVifzZM+OFKKCIvYWJ2RnZ68U2bnqWFbBTUzRiVQbZdF?=
 =?us-ascii?Q?JmAK13rCwBWR/tWvxV8DXVC8SN+pvwkPulYw9/rNxPfHM3v4GqvW3NuDNRnW?=
 =?us-ascii?Q?nFGJ8gG8St+qpFUcGqAmQ8xydWzBmgKhR1ERcYJW+SR9Ur1l13YR+/ls45sB?=
 =?us-ascii?Q?GmjnI9Ci9ajVOyWzjmvSz9jDkMSK8xuwSVOLFCJYdJ03QjkL1j6LQJ10ARiI?=
 =?us-ascii?Q?i1EELPoS5LeUvVMy6hhS7UX+U/hB6PoORch1a6YyV/B01j2+/nv3VBqcsBZN?=
 =?us-ascii?Q?437Cue+KwLIk26zFjv+9mCaD6e4lycaXJ46a2rYm46agJv9//7AphGLSF49s?=
 =?us-ascii?Q?8LEihIColSZ1QYTCkXCX84WfB2KTIZF2Sugdc7wXC8ioaak8/0IJem0iIMWw?=
 =?us-ascii?Q?lg7Z34l36fijOsyT8OTPrapo13wvWd8M96AF3Yx0d1pfRpyPJZvfQTdpWcyW?=
 =?us-ascii?Q?Ze2rTOJzBIbBxHnf/RIQvbFM9vvcpKNj8a561FR9FWrbyTP0Cwf5F9SEey+S?=
 =?us-ascii?Q?NQtDtlte8wqnQvc4bUbsQ1eDsL5gx8VMDiK7/FFC9GzZUB/V8LO1//rHBcZb?=
 =?us-ascii?Q?tgo2FyvEFZCo+A9zV6tZGCYDPLL2vqTHdCF8JvloiVwlKkUikfl0xdaMElI6?=
 =?us-ascii?Q?NZG2Xs+2Jv87YpTlkRcyyNnKor4SbV7HptXYYGIJWD7oEh/S2PRBQkJVrnIW?=
 =?us-ascii?Q?1GzZ0bQCUjYE30rqUVBWLV2Lzeo5feANazMglVCYveZP66p2tBD4exH8hwxF?=
 =?us-ascii?Q?SCaQ5heS3R+XBgJiyGQnCwmbkAsYiqawqwrXb8VRpWtbsOtfFYzlTrcihC0g?=
 =?us-ascii?Q?WNGqT2LCSu5NY4FaSpDIn3Sve9hMiunkzx5keKbOuDofxPMs3jW1or62WcO4?=
 =?us-ascii?Q?XByjFAtRx/xAfV6sLyD7qIDdqJdK2j+fdIi3GCNN3PGW8GOmUQjxFEF1XHp5?=
 =?us-ascii?Q?ighG8MUVjEZ5vDnfFLQUtX/KTCejxPGkycjQ0+qiBKiWw6K17cArf1ht43tQ?=
 =?us-ascii?Q?2atPo+lvD1gMmQLbxG2Qr6tXL1TcC2ev8CNFVOPRh8TMopggtmY7n35zRaAK?=
 =?us-ascii?Q?Gz11OQcm+GLg9LLHRieJMP8+XP3rPS+gAjLuHiulbg1Xrp+pIgQFtgE/Na+D?=
 =?us-ascii?Q?6fdu4mqRmnH+Q4hxwvKMwC6ItTo82qHAsINYpRu+7gDtzQjJv7uZzYPHe2qm?=
 =?us-ascii?Q?MlBJsjWxIADAB8xtsti8LQs8lYuUhPrMv4fRHR5prDndV1c5VzNUgxmmJbON?=
 =?us-ascii?Q?ZNWvb4sgarHsuHoMrwtDRvQbJDssadDD51UtxCzYOP/aiBaBX6VpdNTtdUYV?=
 =?us-ascii?Q?K0sEvY7ouEaw9ybvMWXYuIoY+PJJxr9CeIMzxQp6bpCRybGVgFs1F+gMvfim?=
 =?us-ascii?Q?sFdZ7qahwhD1UkCu6bftNWAN4UjE5Hv6WvLJy7tA6iiXeFBQcVo8TV5jTS6p?=
 =?us-ascii?Q?oCh3HHav7SThKTsKYSUq30fEdES06vrN4sPS/e1yC8nMa/Y0Ce33isB6DEo0?=
 =?us-ascii?Q?xrazdjAniQTyTfS8iaYeC1ykb3LI2S6jZua5DyIP1H+IxkCc8xBdQQmD5T9v?=
 =?us-ascii?Q?wkSgjskjqlYVOZyuZ/3fEmGIu3Bu0VoV1TNp7cl723spRQEnyrMZmeYxOTrI?=
 =?us-ascii?Q?+5O409nT2c0WoeOTpk73wfgYfwpej85Nk3iL3RegP+YlHGZr9txsdatB2sfF?=
 =?us-ascii?Q?Vva4dLUDj+YyzIl8l1l1zRJUW+QjwAKCGZcFInXlcYdbV4H80aq/QCfPsL6r?=
 =?us-ascii?Q?3uCdPcYGQBVgWN38Xtw5nC50JKIoozA=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0d591bb-d6d8-4a71-cba1-08da48a77e66
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:24.5156 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +jFuf9u2SE+Lve04fxBYQA8yE62NjNamoeBb9E+zzc6hlq8ygbSgfVOAphCYKLgfQPAQzp6a7IbkRuICA+e/LQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-ORIG-GUID: Z2Nx2sZMOioM6G2st7VU60TejlrFDGCQ
X-Proofpoint-GUID: Z2Nx2sZMOioM6G2st7VU60TejlrFDGCQ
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:35 -0000

From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>

A corrupt f2fs filesystem could have a block offset or a bitmap
offset that would cause us to read beyond the bounds of the nat
bitmap.

Introduce the nat_bitmap_size member in grub_f2fs_data which holds
the size of nat bitmap.

Set the size when loading the nat bitmap in nat_bitmap_ptr(), and
catch when an invalid offset would create a pointer past the end of
the allocated space.

Check against the bitmap size in grub_f2fs_test_bit() test bit to avoid
reading past the end of the nat bitmap.

Signed-off-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/f2fs.c | 33 +++++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
index 63702214b..8898b235e 100644
--- a/grub-core/fs/f2fs.c
+++ b/grub-core/fs/f2fs.c
@@ -122,6 +122,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 #define F2FS_INLINE_DOTS          0x10  /* File having implicit dot dentries. */
 
 #define MAX_VOLUME_NAME           512
+#define MAX_NAT_BITMAP_SIZE       3900
 
 enum FILE_TYPE
 {
@@ -183,7 +184,7 @@ struct grub_f2fs_checkpoint
   grub_uint32_t                   checksum_offset;
   grub_uint64_t                   elapsed_time;
   grub_uint8_t                    alloc_type[MAX_ACTIVE_LOGS];
-  grub_uint8_t                    sit_nat_version_bitmap[3900];
+  grub_uint8_t                    sit_nat_version_bitmap[MAX_NAT_BITMAP_SIZE];
   grub_uint32_t                   checksum;
 } GRUB_PACKED;
 
@@ -302,6 +303,7 @@ struct grub_f2fs_data
 
   struct grub_f2fs_nat_journal    nat_j;
   char                            *nat_bitmap;
+  grub_uint32_t                   nat_bitmap_size;
 
   grub_disk_t                     disk;
   struct grub_f2fs_node           *inode;
@@ -377,15 +379,20 @@ sum_blk_addr (struct grub_f2fs_data *data, int base, int type)
 }
 
 static void *
-nat_bitmap_ptr (struct grub_f2fs_data *data)
+nat_bitmap_ptr (struct grub_f2fs_data *data, grub_uint32_t *nat_bitmap_size)
 {
   struct grub_f2fs_checkpoint *ckpt = &data->ckpt;
   grub_uint32_t offset;
+  *nat_bitmap_size = MAX_NAT_BITMAP_SIZE;
 
   if (grub_le_to_cpu32 (data->sblock.cp_payload) > 0)
     return ckpt->sit_nat_version_bitmap;
 
   offset = grub_le_to_cpu32 (ckpt->sit_ver_bitmap_bytesize);
+  if (offset >= MAX_NAT_BITMAP_SIZE)
+     return NULL;
+
+  *nat_bitmap_size = *nat_bitmap_size - offset;
 
   return ckpt->sit_nat_version_bitmap + offset;
 }
@@ -438,11 +445,15 @@ grub_f2fs_crc_valid (grub_uint32_t blk_crc, void *buf, const grub_uint32_t len)
 }
 
 static int
-grub_f2fs_test_bit (grub_uint32_t nr, const char *p)
+grub_f2fs_test_bit (grub_uint32_t nr, const char *p, grub_uint32_t len)
 {
   int mask;
+  grub_uint32_t shifted_nr = (nr >> 3);
 
-  p += (nr >> 3);
+  if (shifted_nr >= len)
+    return -1;
+
+  p += shifted_nr;
   mask = 1 << (7 - (nr & 0x07));
 
   return mask & *p;
@@ -662,6 +673,7 @@ get_node_blkaddr (struct grub_f2fs_data *data, grub_uint32_t nid)
   grub_uint32_t seg_off, block_off, entry_off, block_addr;
   grub_uint32_t blkaddr = 0;
   grub_err_t err;
+  int result_bit;
 
   err = get_blkaddr_from_nat_journal (data, nid, &blkaddr);
   if (err != GRUB_ERR_NONE)
@@ -682,8 +694,15 @@ get_node_blkaddr (struct grub_f2fs_data *data, grub_uint32_t nid)
         ((seg_off * data->blocks_per_seg) << 1) +
         (block_off & (data->blocks_per_seg - 1));
 
-  if (grub_f2fs_test_bit (block_off, data->nat_bitmap))
+  result_bit = grub_f2fs_test_bit (block_off, data->nat_bitmap,
+                                   data->nat_bitmap_size);
+  if (result_bit > 0)
     block_addr += data->blocks_per_seg;
+  else if (result_bit == -1)
+    {
+      grub_free (nat_block);
+      return 0;
+    }
 
   err = grub_f2fs_block_read (data, block_addr, nat_block);
   if (err)
@@ -833,7 +852,9 @@ grub_f2fs_mount (grub_disk_t disk)
   if (err)
     goto fail;
 
-  data->nat_bitmap = nat_bitmap_ptr (data);
+  data->nat_bitmap = nat_bitmap_ptr (data, &data->nat_bitmap_size);
+  if (data->nat_bitmap == NULL)
+    goto fail;
 
   err = get_nat_journal (data);
   if (err)
-- 
2.11.0


