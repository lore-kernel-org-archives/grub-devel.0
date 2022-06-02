Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nwmbF-000882-F8
	for mharc-grub-devel@gnu.org; Thu, 02 Jun 2022 11:19:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39920)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1nwmb3-00085e-Vk
 for grub-devel@gnu.org; Thu, 02 Jun 2022 11:18:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:32556)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1nwmax-00075S-7s
 for grub-devel@gnu.org; Thu, 02 Jun 2022 11:18:47 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 252FHeVQ017216
 for <grub-devel@gnu.org>; Thu, 2 Jun 2022 15:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=J4RZN0TpjHNBSx/LRhCfTUsOGZmJhaCDZHoMt8sbH3k=;
 b=AZ2wJtvVKthsw0OYdqJ53+CshlYI8h3AeZwTJb1FjaMmu7uWb0GnfyPZBmzsf/ppPUdk
 THtxth1lx88A+7KzxPTyfBpFsHw5lZtYi5NMh5e51CQRCjmjvGghkDqS1VdF3sLfPzKR
 V2pxGJXWISgFybu+QF+tQuOqwVxEJHmJMDHRtM8Z5k0MhMdBkKVNJnkVKQw4E+vJwoJP
 7/5WSzMVgSOIq7uiv1Rk53dkMOOpxke5+YcLyboq48M1sJ1Zh5PQCI+qBQp0DfQIiBdH
 w3aqNvQYdIJb1Fpz1ulIlJHbCNvclEH5PtrxhjTINZ1Hu/YmqHdnZyrrV98l23QAww5z OQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gbc6xapvr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Jun 2022 15:18:39 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 252FAHl3024600
 for <grub-devel@gnu.org>; Thu, 2 Jun 2022 15:18:38 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2176.outbound.protection.outlook.com [104.47.55.176])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gc8hy97gc-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Jun 2022 15:18:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IvSFnDMfkghkSc+OcGWMfHJBZVa5DJHWJspYnDFjEtz71QfZwHS4NUSvfswp7QoyODTpp0KEpOtQxIriwY96ij5VvydFr0cXPVjnxxytgDNKxKUrpvz7FxO3ITygZ/NP5QfladyN9BkuVFRFM4TXlQzzNR1IHYyiY4kxBf08Qmd5niV27nnCDPkq6tT8nKV6ZerZPjGXjFck25HlNErzJXEHiFR+3i2KV9f5aqYk8V903Jvij4AqSLmTYQDHd+3KTY+Y1yMbdP6uB8F90Z6SCHKbLZX/r5f0+evSO2vloC7uO4ZFqhcFkAnyh88SH03/HlvRTeupE9dmqKBZlWhu+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J4RZN0TpjHNBSx/LRhCfTUsOGZmJhaCDZHoMt8sbH3k=;
 b=dFqBmdAF6eJs1zAY/iIqv0ZoAu6xjNZaw8Qr3gSJaZ29PwVBtki9SrSnPZzSRz4TB4kzUT4BgNo5I4AidVaf5FmI+SeHwbvD4k4ofq7mQPH4bAJ1N1tofOD+TsHCTc+jHJ8sU++oXH/3joKqIh3kSCwh+olDNfozyqJ6+f1ZXSfPej+lPZtt1wSgdXL0PCp4+VvHt+s+dOx7vmSXekCgtMLSljALS5y4aJa03xw8edOaT4wJHx6wASRVG1Wm1K8c3zP9KChISUVNSA9OQBpxPuVHXcNSmjZ4Hs52ia3E5MYV6h+AOvAnalv15wlkqkIBEBElVxrJebha8Dn8RUMzRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J4RZN0TpjHNBSx/LRhCfTUsOGZmJhaCDZHoMt8sbH3k=;
 b=iCACknHmFsyuyjAmzs2A1bRtEy5KbU2j6bNXaTDO9a+PMDk3bI/SYivQcirI739p3A8trodJ/QH66Rdr7FmbdWbbM37q8AYYzkoEmmdfaKj6chwJRFNnSvaU/EF4C2aTYkJNUOEmc8lfby2O+kHRM8pgvNAYKct4SYS1f5oyoGQ=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by DM6PR10MB3114.namprd10.prod.outlook.com (2603:10b6:5:1a1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5293.13; Thu, 2 Jun
 2022 15:18:37 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::e9cb:e1ca:8189:f191]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::e9cb:e1ca:8189:f191%7]) with mapi id 15.20.5293.020; Thu, 2 Jun 2022
 15:18:37 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 1/2] fs/zfs/zfs.c: make_mdn() - avoid pointer downcasting
