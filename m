Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbg-0008G8-JR
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37830)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbO-0007v8-Q3
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:48 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:38000)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbJ-0005TZ-Sp
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:46 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F90dZ018341
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=oPJZH3jnMZC7tW2CftWg8KkHCJ84q/iiLUBjEpqxzs8=;
 b=ZdV+wI1+SwKlavuS5EWex4SBZyEKSUqZ+CBvHdEy3zPV9NII8LI+SWF9rWqDex7tNu5u
 YTRyPH4gjLMkyYYTm0D0Ue1E50wYi1tnikRoJTvG5sxrpuK6/y5wjyj1y0pCfe3tCzm0
 KW+9FzVpwuuhi61JnBVXPKmKQIi4slOtFCgi/tyuF3ENEYT3/qid63plLy3bLy0jHa0m
 b51wUIDRR6yaV33eK0XmmtB11X5VqxiV+WnXt2a/RlzqChtIam2Y8+6aHF5L16J/iB4L
 fWCSjoBh/sh+UIc5Pe0CsK0aWBnFL30Iih9aLYBJOWtcRhqS2IHeWoz4qoTY+J0g9Zhi nQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyeke9tk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:30 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0WYn035766
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:29 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyfu-7
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nt1eJBboccp8y6Wbss2NM/Q9oQ9MP1c3Ccqnmvh7gjo2nMnJn6EIFsi7wdzn3GeSMmgHyrV7gPtmg1MghHzuufJoDil5jYVh4/tLDTl2XXNPFIUUMetMqRmsk2HYRmi0QEL7JKGdlZP1h5VfSYtR/HaTMydITn/CmO+rta9t4NrHtiLZcPhXAmzzDKYfewXCDoSVQE7fHLdUtfhdM9km7GWYGocFqkN/vkQBd2h4F6DtgX+H8Dfafm+rtit/VISM0QEYdFMGVPzjPv4XeyYo3ACsb+u3hel40cQLFkC51BAdutUnurAF9MMVWm1W7CEbzZolUG7/k5SkNbFaHwo7BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oPJZH3jnMZC7tW2CftWg8KkHCJ84q/iiLUBjEpqxzs8=;
 b=h1lT9jLokBQplGiyCkQdF4mUwuTpmVzR65Nv546sohSBAoq/UEbgyBcLw8cZuP+41k/1N6MQvKZ+/vhaFUFa6w81A3fWx99XtZpTWwvEniLeQljK8SJpkWuP62h/Gx1lsN6Ire9sW2Y1qYaItXO3aDpHl/9eOXud50SomZiRfU/lcTWuTEGSkvGL1OiEvo3BIgZ/c8ylroaPeMJ1NcqNmBOMU9rC9/uU2G4FfZRF7ykZnApFzFsewrMMRs8n8/1FaFk7v3ouE+LYE1C8MT2aXjSP32v33LHEtFcRfjOWpiT6kYFXruj5DjXf5rbq9B5Lu1QqG6wT4cbex+Q4E0nLNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oPJZH3jnMZC7tW2CftWg8KkHCJ84q/iiLUBjEpqxzs8=;
 b=W94zmRCjx3rAqtBQgENtLg76yJuIgg6tr7BkcASGAhDKjoVQ2ZZuLejwwc0DgV13JtrGCCDWZuOYnwcyVp0EGsf4PtMjVBOG75gzV9oC2uqSDSsqsy4wgVCPDy9gglzkNYmMENh6G6Z6AxJMGkf05Z4k8pXXYCayVGFflW6FidI=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:26 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:26 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 28/30] fs/btrfs: Fix several fuzz issues with invalid
 dir item sizing
