Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D593C71148
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 14:41:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQ5bM-0005HV-Nd; Fri, 13 Jun 2025 10:41:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ5b5-0005Fe-Jn
 for grub-devel@gnu.org; Fri, 13 Jun 2025 10:41:38 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ5b3-0006A9-NN
 for grub-devel@gnu.org; Fri, 13 Jun 2025 10:41:35 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55DCtaSN032175;
 Fri, 13 Jun 2025 14:41:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=f9ZROaDbYSJeNdKbOY
 wZHzYUFgbaVlD5lO74fOQCQRY=; b=oLvIQSvcqzrJrUqyNfrb/K0RoStsZHh0uy
 HVEz/Kh2pQP1mOceHeWjFGte1HNfr/GSgRavhfrx5X2mv79UiWczKkQmFZbr86Nz
 CfrENbE6reCy5xxx7GBEzSi69WYO+EBiPrQxdS/L2cnIIGmBbP7IkEqj1yXgdugy
 jgR7IGIonHz4Tobi3Re8f7i7YAJsQqfSQ0yjZ/O9V0lvwVMZn1hcBF1W0UReehfo
 XSj0ed9Rs/o4OOBwBjj6OfmLlgzYaQyTOWU2tlzBSYJOcguAlw87IaqsAKeDpKzY
 hqbsUXtkNlI1yuzYRpDtnbtmsZQbLOk3Dse378qlKQm1RKhuxh2w==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474c753r1h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Jun 2025 14:41:22 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55DEevAP032134; Fri, 13 Jun 2025 14:41:21 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013050.outbound.protection.outlook.com
 [40.107.201.50])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 474bvd035w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Jun 2025 14:41:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RejfkNQvcHLkmEdcJDelfHHAdjZM7k9rIIcLwlsNx+GaBsUDLjVtjsSnhjx+TUzQXHGmdAs19rLMsRZVOGeX7rwj1hO8huU/sLpV/DUituLTffWz7Zs2SKGsKV+qbMzOWENJ0tA84UebMxWVO5jhRqA/H21QVyRVZG/H8oaf/Qc3cjGxmpAOQunM6vC5T/ndyDyYNR80IydP9BSFV//v9j32QU0fq0UmcOgTyy1ltzCD19EZ7jKZnpSVHhPMak4BSnJ9/UCmULXxntohO3+b0bq2dWeUDjSCS6pGPIAsulXvSNKeFXQAO4LZNBfeMLo+FNqqQLsNSZ+FbdvSgQLQ8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f9ZROaDbYSJeNdKbOYwZHzYUFgbaVlD5lO74fOQCQRY=;
 b=COWmbEbzn2D6LBn/5pZVWdIL5xv4xj8Qqlz7i3XtVxak2XQf5u/wgwVw0ICQMuURq0y8vFCht5X/kyAdQca078URdejBxtuyw/WRjItmZCnlAGdpkjqLLAE45HbrTs46pl7ANc5to9nLLJnKeJZPetIBZSDAXDUY/nO8YPLDHOjiSrXYifSyzAxMO8TixvUgLR70sErHxeuqAL+R1TFSysrlzHdfZcmE0Sku5IcQT43yhau1BCw6GZ6FPxsAacpH0Z8zN25bI6GUawLQSeNt5foddyDVwAx6ivy6+tVoGqneCyovt4J8bXBVlRIwOKgzpJ/HXOXOCa4Quncs9bT62Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f9ZROaDbYSJeNdKbOYwZHzYUFgbaVlD5lO74fOQCQRY=;
 b=yaGNcZB7jR1WGPje23JTQiWUFsnad/U7smnMwmFuvUeUhv25Vew3HtX1kljun/1b72YVpd7DEIu8GCgsNJxYJBCRVPyANMnRRlxwT6begpf3wneWd/fllbekS6REUWjdn1eiQBck86R4mKMM8tdYZxprZyomcmm/auNhpwI2tkI=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY8PR10MB6753.namprd10.prod.outlook.com (2603:10b6:930:94::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8835.25; Fri, 13 Jun
 2025 14:41:19 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8835.018; Fri, 13 Jun 2025
 14:41:19 +0000
Date: Fri, 13 Jun 2025 16:41:14 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/2] build: Fixes to Building from dist Archive
Message-ID: <aEw4imWVP7KnKFjq@tomti.i.net-space.pl>
References: <20250611031546.450792-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250611031546.450792-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA0P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::22) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY8PR10MB6753:EE_
X-MS-Office365-Filtering-Correlation-Id: aeb67ab8-7aa6-4552-d243-08ddaa885bd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?tPx28o7RtEFq8maQqnVDKSjzL/4il73hKAPJf71oHHxc8h2Mpa0YqPc3OQT2?=
 =?us-ascii?Q?NiTLjMihjR/Baq8DsfnsCLhogQ6cgkJ27COJ0ZYLZ2DYmkuuslealuPxjDgq?=
 =?us-ascii?Q?8aj3ToLhuH0jcVeI0YeuJiKsIUewc5Zi0pMpF6ZxaNFt1p8ekH3JOU5N14Qz?=
 =?us-ascii?Q?j3KligcYlespHd/deCnf8pobpXTNe/foYMNF1DZH925EfaFu43QDzM9xyAy2?=
 =?us-ascii?Q?u6egL+iNKqExP9rICcTceREDqB0y5ygEaB13UsljzVrnA4T6YEnNcOLsa3f/?=
 =?us-ascii?Q?NOCstQJUuyGD3I5x1jNhSjrR6DZijp3LkGqN2du2oGJ+y8d0duyWc5m4X+fn?=
 =?us-ascii?Q?zhdnrcHnxa8HABK1MQV8oquTGeFG32RzrAgY2YaoPekO5H++kNJMUT3JpRLT?=
 =?us-ascii?Q?btd1UtKgqC9zl8xUdAw+LG0Eej1eLfpjLGhhNNTprb3UD7e2y32IXfwXCPL3?=
 =?us-ascii?Q?emqOJT8fDdMidnNWXjW8m2fDTG12gRev3s442+rVI/NSyofTMWMUTnLlk2IZ?=
 =?us-ascii?Q?K9WgbIrRwL4OLc0Maw99ZsaG/rSPTzQCFbDUe6/32F40vovWkUwG/UrAzAmV?=
 =?us-ascii?Q?EVajONdW0tAo0VywVle6XTTPYAV88s08/UoH2GJKH7MFpjHfzISixOQa0OO5?=
 =?us-ascii?Q?KSWQhJLGgF0YX+AYkZG23bMVyaBruuon2ObZGWhioJBV2LpDWwjnwjKFIBSy?=
 =?us-ascii?Q?YP9wc4NNMBSyuYFyW/e071hZiTa6BxQhPRGK8MQW6kv/RFYFaBZDxC0ZJPAG?=
 =?us-ascii?Q?51R3aVKxty9t7WG5yA3ABjxmt8xFAH/C1Od32fxOZl+7hHWqypnfuh93VaSr?=
 =?us-ascii?Q?ahgPGO1A+XhIbJevcehabO9oFH8GhvF8/tjBNhROtk5G93wxEDZ4A73uQrOR?=
 =?us-ascii?Q?oLkKJwbvbJFVaU2FDypoFX5uTM/e8+G47RuI8HwDlIm7QyoCjKe8O/Y9vP4H?=
 =?us-ascii?Q?GxLwEk4yDpQnju3mZqorLnSjX49ZPUqY6K/9wpVM1HcG4HnxJpcnxpOlEdeO?=
 =?us-ascii?Q?KIs+Lf3mYFcA/PXfJKaWgDIFl/Cbl+FV9Pzz68n1I/QrDSMAkqIWdi6IqAkG?=
 =?us-ascii?Q?VqLv3mSJ/evxGkn8ie4jBJJ8tSqF314qkyuT+aJFJrNHO5sNMpkL3ftSA9Yb?=
 =?us-ascii?Q?8hlereeLpXuerUnBEW8G97FHFNXCIrjSC6UjNR3Orp9vFjdTVeYzVFKwkZDa?=
 =?us-ascii?Q?aEkV7YpcMj7GWm6gGnPm4g3s/5snU+qJH2nBWHqKhPTQhpVgalmqY5e033rd?=
 =?us-ascii?Q?/8V9tya+MCGFstBI+ftnXQECU41uFYHkLfwtQ9lEkJcD/36vUBE4ItKXiCQh?=
 =?us-ascii?Q?SVhrcgfnJBxKuLFvej0aRXKL7Hgl5DqOfm9oIVsOswLmnl4tWuBy6Y01Z9Tw?=
 =?us-ascii?Q?lrhlqN+kfQ3puRW5fWY4cQJuIubKvxgFaaB3/lc4KIeghFHjRd/pbqoz1leB?=
 =?us-ascii?Q?g9HdBhDVmFw=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1NIkao/1fyFnJ/DGxjwrBpPxAczmo/YIGXvSni7ikz6rBRPKZe5163GsLvzi?=
 =?us-ascii?Q?o6V7EZfzrVQMOPxIpIQnvsgf9smmYX6MLdmrapNw9F3YoNidhtFZ/neAY97T?=
 =?us-ascii?Q?0oxmVcBMnRD87ib8BaRl3Md+8PNIfmQwubkiJfeLWpvaQ0g6xCYgVbsmAYYn?=
 =?us-ascii?Q?y8deib8Bu205oAsgqR3WuLqIMQkdrgg41A2C260PtnhG0V2rOuYrMpqP/4FS?=
 =?us-ascii?Q?h1yXKEd/IKdGyZZdz80hojEIQIZ1WfO/h/xIsl0IR0J396YgGlN/BEWo7qe5?=
 =?us-ascii?Q?SdCx1RZc8bvtTgBQ8rv09pH7MZkFE64YiM7yH8zqrT8/kXlLZqiJ6EOke0Hb?=
 =?us-ascii?Q?jTN7pEz81uxV/WAfSqPYkp6Sa7hTJqQZnoSEmkRCYuHTT3KzEy2FYXyHJ3IC?=
 =?us-ascii?Q?WiiaJBP7xOOIK//xNtwxKMIWfnxtVYcS6WDNGUzJH9Lqy2Sv8NUxYe5DjYos?=
 =?us-ascii?Q?1wtzyAsVOWydbDVxpBTXbTyuOgyTu/uzB7AXM1FytQ6rPPF1jKzzc3E/ioE1?=
 =?us-ascii?Q?HiIyhockGsjt6N0gmYVf7shKDgZwiVb0ZfmMgsFdoxECG6TkCkB4Z3oIoIkT?=
 =?us-ascii?Q?M7MTl3v3Uj6fPR4vNq+1YVIWR/IIzGSkLu4XNE79V0YWVH1Jum73mm1MAgKr?=
 =?us-ascii?Q?zVYet1Uy7W444nM+VrTvURU0ZlSp6CH9E3CUcvHyCoiGXV+kt78CoSQuH4CQ?=
 =?us-ascii?Q?IuwsQgYOprnWNkILRCNGsaXwwOnfn6whVWSudLi+SUqDWZp43aGIDS4/2yEZ?=
 =?us-ascii?Q?sIZQJT3hLCCXqDwkyRlOqvnEXtapfdP6cBXukj8sQA8pYN2+VouVC/hYr+X0?=
 =?us-ascii?Q?9TC76PNyVbIgBFBtHw4WwdweYWZ78Rs4xHYDvir4hfBYUYX1HxgJjvA04CV/?=
 =?us-ascii?Q?iumsyfLJYE0P1pC6TMdVI3txKS1Axmx8Qa9mQAub8cU3T/2RkhyCpyodomiW?=
 =?us-ascii?Q?HxkEcMeqKKsji/HY9qgLDJnulNekSSX9WM5sypHmRb9840/WxRBkoBfhyeoA?=
 =?us-ascii?Q?SvkvYwZyGHRR6C1AQwxtaQ1HZ3FsrhLaYXPlCnyQKP0AY4K6taAFRHFoKQvR?=
 =?us-ascii?Q?8tFtLO6kqO8uFEPP2nInSXaq3YsK0YrVpNlgVLLTOnwQmH6o6aFmj+QPt6X7?=
 =?us-ascii?Q?kil9MozhMTAFmVaPuV/Pq7nD/vHdZ4510eK22f05Rxd8BffkGuo0kT3gdRdE?=
 =?us-ascii?Q?FvHlvE2hDoBjQLcwbgXYTT4d9+gr0ae0kNN1Irg/CBEdOxHodD+iztgKIViG?=
 =?us-ascii?Q?YcPHnzSTRElPCEI230jdciqMYM+2TkoM3AjrK2+7I9C/QScXdKaRG7v9OLWX?=
 =?us-ascii?Q?zH902dUjSYdCJL5ZuV8+LKkHLh8GYlZYHHWrgrT2NPLfAPwfjsSGkaoCHnj0?=
 =?us-ascii?Q?dAl8CHBFDJDFt93WFvbUzUOhLPI3XbiQI1eUG3eVuabA0y4GSdpsEFOToiLi?=
 =?us-ascii?Q?BP4YDuGYJce30AtRUky0mJW1h4fv8i0biYUPBz4ho+b8D8EByWLOni0Be+L1?=
 =?us-ascii?Q?ZIQkAzwnI29n788LlHzaFySOvytCRZ5k5oJVIl/EHU+xN9WIQ3UMFEW3/k0B?=
 =?us-ascii?Q?5FtmPuf3caRfUI9KNu3HSLrOrJZ4iXmnuzquhsiE?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +IxJtEZVa7QvOLpiMTH42YDB5EZL8M5PB2LkAa22bEzWhfJGCGiXtKNMwEfVlP9SrWWZhewBjnk5T+NRPiKyOy9Ri9clwrl6L35/Sac1utuV81N1tmNCt5oT0OPDHmZr56ptH0J/xBAlPq+HEam9zlIQhnkJTUVlDLBS/pPaNdycVHDH0OM82l4/dbTJ+cUdlFOfmdUY2xaKgUTZBYOzes7jD0QEruc+KTPPKAhy8T7Tlj/eG68VOWgSPjYNr/i4lKTQksD2PcuRiWN3nm2mN9twY5BzLEuAtugIPP0JzIqfbSKIOjsmkeTnCvQius8jbuPWBsGI830qj1LZA8Vw1zcaYUxmXuylMgwNlrxw0d8eQM8ICiwhzLMsnTcT31CswSVTNRxtGrw5B8vHX/xbhLRJl31WtSExV7CiBkpk9fYe+T+hwNZwk3MgWjFOOYGT5FrY3AucJ9o4GeyBaFSt5QmI3Kag/QO1UjNlFD/ce5/iVb5gvG7rj1zL/g6zPhsTGHfTCEV99mTtzLo4d89zcMrgrol+odp8tK/QOETJKXgqLB8FNlcWGdL3Okg6/C6Vmq75oemfIXtgwACGAI1+8oWV1FDWxaojAF/RU03Du7M=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aeb67ab8-7aa6-4552-d243-08ddaa885bd5
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jun 2025 14:41:19.1294 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6YG3tj8QTp0hAHBHp7ygGRqEgq4WHdtUMNh1kPYArKTiDy5g77a5cYrhSKcYCXznu/3EPQQ3cUc9O8Ihn43PrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6753
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-13_01,2025-06-12_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 suspectscore=0
 phishscore=0 malwarescore=0 mlxlogscore=999 spamscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506130106
