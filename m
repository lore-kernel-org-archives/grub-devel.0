Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbU-0007yi-Oi
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37696)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbH-0007rY-98
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:39 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:9574)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbA-0005Rp-4D
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:37 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F99l4006877
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=eUj2hqCFN1rNgOFgBo55mEIVfFEAcZ8hPMLdAVK/yFQ=;
 b=MocEdWxYayTb+pLsldXrGRhtBhDpx5YSZG5z6XxYQMh9BSfCIzfsPJrKYW8uQvH5+nbr
 5No8duWi6FuC1hMH2R9tpGDSt8bHEAs/EyiHPDX+/s1e5ZjgWLjntsIMUNdawxtFNWz9
 qxh4XFR6P+KJEvx01epjVtYjZOUUphZOITQkeg+Xuy1wFkaNqyjqT5awkNqSTliyB9VT
 ZcgdjqEfMOHTcB5+YwjTGXSjP0zk+tEL8dslEO+Q3tGxOwJd+zj43t7opxC5uV58sVgi
 U4uBXydsEDlY1R0S4TzOn+j/FzCHDtgUfiEvpFhW2lTpy0GynnaX9I0u3ugE8yBvKR7c Gg== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebru4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:20 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1uf2026744
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2107.outbound.protection.outlook.com [104.47.70.107])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu37x86-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OEMF/Ux3lkDKP3MH0pjWa4tEvgZOyDdesun/WdhxM5PREEyX2/2FD9hksVVk6Cx8c5wa6EeBKfesy8857vdLbw8o/xxV/Gg+skrMd7KmBogzJ5VbJ2TXgqckhUpEszKcu3YwCKRMc8voUJI7cZ4zBUGtJd1k2q8T7ZztRDeG9aoGB9scmaFdEUrIZ3Z4JSkzVvLJVHImh/jfnajPQfxRJNCOGRUfJHv+wBPaAEFVvolZu6RVctTdu/ydn8/Cwc5zO57fzT+vipQubADXE/GFyQ74xaBAj1kiCqFRNfyY23rbkl07siivi4Y43ogAWmRvN9m3Eavu/rYR0GfkPHzY2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eUj2hqCFN1rNgOFgBo55mEIVfFEAcZ8hPMLdAVK/yFQ=;
 b=kE3WrdA2viExOjCOwmXSFIveDdAuSZ27x1Wc7cVvHdV1PSC4yuPnj9akiOz0UmNV1dGCH/9IufxgSS7J1H7YCPOKJMaJb8k8T63sUZBIRDJ51ImNv7Y+/yK8n4MjjfWXyhIY0YMVeVai9QDFPns8gNRzcFIwfO7b1VX1zCuiQyKM1VCNaj7O+hbnrvwzheS7JjDANzB84uLWw1qX8sLhH+69CHvzlyOH6ue/X3Sa9+GbAKKgBO4WVXCbZpELsjG0PmEXdlXmRkRM8+u9ViQ7IPlEeInvFZOGCO13hhhHCLZ+mxj2MGZICa0nxiMQTcR/xVmHBoS1nYfjwJW2M0bH/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eUj2hqCFN1rNgOFgBo55mEIVfFEAcZ8hPMLdAVK/yFQ=;
 b=oAGZHkZx5dgYu85FGZ80nUbW1feFq5+vXxpJ70VQavrgYglymvQ+tiFP7gdJZ/qBTWXvTv2LMi2UNr7zPIBWWM4/HG3mBP0W/2cF/gMuXRmVDqGmdnCIdRdVOwG/JSU72OYsnfn1962NYNFmey2hI7hwULwDhlEXPt7qfGH0dXw=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:10 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:10 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 10/30] video/readers/png: Sanity check some huffman
 codes
