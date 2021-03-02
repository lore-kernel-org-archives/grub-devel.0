Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mc-0002Fi-9X
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33046)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MY-000266-M2
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:14 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46344)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MV-0008OT-39
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:14 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Toe102175
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=SHCEiXSPfbd0oDvJLGbLkhZ+51RPCTjLgdjFUa5l7cU=;
 b=xvgVAa8TAKXusNQUkKkVGYJygaotU+bng3txEIJs6VIVlRLX1r0PrBHQ/8Qru3iyUyVr
 hQASK7PcY0qGEZ0wy3fv82cjBwnmT+EZQl9isuQCMz7ri7cxAwsbazmdXKObNnxfHCQR
 +FG6yEn+seK7D4tWvrpFkUYKLnWPBVcAU0nLaoY/0a1vb9RaEifsEykhJwZpmlYyvBVk
 /BFZ83jH+pyCWM2/uiKHh+nttYWx3HobK0gmB+UYAOf7vVPvlZI3Blgzyv+faN1rU4q+
 WFPGXh6pToqECY0C9Q4Ovt9lXguJLxV49E/BQcrnT6pVmMSL2+3I28qA0ndlak9Qwg0a jQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kh9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:09 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14lm135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:09 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by aserp3030.oracle.com with ESMTP id 36yynpgn5q-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KSkj2P2E9neQ1M7Tt4mX5k29SSH8HWXEfYjku15aGc8J3oozMUnd7u+O/JtL7ZGf4R9iUz0Jvcz+tt4WB2g0tSB4wu8/4VAHzQAtGOHHQV7AKvFM9U52utVvgUnYQ+PMoUSOjEj3/mHxcJRquipIDLNQKVXGDbqY9+EbU8ICWwoxRWTiH7lEzJqZ+UBB2mwiODid36hHZRkDv6d7Afn+YXlJACFi5TRyl+uOAPuqnUlD4iciFkhYTu+H5/CpiT8+9oijIPyKbRE8zbbaG8qkBsemdfeVGETMSZc6Ze65iLiHPxPZJ4iqj7NHHM97Tn8M9YYs8o4nAsZQQrzSyRP4sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SHCEiXSPfbd0oDvJLGbLkhZ+51RPCTjLgdjFUa5l7cU=;
 b=Ovu/YsAr0KehhdsFiVr5f97KzvaWgluNA8nQChVkxfgWeHaHglbwaEvIV7PYc7a55+IGzOiZNKYp2lIm52aA3ktr0nFTf2vb/90FoPGk7UztMf71cd+ADIMpZTociCBebBvOadF7609Gyh/galFToYZNlTEuDETcWDs56TadRYXvPaQ21ZMHFYXjhCku3HC5RlLX5Ud7B2UNGRUHZoF9FvaUSB+PJFyZWP7lK3A+fljITQ9+/41QLiCyf8RBsLy45aaH+gR1JSfc/w+uAtz0mfkYszmYlF/H9gZun+COOOQ+oKSZP710Gk41vM1UOT/3LK1gFLk4dPJiWYEFfH+Ppw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SHCEiXSPfbd0oDvJLGbLkhZ+51RPCTjLgdjFUa5l7cU=;
 b=usVgTNS4Nh9q7xhF9qzkUao87BlqKkZtDZRWPoK5F4STotb5r3Sf5NmWiue4lmeuoNLIrMXECMiSMxk9EDtyT4naFHNSakNGWyTkXkLfViBVWoYY3zV8N+vr7D/h9jtm9QKZww4cq6E4WK8Hf8XQjGSnlufhAcBUjzYEW6i8pX4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:06 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:06 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 031/117] disk/ldm: Make sure comp data is freed
 before exiting from make_vg()
