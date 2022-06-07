Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbW-0007zg-1P
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37698)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbH-0007rZ-9k
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:39 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:8224)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb9-0005Rh-Kw
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:38 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F98En014271
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=T2ehykinqYrNj5ftbrDI6LO8BwQNSxZOgV7R21p3GSo=;
 b=fvLsd0jS1Srvv8MqUIDf6R4ww0ywqjv6Zv+Cg1NzMc8VsM53UVq1MT3UfpGqSkS8crrS
 TE5cWZNGQ8KKqCheVwF97P5uNw1iqSiCAEjl3lTZbzaMmZ6Xi+QgvZG3ROkMCX+XYnKR
 cU0uWVxW8tAHMHnZGp8yV7bL71DMqSQoszFQ6D2CcuwKiULVBHL3jWz/ipg79VxoY4Bo
 DuDkwG5CLFtjaN2RUXr/eKbe1b6lrspF8A0LomiBt1sYmEqAcmE7exrnnUCbVnqNN8qN
 k974uaZAv9JcpGwZU8RA+s1yAuXiyctUazKSGaiOHH5PzBaUYLDuz06AY7KPhX8W2ogp Fg== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxmvm0u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:19 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1vP5026760
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2101.outbound.protection.outlook.com [104.47.70.101])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu37xgt-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KYdoF3M+kQ2ll9HwTWs+5StIzfO/OAuZAe8c1PyWpnbaJth19oPyT5vdzfotuOtNcPwfWJT2eWhoHJXu1gRDXRJt04/9bwlYA9qzrDmqAQwm0ONnX1bXfKYL+G4tnTOAyJ2ui2LeZEP6eKMczxehRp4iFIaUK2NN22McjWNgm2rRmyBh1C+kMnMHAkrwT4tOthWG1Hme8ts/N5osPuX0dGUeCvbA3LLZoVAjT0uO3ppnaKKKG/KuDTYM0bT0gWzgCY2kdbiPkauvjMnabFyxX3U/1dYCQonmTX6rz6yBKqtt/fT73YSngGa6sMNkv/n2MRFiflvypg/ftzm6CNpzlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T2ehykinqYrNj5ftbrDI6LO8BwQNSxZOgV7R21p3GSo=;
 b=L+ZtwO1korBqmUgHm5IDV8c4Ho84ub4dB5FDnXutcMc9EaPKZkcHAQzyWGCsoA0ZTXz+h55Flfgmw4BQSqMhTdKYswj0Tm43J1YEGYUVd+bSD7IvvRYtwYoPz+6YLi4kpMlgwL2qAjnCdxzM9rpgnvcC4xmlRVyikX3t1wWxMAJDOuus8TsjjNgtBXrS6s7quWiqpIHXPPH2qorZLIu9DUJfiqx7mR9/a5lERVP2687Mb7nr+N5LepwDEfwdrUM6beHNvt+3VhOCZKnrOo++bMwytl5eAiTOweV97cWzcISwLWAp+l3Scn7eIvtQ2IPiG5vo7yGMGJfzC9p9ev6DqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T2ehykinqYrNj5ftbrDI6LO8BwQNSxZOgV7R21p3GSo=;
 b=mSxQFqCF4V8xGS4E5eq3c99KDL6Qys1lmGbC7mqgikTPxZwQwbpcAMj1R01QwvhDnFFdgbGpD2X9VKdkbwHiIq88jqmjvF+biSt6XekLILz40nMny09enqgj/JCDkw3Fv21rJNTFvESEc/Zi49J4KO7JjlklL8e33c3bSlkbImw=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:09 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:09 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 09/30] video/readers/png: Avoid heap OOB R/W
 inserting huff table items
