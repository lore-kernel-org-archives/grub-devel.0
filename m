Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C3D81C369A4
	for <grub-devel@archiver.kernel.org>; Wed,  9 Apr 2025 15:46:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2Xcd-000331-0a; Wed, 09 Apr 2025 11:45:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2Xca-00032H-Ok
 for grub-devel@gnu.org; Wed, 09 Apr 2025 11:45:48 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2XcZ-0007JZ-5p
 for grub-devel@gnu.org; Wed, 09 Apr 2025 11:45:48 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 539Ffxiu018133;
 Wed, 9 Apr 2025 15:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=hudNItskjHJPNh6mue
 MWYIBVTko6/Nu8t0IYZ7C0ZE8=; b=k4rQjaEh6M/4nCGeLbXHYEa1c8CFkSctbF
 DabZFK8NSrIIvAv8UpYgLsHO8cJfLVCE7A6vlOwwOCr9Wl2GXB7NOe/nB3c7iqHS
 3yuDNAmKPVWbfNWdFj4Qs2EKfoM9ub8LHaZX2HiSKt1psGGrc93rIqRJM2YaB0D+
 IHIysSCkMwc+J+iCnoIGq8wX0f5A3bF1gpDZmkCvDo31E2+FIlwj0fcxdA5oGyF8
 baN8DUktMa8cXXH4de8SXymtwcAocPdeprFR/V1s2QDgqiLtg05/drLiCh/vOUYK
 a4jReK8zvn0d5PZJr7pWvo+S33v6/6xwHZYCMAo4Piu7EK0NlNAQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45tv4syhsd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 15:45:43 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 539F0Dh5001741; Wed, 9 Apr 2025 15:45:42 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazlp17013058.outbound.protection.outlook.com
 [40.93.20.58])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45ttyaykhh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 15:45:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mxSXZoL5xzeyMid3R6qWppq8/eSmKa6x0Bvp3RzSWFvwNzZifp48eIvlqEKdpKBvtqymFq4jTMLt3BK9hvZekHRGda6FodHVBxMMxlGAUS4NTZ/60I4r9ZAX5hvM38AEkLVN0eZWka6IHjOAyiPuRe96U3gShBcB9rk/ZvoKZjLNUFGbshntdE4rQsd0i9jXNjIiK4hDVjv0FOh+gm9fAxoKqzzeEw67vvI2OOQyHBMRYM+dLJ4bFS544hiH+LlQaRy/t2OCL8lR9s7pidPJkjw9a3Hk5/1n2LpJCEJ6Zw3jkuiI+Gidax8iQOnPoApnSqBPX9eYUr36Tv2JNNV3fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hudNItskjHJPNh6mueMWYIBVTko6/Nu8t0IYZ7C0ZE8=;
 b=LV/HPF95A+kduQHNuTpqglZiVTcWsvtBp+nRP1b7hFYVqIMakdjiiFUbFApi8L0ommNIPGRmaaZa+DzYYJGpIw47Vb0tFhnNr5EOXdiEvNciPheLmZs8UrlcsdQx3WOcNitTR1Wv5vSa1l6Ro8ytUbQJedwtP3Q2LhZCRwPsJcWlyL3qb8JulTvt7NfuXHNxs4R4GTs/N2Ppjrm1eg6VoaAeMmCj3hOC9vt9HdehW87Xo6rqnecRyCjzuUm91r77yubuOWlyRCqhoo4oP5lTHmYABElzzYRiVeVN1WsivLVRjKLRRVITR3M82sljJGZ3Yun75Iot0HOd7GqTnDt2Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hudNItskjHJPNh6mueMWYIBVTko6/Nu8t0IYZ7C0ZE8=;
 b=QObhLQCr2FxAAOMEE4vHeb7erEy1fEZv9QscAwkdgr0dYOAJZu4aW6WjeR+h/vwTWAUlt9bhs1Ah154Uk8QVJwbublRsR5pUjjC3FJOyJfLga3lZ55D6A+bvyjZ+NOK7m8rBZnWNcG7nNOCH5USwAw9xLEw1uW3WxfjZeJA4KEU=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by MN0PR10MB5909.namprd10.prod.outlook.com (2603:10b6:208:3cf::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8606.27; Wed, 9 Apr
 2025 15:45:39 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8632.021; Wed, 9 Apr 2025
 15:45:38 +0000
Date: Wed, 9 Apr 2025 17:45:31 +0200
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v5 09/13] tests/tpm2_key_protector_test: Reset 'ret' on
 fail