Date: Thu,  2 Jun 2022 15:18:26 +0000
Message-Id: <12c203f7e66bde4bc22f406226f8c043923e5d3a.1654182611.git.jag.raman@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1654182611.git.jag.raman@oracle.com>
References: <cover.1654182611.git.jag.raman@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA9PR13CA0135.namprd13.prod.outlook.com
 (2603:10b6:806:27::20) To MN2PR10MB4013.namprd10.prod.outlook.com
 (2603:10b6:208:185::25)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: dbd7e472-1a6b-4643-0746-08da44ab2aa0
X-MS-TrafficTypeDiagnostic: DM6PR10MB3114:EE_
X-Microsoft-Antispam-PRVS: <DM6PR10MB3114C417D95516D38F40C91890DE9@DM6PR10MB3114.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: mkdqej8lxnkqeLrDWi5Pl84tMHCrv1akMmndmZFY3iUnk2E7BSCx8J6p4FL980GCPU4w5GOXrXCwO/T7Ks2sit3V0A+XiHhiQkE9Twh9APnD+n/cPLmrsT7QLmCpBSsIGOjjLfvHxwquXXTgnMReOWRwc+u8yNp6A+Ozv3pvGfKpWcC7SLc3HhWZGc3zDVTK1ZM+8cc0s3UzVY382ASEs8qbYK9QbHQUoE1XX9UoJUbRss7/SuZYoN4p8nn6vo1xf+GxI5sfhkHjaCS/zwbGXUPUrr/3nq6bZfvNkF+hkfD/Ht5ti6nhO/a48e0vOcm1DCSWqDAhF1ClK6uSfSEcx8aoRbfvionC62JUOAV5JrRZ+aLNpZqF+4YiRm5xUfX8InthP36H1MG3v00J6vbVFlYAYJ39mhG51VpNmyBx1tJWZp2skGd7kakTozDHAKwQXWkdH5rPbbxAPR0S6Tcjgn/dr0Li2YkbDAGaB4LIrgcYaYS00rzevNwFrjYT3a1L1X2qnGy4iNTkecNY3Sz3UdrsGqpyR2BYBrdEmiynUZQ3nGXp+8yleow5KmoPBEOzUjbaMLP/+k+dlmFKPRxg0mnsFkQl4bTibzYytVydll6IXRmIYKoR8YVgVsjX4HZHWEklbhQUoIr2kNwISK2XpeuTsnSDaY3P6K8xMRvr0nsEWRVj+He1qVD/B2GeEcQp8UiQ3+pCj9b3PUds+zwduw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(508600001)(4326008)(2906002)(83380400001)(6512007)(6486002)(26005)(6506007)(316002)(38350700002)(36756003)(66476007)(66556008)(66946007)(6666004)(38100700002)(2616005)(6916009)(107886003)(5660300002)(52116002)(8936002)(186003)(86362001)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l7T+RyqIcPpFmRp38eFNNL9fDKvOSa29Pij9Ndz1IHU3Zboj3RXBFwYKNFGh?=
 =?us-ascii?Q?IEygcNCAk1BHLQkPsrTVEzqXxZ0a3s4RoVTmh2MC1hPUm1EnVsdbtV7eCNcl?=
 =?us-ascii?Q?OseqnCeamzrrpAYWbM6yuHZc8/uCdp/icNhS8Lhg2f5QfKCaVFBNC9dyjcRG?=
 =?us-ascii?Q?E6eTAVMW2mwL1c48sJgcpHC81BqzEPTuVLlTr1CPnHSqHAm45VPC9yOc2vNj?=
 =?us-ascii?Q?CKf8c4PVi2/SE4ldgIfcwTkDWOvOxa3G85KUQEJLQvvMjKc/x5ctXxOkZdDe?=
 =?us-ascii?Q?t3KWWLI2A0BHZrVQMkqoqNefWiP3HajgE7Rm1o34FZBdZMUq5Kzav8/XHfFN?=
 =?us-ascii?Q?8Dv5HNrew50FRr8s/objzJHxvscEzWy+hmzKYV+xwRjpz6l1yVbarGoQyaMi?=
 =?us-ascii?Q?eSwH7kwyaXUzJWQgHnZGnIRppCZyDSIKb8ZLupEydevp+SX8J6j4h1Q9y7w4?=
 =?us-ascii?Q?VdH8SqKHD89R4i2z9yLZc+OkhmXiJuKmBFjNOqOsa0dHcdjTmcTegjdSFikU?=
 =?us-ascii?Q?5JodSQyEF6m3KAPA0tDLC5cMt34EmHAM/4M+eeBL4UDcyNK1Gd48E0VRN3hs?=
 =?us-ascii?Q?Z3Md6jPD3iVyIOOZzwzTL534Ai5eZCeTMugG7UGHoFa9gEzkCrNz8lumQJQM?=
 =?us-ascii?Q?7X4yb71XzvJXkVeCYd21vmP1o+0ytQp5RCQ63el5wvQQt08HGCRW1xXu7nx0?=
 =?us-ascii?Q?gLM+841/TLMM2Tim6Fd+uVo300DBL+wXcNb+KcwZ3k4jeNHT8QxPmp9l1ieE?=
 =?us-ascii?Q?hXdyiZkzn5iqZULgRw6Y2uLvpEa2qGZxGsHNFwFL634SlsrqNS3SOPQPl4sA?=
 =?us-ascii?Q?R954AE5M3faoQ5SV4Z7yYqSD+L9GqnVC2w8n5r1DgFM+sEQKEe6Eeiq48xY2?=
 =?us-ascii?Q?uGVgANMEFRPXjL26wgpjiqY8RPL72j4P19WtM/mgL1KddV05pvWwD8p75WcC?=
 =?us-ascii?Q?VCwTxxZzzt80J4cxWHjE/6rLpt3nCp28AnE0ua7ZW0/qv/y40rx/XPO0pCTh?=
 =?us-ascii?Q?wlvFCkO1YopZ8p7QcHksKn1ZOQ9j4AAE+PEGnEKrjfHHVa36B834PGnjWtEn?=
 =?us-ascii?Q?kvibAY3sz1DHCN7Nq8mnTkp4a3zMx1bL610QUcah4Hy5BRoDd6jEBXtoB1Oj?=
 =?us-ascii?Q?ZdPDdoNyKNPbCxAoXF4CfS31sBi72M4xc9z4YHt9NzBgFUcM0tKFewrjNx+h?=
 =?us-ascii?Q?WttIXMrtpYVjwmAkI46KTEfEjuYINK/Ut3lE1zKIK4utYjoQNyuDib0RvkBF?=
 =?us-ascii?Q?26Lfu7qN+9Eg/nVEK+jAzo0hHQf8PbulCijnL20Bpp7Fmapq63RFcS6hF6IN?=
 =?us-ascii?Q?JrgR9PXPOOlITLb49AWrK6fep65gb2giwx99eUAEFxPIj3g4klqCWG/D9TGg?=
 =?us-ascii?Q?dfOQzB+czcBs/Cpb4IIWHC+cLPN5RNKqE1zKADa4LhUXeTWz1CyoKAkh6dZa?=
 =?us-ascii?Q?iBCgB/QeNq1B6wPm4ySh9Y0ttEaBR5xhJvutKkWVJc8jiUgrDvfwEazK4fa6?=
 =?us-ascii?Q?bnHyye+LAW4fntFfu8sRxQSsF3nRFuPMuH876Jf6KfD9z5nQ2b1ArdTI1odT?=
 =?us-ascii?Q?9jLh2UjpmZbowGdTMpaBLYpGExmfQhNNtOkE2QRf1XR5bCVWbLS4D6sWNREy?=
 =?us-ascii?Q?V3WLW1uIRFqK96mqxXUPrDzBuXa2pdJjrkuAQ8ly1NjUnNGdjHKVkPQPw080?=
 =?us-ascii?Q?3LrAS74D8YTH/jzdBWE/jjTQHyOypFZfhTgysHlrx37brb2Zurs2pVlgpt8K?=
 =?us-ascii?Q?dx31IYdQbg=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbd7e472-1a6b-4643-0746-08da44ab2aa0
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jun 2022 15:18:37.2979 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YJHhZwWp40mzMvyW4Fl7DCBJEfw0v6MID61T0zRxIQR+oxspsCVtrXXRn5EgUQaC+RBY1rlUUx+Ig6+Tn/qRaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB3114
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-02_04:2022-06-02,
 2022-06-02 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 suspectscore=0
 mlxlogscore=999 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206020065
