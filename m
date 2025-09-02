Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0830CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 13:27:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utR1N-0002Dy-Rj; Tue, 02 Sep 2025 09:26:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1utR1L-00029S-OQ
 for grub-devel@gnu.org; Tue, 02 Sep 2025 09:25:59 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1utR1E-0006qv-My
 for grub-devel@gnu.org; Tue, 02 Sep 2025 09:25:59 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 582Cu0Zr000819;
 Tue, 2 Sep 2025 13:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=p4+k80sSagXLOXbwyl
 TPs58nSot60v4T6QJuHinuG4U=; b=RQj4eKUCxfNHor56ggDH9RnyOvIXUmJsPn
 kkR0cudtv1WonKHnj0EaZeraUh67HeUytF2CRBSIvR7Pg7eAWV+XchlxDZtZZyBq
 j9/qLZiljxOo2bJnTVXEpt3Etjdz1kE4H6vbQaTCaO04zf+3GmdHjVX5Y9dzHTQ3
 yWlYhmfVI4rRa5g4g+RNxjE23iTJPbVsBDx85zACBPazT2pQ7LQJ1QSy8pyUzjYx
 jA0KGe5wTBcgv696QtaLSwiNOZTFPlnK9JJf4a1gfVX/j/RSq3rTfzkagxAjiMlQ
 sMESurA0CQ4a8Kn3kmLyDeLA3/miZayxoe79CbP2oJnk6+eKg20w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48ushvv1y5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 02 Sep 2025 13:25:49 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 582D7MHs015949; Tue, 2 Sep 2025 13:25:48 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02on2076.outbound.protection.outlook.com [40.107.96.76])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48v01ncm38-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 02 Sep 2025 13:25:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OefdFBio7rqizreJF1B/WVmHm0Ll3FqqWfqPOlDcCSVA9HybI4/84eGf0q4ZFk8xOQ/bmBul8P3tWrhOMHSym97rL+SSh/ciGJrv/qmI0u/0kVvif1kZ7bOOEsLBj7Vp5kll99iSxt4ceIY4cBIaf2shExjX0WrUDTq7DOa2wRMuhG5T/lmoaUdrqc2n7nEhn+gkSVBvTGNZlQYsxR/Ytcmmst6b7J86HeZMfwXda7A3/51UMc9zNhoLhizR0p3n453iVhcSkrtx852PJ/7BMFK/7nFltrooYXaqXQdbaIgwbz+4oZQpR/fHktzk7E5qD0UQIlDmM58Q4UzWnX7zPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p4+k80sSagXLOXbwylTPs58nSot60v4T6QJuHinuG4U=;
 b=K6I+M4uVf2tgSkvgHMRBKKROmFosfWl98xE7TY6BIpr+39XqiDhjJI2Il4CxYLhqbswg5fujtewdA68DYIlSVSJm16w52krytM6QCmCyHWixpx5DXHu+r5hCJDDYtp+vaGzMHBWxQZwl86xvNYDAReEXgXWUb6X5AJyNm3hh4rCNOpWLNCNGALLny5KkcMEOAFJEG0RMuy3Sjrl23Y2sQGrRgYS3Ql1b4ATA+AuQvrE1mzdWDdkqAbhirA2kvORv3XKlakLBJrYMcp0iCzcbcDd8l5rDIxUmCPIJBOhnOfRFljIbClfu/mHBYcWbx7Svyugxzzdm53HcWkBjuHWkbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p4+k80sSagXLOXbwylTPs58nSot60v4T6QJuHinuG4U=;
 b=C1glk+OSWvf303rK4JXv9aZClF8Q1si2i8oPp2R+LBgyId2SmLtGLSy0xq9iWLJ7uMXcRYxTWgDLE6bcB0yoH3FEEtkya9xLlDlYgvXNZhfiA0bibZDMMw6kW6UVRsBzRcTFHWcJUCe6FPU1lsHphxdSCbtXgoACFBj2A13OsXg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by MW5PR10MB5764.namprd10.prod.outlook.com (2603:10b6:303:190::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9073.27; Tue, 2 Sep
 2025 13:25:45 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9094.015; Tue, 2 Sep 2025
 13:25:45 +0000
Date: Tue, 2 Sep 2025 15:25:41 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH] tests: Add test ISO files to Dist Package
Message-ID: <aLbwVciL3s+ayO+1@tomti.i.net-space.pl>
References: <20250901024049.82641-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250901024049.82641-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::25) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|MW5PR10MB5764:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cea8f36-389a-48af-913e-08ddea24392d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?oQq9WRYxSzKS4U1Lev51MZSzBnTqg7xWL2mJpsmccUujMaQMuUWgSqVc+A1V?=
 =?us-ascii?Q?r+GDjBqsikyWVXCr0JOlPMFd8v73i8y6284818PDsS0AGFdjz2i0CIYsavh8?=
 =?us-ascii?Q?kpKHc1oY3EPle6AfYMgOZZW828lW7a5QAffOMWnoSKsm7GvFK59Hnd1246Yl?=
 =?us-ascii?Q?1/aodaWFPt243g6vgYO8jpDQEwq3astZaoKVJMzGkRaxC4LUhzw/vfgcKdvs?=
 =?us-ascii?Q?pXEZDELHam0yu5+7WLzKaoXBvYWQFQLDRjrMb7myZeslyXIhBIilir9pOFln?=
 =?us-ascii?Q?hAYa838539O6jDsgroLc2VHzIeL3/MPpRmk6bSuoQIDetE/zyDHvfbGUU8b9?=
 =?us-ascii?Q?Ji7GkCWWC6W7LnZ5eZkeXSKm+dG12qJqLlqGEOIvnOSHREeUnfe0+uWqKtyh?=
 =?us-ascii?Q?QRSPGBGCc1sldzzmZk2uvaBgYqvo0Lya+nqNWuuzFRhWldfshbPw59nDMvYS?=
 =?us-ascii?Q?PaW+omBbDnieOZlsbvikT9bQi/b8EdowHUFCDU06QpJuSjUBlAUPyelJOjqt?=
 =?us-ascii?Q?zGza7QduwAmthNHk1JVA+jzzFBeucYDm939v4WgkqbtjGGAPIJpNWi68wx7+?=
 =?us-ascii?Q?FGC7eWIx9VTzeIG3ojvvvuT8++wrB8rdv34ejPDVHwn0yUxpBvAdDq3guhCi?=
 =?us-ascii?Q?kWL/IOWVZCh2yo+UivaZa5/84laGUQZlL9m7G0cY9LLsRsCd99PUNUEptQmI?=
 =?us-ascii?Q?1Xt/CwLc11SjkZhgYMDECHH5CMGjRkIcNSHBGakcC8c7dPxyF9GRLsAzzbvt?=
 =?us-ascii?Q?T4CNkER0ZM0GpCMFKnifpEv4QyndjSj+qJ7aG6mtGkVlraeVa7rMIJ1rB50K?=
 =?us-ascii?Q?rcZcmNCdCCgCuLAIJ9RPYiLyUbNlywwwvlFuCPDAU04RRu7RP9UAsXCHxlSQ?=
 =?us-ascii?Q?zuYgKm8BNNxj68PusrKIf0fFls3NWX0/4/p2UVyCLrrXPqXC9I+ueEJyNe58?=
 =?us-ascii?Q?NUSoZR/GB4770H8dOS6QumnyGmgQnB5h4J9RrAAT0bIieRGke2uQamHc3Fjd?=
 =?us-ascii?Q?vTEj7yynqbCf3lwmWAbjuU44YWVgoyOsKA11L/ni6oaC2gCUf+lzSyHB78a/?=
 =?us-ascii?Q?5veR/aIXdmuYzq1c3YDWE/53DpS/myYgrA0XzocC0OupGX10ukLLpxEpQEBB?=
 =?us-ascii?Q?2uwXcIozCXLaukwyh25wxhMd8T4Cx2s/HwmMUy8FqMpAvSeLCx4qSwIbvMr3?=
 =?us-ascii?Q?laCKfZLLPC558iUIk4BCk1euVcIuw3OPXYVdFhsPPv61KYdDtUz1Y3k8swNQ?=
 =?us-ascii?Q?wFIowODB5vRLqyzu/XjbLhR/EaYPvCNFuHs6L4YAgCZFXYnFXRhs0tCT6hlJ?=
 =?us-ascii?Q?0uvjTyJwj4hVvL0YE0gTgZlLBK4nkRVftE25NWa6IjP+JCHqBkYLotjE+M9z?=
 =?us-ascii?Q?n+JSzwj1iyo5ee8lE3fvcFIuZVhCZISIV1tGiSVbFunDOaIvotAudzSF2PGm?=
 =?us-ascii?Q?SgI3nbM4lR0=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?y/9culqH/zxefD3GPjTDgwpb532KzyF0dtCMrmX0Q+ErUdzL1R7DQnUgV0zF?=
 =?us-ascii?Q?B5dWD/i1Rxh3PysJgBEqyIn4w/cDtVXUkV5nvHxYYRZ7/8IMkZsxfekP+GRL?=
 =?us-ascii?Q?31df3bOpCOV+VTV9NhIavRvy1d1TvbNvwRKLHF9PC7vys/Jm4+xKDL//ZJJo?=
 =?us-ascii?Q?UAy9H2KYsLJkWI857SAuDUcZ87YYQ2a+fF3g6QjBTSD8gm3zc/bBhLn9tbQd?=
 =?us-ascii?Q?BhHx4NIulmHrYo8+F/xw8neYOLIyg3EgVceiNsVP2Wz5Id3AgomFIJFjdvIZ?=
 =?us-ascii?Q?FUqP0K0x08DpvgyJQ9fF+4XwT+bEWXe9WXa1XzAtOQvBIBTq2+U1m2YPJ4fo?=
 =?us-ascii?Q?b8FeY49foY6w0DwSaN1jy2uR1hXi5zCxzOJou5aG0h1wtfmbLSVFrqkYkuTm?=
 =?us-ascii?Q?rQdQf1NB0gyvyHkZS+vC7D+TbzUqA7fjPgCh0xf6W8G1bf2xTM0h+VSQStSe?=
 =?us-ascii?Q?4J5kKxHD+jPOoOTzh++Tj0ynRAsLfSbyPaqlScSXL3TdoSf6ZwzO8h5GYqiM?=
 =?us-ascii?Q?i0DWvsWPsIdjuijCqAiCCailp8tIkhVUHZNyJaOXXoh4Aik/wdDAVpT+wRk0?=
 =?us-ascii?Q?KMeIqlP2kBGBmBhMxAieruaOKsvi7p5v1nQW8u1WKr+4/rnSrJW7QHaoVg26?=
 =?us-ascii?Q?qO8u2iCIwGVi3BIELc8plS/9GarkYBMgu6wRbnwENWh2vqcEPpqQ6SRZsfk/?=
 =?us-ascii?Q?9c87WM2niupDowgtucipwsoTpSPQR8idPNyAfI7Pkz0oqGn5sqAQYmZE45L0?=
 =?us-ascii?Q?K+QwqQH59C3AL3qnMWHxitEspuU5UftOIUgmRknxkFqx99zB11raOqT6hos4?=
 =?us-ascii?Q?C48ei4kl8po5GKFjjSNL6jm0u8w59ldXKhg7yUCZmNvLM0HzAXy0jQET9SOx?=
 =?us-ascii?Q?SCx6rk7YxcdlNxkDc6LYW79ECuBbtbU2SJsztKak/WrfLZq7kCZB3rZay7YQ?=
 =?us-ascii?Q?u6ctI959EuAPI6WGX+RKPVsskHd8JHF7JXl3wG6Mj8w6o5M9A3CcbpVwLgQx?=
 =?us-ascii?Q?SSz3RgHJL7d4RqE9w/6gA80qSIYjsf6zUGV4I8PxONEjopCCFXZ33D31yX06?=
 =?us-ascii?Q?3GLKHyXoIdT7yYEIuXgIJuvJPqURoz+tHrgeM4t7bd0YJ2oRQrZfRHh8D1u6?=
 =?us-ascii?Q?EuQ2/FZo5x0kMddxcIjUJmPQo0mRmiPr8StNGiYKsw4Ok6AdEQFSyIOUpcnd?=
 =?us-ascii?Q?BCEWa7CBxlYupu8rnGrEvLnC4scylATgdnS2wLG2V7PaJxH17dW32s3iAHcA?=
 =?us-ascii?Q?M3JSzFX9dme3G0tQbusvumLbvdbNHtgGVctmNiCzx92mMlTUrXDammmtPRPq?=
 =?us-ascii?Q?N8qzD1Yhd70MN7yraCjOA4CK4gHTvCSlJYOWNHNZ9vLKYz8lfUd65wk39z63?=
 =?us-ascii?Q?xyLGdja8bqIpw7fEEspz8mLqfqvo4ixNnw4VPn+Mo+Dza1nOx80Rv3Dqszff?=
 =?us-ascii?Q?ycqA9ZtLi4OGvauzU4xA/ZnJVA7m+faVVM/QGqkliv6w1p7iApFnF7Y0DfOy?=
 =?us-ascii?Q?sxDcytnZxh0Q8BKGXfh7ra3+vMSyquppbuKENsGj/r04N8SdTTcx2mURcmEb?=
 =?us-ascii?Q?kJHX2CWrDu/C8n3ZyFM8YXSxaLNrrxvVgRqeZVh5?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 9kFk2vuxqp56os41UcTBk2h4yJ3ZIGHJ0YaBCGKBJvB2gJvYzQKysOHAimp4+vDRyj44w06Xb+R0+dicVocSIrGx+WijMlKXgO3CmvuD9+9V/KHZmq+wOoOwDIz7tb3AlDOL5gihwwKcMEqaY4GHOLSOUE8jR8EctJaMg6Rd7wwr+zqlKcSV3OKQj9bijhjasMnn95XafY8TbYMOnAz16wYHvbG0hlwq5y0sW6DHm29yp0QyDBlIi5j2EmGdj+uUxnDGrSMUuwTmKel7flGYJ6jRVMhXkZkfQTgzOe0XrUYGbm2TFgry2O9XLx98UFYzgLIUVk/TRqLYRvePsocUhh1f1SBYnWTtZpsDbJuJzzq2ML+EujU2W08r9zVTotNeE9/CCaEU1QxMX7zIi+WbQwnO5nbHZXVH63p0XV7zHmvFH0VB5huog6M3QS8VXNcA5eWa8tGeYibBKM3SsI48V15YGaUjR65pMoUZGZZAjMWHOoVhX/3N/PF6A3c+ThKRZKEgJfJ37X+7VnYCCUE0SXbuMi0gWPz2SkMuKa6vfcx4JibVLn/Ck1bKzvt3dRiMqYqdVbfS9x2b4CcDgua3wDyrPiqqTlM2MaIR+CZcJqc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cea8f36-389a-48af-913e-08ddea24392d
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Sep 2025 13:25:45.7775 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: agLtw9EJM8s1itamB5J+O+UsL58Ep9U3fZm17jnUXN9jq6jCrTbbcedReVbsH0nrz3AInlPpZzI67Y6h7V+TeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5764
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-02_04,2025-08-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 bulkscore=0
 suspectscore=0 adultscore=0 mlxlogscore=999 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2509020132
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODMwMDAzMiBTYWx0ZWRfX9EKP5IU8KgYk
 oZ5sMV+cfP3+qWYpwyRfVv7f6Ipca/MplrUzg9ZDA+PojnLLEPAHkv/RETQjQyXqZrqR4NKBywB
 +7w0cg3bzHtycNrcOh/D869w/aWaTUuCa6qxEdLof+irjdDwM/aIAo+3LAq7FTGPB41l8OW12Qw
 wNhsixYYB5jxB7UrfywDr1gvf3p878/cJ6sdDM4deR+BDSjstyt/gSrjQQuTfjJBzwpaiEwjq+i
 DpjX43I7+/kPTvlESATZkgPyJnTI9+mPOAj+ApNE5btjc9ueSGWiBcCfccGlwmcciGwplSUKRvw
 aWwQ1+yXTqUb+/X44jKoPKXm7b1TDvJbdlQ+hzB0HSTO7LIrEJmRFYxs227DgvKRbWMQIPKz3/K
 j0TRUQwx
X-Authority-Analysis: v=2.4 cv=fZaty1QF c=1 sm=1 tr=0 ts=68b6f05d cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=yJojWOMRYYMA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=_XHrejoS_hvwpwPuP10A:9 a=CjuIK1q_8ugA:10 a=VzileCarkCsA:10
X-Proofpoint-ORIG-GUID: NEFvV79ob_oGTCQR6ZJ-ytuK6IUNkxzA
X-Proofpoint-GUID: NEFvV79ob_oGTCQR6ZJ-ytuK6IUNkxzA
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBBdWcgMzEsIDIwMjUgYXQgMDk6NDA6NDlQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFkZCB0ZXN0IElTTyBmaWxlcyB0byBkaXN0IHBhY2thZ2UgdG8gYWxsb3cgSVNP
IHRlc3QgdG8KPiBwYXNzLgo+Cj4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhh
bWlsdEBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
