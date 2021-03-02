Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NK-0004Hh-3Q
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33480)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NF-00046D-LE
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:57 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46662)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N8-0008Ua-4v
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:57 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0JX2101955
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=eawL7A8oAXQA4Bk73D3nVwwTNlcAHMdRlgE/wCUzMj4=;
 b=VlpQbqUpT/Fdsd2GHpo9msdQE0PJeJQtEZYUpbH1gpYpgQrWWqUU7YBMG4ve+Yiw/LMk
 Rh6AqSJ3nJaIJDmtOqNav+5T713zGhFUoja4lMh2TOGea9XsTx3Ojbe92EpZTbKBkYL6
 KjG1XtBP/tnUm3HCuZ9qFCiRlZmqU9kMl10yxapzA3kXuYcMuAvdzOx2yicenzGyoQuT
 Y25DQ5LwX8+FKZ7EVHczB4aXUwlNCF99zOXERGG1RJk5e7PXZtKD3RozJu/NqWa4Mdon
 EYybkMRCZuW15mDbAr/Mo31G/4RRyyiYJxFzjTMxsvX+MB3FMtp+cWJUrOs1j0TXMiyB ww== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kjw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:48 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u9177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-9
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hYkuWCnhpNlZmeyCqouGs4aMvpbfnakdJAC5qp1jvaj/ecYiKKIoTxzQCe9JwcjX12D9RMkxoYIep0yrABZkN+hRAs7PspXELhBRV+wJnzAUe3DLGH3Vw0ESCIZjPohMGSMDs6dvIbR0jB/njiiDj0nV/wWEh3U2/2LQ0OGVnKPndvNz00flPwAwx3ejfeECUCSEmgxNczDPLCNWl93CYDvkJttZSOYjRK0XGpKZSU38snNcFMZoQISkoLkQlNGESYTEJfbPulZshB3srJzDGQMWoy7GM2ViGD5rY/fxZz3RFgeFXgjjNruvXSQVv87dQEYfqenZNSblIJ/2D/qHUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eawL7A8oAXQA4Bk73D3nVwwTNlcAHMdRlgE/wCUzMj4=;
 b=Tr69uzgRSpqWSaT+RD6pQebFebPtHimHZ8HOGMxCslV71WmQo8+Rm5b6gBEGpYSXpbhu8BUb49j3HWvSY2ddHpKXhL2UoxEmmYfAmCdSfXDi5MdtsziPFzHNWOmGb6KzimuGkLX1SLaGneRe/f6P3I8Mr1UiIXGVDsA+d18uldwghAGd2qemIJRMTLW1a1XIPcogootXNMFLcQQ5HFCzD/thuAbM2cd/2TYqyaCJlmiGNRZ2aTTTuvVsXxxWtdgF2MsYu6VVBCBMEGDvY18tbTy5nEkeMGwGRRK3CUhTQp+Yy9mj3TS3QIrbWvAowN9Gun8jqvqvlz7vJlzUlLoKbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eawL7A8oAXQA4Bk73D3nVwwTNlcAHMdRlgE/wCUzMj4=;
 b=w39wc8gN7PMcMpDaDwvFP7Ldso243BaneWLgZFZFvLmk4OQrvpqjRviJ4E92yohJwIT+BiAozQj5R9t6kFTbRlXaOxvW/VoP/VPCpFLWXgolFyP248gKJodJrPycrLXjDFKXm+dGYNmzCXTXXLhMYXs+QrUgTT1Yg6dCGTcn6no=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:47 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:47 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 051/117] video/readers/jpeg: Test for an invalid next
 marker reference from a jpeg file
