Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWhlY-00060X-TY
	for mharc-grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33584)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlV-00060E-JF
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:17 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:51574)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlR-0007iK-8P
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:17 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFZ6gN018719;
 Wed, 14 Apr 2021 15:49:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=pL3ELBox3drw2i3EMLxoiD0gqntNck4BekxDy0WyRS8=;
 b=kEdC1ZDjHrwaQxU2qcKxEeGr2IZvz49GL16lBxq4VQzPwy36q6NK2mzitPC/EzM68cdj
 V9yoir+/f+ai7AHk6tlbSReSsxYMLBnj0V1TprqQ9SNyVWuiUsvorpAl3vKrdFL3XiQg
 2yP8YCsLu5K3oRPrIZh2RExKE242X1r0Mftf9hXjsaG0eoaBASJj9K2uMQ27OfxK3skh
 IOz1XujIuLlPTawnEvjTWQyRkNutOhdQNZRU31eiXO6g8NwjNR6p4qvNg+N9hbaR1f3I
 z7lm/DrbZNaR7wmx5votQPhJqIjR/S0HOIybM/IjGnQbHnaSyVzYPlbwoEBAMaDKzaIb bQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 37u3ymjwu8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:07 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFZi2o088450;
 Wed, 14 Apr 2021 15:49:06 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2169.outbound.protection.outlook.com [104.47.55.169])
 by aserp3020.oracle.com with ESMTP id 37unx1gtpj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ch0qwKfohqLiCeMKDmbfvLPnJSGE98Fo1UGewukhuPERNZCvn2s3Lclik9oa7D1vL3k7yAy+hGtTTaub6xCEvy5O0oMtjIrE0WuK6xjLAif9rSqtN0cfFgT2X6D2oVr+BM38fkpejMBWIe/9MEVulLpYmOY/8tFByAlW0NoRJ+T9uoQF1pXdMy36Z3ZEYWZvJBEU5Q+1BaNNqKREAPukhm7MU+Du1tr78WEvN9/E4YfgTlgd8MWmfpcOXjrYxEtnmCP0+wc4RB1NutUpbGknU/tAiA0h7HPje7+80HpKy7SVQzmtgS+yQzKAk/1GR9pU1/xZUWYzGlRLa1lDLIs4mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pL3ELBox3drw2i3EMLxoiD0gqntNck4BekxDy0WyRS8=;
 b=Ex9ba181l6MO/D77WihKZTB42zzBFi0z4cQl2BgAb7+ev79SNE6nXvTXrWZm4MvwKODo+2X6y86mYbEVmUDthXz58g3sFi6HYsGFAn1tdvl8UK022icEXjJosHq+/zkP9UIa9l4NU1mfCBzaJ/B0xmAO5vQF/mVZRL/YUywe7x6HcPanjXxh15+ej0JopIx97CMIWTAOx5Aa/zD6nCZG7u/nhKAE7lEb6aokLw4PLmNckZUe86nWSuaS2eeZDeLIjesBzYODbQKlQNk61kAPVzx81F7YOcCoCSOlLGA+eSjQHFMx4sfCWw4zrQu5uWSahpMXPQ3tTfMe1E5Cbo2XUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pL3ELBox3drw2i3EMLxoiD0gqntNck4BekxDy0WyRS8=;
 b=bd38uzGcTziXH6YwqOGFQRlc6rIy64yNotgY6zGFggmMX1PYVyLz6OHSc7D1I58P/D7MgGbqerybGwJKVLzFen+uKi2i3Uwt5qjeMqu31wwrC2Vu6GsBvVXGqg7B3OnMzsoWwyfmRhAyGbWn4YCdUHhwZHU4cVePIltq9OO5R7k=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5319.namprd10.prod.outlook.com
 (2603:10b6:408:129::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4020.18; Wed, 14 Apr
 2021 15:49:04 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4020.022; Wed, 14 Apr 2021
 15:49:04 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: javierm@redhat.com, phcoder@gmail.com
Subject: [PATCH 2.06 RELEASE 1/3] i18n: Format large integers before the
 translation message - take 2
Date: Wed, 14 Apr 2021 17:48:11 +0200
Message-Id: <20210414154813.11103-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210414154813.11103-1-daniel.kiper@oracle.com>
References: <20210414154813.11103-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0101.eurprd04.prod.outlook.com
 (2603:10a6:20b:31e::16) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0101.eurprd04.prod.outlook.com (2603:10a6:20b:31e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4042.16 via Frontend
 Transport; Wed, 14 Apr 2021 15:49:03 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e0635486-f064-48af-e1b6-08d8ff5cd4ae
X-MS-TrafficTypeDiagnostic: BN0PR10MB5319:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5319D7E1C7B1B387AE193856E34E9@BN0PR10MB5319.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:97;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qWgXdeLPbJI6PGL/H4U9UoUN88EmGWyeehcEu3WTTIoXvDxaZRkEpyZGoFuukrxTd3W92klXu+A1mKZ0KiVGy/KPzEhKlHi5XW3iTJWRu1ERF9Sv/4JRNMxyq3mtMoTRHkv0BvICqMvXeUsqdKaG+15ONpSi7iqMlj+iiQtOf2PMIZCQWgxPQmUN5cJP3OluaRbChXW2PVMQkXSv/+5xZiRacB8SotwUdKXafHItpDfLX4VcnFVWKH+ipukz0KTK1vOlUr6VD86XCWkWOxrimDi2xNP5F7fLU389uWKCCgsMSCyUguafA1+e3hz+pk8lhMz8EMuHM3KE5yDgQPdB4DEODB2X5ZqneFhwx9g/5CSlGW00jBnwdqd65W5HMOZsrNbfXqWowbDMwp0IsAmdFveNxQwuL1TRSmm8vqSxHn+5/8gNtURhRrm/hs7MtH6JAqbfaaoTns/zihIvA6uHRDPpCs29lAo8cB4RlCI3pmZhDgQuO1e5PBcLY7koe2u5sJ0DJ1AMf7uE0yi+ESVYla/reYV1MZstIdg4JU5NAebd7iGxdjkKh/6Ze12QS4gT7Li53RA5ZrwaU/d96QmcIh0RxeS/A+Yk7OA4AJ7namhkFoVSrWs0bmJTQ9cRpsIqzeHFOlEJDSeVXpOB+7Wr4w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(396003)(136003)(366004)(39860400002)(346002)(2906002)(52116002)(5660300002)(44832011)(16526019)(8936002)(1076003)(83380400001)(186003)(86362001)(4326008)(6512007)(6486002)(66556008)(6666004)(26005)(15650500001)(36756003)(38350700002)(38100700002)(478600001)(8676002)(6916009)(956004)(66476007)(2616005)(316002)(6506007)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?t/KrG2sHUJlKiNce1i2c/wt76BLcL+9c8qtyvGptrI9yd/8M1KsTlFRVscuo?=
 =?us-ascii?Q?9yTi89IQee7M/iawDjTPfkEGLViDGjfXdtrV3wWrDKWMlIDKBcxPMbhaGKTF?=
 =?us-ascii?Q?3/WGyMfZX8k9DXf8lIiAXmJbnhYoB13H2jCLX4TTM0PLTuCbETclgoMRpXA+?=
 =?us-ascii?Q?9OFstrkCR3Mw6OXOHNcq206KD+G9nUCnHblaUsFPp9wr5RxxnLab8lkgFAnG?=
 =?us-ascii?Q?NjMKsB4cwWwFDT0bwIahXL35D2GNbGIvBV0f60f6OLhnsh8uPaekze6k5Xob?=
 =?us-ascii?Q?79tNUkXUTfE8YU4Qsd0AVilZLKF/1qYVAA1kKKpxX0mt/1xrs/J73Mmjj5SW?=
 =?us-ascii?Q?PME3S/kPxnwyFFHFYGHvSuaEDcNIrZTmAuJ4kBFT3vQrCk2OwVg7RtimqmX4?=
 =?us-ascii?Q?TsvWAZvsy34AygzDWVgFTp1p8nUEKV1jBjbDm5cV+5utVtVV6qDxFKffnwRH?=
 =?us-ascii?Q?e+QQhhKE0SNTWlVheBxYnnlg8Nem0G0uYXVll8dAxn4CyaWQY3Sqb/vD9dU8?=
 =?us-ascii?Q?kUbq5XWbdhU/EmBAJJiJY+8rtNYHGW69LXCUNorBB9Fy/BhCYjLIqNRNywXZ?=
 =?us-ascii?Q?sPJcySAUvwFoQsfcHNakITjZhRCpntfkAoo/3VJSJfTdpaS9Ib0iA36iOfb6?=
 =?us-ascii?Q?5RidAbN/2ob6hKTPSfZHDnAyEBkiUzdO/IPN2gW6983b3UEYVSqA3WlPeNjC?=
 =?us-ascii?Q?FaUc/KfFIU9/dAlNoYmNfdwVmI9Jy1nvPf8hyPg/AUQ/pgOAxRbdR7CsSRh0?=
 =?us-ascii?Q?TJbRa27oBKqnA5uQoxqA6O41OmBBomzv23c8K5fAq7EN1ks2i1hnpBL0qwZa?=
 =?us-ascii?Q?8VY5L/qfO/aCm1hogZlEKlKzVen68xyDnric6Hs2afJocUcyuCCFZMwneQN6?=
 =?us-ascii?Q?LHq0V1iy4zW0IGEva/QzwbPWURJ3fuukTX1KlYsHv6F83Vixq+NVzWZfO74c?=
 =?us-ascii?Q?F0lHrMTElRWyu8fDmyAeOlyrfQAFkdqQtzpL1rQdgrjLlnxlGkEc0onD5lxX?=
 =?us-ascii?Q?AZb43Z2bdjQ4AMy9fLgehJ5XQkxVLeo+NbSI0/w1IMGTinHpGR/H2ag4LrWT?=
 =?us-ascii?Q?BEoKF2cHW07+f1xe9ZHvT1Z/sBkagG11CXbn24+97Hp6XtzX9WEiSzLD1qJj?=
 =?us-ascii?Q?B6/ciQm8wDTirXmeoQYBEgzAbVbP1z+G8Pgb7vFvKr1hwlsyDwp5G3Bqh/ri?=
 =?us-ascii?Q?dPFftVcJIVkn9hq0dWaqdX+7TPbyuXbksGzF6qtf1YOR3GT2v02cqezolPyV?=
 =?us-ascii?Q?mNO+6LkU/GojbwMwb++j1AEZXdTuVREjTLXKyPEgvfgGjJ5CPJKKEui+nzYT?=
 =?us-ascii?Q?iu1Z/QYB3WgT4T4vu9TuGaNS?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0635486-f064-48af-e1b6-08d8ff5cd4ae
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Apr 2021 15:49:04.7087 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6b+ZufXewstrv7hviWb1P2c73Hb1kO/SIYjPOqGSSYFrYrtEmqYT984HNHgbwI2xSiX25U0o++kBBH5q1Nh2ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5319
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 mlxscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104140104
X-Proofpoint-GUID: dG8_k2-AQMjr__Z5H58CckfPJjpvAL94
X-Proofpoint-ORIG-GUID: dG8_k2-AQMjr__Z5H58CckfPJjpvAL94
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 spamscore=0
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 adultscore=0
 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104060000
 definitions=main-2104140104
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 14 Apr 2021 15:49:17 -0000

This is an additional fix which has been missing from the commit 837fe48de
(i18n: Format large integers before the translation message).

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/mm.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 0cdb063bb..9838fb2f5 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -126,10 +126,14 @@ grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
   /* Limit the memory access to less than 4GB for 32-bit platforms.  */
   if (address > GRUB_EFI_MAX_USABLE_ADDRESS)
     {
+      char inv_addr[17], max_addr[17]; /* log16(2^64) = 16, plus NUL. */
+
+      grub_snprintf (inv_addr, sizeof (inv_addr) - 1, "%" PRIxGRUB_UINT64_T,
+		     address);
+      grub_snprintf (max_addr, sizeof (max_addr) - 1, "%" PRIxGRUB_UINT64_T,
+		     (grub_efi_uint64_t) GRUB_EFI_MAX_USABLE_ADDRESS);
       grub_error (GRUB_ERR_BAD_ARGUMENT,
-		  N_("invalid memory address (0x%" PRIxGRUB_UINT64_T
-                     " > 0x%" PRIxGRUB_UINT64_T ")"),
-		  address, (grub_efi_uint64_t) GRUB_EFI_MAX_USABLE_ADDRESS);
+		  N_("invalid memory address (0x%s > 0x%s)"), inv_addr, max_addr);
       return NULL;
     }
 
-- 
2.11.0