Date: Tue,  7 Jun 2022 19:01:18 +0200
Message-Id: <20220607170139.19968-9-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 7e43454d-e8b3-424b-7fa0-08da48a7758f
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4020951F59EC0792CFDD04E9E3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: uo8B7AQlwhnJ8+twHFgpphY3D5VFYU9FNfYkcYmDho2V9qC+If7nkQNyw0uZUhGEmiV3aYcf8o2m1eiKk1qGLtmtkCC96fPJGCARsqnj0Va8O3TAt4rQqZlHdwwd8wLqPjMGFEAw4gurL9iVMnFQfBQwj++swe/NPU5XARJfOwLYZaO+uqmXnejmegugB1iu+1Phs0rep8eBSINggFqkmI1bnEjN7fzN0mU0Vvk38d1a3IG/X1vTGVB4UG7vQbYDaGCczCwcLVmPSjHowZ14cEPF4/A2WSlpGjhATZ26K76tFpCMYmz4+iRZckMsbfl2CGAc06GDdrRyfcRcQojDXVB+cbh779LFiD1fruVdD3wOWHo5vnI42hMGR8q7zfao1v1VH5Nbj8/wKFPbcPD3h2NWO+V0x34spZ7VpQJuSDV27axkJzD2rbqoiOCEHXWlx6lBnyxaV+KuhqED4BbU/+7ptRivjKC9WBe+0dh57Elr1wXYWTpwvIT6G87Jr/8NZ4RyCaOcEMErgWxA+JRAWE8J45cl0OM7mWxJJmQh9PE9L3wzkPoeKumxgq9P/3/gnTAXLARNxGFrdnM4iP6oQcEG1YxIQSgSKA0oqB+5jbi6fAmFucUY5X1K8LAxee+5J+jQq1x07cmQVn0rTnDRVV1UgUPSGls0pqXaGb4BOWRHgWHiEPpBTpE9R8Y1fCIxpgRGArFCGJhwwnEJjSqVUQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(186003)(36756003)(8676002)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RU84GudxlZ+lh14kSGTSP/65FXDYfqqQrYN77rHi51PZR/ipzi5rUbsTPKJV?=
 =?us-ascii?Q?+2B+WKIApqEePoNMihhjJ5YsYa3FCXPV8xfbrFnGlJLv4+FdibArXlHGdigi?=
 =?us-ascii?Q?JaJI5u4+FiiPrg48lYMyINoCgq8jqJXjfCdvBnll+C8kbgVMKpjTnWWiqMHa?=
 =?us-ascii?Q?s3A8l8HcehClVElyTzP6G/UoLUgBmH0iDnaWbT9Fw2nCOj68/USpu4UjL+i6?=
 =?us-ascii?Q?tGIZ5PeBtLhIDXuCttsYSjrYcmSVBY2tDKWL8qep/3Okt6gYwFUkr9i59ONc?=
 =?us-ascii?Q?qSs+Fm4LC4wqh7MDyCUju+zvfQEzL40gRrh/erc+UqAUBu3iQsVCmS7Tlhde?=
 =?us-ascii?Q?OWHF+Gk7QHhOcco/kZaZK10RkRBZGrITRLRmbCUQUPOMSBBNkOy5y3zVbSKA?=
 =?us-ascii?Q?1fz/M7b4w/N+feBoc5ZeGwmSs4wCBA12mNId+A21wliBMnW47/pEpbElDs2X?=
 =?us-ascii?Q?Ut1KYa2A1qaWSE1F7tf5Tdz0CsPjxrNzPsEaDWc2+TNXULFMSLu11V8GSmNt?=
 =?us-ascii?Q?aqP38PWX+U6TAdXKKSPikF/htOhzdFtSLdO4uu3W7laPZ6DQ7jpM2ejVfzK8?=
 =?us-ascii?Q?lKi1tW1LRhtVPFoG8S4RZ0VMTio3liyvVa2q1hmzm/nPCmFHH8Twl1XPLhbq?=
 =?us-ascii?Q?I42KTgv34Bsx1IDfRQPSwI8YTvrfLym1FoF0OYUQGqh+ZLXy9ddms97ZC6Xt?=
 =?us-ascii?Q?NvuI9PH0Ax4ggBNYBce6wLCJlvT4b7ARrr55elCA3PCxns8OakEw6OfTg88b?=
 =?us-ascii?Q?j1/Y0Mqle81swZ2cGJoinswAOhAJo4Ug1pVWHIUo4rrmhjL9PVBUkHfioRrQ?=
 =?us-ascii?Q?DlWOpevRQ9aSA2kKKvNjHrzdHUP+ELJMiMtZzhiWSxZWExkqcGXbsGouaO5g?=
 =?us-ascii?Q?pz0d0o5US1pWR88R1ieZnFJADRkpUg+kGBbgfMeVR/H8nSJCoqmK81ruRcQs?=
 =?us-ascii?Q?EYOcyRUdxxWy0IokIg6UhjLWI9H2RLJttggubMgswbScn6cRzzJCTzvej2VK?=
 =?us-ascii?Q?QXTLnrFCzoGQVAl1MerSMFADgShMY3jo/E6vgjsQjmmyRFDV2go8jGqeVnvq?=
 =?us-ascii?Q?3q5Tq3e2pgatiQWq7V+th98LBsaAUaMUNYEuDg9rVuv/cZRTzSHmtFL8t32a?=
 =?us-ascii?Q?9sO2pCEnrprpkTsBfJLMDusMNYJSmP2lTBHByvjwUyYJKly//rvegw6BeJnx?=
 =?us-ascii?Q?E4QabiZ79Y0rhKT3HQNPlHhkVxOrleguF5KNZSv5vemqGr8M3yMbaWJtG8tk?=
 =?us-ascii?Q?h0tM4NvWrLMom8MxVdrCykBWts31ADgnTb8ICTV2nHF39SvebIpU8TGpGT3i?=
 =?us-ascii?Q?4OixvdbuBFX7fnuN6hvoGd2PXcunskOuzv/fS+gSgJMLbgNSjwvMk1P3RGpX?=
 =?us-ascii?Q?WjxlKBr7R7fsxT4/7eJQThgG6/HlLeoKEeMhVVZgkoO3P0Wv/VWI1ztUN5Hw?=
 =?us-ascii?Q?vE9zHdtAoh3Sl9GHj4mFAr2TceVWLWxudWSJreM2F9MiyiKyu0O31awBHwRR?=
 =?us-ascii?Q?kC8jJ9UdeGp53xpVQaocXjQnwFkHpGRDMxgTqloXs2G1iAOyjE/wg+KgYQtY?=
 =?us-ascii?Q?/dSodr/XV0pcf0JgP/Ld0UAK2bIp6FijlN4ZHolHKlOb8iCRd3CJAU1AqjEf?=
 =?us-ascii?Q?U8LVBN86Nrxc59qTzH6ktbAckY7lg4GAJ1ieH6Sj21DoKJfwGSVbASZoPzzE?=
 =?us-ascii?Q?IEDBDcDYHlexNHaPWgvTqsusgwrcV9UtCbJNGxHlOWcFPTSFjHPoGoVu/Pcu?=
 =?us-ascii?Q?Fb9GUDi8Oxnx2mY7hnRHmEljM4R8B2E=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e43454d-e8b3-424b-7fa0-08da48a7758f
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:09.8405 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kcWwtRMcZf/gINEZGmggK08hXvILtYAQumkG2wqBidzhP/9zb8uScYK1GRou1n3MWSqqdqXI6yxetkJhj8fSsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: DhpGGsEDtsN2WDlRO_OMamjXRBDZpNxC
X-Proofpoint-ORIG-GUID: DhpGGsEDtsN2WDlRO_OMamjXRBDZpNxC
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

In fuzzing we observed crashes where a code would attempt to be inserted
into a huffman table before the start, leading to a set of heap OOB reads
and writes as table entries with negative indices were shifted around and
the new code written in.

Catch the case where we would underflow the array and bail.

Fixes: CVE-2021-3696

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/png.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/grub-core/video/readers/png.c b/grub-core/video/readers/png.c
index a3161e25b..d7ed5aa6c 100644
--- a/grub-core/video/readers/png.c
+++ b/grub-core/video/readers/png.c
@@ -438,6 +438,13 @@ grub_png_insert_huff_item (struct huff_table *ht, int code, int len)
   for (i = len; i < ht->max_length; i++)
     n += ht->maxval[i];
 
+  if (n > ht->num_values)
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		  "png: out of range inserting huffman table item");
+      return;
+    }
+
   for (i = 0; i < n; i++)
     ht->values[ht->num_values - i] = ht->values[ht->num_values - i - 1];
 
-- 
2.11.0