Date: Tue,  7 Jun 2022 19:01:37 +0200
Message-Id: <20220607170139.19968-28-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 92564fd0-6bc1-4874-ebbd-08da48a77f6c
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180410FE9C60F548D0328DDE3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: bVgRjv3++QSqjcR4pnLggqpPqp3YwuFsVC9jX4NJMJ+mdGFzRCQsghw1TXz5bd/XzNbS/SYAVt6utUtSwL+GhhZQt+dCbz9dPl3Iwd7xaDuXFBm8SqrOr8D/s/lRJUsuyCI6A0by/7bd6khTitg8uyPoad4dkUNf/dtdnBBBjSkV/u7oBoh4eDZ7W+MlrOMOqdmZlXD8GVO1vu/nDjj0b9reyJ9kPcnneYTHygtHgBrii84gN3XNXBYZ9WvMxGPxQAzjLHPSikyZO75L35ekHwrLMR12WTqgYLn3ljjds5hzIE2WTEiB6ZFIOmElIFfKlkaqHsQJVrnYa8wz8nnytxPYYKOSFYqMJqkWST53DYurJaPpE53h5ciiiCIL/evKZk8kQAI35j7RyldcuIL9/aG8zdgZSAyOPfcOg/T0PgTb0Mcw76Bw5nUobGUCx5iUX1SpmTzqH726jgKDNgsJjR9N2O0oYfSq2tKpoyBWgeFx0AolHUkdOfFIQE1wKipCcqLsFNyIxBBfPTlrYFglZHz8gFfkR/T1+W3qVSbP21II5WaBUJdbdpTukY4qGlDWOZv6zG3Jr5NuMfLgZ0lNes3HeLqOqCItuBVLEgnzo/c3oc8vrihmxNTtmHiCzUVXt0w6KO7TpwGIvqTeJSYCZ5XG+Bfbi0c/k07cgeruqhmsfn9KZcD+Mvuj048TuzeMpKML8xdGwasSU71D2+DfHg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BY4wrYPmHpCbfA09DegWPr1J33tOVcL7ITZBU2DLwlNdllFV83vJ+sKau/wt?=
 =?us-ascii?Q?x3j/7MhiAXNQUN1O/QKQB9/j6FH69A2dMo6+O5ARdc34TUv9FG34t40AzM9f?=
 =?us-ascii?Q?uwZg0iGSxaSBamlZDKAXIr7AMs0D7ci/v4ZMiZl2RMINPax7KO5Q9IdWx9QI?=
 =?us-ascii?Q?Ld1bnZJ0b85uW89BYQ3Pq+9Rw4kuLIue+ZFJStW3TVpDaARjzoOdXw4h6Ku9?=
 =?us-ascii?Q?5YK8NIjapRBkMFjqp78vH0TrujXS39qR//+eQks9iqo93gIQk3M95gPXostz?=
 =?us-ascii?Q?LPoEAT2FQQAumRaNkxbgLNJ7tCiMnILIubBRR1l2AOdrPHom54ihoEfhQpZV?=
 =?us-ascii?Q?xKK0LaMWU2RQaQcULKbA+SECUmuaRJzgFEGwyUvgYoRssI4JfApKwRJtlMwV?=
 =?us-ascii?Q?fQEWfR7kBE34zR8ByPn5FZYhlC/RHbkQAmTJcdxs1G9hrwaZzw7K9W0WsEOb?=
 =?us-ascii?Q?Kq4yNZTfs38ZFFIIfZWaPPumm5so7Lcs7kSOo5MP1TQIHSrfsm6ldFXzHWrz?=
 =?us-ascii?Q?MWVYggB7aI6ewK/GNz13H5y+FQqZaFTDSwUL5wqO6ULUX3nxkQlOrpt7Wp4x?=
 =?us-ascii?Q?PPoFAz4D6WPL3n3nPwkP+4+f/pZxVdU0vXMitw1dvIHTX3JY6a7wUBwJiUif?=
 =?us-ascii?Q?MIT1vh0BB99229/Vi3AqP+Ni0C4WU/Y14u4xl5wrmOhz/6k8lu3H7TxyDpJC?=
 =?us-ascii?Q?i1oN2sfQvhE+3+QspL5yxylOEO1dAxMnwrzWD85+8CUCl06K5QGFFVyTvgfs?=
 =?us-ascii?Q?1ogHdRibi3CT2oODhNvL6nyTovldfhegW1Gn3bAuMCLrtjWRKZqNS5qpMvg2?=
 =?us-ascii?Q?sJKs0/x9wDBC4ykTKiVaneWB3e4xyd+spuoY2++ATqybrhkh5uKiOUgQSc+V?=
 =?us-ascii?Q?I3y02iC1m/Z43x1a7a4LAF+UiPHfiOcYH8UeQXdBXLV/h0p6pSghKKc+zr3R?=
 =?us-ascii?Q?kw7enoBTGswdbzXWMGZmEXetVTVXgmSao0YKYGeWtv8Uf9KJ22RrhE0+F0mp?=
 =?us-ascii?Q?f7oHq4ZrAFEhK87pbk0AYhbyHm/jFlom2Ssb6LoV+Y7clGG1QRE0+iqAJZtO?=
 =?us-ascii?Q?DXz/o/nWIYOZwgJaoygpK5JIUJt6gnU7DopkSYnLYxbLGa5Z2mLU5jRQ+Udd?=
 =?us-ascii?Q?359vwNFNoYC7bVXzJFzYEhyB6N/Un87WSx3Jw3O7W/RScPl7KOzFbjFgdKW4?=
 =?us-ascii?Q?2RPHY6ksbWAW2keua+E1dhEAzQC4KTlzuiQIB6gmQMF/fwpE65y21otjtYYH?=
 =?us-ascii?Q?RtqfOod7UFJmKqh3oPudSIz6B5Gil6f0+UNzJwD1NmOc8VrZpUsSgWNYnAZ9?=
 =?us-ascii?Q?S1TM4HjAYyJN63pxDOcSeHpEnVI0u5kVFTC0TaG52MotwCQt2OuwnxTsF3JQ?=
 =?us-ascii?Q?ExEyq2jXrwBZEe/42af4zLXVvGFjaALjWFJ7Y3H2mUJX5k0JXh17fZx9+1jB?=
 =?us-ascii?Q?vy3J/1Xxon8V7Kvrw3bhDLB5xBUbZlXOQp8IbJ9m4zKMVwK7eMQ2xjZ1gcmM?=
 =?us-ascii?Q?rJ2m4zM2TcdkYicKcfeg3oz0n9cOulnTna5Dt25dovLNJICeLrxaQmjPiZti?=
 =?us-ascii?Q?KahMT6mxfxA/GwJ7t9MqjExTp4mutPzMq3ZBiny30ijKOoQgxFBhD1aWWDvk?=
 =?us-ascii?Q?OidDydZAr/EViQ6oUlZbBR/Aad+1VVv5mZbpX8LEvN6XP4wyxAr284c85frt?=
 =?us-ascii?Q?zc6qeDHM4LYoI4iG3ldTocvm5P80xSdZ2EOqnfsRCVpHkrjcvOhTWIH6mzOr?=
 =?us-ascii?Q?Mc5QawC48s5tHNpyud8aKPyAG3MntDI=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92564fd0-6bc1-4874-ebbd-08da48a77f6c
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:26.2960 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /HRAEs9aCwpfTXIiwpXb/z8GWEtwL+t968xJDqJJABkodRsq5POIrC0TLuT5h+HcjVCMvkPVKMamnTazMh3R3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: 4aloM197fWCHqr2xtMqD9K5Gjn1aKLW3
X-Proofpoint-ORIG-GUID: 4aloM197fWCHqr2xtMqD9K5Gjn1aKLW3
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:49 -0000

