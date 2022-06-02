Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nwmbD-00087D-OX
	for mharc-grub-devel@gnu.org; Thu, 02 Jun 2022 11:18:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1nwmb3-00085f-La
 for grub-devel@gnu.org; Thu, 02 Jun 2022 11:18:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:33434)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1nwmax-00075V-7h
 for grub-devel@gnu.org; Thu, 02 Jun 2022 11:18:46 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 252E1Dti031806
 for <grub-devel@gnu.org>; Thu, 2 Jun 2022 15:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=7KQH9zZzG6nZGtUl41owDJHoLlZIuco5r5nSTHKspXA=;
 b=k6FC3W7jkzsIDwYsFxz7rR5szQizjVdmwEQbTFt1tU7U0whaqMpsa+9FZrLqP2xGUKIO
 YWB5297YbPskA7hbgrb6VAxZ2adSaz9Hx609jKJ1ReCeEJ9nC5T/Xy00O73CH4PY6ldj
 WgUjGN+C6PzUWss8HC1rr/f63U0KNabIKp8Mn1D3tk3Y0vPbrSqYn+u0ohPUV8Aml/EZ
 /lyQtaLH0C5xiqHKd0DzX5MdC4d/y25Mx6EiZd/y6NUQXkpcHdVFhouxZgXpjXv2KT4V
 yoJt5EF7E2CofR2h0X89M5LyyRW99eh4SEWBkdgTqUbDEG6xZi9hEhkfIWHNM7rmLVl4 RQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gbc4xttbu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Jun 2022 15:18:40 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 252FAHl4024600
 for <grub-devel@gnu.org>; Thu, 2 Jun 2022 15:18:39 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2176.outbound.protection.outlook.com [104.47.55.176])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gc8hy97gc-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Jun 2022 15:18:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GYNYYtQgRRX8EGWLZhYSbRtnSOF3KPLnVgX3O6rFS0WInRGhsQAE7zJk1Zt8K7cLnpzE3CNK3Gn6kUTcDzWiG+eyuCnRCREzhvjlypClacF/RqMSt78nZ8s+EnRhEvzc44/miPDimZnEoZBA239nE3FsPhisHs0C4/F5oEaISlS0Xeh/Vs8L1Vzfm+kkTABwC5GpkxwyjNm7TJRU4xP/RA1dnekWBT3VN4smXh4CiIa7CaPeHblkgJ40J7U1KCrykSxyxwdq1GECpsMpbBDbcHVnxTGP6knaXwri6EeamY3MrI4LWWiefEzNDpm3mcXiMspzl6wCBnPOIqtWX8uisQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7KQH9zZzG6nZGtUl41owDJHoLlZIuco5r5nSTHKspXA=;
 b=a7V7x65rtAZAzQdKSwrUJzJEk1enP970cy8jBCmr1Un13YKbMIVnQlxsWXs+7T4AhHvp/1uWRJPURAwHmEVm4/RYBshmv43wgCtYkteQIL30pkBswKPHomjxhQn8Lt+OTAurfyzg433z3lGOAFVd1YcOgTJ46r1F532ZCEdKlQ22rrQhn9O+V+HYORenvjyafZKt9ReLQHYJXIqRudQeOViXCZ/+tx9rJjgfKfnkgnyorQK6hAmf8T9A4YYwEVeOPwfZUUTLUxMtmDsPc3W2ck7C7NIbOS7pCg0tX6bzphwgqxctbl6HMR074D7nsh52pFjt1Sb0q54W5SsmzdS3ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7KQH9zZzG6nZGtUl41owDJHoLlZIuco5r5nSTHKspXA=;
 b=ma9qroe6dyLLuV4oyA04wxC2UPvhrleDSdmUIUUn0TonBC1uVW0b/MLq0t4kFtsM38izHmngE9FLn4jNuf8/F5Siyj1OmfEFsG23VfoMFP6+NWx12KpJNdiulIEg6/YVRvwG6KDpwo2RX/tjNOJ9ez/Ccuu0XnmYksXT1yNTv+Y=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by DM6PR10MB3114.namprd10.prod.outlook.com (2603:10b6:5:1a1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5293.13; Thu, 2 Jun
 2022 15:18:38 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::e9cb:e1ca:8189:f191]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::e9cb:e1ca:8189:f191%7]) with mapi id 15.20.5293.020; Thu, 2 Jun 2022
 15:18:38 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 2/2] fs/zfs/zfs.c: zfs_mount() - avoid pointer downcasting
