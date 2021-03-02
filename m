Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9N9-0003p5-Vi
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33374)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N9-0003my-79
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:51 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53468)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N4-0008U2-N5
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:50 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx4AR038956
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=LtNtnvabdxT2rHUjGYRZZVRmDokWx2d6+TtwWI88nrI=;
 b=hBqPskOF6fWa2m/qHroWY6p9useCH7c9LSiN7+i8maqabQDqK0bnkhFpn68SBMqu0qOY
 VjQPiYWwKqX2gTkbY/DCRATySKH7FgMW8sPqOtQ6G9WsvOof8K9jEA+cE2YLPLfrAaEp
 a+ACE7LNmrIf/BKAQJv04R1v9DLY92ot/QYpPaIUZ8v1IsgoRyaoBpzC4S5VwK9EA9rZ
 y2NkWCrCcIwukqUbFcjYdC8wPmCa9WvMvQH+OrYNpuRBS83S0pHDOhG2vy4X91KdAzaV
 Ghepbgr2Xb/kN90XZT7G9t1W0vqBOq/4z23MD8i8VOpcKcJj3nqFLye7UDkiNvGNFJ+d yQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2130.oracle.com with ESMTP id 36ybkb8qyb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:45 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u1177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:45 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ez3iB/l9ULiqACRqNY0iChafxYuB6twmxxMypMDlSxHKCqzu32BeweTiGIdljJAT9VGRcOrUiL3t7Pg1azCosTzvc2cRXtt8aPEQWcD4bVfMZ8RQR8eO84oXJZm5UU/lfG/FAmVfx8ETFz6o2TB2om28NINHNT2Aib5SD5i14ZJbQMjHoJ0+p3Nl33aQb00bA6qXgDik/WapQyj3sn4TxwYDYu9dFU38xnH5xQS5cLMp2/0xp2b3oaC5hB1JoBzXZvETf5ivhDtgrXXSONjkzyFYCEnF11vSOCIrotPOrlD178i6FKGlCCx6cbxs5dyG18FfFCMembT+f6GwcxpN4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtNtnvabdxT2rHUjGYRZZVRmDokWx2d6+TtwWI88nrI=;
 b=CERkpV/lAPKd0mPz2DRNw+SZerbBpVOMd7W4mgYgzbSPdD7GB32YxFWtTiVra9JI3k8o4TdRlJTr/S5Mn6XWkAm4GsN6g+oDU7ArXCpeMcExhxP50zmBzy2SaHWbTTmJ2xbmQ8VS10zjhv21qPJyDEnZyAcXNIdjH+PNyw0kUT/nJJJqemPVD9cFC/x8UBhZduvYKKhRH1fKuhxbUgKxtpjVN5PllCozkpRR8H0XKSUDNevhYfd2LSSFdaI9JnDGHrOdhCqY6SY6soHPJZCMdYmI8mSO0j5kJvy2mDExREY8fLmnQYk0JSXLjWFK+f36CGe7AUpq5q3OAKItLNhR+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtNtnvabdxT2rHUjGYRZZVRmDokWx2d6+TtwWI88nrI=;
 b=C4S4zQ914S2A+wtawXITrld7Bna/C/BzYlfuA8JVnx8Wzh+5SfewWBOsS0pu5ra0rvRWAuSHv5IBjzQ8zK7hAZdJ73Va0N8PivfZA/LwNfBAb6lIQGRRHJPQsJxJ+NLRSAW9DnRup6KFKeY1MbM4fJqus9CIEgLdkEicMxZZafw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:44 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 041/117] libgcrypt/mpi: Fix possible unintended sign
 extension