X-Proofpoint-GUID: nkhEtBTcEb6yOHUjGrHwA9TakLV2c38B
X-Proofpoint-ORIG-GUID: nkhEtBTcEb6yOHUjGrHwA9TakLV2c38B
Received-SPF: pass client-ip=205.220.177.32; envelope-from=jag.raman@oracle.com;
 helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 02 Jun 2022 15:18:50 -0000

Coverity reports that the while loop in the following function uses
tainted data as boundary:
  fill_fs_info() -> dnode_get() -> zfs_log2()

The tainted originated from:
  fill_fs_info() -> make_mdn()

The defect type is "Untrusted loop bound" caused as a result of
"tainted_data_downcast". Coverity does not like the pointer downcast
here and we need to address it.

We believe Coverity flags pointer downcast for the following two
reasons:
1. External data: The pointer downcast could indicate that the source is
  external data, which we need to further sanitize - such as verifying its
  limits. In this case, the data is read from an external source, which is
  a disk. But, zio_read(), which reads the data from the disk, sanitizes it
  using a checksum. checksum is the best facility that ZFS offers to verify
  external data, and we don't believe a better way exists. Therefore, no
  further action is possible for this.

2. Corruption due to alignment: downcasting a pointer from a strict type
  to less strict type could result in data corruption. For example, the
  following cast would corrupt because uint32_t is 4-byte aligned, and
  won't be able to point to 0x1003 which is not 4-byte aligned.
    uint8_t *ptr = 0x1003;
    uint32_t *word = ptr; (incorrect, alignment issues)

  This patch converts the "osp" pointer in make_mdn() from a "void" type
  to "objset_phys_t" type to address this issue.