X-Authority-Analysis: v=2.4 cv=LIpmQIW9 c=1 sm=1 tr=0 ts=684c3892 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8
 a=xKvZHLOJ294fA0RctuQA:9 a=CjuIK1q_8ugA:10 a=Arenot043gcA:10
 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: qUem_MI8_RYxLfpt_OaTgDp1VEE7aV6_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEzMDEwNiBTYWx0ZWRfX2ApORiAEOeE0
 3ZjrBTbuW3AXuqyw7k8QU+0eURZMvWirs0IcpR/9VkFEHjqu3m8VXKf2Cl7Oc1aFmDfnlH5QhgZ
 16xo3HElM25O/XoY+u/Sn4EwFAbfqNrz2+O24ENh31eNRTYxXrmtx2H9HpdiSiHAHZKrBhbC5IR
 ECetiyWwxtVh/YDkOsAEqbGaM3mUs6ukISDg2F3Wd2RM84t6Lj2BY6jDHTuBdC/+rzvb18vEl+y
 9MfHeltJbQG/+FVuiKYCikuyaUx6K0viruPDCpXqZKcfLnG7nQ8+WQXWebz+oOfUz0EAD/FmG3Q
 TgALYrFf0/+7+YcP4KWC2h26cWFajHnFS0bNOerUADPa+84y6mJ/z//mH+BvLprW8wnlRGX9dLx
 9KYzj6zVOBHD/kxG0wz7A+FbxBJF5eREUtLYet2ZCV35D/k+8ccHJE9opDEVFEh4VxseEqjz