Message-ID: <Z/aWG+6SlcOR7Yb7@tomti.i.net-space.pl>
References: <20250407082927.13697-1-glin@suse.com>
 <20250407082927.13697-10-glin@suse.com>
 <3f355b56-5662-4f0c-9abb-4ae8b06b39f5@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <3f355b56-5662-4f0c-9abb-4ae8b06b39f5@linux.ibm.com>
X-ClientProxiedBy: WA1P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::28) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|MN0PR10MB5909:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d752a15-6ec6-42d9-3a8f-08dd777d9377
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?nMPoRSkfltTJ6GCr/6u0SiPK4AZlpcoJkphBIXUPF+YNMHITHDKJaqMuo3HS?=
 =?us-ascii?Q?8UusW97KTNyvxAmHNGe9QGF1IYEHIlAMgdehpOyQbaoVvvzJSWdvlGAtspIq?=
 =?us-ascii?Q?tVCUjJfYEKtdc/DB0tpN8bxGI2UoDNSd1wHiBm1bePnKo2kxtnUS1sW3v1Xa?=
 =?us-ascii?Q?KK+ZpX4blpQAooLzzFs2Fvu5XuRCdjYlwh/dHNFBBl+vvg/ASW6SQMOogdDP?=
 =?us-ascii?Q?DoJo4jpP3iBjRm1W7HgL9P/28FEOmlprqdh2sQUnYgXCjfAltKQIGVlc1OU7?=
 =?us-ascii?Q?S7kaiEnZ99VyulsmFr89pnwP/LpziaF980wBZlghNIMyTG/Cnd91zwhWg4cl?=
 =?us-ascii?Q?djZWairAPdddzWT33FCBgxLJGxJDaRbGTpApCp+R4IUxLXlfkL6b4Q0IdKof?=
 =?us-ascii?Q?ZYlMTpHfefaCcQ47Kxktv2PizsKOkdEpaTuuvuGS3VkjCmvSjF62bA2rqJQZ?=
 =?us-ascii?Q?gyXUylAhJIDp+J8lRjYk/KmzpnqWiTgoJSPdkZHEZhOsoQAPVhvFAZbZvy/b?=
 =?us-ascii?Q?e7IWZpgNp3zGiybyiNoGA+YhUuR9cH7bG/9ZbSTVRmH8UDiSGCNuU6AzQl43?=
 =?us-ascii?Q?N8Uq1CvqZLAzIg9xuPMbLwoELR6wn3dp+MAoglmHX1aLkpe7D2jGSPO1Ga7a?=
 =?us-ascii?Q?Okxjj7ea6oBGyTYkush45FthlbyxaOK52AFM1OsAVTRFVwfEtI6vFLXeS0J8?=
 =?us-ascii?Q?QiS3Nw1ShSa70yarG9CXORJ677eQD0RMHM75yyj8kvAaU7gsjPEaqtVYuBKd?=
 =?us-ascii?Q?WKIG47JoAI4KADDhh4hLSSx7kkNd20W0UVe2TqUUXcOC/VuVcjNII3hEfZog?=
 =?us-ascii?Q?owkpgfMI5j4yYsy9IbCLVl+eghyEw5m8OeD8rVMNVv8hb9Pn/v10+EIUwRBC?=
 =?us-ascii?Q?jAc/Mj1ruD35hXI+DbsDSSSt7tHa6mBgw3WWedbGXAx6OpI5sbtCiD3jKoeC?=
 =?us-ascii?Q?hLGxWiHG1NIH7Ezu0bXVkAsqIMeK35DW8G2JKBTdlNOUxrNSRhQ4bwvruvoe?=
 =?us-ascii?Q?gAOL65DoyQk5IFeLCjaddcYrUPElovqGu5wAtkJlYEYxI1NgVTGtEgWlTkCv?=
 =?us-ascii?Q?OFZo5/tnmilu3LyMMJPyhRS99HbrKYIcKpO1G+YU51Dl9yA6/atgnBTLqTSJ?=
 =?us-ascii?Q?Z21s8TNuID2Xtofnwz/9KZn34UAb8wStvBB89lJNKrRiCKwC5BSjfEcvpVOF?=
 =?us-ascii?Q?6QXSSaV+EFQZlPleeGiFQ23tTenQoWtDFykLq/qCFwpYqfSc7xmb5o7Xik/Y?=
 =?us-ascii?Q?syNxdWj51bZUE8LZM+lf/lmurDVd8QflrkHbWwKxLyQgulTY81FWooahFkIG?=
 =?us-ascii?Q?rtHnXLp0oGTcOUF2MDhvq4X126TioDxjvt1lQD42VGcUoffN7OzkRL3bBn1p?=
 =?us-ascii?Q?BuBNbZsXTC7JxOj0P5Eml1yG9d+Yx4GYG6LZwCYvYIiYOfPnb+ljdP0D26os?=
 =?us-ascii?Q?5G7K2wfQyUM=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ILzApHWoy5Sh69kamls3Oj200LJZrRMd9tK4dpqtOTartPnB2JUuO+ixOV+7?=
 =?us-ascii?Q?f28MI3m+pWSvPO8w/OXhwxlk0VxP+3UNcT7FVgDeBXCvKox4aJhsAdnATMjw?=
 =?us-ascii?Q?n4+t+PWyIn357PVV4QAm75OTEK/OqdjTvuACbnK09fejXegJXlX9wOpizOjO?=
 =?us-ascii?Q?tNYIhUtmfrIvVWBbkK9qCX0aisG2BYuCoSWDeaYdL/Y1z1ST1NuRytC9eJah?=
 =?us-ascii?Q?SHRpf10NV9CZJLSj9rpOVMXRKXWR8f7XbL5B+xdxo95mWXfYg6/jgwmqn8jL?=
 =?us-ascii?Q?v4myZgzN3+qiJ2CUwJx6E660mx/uJGqhoa6s/RCTS8AIsYsTxUrcpR0kkU0L?=
 =?us-ascii?Q?qSK7E61YnCAZGAGGab093lGChdoKm97g+0piLvYP/PmpGIIVTmmD2YVNPxfK?=
 =?us-ascii?Q?MCZ5+XjOYgYMXplMgSd8QdrGCejgNW8dM4tQwYHX6vMWbFaAoKQ71timX4i2?=
 =?us-ascii?Q?ieZl8khGzFA/XbPfVsilaR3QCSs3l16e44ToEw1+3l6SFi4UUR/OVBqoS1lq?=
 =?us-ascii?Q?9GHX1Ee1nsmqSglZ27VNj1GwzpJvpndn0412MRtyUs2SbeNfndAtZu34Qb3C?=
 =?us-ascii?Q?FF1fgSF4WccRKdCHxJpCZYlaJqshQntq6pN+/0vHeLyPth8weoreU09wseWL?=
 =?us-ascii?Q?TDgOiomfQBxUXlPfdQ+vUzHpjE6lI6kbGzPqysEX5SCuk48RZN6JFadnwVpk?=
 =?us-ascii?Q?llYpalWtKWoN4bY2f3d5xAvDPL0fyPcK0KSk5WUmlJzUQPxKM61WkZDSyeUX?=
 =?us-ascii?Q?wWDQqq58Ysused/RayPA/wWX8NPH9cIGjMCv9za3Thba9h0dZ5hF2ETpXLcV?=
 =?us-ascii?Q?Y8GukSszyfx4q2EtsKe0jtWKIcrmZoOw0VRHm5ycpIaQmMv4el+LoaTDWXAL?=
 =?us-ascii?Q?GjBMhQKWBG+uybXgt0txpJsmPlOQLKmVmirgAvjsnduwTwe8NQt6IdXxaW+y?=
 =?us-ascii?Q?+z5k0plFnhfIXgiXZe80BpMV4CtdH6PdLJdCZPR+Urc+ail1nJd/BcAGzRqD?=
 =?us-ascii?Q?Plsbmuw89OEBzcu4e5jJW4sUnDS8TYvoZ8fFrxqvQfu/f6SGI4eiLuQW5vNn?=
 =?us-ascii?Q?dN2Q3qJAPddMQDv/fQEYSz2MWjBjklZEhxj7xLJv2oTDHYuaBFX2G09qr6X8?=
 =?us-ascii?Q?8N2RoGBun8GbZE/nqHk5DR0LijtsyglDKl0wIHLDFt13bE+SsJUlkj+U/Eho?=
 =?us-ascii?Q?ptp5tDqmBM7tpK2dV5wEu+qFzr4mudSr/cBRF1aTjEuMknWiW4w1z7z6wsbS?=
 =?us-ascii?Q?OC24kM6lDJj00tu6UGfLIJjYN6oZM+KAWfKFfxXYuoEbXM+JtTUmJDFTM8tl?=
 =?us-ascii?Q?pvbMs26K22YOpZAEBrfZa/l0FtvCCMdkfyZ65Vv8rQm/VDBtd9ZjFJJIAFxZ?=
 =?us-ascii?Q?qoPYFRtx+L5g1HbL/qYNvve4IgX1wG8cNfOZir6RsaX6TMGaKDJbSz408Sz3?=
 =?us-ascii?Q?6NB3x7pUvK7+0arJuSV+URFT3Rcm/EvYR608cp1RBSM07aZ0Q+jjYtHzUTay?=
 =?us-ascii?Q?Y/DzMN8OTHywZDkLc4ysg5XVxxczBEH0AxQFi7VlAqZqSYBQBYhBkW4PEpuw?=
 =?us-ascii?Q?zNyN48yXaNOIy7bwf0v1ew3mLHZfpT3/dQ883wX4?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ZgcYRW/C3CqNpV86g9kUg3tNXbQk+JTLc/86rvSwEkDFm7dP+tBv+4UpPvb/Vd1KrzXjAzj1vGndxU4X3W7+tZ4yjT6GSzAi5CAe2ubrOmdHBJPUmvn9tdCTTEhtiZ2kEM/l+5aeqpjyTwvM6q134Kn0198NaN4c61sIpij8CytKW99a1KYTJzbUkxAIYUwmaCj/k21bIkYQo2lG8D+H/4/KRjulKeyETfChQlabBI2MRI1+V9JVBS7oiJw3Q47ZlaNVzH2XfNSpsVGFwlVhoEal2uzs8vGXZPLDOEnBMOlQtdayf2Hr0MwhED4Osyb7uq33TkKUJkGSwjnv+hv+MA/wTAeeXN/yfafBFnRlgzztnFqlSOfemXZJnUHdnvFyOuONAqLYasNMvSV0KBnWcbQT98I5NvgL5eXPJww1J8GBLXgDPN6h5BLZSe90yGGJFB1YK8xBPb3gfNzUOi7HdDIhs+FaG6nN6rctqB4K2qTyVLETwBvifBtzIT8lLtoBsPepK5kf81fjlUwHlEsmhLD96uw6xlGLnhPnu6i27Jjw/2ANTgPOdUEV97mRijFQB6JMm4aTPuCvYQX5Ye8rMegdAl93mnNC3rS4lqfmgMo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d752a15-6ec6-42d9-3a8f-08dd777d9377
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Apr 2025 15:45:38.6941 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A5gAywO3OEradFwL6+FzZd2l/O5GSCWrd+7issCVsl5QZ1c8c2Vw3gOCZA3SpK33zugCo3G4FRCAFkGmaQyHMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR10MB5909
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-09_05,2025-04-08_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 bulkscore=0 mlxscore=0 phishscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502280000 definitions=main-2504090100
X-Proofpoint-ORIG-GUID: 2v-XRIDNmEnc96j-iKqvRajE5UK1DS6i
X-Proofpoint-GUID: 2v-XRIDNmEnc96j-iKqvRajE5UK1DS6i
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Gary Lin <glin@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMDcsIDIwMjUgYXQgMDk6MjY6MDBBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBPbiA0LzcvMjUgNDoyOSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gPiBSZXNldCAncmV0
JyB0byAwIHdoZW4gYSB0ZXN0IGNhc2UgZmFpbHMgc28gdGhhdCB0aGUgb3RoZXIgdGVzdCBjYXNl
cwo+ID4gY291bGQgY29udGludWUuCj4gPgo+ID4gQWxzbyBzZXQgdGhlIGV4aXQgc3RhdHVzIHRv
IDEgd2hlbiBlbmNvdW50ZXJpbmcgYSBmYWlsdXJlIHRvIHJlZmxlY3QgdGhlCj4gPiB0ZXN0IHJl
c3VsdC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPgo+
IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpSZXZp
ZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