Date: Tue,  7 Jun 2022 19:01:19 +0200
Message-Id: <20220607170139.19968-10-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 84734ae6-4d9a-4e49-db4d-08da48a77625
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4020993BF8F8C3D4F3BA545BE3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: mWCnVzGtHo5qepBhFDWf0OtILHPPZcBYSKeKtpWZQkxw9WS3AU6oCRt4ISmr4MUkomTC6ZD1NTEx4fh62ds+Nb6W8Uq4bFEF4tYFKhGQlUIpiZrn39MDoIjAQAgJ4goe+5b8Fzu6RVkxH6MwQnOAgL+SG140imKVQs1OeUJNYAFWQ5AW+Dy4FwWtyPAxob979C2L9EgRxdOYgclvASoh1PFKbRwcYB9xrjS6QVu1rzIUYL5JER0SSXku1mEy4WtgXsOwFCNEG6LwVrW5kr53ZF9Q/fFbcfQJrJ5YVHESkfyxJsQSghpQPWbckcWMAFpiTrgdbPNkZOw+C1NCg+fL4RitEGTjgHSy/a7S7iI6QgE0jclC12tJi4DBF36n4tidxBtoO1RmxAYHSn4O2UVz+fLLEsx+dNvZg3vdF83CFX4ebt19KURacdojGaWq7/Q1LHJU7EH117jW3OaCOA2hjqbufnXw336Cbs4Q0ZvogdWu0ODf9/j0nnf/+hJRw5aEuFhrDX3b3RngEMMVogLIRWeK9CqZOaFvz94V+zHb1Q72LusuQ02JanR5T1jzQa/9YRS1O8H6VqjZQFUKurFvk8/K+t5YK7sMbErdKc2FgToIbigiXCB6LzWEuJMkjWwEK7Vg+yN2MpNdF2nlP/Vk8ZRP/KQnCvl+iBoA9NBIUadKhmNnSwsu/3lgf1LGBxxPk8WUhZ7sPVbdBshyibNiPA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(186003)(36756003)(8676002)(83380400001)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8Th7RtSYQK6LDZYaO9Hapj5chljHoK2ngF2spa22U54GRDurzyhztV4dyzLm?=
 =?us-ascii?Q?QIh9a3GyeYF7emUYIGGPLfFOwf5MZ+ko9LOzLxQkPyisLCGtC8gQ4uC/M5wR?=
 =?us-ascii?Q?w5SUlb/9g4foxTQOGzuxpLQXqagCCvourjof2MepyuRO5tAcFwaT9RtvebfO?=
 =?us-ascii?Q?VYZTYCXKauBMD0A14r0nj2xRqZIcu+SGBLJWRRlw40h+ATnULOxoWEBXGNja?=
 =?us-ascii?Q?WdcOPBUDPnzh9b+hjJNRGNI3ygScs66gZq7VV4hPg8/7jIjLmXays69KI6tf?=
 =?us-ascii?Q?A62MPzrtHgzeJFHGPDdAOk9p9OKQGjOY3KVQZjl81jvePt/wOCsopK4+Uy2E?=
 =?us-ascii?Q?Z8k6jFlxljUlymcEnBF3R2mK7YHFbP+zvLPgNdRcbJcMOg6VjherXNIkfg0w?=
 =?us-ascii?Q?j/EeC+iRka3C4TjnGAphxDQCbggkQvJY1GDq9sEaxZh1kzXecwxxfjTzMFg/?=
 =?us-ascii?Q?bDG/Nsp+uWsQdMktVynFV5OugjK5IDT62jucx7Wv86XiZoZzoRPBtsJAB2VJ?=
 =?us-ascii?Q?DOR8s7rSfrGwNxwyxF2cZ1TeKjmrg4e5CVbAfG0CtkYB6cl0DDOUlFDsBj2n?=
 =?us-ascii?Q?8dTl2yeytpRCnE/Ohn4abkEeFm8htn6AHExvZvIHp/7uhVx4V9rkmzgNV0BZ?=
 =?us-ascii?Q?X3mGGMTBbRcsKKqc5Bn+dtT0RBAk7JERcYQ/8VjHfMBM1lWsrCM7RW2EwDjH?=
 =?us-ascii?Q?CFtKqXEL3cov3BkP/Otfr39de0RqzvvEvi3wGsUuVID8buSb4GMbiegat0y+?=
 =?us-ascii?Q?7P8sQNfz2Hm0Ss7/BDXOKPqfFsNFd5EFbiuCmXivHJ83hkmF04EOMmm+pS+x?=
 =?us-ascii?Q?jbyrKKzkRQr+BFO7asHFpEuupQrLyp0oLfkxtXBu65aWS3LOf0NKVNjk3cd0?=
 =?us-ascii?Q?Lr31gyNlzFTrdiyKCKfSF7XGDly+HqfExhwVSCQKyL0LsrEBcaAfEk7ZgNHZ?=
 =?us-ascii?Q?uovinfLP5p2EeXlFjNmJ8IvJcE6Hfaly66EvKRCgHttHJ2dotB62cNUG2XXC?=
 =?us-ascii?Q?J9EvH2VmUbvlE/jw2WhbVdcPuM6UCtEL6kJr+N+1Ijq7T8jSmY/FJQVCi//Q?=
 =?us-ascii?Q?mqBMdc/9mEcCZhBjCpUUrWRKa0VivkOxy2BjKvzJFsk/HI+UGvZUocjLYb+E?=
 =?us-ascii?Q?qJyqcXkMQHnQY9EqJilAyLgOyJrqhUhQ78F6CXm6CZOe5uaarW8zxvxr5Rqi?=
 =?us-ascii?Q?wSWLC9DmneW85xh34c/O5GU87Ty23d74Zy/ihPM5oirGSoEjK/wB+A4jGvn3?=
 =?us-ascii?Q?l/9N5mmxCVkBHm7j7ALVFrjc3xSZQpfgAA3ZqTSKPUovdbNW9IMhB7YQCoz5?=
 =?us-ascii?Q?JJbffCkYF5+e8KuEWuwAWjnEMrlUXa+KhTB+UHBtJIQRn/7quR67YAl2+tPX?=
 =?us-ascii?Q?GKpj50UJN7uerqEWQkZP+xD4naQWgKzq3vJWkbeezNK2HwYtFR425q3QWxrF?=
 =?us-ascii?Q?va42OgHPVY1XcJCNOU4yjcl1q3FthfEqVVZ9CZw6Tofe4T+h6Z6las3ZTbuk?=
 =?us-ascii?Q?s7s4t4dA8WNXaSDH3B5x5+6dqbFImEZw43n/TVirkgHMZobomBFvPgijIaGb?=
 =?us-ascii?Q?5RvufQrC43TKBmbEXLw0R329BZ70Jhxkaf+M3bArXC8a+rzR3jT1JW9eo1Mq?=
 =?us-ascii?Q?xdf8nYR5qnJrQsNFFtKdG3Z7CBLSb7k2MHoFjsAAHeT7PwJsrjkFeEyhMfru?=
 =?us-ascii?Q?SL9ouxY8OCkQ/MEIIT+7N9Vt8YR0qCoy+akMbPAiSPQn9UIuvphft5nXAtdM?=
 =?us-ascii?Q?SSs6UG1zVDFQGsMd2uibYq+khMMl+Is=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84734ae6-4d9a-4e49-db4d-08da48a77625
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:10.7933 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /RfHxg4owLHkdOc+OHf1K1Q/2w2M0bbdbjPyl/JotW1taPy6rINrpCKqH0gAAtGcZQdUcigG0RykoZImvOyCxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: yfBDwJZlbPyIqKQbBb7Jd5-qt4aHLjlz
X-Proofpoint-ORIG-GUID: yfBDwJZlbPyIqKQbBb7Jd5-qt4aHLjlz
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:39 -0000