X-Proofpoint-GUID: qUem_MI8_RYxLfpt_OaTgDp1VEE7aV6_
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 floppym@gentoo.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMTA6MTU6NDRQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEZpeCBzZXZlcmFsIGlzc3VlcyB3aXRoIGF0dGVtcHRpbmcgdG8gY3JlYXRlIGFu
ZCBidWlsZCBmcm9tIHRoZQo+IEdSVUIgJ2Rpc3QnIGFyY2hpdmUuCj4KPiAxLiBleHRyYV9kZXBz
LmxzdCBpcyBub3cgYXV0b21hdGljYWxseSBnZW5lcmF0ZWQgc28gcmVtb3ZlIHRoaXMKPiBmcm9t
IHRoZSBhcmNoaXZlIHRvIGF2b2lkIGEgZGVwZW5kZW5jeSBvbiBydW5uaW5nIG1ha2UgZmlyc3Qu
Cj4KPiAyLiBBZGQgYWRkaXRpb25hbCBoZWFkZXIgZmlsZXMgdG8gdGhlIGRpc3QgYXJjaGl2ZS4K
Pgo+IFRoZSBmaXJzdCBwYXRjaCBpcyBhIHJlc2VuZCBvZiBNaWtlIEdpbGJlcnQncyBmcm9tOgo+
IGh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDMvbXNn
MDAyMjMuaHRtbAo+Cj4gVGVzdGluZyBwZXJmb3JtZWQ6Cj4gLi9ib290c3RyYXAKPiAuL2NvbmZp
Z3VyZQo+IG1ha2UgZGlzdAo+IEJ1aWx0IGdlbmVyYXRlZCB0YXIuZ3ogd2l0aCBidWlsZHJvb3Qg
YW5kIGNvbmZpcm1lZCBzdWNjZXNzCj4gZm9yIHg4Ni02NC4KPgo+IEFuZHJldyBIYW1pbHRvbiAo
Mik6Cj4gICBidWlsZDogcmVtb3ZlIGV4dHJhX2RlcHMubHN0IGZyb20gRVhUUkFfRElTVAo+ICAg
YnVpbGQ6IEFkZCBuZXcgaGVhZGVyIGZpbGVzIHRvIGRpc3QgdG8gYWxsb3cgYnVpbGRpbmcgZnJv
bSB0YXIKCkZvciBib3RoIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