From: Darren Kenny <darren.kenny@oracle.com>

According to the btrfs code in Linux, the structure of a directory item
leaf should be of the form:

  |struct btrfs_dir_item|name|data|

in GRUB the name len and data len are in the grub_btrfs_dir_item
structure's n and m fields respectively.

The combined size of the structure, name and data should be less than
the allocated memory, a difference to the Linux kernel's struct
btrfs_dir_item is that the grub_btrfs_dir_item has an extra field for
where the name is stored, so we adjust for that too.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/btrfs.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 937153306..139c6616d 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -1991,6 +1991,7 @@ grub_btrfs_dir (grub_device_t device, const char *path,
   int r = 0;
   grub_uint64_t tree;
   grub_uint8_t type;
+  grub_size_t est_size = 0;
 
   if (!data)
     return grub_errno;
@@ -2049,6 +2050,18 @@ grub_btrfs_dir (grub_device_t device, const char *path,
 	  break;
 	}
 
+      if (direl == NULL ||
+	  grub_add (grub_le_to_cpu16 (direl->n),
+		    grub_le_to_cpu16 (direl->m), &est_size) ||
+	  grub_add (est_size, sizeof (*direl), &est_size) ||
+	  grub_sub (est_size, sizeof (direl->name), &est_size) ||
+	  est_size > allocated)
+       {
+         grub_errno = GRUB_ERR_OUT_OF_RANGE;
+         r = -grub_errno;
+         goto out;
+       }
+
       for (cdirel = direl;
 	   (grub_uint8_t *) cdirel - (grub_uint8_t *) direl
 	   < (grub_ssize_t) elemsize;
@@ -2059,6 +2072,19 @@ grub_btrfs_dir (grub_device_t device, const char *path,
 	  char c;
 	  struct grub_btrfs_inode inode;
 	  struct grub_dirhook_info info;
+
+	  if (cdirel == NULL ||
+	      grub_add (grub_le_to_cpu16 (cdirel->n),
+			grub_le_to_cpu16 (cdirel->m), &est_size) ||
+	      grub_add (est_size, sizeof (*cdirel), &est_size) ||
+	      grub_sub (est_size, sizeof (cdirel->name), &est_size) ||
+	      est_size > allocated)
+	   {
+	     grub_errno = GRUB_ERR_OUT_OF_RANGE;
+	     r = -grub_errno;
+	     goto out;
+	   }
+
 	  err = grub_btrfs_read_inode (data, &inode, cdirel->key.object_id,
 				       tree);
 	  grub_memset (&info, 0, sizeof (info));
-- 
2.11.0