Date: Tue,  2 Mar 2021 19:00:48 +0100
Message-Id: <20210302180204.23887-41-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:13 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 6baa2337-9a6c-4746-c264-08d8dda572b3
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51923352C0E5692348CBF7A5E3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:962;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 0imKnr+w//Y6OC4nT5TuJcDc+ZHoK/8yx7mVp7Lu0rEfmDmYMe2hywKSTwuNvZhuw3qSvbuFfBsXDKeyIc9a+oawa8PGYVBWw/V/2GhcKzYc38sUJ6DVUnYnPLCVwrpsZ8fzk+B69KWIXeZ9Iw9W8ZBM6+nPx7t4nLf6lDUcYtQZKuW+HqF2ZVRy/psIRXrJFUmC+5YWznP36X5pGVJfmnA5cMusf6Tc2NL9TvzhoHpajwzmbg/tYBkf4gY2E1Mpg0TWmZ4W5n6cloiw/3BU4LAyjTOGJaQxbIEXOCuGoVo71G4uxtbORmgHjZTWuN2f188KwHNEjDaQmaAcjbZdycg+chewwDEi9meyoeiXdBfGXK9RnPYFHhopFV7CwUD2SurRVR0BuF0tb0bf5/mpyL19qXy1d79c6cTK9BSY0kxvR4t8VHNIFZOHTu+hwna6G/p1IHHNbeGP9f04Jbnxz0kgLwA3vid5C2LHI8n7mcLg66SeBr/0kHyP2r3WRYuOJNnGCNUdGfRf2UTnc6s3Jg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?TgDyDLm8veeX8LcYCvGmECS19HEZGlrGQklE5yHrwrDAq/IcGIZS2k4u8awj?=
 =?us-ascii?Q?Zq9NVgMhRIuQZeNopfH6SkE91PSn46Ge0gyFDMIsVeUDvt7t/ytWloHGrdiE?=
 =?us-ascii?Q?goUUVcK8tNTLr6uweM18vdJ50YQmiMHrA8Lxc0Am20I3sfX25SCKgACIGayo?=
 =?us-ascii?Q?iVxsHtDOtSiXvNJEPiFm1MQExkMJNKgGOkvDZjaLXwBcw8WdpjDk6fOscLWR?=
 =?us-ascii?Q?BFdJUiVAGsTlRviUzm9HDeBIG+qXVbIAQ12bxmC8oDDMTIzAhIw9R1hs6VBJ?=
 =?us-ascii?Q?7BOiEj35yIoVYB2tTNdXf+jZ/gktYGQ/oMH3QVo/iEPzvSNjYpsWAongTucJ?=
 =?us-ascii?Q?SbArWXgdEOERqRFyJ8HhT522fdBeojLQZUbFg9QzDp0Cn2SosX4Qp81dgvnX?=
 =?us-ascii?Q?YWjzn0nBRMBNvufzCVgx68JCtpdDEZw37Ld+R2SfQ6MQRLD7NYzusVy3P2yG?=
 =?us-ascii?Q?FPhXAuGxl1M8/YO0pIVBHHGO8NuUedeMLgA3RublHwZ553JSVN4i0keiOABC?=
 =?us-ascii?Q?eU+511IezeyeA1RmEaXz+LK5OtLLLGZSiOPwU5vyrPnE3MEL099DWJxMPnhN?=
 =?us-ascii?Q?O4SorYNaUeytAzIwTAxbOpIKDPvzjbrIklgS0aCgfnllz3r2iHaSrgtefzW9?=
 =?us-ascii?Q?HU9MrdgIb33zGV1njZyD+H04doGRt7uhRYtxgnupijyJMgR7cH43w6EHH2cu?=
 =?us-ascii?Q?wopAIzQw2A6oBV2jYapij1iHYlxTBC5rMW85OdS/tHu09RfZ2SmDCKPENMw8?=
 =?us-ascii?Q?ox0xrAn2u91lekqHvWEeNUZOnXM/3yx+BIn5HpaSGnVGBZ8G8ls/BBST50HL?=
 =?us-ascii?Q?pHZAjawfPIC4xMPCtbYnoBk1NPFB0NP3hti3bqpidW9ypB8RLB2FcIq3V/KA?=
 =?us-ascii?Q?v+BVLan60niVje4HpO0fEqHhUqkW7uRXwK4i3u/bn5EtaI9x8f9tvHdTvVlX?=
 =?us-ascii?Q?AeJQzA+dQMkuk72MVBjwlcOTFooPxYcOS1JegFtNR3Uv03XKxdFPW9RjDO3X?=
 =?us-ascii?Q?E37CCox8BAsL5RiDsDWSRG8ArhpEYc//L3BS7LH56Duiq1wjoPBePCZ4zAX5?=
 =?us-ascii?Q?SNq54N8RIuqYsj+1Bz8uoK2m+EYzS7Ee2uh6evuZeRq7Ne23Xj/WQ9oXGz27?=
 =?us-ascii?Q?XcBp1BlINEeG6FiEkSZhAEe4a/y0vJkTXqNyHIAjWHkBAREUcy6FNndFvTgl?=
 =?us-ascii?Q?S6dR6w35G3AbTqHWKAF/Aefn5zsUPHxrcKGD/qDXFIb4a2lbOT8beSymhnWw?=
 =?us-ascii?Q?rsL9VdEWmS8raG0vRDTupONok3dDUkJx+JP7xXX2KvnU8nu3FQAUO6JOWbe8?=
 =?us-ascii?Q?I7+vMsGS0U5oUOx+kkUbBiqr?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6baa2337-9a6c-4746-c264-08d8dda572b3
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:13.8689 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KHolrT9CUHFJfxH2FL9gOawYXpDdibT8drSOFKHp+opwYtHPp4lYEBwQk7e0s0lcT39Pw8HJao9iQHQrX6ENMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:51 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The array of unsigned char gets promoted to a signed 32-bit int before
it is finally promoted to a size_t. There is the possibility that this
may result in the signed-bit being set for the intermediate signed
32-bit int. We should ensure that the promotion is to the correct type
before we bitwise-OR the values.

Fixes: CID 96697

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/lib/libgcrypt/mpi/mpicoder.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/lib/libgcrypt/mpi/mpicoder.c b/grub-core/lib/libgcrypt/mpi/mpicoder.c
index a3435ed14..7ecad27b2 100644
--- a/grub-core/lib/libgcrypt/mpi/mpicoder.c
+++ b/grub-core/lib/libgcrypt/mpi/mpicoder.c
@@ -458,7 +458,7 @@ gcry_mpi_scan (struct gcry_mpi **ret_mpi, enum gcry_mpi_format format,
       if (len && len < 4)
         return gcry_error (GPG_ERR_TOO_SHORT);
 
-      n = (s[0] << 24 | s[1] << 16 | s[2] << 8 | s[3]);
+      n = ((size_t)s[0] << 24 | (size_t)s[1] << 16 | (size_t)s[2] << 8 | (size_t)s[3]);
       s += 4;
       if (len)
         len -= 4;
-- 
2.11.0