From: Daniel Axtens <dja@axtens.net>

ASAN picked up two OOB global reads: we weren't checking if some code
values fit within the cplens or cpdext arrays. Check and throw an error
if not.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/png.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/video/readers/png.c b/grub-core/video/readers/png.c
index d7ed5aa6c..7f2ba7849 100644
--- a/grub-core/video/readers/png.c
+++ b/grub-core/video/readers/png.c
@@ -753,6 +753,9 @@ grub_png_read_dynamic_block (struct grub_png_data *data)
 	  int len, dist, pos;
 
 	  n -= 257;
+	  if (((unsigned int) n) >= ARRAY_SIZE (cplens))
+	    return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+			       "png: invalid huff code");
 	  len = cplens[n];
 	  if (cplext[n])
 	    len += grub_png_get_bits (data, cplext[n]);
@@ -760,6 +763,9 @@ grub_png_read_dynamic_block (struct grub_png_data *data)
 	    return grub_errno;
 
 	  n = grub_png_get_huff_code (data, &data->dist_table);
+	  if (((unsigned int) n) >= ARRAY_SIZE (cpdist))
+	    return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+			       "png: invalid huff code");
 	  dist = cpdist[n];
 	  if (cpdext[n])
 	    dist += grub_png_get_bits (data, cpdext[n]);
-- 
2.11.0