Date: Tue,  2 Mar 2021 19:00:58 +0100
Message-Id: <20210302180204.23887-51-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:21 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3d110ff4-3142-4ae7-22c6-08d8dda577c6
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51922BBCCD62E70F7DD7D025E3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qFMGE31abEHjR7o+7Ptp3HbZ+4VLdYZtxQIxMT7BcBA98wHCZeifNjAcNbuXAYYvE2jqAJx3+O7ApNbFXpekhWgYx9oFOT7GPx3XWTw1ALK+fZwnmwsE69bbOcqopH4mw4kZmW8AP5ksMFUgf//LfWTvE+5k+JI2FsTpLp1jO3TCW4ktbOZOCGJsCUjaQFn7LLxHDsPlus0x3w94Q89pqerDBGHeHbq+FGaEpOlpGJFpKItnEfQ8mUaGbCtojudNYJIzR1Pz+8iZb6WhDXlY4LaPIl3zgGisyCrt3K8Mz2xg3l5ulZZd+Htb4A46utOe+nKMpboi2SwPEApGkexNdl1wYv2XfzP8SVA/XpZYqfY0H86QUqyjrafo/BQXnOXMe8ZNT+dtyRnWwVEVpy7TcIRmqbRqnJCPjAfslp5DmSpV42dYcYhY7GB8A1gjh+sPzRw6mgE/sNwuaS+vM4nivLOUoYyhoIrR2qUKLJuvP8VWqlds02FQf7oK8CXTyivCZgvbGIx9Y/bC2kAWhGsARQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?z1C39QAgghZWLa4ujNGsuqxBcowuk2x75PC3sVh4VoxYoLPI+3dhs/BZVFaA?=
 =?us-ascii?Q?S5PcWD/Xz8D5ghGOdELuWDW3E1xeuLL4c573iFdsgppIS4IISKDiXb4SW5v2?=
 =?us-ascii?Q?LViXWxyWsPUeWCPahvNGKg1FfVkvc7u8bFlnJLvwIjTaAz56y+cDO/X9j9kI?=
 =?us-ascii?Q?izaix7aIgqrx0JmI7GHpUe7KqglNjPUQLrT1IRHjDfiyMhA9EFcVVisV7alu?=
 =?us-ascii?Q?1GjGcfhsdDuxJn19hUeHKa0vWVlIsDmrvSsPnBcbZU8n8EC9epc8WY6Pq3eU?=
 =?us-ascii?Q?TqKtr6JMv0Vou5qrjHEb6xf+/LbCJZnEDD1OGtcPJ30hIIPMT3UMUtTSgahh?=
 =?us-ascii?Q?meyU0mOsyRFHsxUAao2DNuYWcrAwZJZhGFkoCMJ/9sXhFTas9rKp0KRRCTPk?=
 =?us-ascii?Q?D14ky0I2h2SgwRa3TGPMLENx4fXnjBV6wZuc6aIKX00YKMY/roJf0sVk0bcg?=
 =?us-ascii?Q?5o5fvvR1I9D3IKbavzHi067MEP6TqxB4X9f1hinALxAPSYJ7VEH9U21auHL0?=
 =?us-ascii?Q?hlTT0pBsxiB16K5Jo94AikFHE4a3IBEAvMPGiSu3JML5G5sz4DOXp0yyE1Za?=
 =?us-ascii?Q?D8sf0TtMP7bRla6evSt/sq5XHbxJ43zKPjWm0XjGlYrXHCtf/Dfl2n7/bpJN?=
 =?us-ascii?Q?8VAnC290bUecMWqhaOFHW/JgLD8EfEAroWLV2cHHRD1uCyu+IznhiCf1zyKm?=
 =?us-ascii?Q?VJwM8BHKucDeKSfn0fEMPlp5VCpzs1qJx26KBD1A1n2eQ04+bIndnAwWsokU?=
 =?us-ascii?Q?USkMpLzMMHmZ8iRpbvEN+t3IOJKW2HTjFZiCJRRV+rU7KqMSCOYaLddwfXUV?=
 =?us-ascii?Q?MZSAHLpqY6utD1nISF1vUBCyQgwQpUUHgBO6hztLkWhzdyd862JsHAebcoXR?=
 =?us-ascii?Q?Bv1t695iSAUgyqd+Y1nA4jgycbRKtcR51EbkAmVG7rPE3Es9W9LJ7TUjYfGj?=
 =?us-ascii?Q?VsZ8En5lBui/Ql97VzrbU9azH2p3sekVf1Vj6hM+0wOAzvc1mkNWW/4HM2k5?=
 =?us-ascii?Q?U9J1DFeB8qDBfw4mS27qeaNrZQAJRC3NcH0ICxqmsPqglrJz3fZ9BK19N1vi?=
 =?us-ascii?Q?ERN8GmYpyq4n33/lYRNauiwxCBmS60+u9y1s/GgCBn1XMJJhCXpec4lwIIDE?=
 =?us-ascii?Q?5NWCumyf4iqRJSqLBIY9M4vWW8EqHDqF2+0KJhTYzomAwJBQhH7iW0kR5los?=
 =?us-ascii?Q?shVDIaMK1a3biAWJvKqW60P4BRd+eZHCRblE8lUFKPpHlBMzlxeWo9LsfNiI?=
 =?us-ascii?Q?h8PBQOeYlL+GDp/tCW6NfNESMZTvAeUPNRtYUNT2v8LDtzul2NwtpulWwvQj?=
 =?us-ascii?Q?wT4B8G88vs/hvyDRtVva0X5K?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d110ff4-3142-4ae7-22c6-08d8dda577c6
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:22.3770 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DI4B/FrnKS7FpKyI6J2f/AJV5mekHFmLemoW3nDgeR2DQ5/bAOz/2M8L1CPBl3EEPnF3acwsbePvuXZOIWRojw==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:58 -0000

From: Darren Kenny <darren.kenny@oracle.com>

While it may never happen, and potentially could be caught at the end of
the function, it is worth checking up front for a bad reference to the
next marker just in case of a maliciously crafted file being provided.

Fixes: CID 73694

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index 31359a4c9..0b6ce3cee 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -253,6 +253,12 @@ grub_jpeg_decode_quan_table (struct grub_jpeg_data *data)
   next_marker = data->file->offset;
   next_marker += grub_jpeg_get_word (data);
 
+  if (next_marker > data->file->size)
+    {
+      /* Should never be set beyond the size of the file. */
+      return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: invalid next reference");
+    }
+
   while (data->file->offset + sizeof (data->quan_table[id]) + 1
 	 <= next_marker)
     {
-- 
2.11.0