Date: Thu,  2 Jun 2022 15:18:27 +0000
Message-Id: <b631d1a49aec0f15064312b585d087c93d505521.1654182611.git.jag.raman@oracle.com>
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
X-MS-Office365-Filtering-Correlation-Id: 56a19732-66e5-4ef6-d874-08da44ab2b14
X-MS-TrafficTypeDiagnostic: DM6PR10MB3114:EE_
X-Microsoft-Antispam-PRVS: <DM6PR10MB311489742F7BEC9B54936E5790DE9@DM6PR10MB3114.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: d6MhjBSmHg+sd7YQlN5BHkbwh1vhFNAQKRiOx9zrcqa7f82soMbp3+EhxlIdfJ1k0U+7Y+f8FRIW+UiyLdo4VGgxnVsLfmtR4+fvu4wWxfnA3dsTt1sYdcbF3rpv1iMepgKKcR8zjbs5udrHti9UuHrLu4PfvtsjrxhhyUP5fTtyCxElTmPt+j2aSkbA/qCW1AnE5kniy4jVdg0A6aW/OrF8LTx3UoEJqrb4MzGu0CM0UXkjafNBbCxpo4wx1wPyacTmWWt80zEAxI4jC3gBA/OffAueN/zD7wFb8RfbV02HP2oy4dFEns5jSTZ3qLswjcGgJcxpaqLICWDU9Yz+DvXYD+ICcy4EQjy/mPTIgx4Rw8riSiTLDjiWx5bJQNNHjCRLito6/8r31PUyyDsDT75bLc9cRAVT+i8t4v8WvEeo2Db+iUlbXIukgtHElqSaxNlqUR6mwfEJM5nAHfiKa5BuMwbJl8HCoAqx3mCrttT/WihuGOvC4+JRwLDTWXzQv+1k+u8fZUGol1iAeZy6yJ91x18gJ2a/iSzBFeP6J2qWf8GXLDmAVxW7wYyd8FFHv4qGDpo7Uv8SFUEeOQwUqjpRflxZKOV0/+/aujbrxGc+nz2nxaw9nPxmw9ndlVj/O+3iq/Ta5ZGbGp15MAAPkGKw/c55rMXKo5Y/sdBHoS95U1Wi3fESM5/IyCSP5769F4A1wMcEUm6dPSDyWJxa3Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(508600001)(4326008)(2906002)(83380400001)(6512007)(6486002)(26005)(6506007)(316002)(38350700002)(36756003)(66476007)(66556008)(66946007)(6666004)(38100700002)(2616005)(6916009)(107886003)(5660300002)(52116002)(8936002)(186003)(86362001)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PMuevVqvaqqdKco83dyYhkM0T7nea0sl944bHrnrXgtKvPVJswrhdRlAvryU?=
 =?us-ascii?Q?TyQ69UtM44tdWAY/0zsWkCiSEpF+HXw9PbN4QqyLU7KhkpTS60GGbimIqaZ/?=
 =?us-ascii?Q?R6TXUlOhKpeHnZRjRASxJoqbkCq/AkeAdMeKsZF2hdfPjGom7kpbMOCWQwHe?=
 =?us-ascii?Q?njLKcFyk1c8U1GyNJ0eqTccDr8plsClRgaDnkGABX310EWlLFhHE41eJrcLz?=
 =?us-ascii?Q?/HsTGrVuoYF0q6FeyNBJIAeYZSFVlwuc1zJ96f3AUmF4BkZlmK374TqaBro4?=
 =?us-ascii?Q?Pd+k6BfUYY62g9hHBfD7+nuZIF+xaR072BbucQeLw1ZmcRDAlUH3nOo3jHUa?=
 =?us-ascii?Q?7HvegqOSFroaLpnpbd01MaKWh3oakK3Dh7LZJjPUiiMBwGa9sworBA+WyxJ9?=
 =?us-ascii?Q?CUYDAmgrjp8TcdN/0K1rBIe+4rCD2JfhZwOfQoT99N+/qrvdonMafZbMoXff?=
 =?us-ascii?Q?TUwR+JLtG4uCdp2Uksdnr9Y7MNJxKtqWvpImbWT/W3O9NHwbt4nzSoniSwDX?=
 =?us-ascii?Q?hcug0Wm2XRAACWdo5p2xF5mZVKmhZv/2FTodfUWdMdhU5v6LZxGcpqgAxfuH?=
 =?us-ascii?Q?r4R7sdZONM3cb0YFhMlVjFi3p8/oFEnY5Lx9WUc53+6ooKPMyKRkt1rUmkz1?=
 =?us-ascii?Q?7DPogZaUnbCf07pCEOoiPQvbtz0PL67qW3uvYYZvw/6LZUu+9rk+Z3f/k04r?=
 =?us-ascii?Q?KLqVbOCzcGG13yHqQMeH2vvRyYNP/CUQsqS7BHSlHZwljxBTH8FLHTag+IBs?=
 =?us-ascii?Q?nPMVE2yZT9BO1XrEqcAb12Om5Caaz1xAg+KBfqDGpFMibMAaJOxwgOY5kKP1?=
 =?us-ascii?Q?IcOYHQwBJrv0/NqyRiw3UdgZ4vden+/KLW6vS+5bNmN9Ksyx4ocTvJXS0Pm5?=
 =?us-ascii?Q?fp4e2IdgN+/VJNqs7M0ibHbDa6dQct/hmNoUk+/eT4djvhX7u0FNdfxf/ZNZ?=
 =?us-ascii?Q?tlJfIjoppf9OKygtA+co9qEwsgFPbx9s/5TNxhumGBSyH7IeCxM2UGltRat/?=
 =?us-ascii?Q?L9KGWBMTIwNr5ZplhBvJUgoDQovny4VOvuEzRMvMW3ij4ER/nsxQdGUhZ7IJ?=
 =?us-ascii?Q?PeDrQmCI8Ms4IvcuhUkOeAPryA3SnvGcVqwHZzPmiadFoUSShl3X4tvoD4hL?=
 =?us-ascii?Q?oeg36/dtDK1ttUW18BDwCHF3B8iZGc/HpAHsqbuWhQHJMHXE8+4AlsCNebFv?=
 =?us-ascii?Q?DUsEw0MQIDrYMD4IAoi1nKBDnORMHoEjP0aRr5TllIvtOI7OXJyosgnHNRch?=
 =?us-ascii?Q?fdG2y+bILOW1JH53nS8nEXBkU5irBRv1vOnJYBrE+Bmg0AjAdEA9XsNoSZsb?=
 =?us-ascii?Q?HoZqn5KLnP3zGAWamEKLQXSXVT4xLKtw3g1vhYDExHdhb4L+8zprV3/ZOWTw?=
 =?us-ascii?Q?zeHXscubew5SR7yACGEi/ssKhlQ9QoMltdwVAIXoGMmqIGIPM31eYE+8X/4A?=
 =?us-ascii?Q?i6uD0QZQCTWnBA7VAX4RM7qaG+bP1s/RUBg9eLYpNlAB5e9p4K16Ww0NvO8U?=
 =?us-ascii?Q?+g+uVopySzCsimRmSfwyQW/tuGf2R4nnBhW3p0iUhZgh0QsPTgMt5exwSt+v?=
 =?us-ascii?Q?7RlA3S5cJq9y8qVKhju/3WbWOjvLhQ8TF6mse/sNXyqvxdcTu310i5oM6ctg?=
 =?us-ascii?Q?ZpoMaNzf+76JC5IkjbHdCuWXUltIkwymeJCtVh7qA0MkSQ0u/Ws34oJ8CGOz?=
 =?us-ascii?Q?boPS29uCCcQ0l4XnrvAHfg6MZufn8GDgwb5Wg/k5vDUdnFfkJB1N0OPxnWV3?=
 =?us-ascii?Q?95VaIAAyiQ=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56a19732-66e5-4ef6-d874-08da44ab2b14
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jun 2022 15:18:38.0947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IUX2UX5khTnfB+3aD26IxH0mK5jIVA9P90jndtbOQ5Jdqq87M6cENvLdlWU4pGOwvCshaJipWR4yLQQtobUUIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB3114
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-02_04:2022-06-02,
 2022-06-02 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 suspectscore=0
 mlxlogscore=999 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206020065