Date: Tue,  2 Mar 2021 19:00:38 +0100
Message-Id: <20210302180204.23887-31-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:04 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f077359c-4803-4fd6-bf6b-08d8dda56d80
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB2723C2AECAEFEEFDFF2EE4C5E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3968;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: IzwN/NRC1CteKgZHQRMDCMjPJExzYMLnjl4m/z00JOLNxBJgQeIA7XO1Hff/HLFeU8RtvXf98UZjnIFMBfTm3K+SgpCV6SvIfGtdC9JXRAKgmLLeTZg4789Exiri2dAyy1t1l2ERBlR92ybWahcYuzA1yE7ArsNTZOmmiPCwIEJj6v60IAykk2+nQOloMd8XrzNY8ZV+76nwS76TOvxUpMImmkZ6+217m7mXAqspheXsULuM+SO/ZTyNIx16jVK0IqR6lu1uy0hhJs4WEHBgimHloATH9UvbQrhuESfUciRXSKCYoOOfb+ZjLP0k2JT9yyYxH3JNGypuUgRlHp79MjXxm1qUpNNGu15cV5kBTW13tPLy2yEOARzA5OAzZhOVeUr/rLNTYs/i2PcYLUNwj3LqInExFX9Q1x+g3qUI+nN7ouXsqnl9MUktondXobJYyfxtaMD+r0k/2mnYMo3KDHsYpRObplUxU12tROGzAaeVrOkTVdd9saFxt8QeiejJk9kQSg+SAsvYFM3/Ccu8WA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?48BR2/6OznQ7aG6AnhDgdvudFm8+zfjnfcGs2D6KpF/2m7zcCm925NrfmkyO?=
 =?us-ascii?Q?bUFMnOfq+C0NR16OO9vV8tlhuvzSB1Rh2qzTKMoOXE/I5B7x+TqQZ86FY6Fp?=
 =?us-ascii?Q?Ax/d79rAgImJmG2NkUHMHQUgx82Bino/dRV3dbfUZj6518JFuBsGxl5KM/hP?=
 =?us-ascii?Q?6D/KRJXqyyEDiM4KpevnS3Rp7h4v+3ISmGvWxjLJ314JqwsKDJYsU9whDScx?=
 =?us-ascii?Q?qZfkCzM42jVmOsUgDn1nDMj8/FXxk38u1wrTy2CuhMW+aCEmSDdGvnOFH1o4?=
 =?us-ascii?Q?f6xWjmTUk9hlftif7sSq6CZUBCX5pL86t0Fh1H7zb8Zx/aSQpkBWkXtrD6u2?=
 =?us-ascii?Q?aIG2TqiirqHqVppQlqPbFXNjMdummo4thMhK3F+Cm5jfOegrDkeuoA4sEpqJ?=
 =?us-ascii?Q?bTR5K2YY02MlS9NqKWDVWSt72yVdAYQrtpkf7g5Jt2z53qHkkWPOZmCTEmp8?=
 =?us-ascii?Q?1MAnqqk9zqpcKOCEpryKJaXu+7kBEevgSdrbRQJFIuRS78ZQtODR19RJfr+4?=
 =?us-ascii?Q?Hgw8FcdSLR73uNqjZVYMqNjCEy4ZR3wKN/umFxS4iWoF1StJP2G2qM6d8HjN?=
 =?us-ascii?Q?EtCdA+qByPsd0ScSSU8xwXnVFgCs8xovcIBSylHHGLrV55NyO5w5rMKq6WX4?=
 =?us-ascii?Q?UXnv2P6fskc/wJHyB9Cx9T2tMCJ3vGFrAueuO0A+iyKQFJjX0qSlqC7iFMsz?=
 =?us-ascii?Q?J0EEgmvvH97ZyyZnevo/MmsPzlXtcMkKmWBwssbHQ8z1983exvvvhMD/5kcm?=
 =?us-ascii?Q?dd5ms3vDauT8B7o9MHXMo8vatUWbeeDrXCEYZtbjaGBrB9zWpHV4vsdkv4yN?=
 =?us-ascii?Q?V2CbX8kxNzGn8yjzMyZJJ+mvqArr2JBQC0fvBybFVT1JYhFPMzA2MTmhDs6X?=
 =?us-ascii?Q?SMFdX5QGP5mQXa/VU0qtq1cu7djNhvBuvuUGJhnLPwn1kVeQSMRc0jn6M7o+?=
 =?us-ascii?Q?BoDKHbiYKGQOp640E5NeITcJLrVt5eGQ5VZ446IckTXB+41y9g+BBF7V/kp6?=
 =?us-ascii?Q?BWQIotO3MMtPoU6iBgsQIpyh5rQUqMlJeMGXQ2QbkEmiu6OlvugKWcbYdFoJ?=
 =?us-ascii?Q?j1x6b3zBQfjDdpoE9ruZjGEbLF3gG9Xq8vtOmamBc32SfJDbGUTPFWN5gAqc?=
 =?us-ascii?Q?jlnK95w3XRWcO4AT3ANXezce6uIH574EPWofbqPdv8MjNtC36Yyg0fY5j2Hy?=
 =?us-ascii?Q?a/xIsFl+4/OVN/qn3dZvd8Steis6XN9q9b5h/4Wb+d7Ie3g0a0UpzD235t1L?=
 =?us-ascii?Q?3CtAtnubmoZv3PStbYCZkLj3c4IM1kXk8VX9ZBL9kuLaAp4EXh8W3waLODy1?=
 =?us-ascii?Q?CwR6L8/QJCh+buEtqTxiwIV8?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f077359c-4803-4fd6-bf6b-08d8dda56d80
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:05.0770 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8oyLnSiTB5WHT/r+01R/fzCbKSJC6Y00unzje3c8+IwRJ6/0qIHrmIm5fqEb+gsog2qeR29eZXtsMTn2yOCMfw==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 suspectscore=0 adultscore=0 malwarescore=0
 mlxscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:15 -0000