We are not sure if there are any other reasons why Coverity flags the
downcast. However, the fix for alignment issue masks/suppresses any
other issues from showing up.

Fixes: CID 314020

Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 63b82abf3..d9c79663b 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -3156,7 +3156,7 @@ get_filesystem_dnode (dnode_end_t * mosmdn, char *fsname,
 static grub_err_t
 make_mdn (dnode_end_t * mdn, struct grub_zfs_data *data)
 {
-  void *osp;
+  objset_phys_t *osp;
   blkptr_t *bp;
   grub_size_t ospsize = 0;
   grub_err_t err;
@@ -3164,7 +3164,7 @@ make_mdn (dnode_end_t * mdn, struct grub_zfs_data *data)
   grub_dprintf ("zfs", "endian = %d\n", mdn->endian);
 
   bp = &(((dsl_dataset_phys_t *) DN_BONUS (&mdn->dn))->ds_bp);
-  err = zio_read (bp, mdn->endian, &osp, &ospsize, data);
+  err = zio_read (bp, mdn->endian, (void **) &osp, &ospsize, data);
   if (err)
     return err;
   if (ospsize < OBJSET_PHYS_SIZE_V14)
@@ -3175,7 +3175,7 @@ make_mdn (dnode_end_t * mdn, struct grub_zfs_data *data)
 
   mdn->endian = (grub_zfs_to_cpu64 (bp->blk_prop, mdn->endian)>>63) & 1;
   grub_memmove ((char *) &(mdn->dn),
-		(char *) &((objset_phys_t *) osp)->os_meta_dnode, DNODE_SIZE);
+		(char *) &(osp)->os_meta_dnode, DNODE_SIZE);
   grub_free (osp);
   return GRUB_ERR_NONE;
 }
-- 
2.31.1