X-Proofpoint-GUID: 9RuBq7DuL84ygsi4JkcI3NX6hvIUMrKl
X-Proofpoint-ORIG-GUID: 9RuBq7DuL84ygsi4JkcI3NX6hvIUMrKl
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

Coverity reports that while loopis in the following functions uses
tainted data as boundary:
  zfs_mount() -> check_mos_features() -> dnode_get() -> zfs_log2()
  zfs_mount() -> grub_memmove()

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

  This patch converts the "osp" pointer in zfs_mount() from a "void" type
  to "objset_phys_t" type to address this issue.

We are not sure if there are any other reasons why Coverity flags the
downcast. However, the fix for alignment issue masks/suppresses any
other issues from showing up.

Fixes: CID 314023

Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index d9c79663b..ffa0e5863 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -3643,7 +3643,7 @@ zfs_mount (grub_device_t dev)
 {
   struct grub_zfs_data *data = 0;
   grub_err_t err;
-  void *osp = 0;
+  objset_phys_t *osp = 0;
   grub_size_t ospsize;
   grub_zfs_endian_t ub_endian = GRUB_ZFS_UNKNOWN_ENDIAN;
   uberblock_t *ub;
@@ -3681,7 +3681,7 @@ zfs_mount (grub_device_t dev)
 	       ? GRUB_ZFS_LITTLE_ENDIAN : GRUB_ZFS_BIG_ENDIAN);
 
   err = zio_read (&ub->ub_rootbp, ub_endian,
-		  &osp, &ospsize, data);
+		  (void **) &osp, &ospsize, data);
   if (err)
     {
       zfs_unmount (data);
@@ -3697,8 +3697,7 @@ zfs_mount (grub_device_t dev)
     }
 
   if (ub->ub_version >= SPA_VERSION_FEATURES &&
-      check_mos_features(&((objset_phys_t *) osp)->os_meta_dnode,ub_endian,
-			 data) != 0)
+      check_mos_features(&osp->os_meta_dnode, ub_endian, data) != 0)
     {
       grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
       grub_free (osp);
@@ -3707,8 +3706,7 @@ zfs_mount (grub_device_t dev)
     }
 
   /* Got the MOS. Save it at the memory addr MOS. */
-  grub_memmove (&(data->mos.dn), &((objset_phys_t *) osp)->os_meta_dnode,
-		DNODE_SIZE);
+  grub_memmove (&(data->mos.dn), &osp->os_meta_dnode, DNODE_SIZE);
   data->mos.endian = (grub_zfs_to_cpu64 (ub->ub_rootbp.blk_prop,
 					 ub_endian) >> 63) & 1;
   grub_free (osp);
-- 
2.31.1