From: Marco A Benatto <mbenatto@redhat.com>

Several error handling paths in make_vg() do not free comp data before
jumping to fail2 label and returning from the function. This will leak
memory. So, let's fix all issues of that kind.

Fixes: CID 73804

Signed-off-by: Marco A Benatto <mbenatto@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/ldm.c | 51 ++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 44 insertions(+), 7 deletions(-)

diff --git a/grub-core/disk/ldm.c b/grub-core/disk/ldm.c
index 912e88255..48942549a 100644
--- a/grub-core/disk/ldm.c
+++ b/grub-core/disk/ldm.c
@@ -554,7 +554,11 @@ make_vg (grub_disk_t disk,
 	      comp->segments = grub_calloc (comp->segment_alloc,
 					    sizeof (*comp->segments));
 	      if (!comp->segments)
-		goto fail2;
+		{
+		  grub_free (comp->internal_id);
+		  grub_free (comp);
+		  goto fail2;
+		}
 	    }
 	  else
 	    {
@@ -562,7 +566,11 @@ make_vg (grub_disk_t disk,
 	      comp->segment_count = 1;
 	      comp->segments = grub_malloc (sizeof (*comp->segments));
 	      if (!comp->segments)
-		goto fail2;
+		{
+		  grub_free (comp->internal_id);
+		  grub_free (comp);
+		  goto fail2;
+		}
 	      comp->segments->start_extent = 0;
 	      comp->segments->extent_count = lv->size;
 	      comp->segments->layout = 0;
@@ -574,15 +582,26 @@ make_vg (grub_disk_t disk,
 		  comp->segments->layout = GRUB_RAID_LAYOUT_SYMMETRIC_MASK;
 		}
 	      else
-		goto fail2;
+		{
+		  grub_free (comp->segments);
+		  grub_free (comp->internal_id);
+		  grub_free (comp);
+		  goto fail2;
+		}
 	      ptr += *ptr + 1;
 	      ptr++;
 	      if (!(vblk[i].flags & 0x10))
-		goto fail2;
+		{
+		  grub_free (comp->segments);
+		  grub_free (comp->internal_id);
+		  grub_free (comp);
+		  goto fail2;
+		}
 	      if (ptr >= vblk[i].dynamic + sizeof (vblk[i].dynamic)
 		  || ptr + *ptr + 1 >= vblk[i].dynamic
 		  + sizeof (vblk[i].dynamic))
 		{
+		  grub_free (comp->segments);
 		  grub_free (comp->internal_id);
 		  grub_free (comp);
 		  goto fail2;
@@ -592,6 +611,7 @@ make_vg (grub_disk_t disk,
 	      if (ptr + *ptr + 1 >= vblk[i].dynamic
 		  + sizeof (vblk[i].dynamic))
 		{
+		  grub_free (comp->segments);
 		  grub_free (comp->internal_id);
 		  grub_free (comp);
 		  goto fail2;
@@ -601,7 +621,12 @@ make_vg (grub_disk_t disk,
 	      comp->segments->nodes = grub_calloc (comp->segments->node_alloc,
 						   sizeof (*comp->segments->nodes));
 	      if (!lv->segments->nodes)
-		goto fail2;
+		{
+		  grub_free (comp->segments);
+		  grub_free (comp->internal_id);
+		  grub_free (comp);
+		  goto fail2;
+		}
 	    }
 
 	  if (lv->segments->node_alloc == lv->segments->node_count)
@@ -611,11 +636,23 @@ make_vg (grub_disk_t disk,
 
 	      if (grub_mul (lv->segments->node_alloc, 2, &lv->segments->node_alloc) ||
 		  grub_mul (lv->segments->node_alloc, sizeof (*lv->segments->nodes), &sz))
-		goto fail2;
+		{
+		  grub_free (comp->segments->nodes);
+		  grub_free (comp->segments);
+		  grub_free (comp->internal_id);
+		  grub_free (comp);
+		  goto fail2;
+		}
 
 	      t = grub_realloc (lv->segments->nodes, sz);
 	      if (!t)
-		goto fail2;
+		{
+		  grub_free (comp->segments->nodes);
+		  grub_free (comp->segments);
+		  grub_free (comp->internal_id);
+		  grub_free (comp);
+		  goto fail2;
+		}
 	      lv->segments->nodes = t;
 	    }
 	  lv->segments->nodes[lv->segments->node_count].pv = 0;
-- 
2.11.0


