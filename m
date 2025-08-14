Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB18ECA0EDC
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 16:08:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umaUR-0002mK-0p; Thu, 14 Aug 2025 12:07:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1umaUL-0002gN-Jd
 for grub-devel@gnu.org; Thu, 14 Aug 2025 12:07:38 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1umaUE-0005qt-Da
 for grub-devel@gnu.org; Thu, 14 Aug 2025 12:07:37 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57ECg2IQ020106;
 Thu, 14 Aug 2025 16:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=9+xG7RWcx2GRT2aWIE
 SeYRZ37WqpdmBm3ZSAS3G8d5I=; b=Tf5Aw+e19YspdFeltSVGgM2b5ozDxHvtlB
 kuzB6OrRz0hGi8oroZy5fUnRg2AYqMEZEZrF3Qt8l6CcLtDVmCiKfqNYifAcfobo
 ZBWvoTckq24RzchMYBhcFod6J1xOn20TB3HP0YjpPlaQtWadCBr/YrX+GmaSSrAj
 tJFrhmL1x+eiSvMvhtTNWtuGI3a1veb0GSCVGj2cvi9N/OE2EHbidSZEmq+gCi2+
 mm1DPKfic1AxC4jO/2Xdh6qNcUhu6SxzUy9BYMeA8b+CkF8y5mrPc3sjXIeRPYEM
 WDKw94uH9oqkv0UFKqYspNSUnqzp7FApMTSMdIi+d3o+a+TDlqlw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48dvx4jc9m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Aug 2025 16:07:08 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57EFg62K030019; Thu, 14 Aug 2025 16:07:08 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10on2069.outbound.protection.outlook.com [40.107.93.69])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48dvscy3nw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Aug 2025 16:07:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y7ZYNKSxrFBi6QpgGnZ7+9u/+WzfgXCxHpuvYwhgj7q/CeyJzkqbya2JvklXXKt3EpuharzDsxjBji3O+s1aiixuF7hJ9/qLtNc8tFEiCJVsSVsM6yDnWMkY6h60PpLfPXRX4zG7OiIaJJRkEifOWcrOAie9u7xVTinqF+g/uVHEfO0S6IrDc/tMFKoiYie+41XPzdGb3VsTfa0hJTmaId8jIducVNZFLJwCvZe8VOj5mTRiacaw15sDSWgvCXiflHZuCqotWU8R+8qPZOziNNmY/YKevMF4Q8mPC+veMZ/A+RHjNwDvVibVceBtlf3MlNME3ues7TM/oC0JRtwgtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9+xG7RWcx2GRT2aWIESeYRZ37WqpdmBm3ZSAS3G8d5I=;
 b=h3jZbV3ozMwq4ezzH7N5pv4PInof7U7UOjla55yh4tLcbPiDnqf2MAWz/cfKYiPwame4x0BdDUYGzonov4HiQUZRA6+FvzNZrfkt2sznSMb10KOCmhlqsoTtgy2U4+tnZd4uuQTNRWa+xc5fs6U6erSCQpg9WoPHk+CT3DEGgKCxZZ8+Fti7KduzHamEbHdDYSv5hPV981Nj4AMF/uDcuCS2X2Q0qz0IqY7vFcP1q6TvdQ5+kuBDpRxGMHJO1gClxlBmHv/Wc2KRQZGdAEMEY7T+K0McLqEt4QGFGGvNuyw4Vx08Lim9iJXxoD/9eW7mGTZr0BbLg2sVV1HQfJQvJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+xG7RWcx2GRT2aWIESeYRZ37WqpdmBm3ZSAS3G8d5I=;
 b=h5VCXeOIb1P/2Rl9FLaQGPKQXIc2ZB3P0RrklFPdCMacfa43Ip44VgD76Wt5Tx98d+LBimsFrY5MZFasjawUH4dd1N+iKdWZwPfBLnzwhJmn6Z8IJc+rlI/hQ3fsUxZCRKaQQnAYPEpptgNymtAwoNQqZeJ+JRc+Qptmm/6L194=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY8PR10MB6633.namprd10.prod.outlook.com (2603:10b6:930:57::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9031.13; Thu, 14 Aug
 2025 16:07:05 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.014; Thu, 14 Aug 2025
 16:07:05 +0000
Date: Thu, 14 Aug 2025 18:06:58 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH v6 1/5] kern/misc: Implement grub_strtok()
Message-ID: <aJ4JorTVw6lqyf1o@tomti.i.net-space.pl>
References: <20250812034536.1785163-1-alec.r.brown@oracle.com>
 <20250812034536.1785163-2-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250812034536.1785163-2-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA2P291CA0034.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::7) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY8PR10MB6633:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d2841be-e5aa-4bd3-6329-08dddb4c9bc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?Sm3TDMXuvxP+6kIwQweMf1aHRXkO0G6yc2dWbe2X+Ew4ClEDeNFC6o6JSk1V?=
 =?us-ascii?Q?3JY9seRJHBbRqMDJbRn1yvKnVAygC5Lqw2CeBaluTJggkfcJkzzBtGk8mIo/?=
 =?us-ascii?Q?hPq9j2jg9rjsnA7vBlyb0cIBuxQ3hBmO2WFkXHfUqgHDCXKjEN05QvO/2dCR?=
 =?us-ascii?Q?CXCJkcgXiZTA4tFoElZkLHqnwafXq6ETbdOzc/3TReZ1wS8Gv6j1mUOeuH3p?=
 =?us-ascii?Q?4XNTd9pI2y5LkzE2BW2FYKelCVPbQzTxtACGSldtxUXLHE8w1hQQQthymRlT?=
 =?us-ascii?Q?2lxp+qW3hfjJkmzQLDDqKoNA0IMWfh226bQncbCU5DKFS/Pj/7bSvfGoXY46?=
 =?us-ascii?Q?enorTOoHaA0sr1D2G8kmd3h7zMPex1bz2H1nI7qgUdqNCccugiBMHdDIA+bo?=
 =?us-ascii?Q?Eu75mvVU3HbdkIo+f/W7Tsp22FDrXNgGZTqS8VeD90k2kLkkztlDL+WX1cFM?=
 =?us-ascii?Q?n/WeB4Iq6g6EdiB2RYNG2AlAwXfhxvIfqTS+Aezo4yD95hVxMLtIiHop8NRj?=
 =?us-ascii?Q?rpxyd0/loUWV5CYDSUVBkylA0Zsleo2TW6jUg1fxpt7oNpfL61kQiu3a9Lv0?=
 =?us-ascii?Q?cGfSfeT0vKx5E+8AewlnINRuxI2+E67l2CYPteki75uYip3XP09yON83MiXf?=
 =?us-ascii?Q?b6nc4nU+UdmrnkUTx6MuFjixDOCz7IBphPqgQ0O/rjiMFpdIAxr7TfafAWFp?=
 =?us-ascii?Q?PYiOo7kZvgbryn8iyZY7UEAv6/gj/k5Rwvt9naTaSxKGmpxilxm81Mn78AQc?=
 =?us-ascii?Q?NChjyw/bgaKNtjE19B3O2pagAPpZhaiEO1Ia9C5Chr3uCacb9UEKvr8HKMLk?=
 =?us-ascii?Q?qM+ZCcvBiM1kZLSybiYCH4s9WTGHRjh7ydk9DpLjjNHht1kJEB4las3cLv/D?=
 =?us-ascii?Q?sLKz2z2aJ7ShLszgUPrPZp8BRGVlxvDcE62EL9mYvi1L6y2CU3hLoEeUFUdf?=
 =?us-ascii?Q?/VuMTbUXVsE8GfDJkHwH0Cg6H6fVac6ySDq8xKney4Uz8HUvlmiRY26vqWUg?=
 =?us-ascii?Q?JVw/M6FnDjFLKmx1r1GvUa31oyc+7eauKtxscNR2brRiAIpfvFvhleJBKugX?=
 =?us-ascii?Q?xfD3bkqe3ug6XHhuy0/qv5htX04IXXhxFCjKIoYkk1OM5amngjZfqEuMD/mi?=
 =?us-ascii?Q?AeepVDgXUWyjizZOH+jaFBhzhpA5nueMfRJzcUT2oYpBKfTaEw3YgpLZmtLU?=
 =?us-ascii?Q?U0YxdPXVbRPsHaFr+IdnqAmLsuZpiXtsH7fpRni/N3lF9j7lchuSGN46KNTI?=
 =?us-ascii?Q?gisnYB/4Lyal2hWe/nJWoiKBfIT7lK0qKSABiHipAnGln6CumCrK3/bwIobs?=
 =?us-ascii?Q?OvIbDWLNa4wl4wbD6Gvf+Wpp4Xjwc4/sc7AEcRszZ7Wv2GtE9LV9iOGMUHxd?=
 =?us-ascii?Q?TXTxgAjIPeqHJGl3IegNXQIDiU/lOYvmEZgQp2H2Fy0Cqh650rT22bjXHxnf?=
 =?us-ascii?Q?7L/vi8wHSAo=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sMKIrSgv8YGKmuPymXXlm4r0geXNUpvsea7cl8oPFUu9bJTibEeQjyjGYwKo?=
 =?us-ascii?Q?OkvItLhA3KNI94uY4dvamIpQEyDOBnfTEGvQCxGNm1I1wxZ7KLtkUHN7hBcx?=
 =?us-ascii?Q?8bOKdYgBRXnIPFRzvm3SrpmurQPPXqRZS1VXQBOIRzxNVsHP3rpHY5HNxuS4?=
 =?us-ascii?Q?ng+VXL7wSzU9OvSO1UQDgWNniYJYYsXoTWNyvXU/wg3tfXEam1u9CEyngi62?=
 =?us-ascii?Q?5GDE3gjlj5fkchmAsIOm/+pJm4FjQRFVeTVeq2gsRU06LHrbuTkg9brKxJKu?=
 =?us-ascii?Q?sh7x2ljrEBLWM5NuD7lnd49cY09CJl+WJmFxLDgPO6iuzwTCAzWiZQz8e7dy?=
 =?us-ascii?Q?6NPVm3ZdqISEpXk5ckRJdRydZ/+HawkyM+icQd7K2W4NcTc7oW/12ivMH3Ih?=
 =?us-ascii?Q?2VgS5k4nKQbTylQorIRHnc7ah8TcsYSBHdki0SIJYUjJKIIdB0dYO20Di+dr?=
 =?us-ascii?Q?Q+WlUxCCq9U9iE/5zPkKPdFwZOA0pZUjNBBDREpZPVSCxispR0HOZPWNNZw2?=
 =?us-ascii?Q?87Q1ppzpwLDHQOo6rSKdhYsRCTl6mfjRWVApNG83ZrrU7mYxrLC2uiIT30PT?=
 =?us-ascii?Q?95wPPr7wkqlN9LoKU81s0zmtjoUCR+ihNm59Mg6lAstJAGTW40onYaBkH5Bl?=
 =?us-ascii?Q?7lIONMtDpr1Ig5scGZ19uO19g46yVKldSJGqNJ3P5DhSm9rCdCraaLlzoG+C?=
 =?us-ascii?Q?Sh72SkqXVWLL0n4w+29OdGUGoV7neZiNp6wLXUTOasXkuB6bT2XvcHs2uRbA?=
 =?us-ascii?Q?my8cG6CZGCVB+4mQvqoR0RRp3cztYgEvdhNIGwR3spPkurOQcxp13BXfU0yJ?=
 =?us-ascii?Q?HnZkOMR2LJZ5GT42i1CVXGXbdhlJGPT9+BC/nyt3+OdeYzS1m8wj8Wl8jXMw?=
 =?us-ascii?Q?3aBeYpODGisToD9HCw23Xd3xDA9uMumMTA3xrnWVa4Xsifumc9vwrmocw/bS?=
 =?us-ascii?Q?+DkmfxanAfCdhU95ijlC69rdKEM9ZeNSyxmheYgLhC9T7+/bKP5eJpPlJ46H?=
 =?us-ascii?Q?JfFqPtzB9opfg/frLH24GF+8mTCPEG5fSMKpALgeR/IZA/ZcsGZ7m1Ia1o3R?=
 =?us-ascii?Q?9qH516qPuHC42VOhbI72D/01LkDTMXkxqV2Z4w4rBrERrldxmBDUNKfd5pY2?=
 =?us-ascii?Q?fEDsA3nagq7ri+ZCd5kuwH9OnPf19rbCk3/Sw73mAyzPpl4Z16VerNXqDO8u?=
 =?us-ascii?Q?3RDhO6hDjVBzuXWyLfp159pR498tBQfSfrABfC2v2xrFI05Z1Yti5NK9Ym7H?=
 =?us-ascii?Q?4FNakLwMZ525oNgjC1DLSFdpScjamdBy+3GxymLScyvFvovh/dKNCBVPb60j?=
 =?us-ascii?Q?ubSgeCGGlHw7JrWNxC4P79weUQidtePXa6n610c0fMZ9+f/xZNNt6wX2dmCP?=
 =?us-ascii?Q?jIUtykZpG7WwzUd1jxtl3K4ij+XH54KDfR1jV6pXFLl5tPEadeoxaZARkutc?=
 =?us-ascii?Q?Gaw/AePn+EkjkDV3mfWzPwvw0obP3uuhWShtftWWUUS8vkHhtK2nw4tSLjJ+?=
 =?us-ascii?Q?2dF3H/AcIrpodv3iEYo1nJ4gnLLGhD3FqK9GsLuX95/qYJ24XOY5gZw/IhSe?=
 =?us-ascii?Q?3TSwm34se9fq64JeiKAlck2wIxQFucmxs9yzIxEZ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: xFczMckn+4uuZV+1pgX63MY5pR280ESBnCRTRsPkMxnttwBJRkU/CDFe7KXvqlBsF0BS1ilHn0xROQQtSn6wJMLVrYj3pGtQ9VHzKNqrEegq4bHHtG0FJfqAK5VNMZSTahpOXhVdl76OCWMif2GaMV8242oUTLb8+aSebRfJAb/6oKHyS1BH05R8r0iP+MeWK/Z27tQcOgu9ptMa4oNq/WN5gF95P9+W/adXRZM9+z4iqdKwhuoNT//WGR4mw383TpagyN23xFVQt9g1hU+VoM+TRCHXRtwH5aPdi7OVjiNzOeyirh4aNi1Hb5jVq6kG1dFkJENHpXNZYEpWRjz0jZr/PYGD22AyzFrnW/x2tyYLz3EGrvJ6BhfA1UKLt02ePirARLzpD7P6J6g+aXEhm+a7hq/7VADbeyeNJrrFnn8lzt+E64PycMAt++vKNCDOpWhBIHfjM6vVokmYBXKOObu8Au8uUmjnZmbA/iEccjbeuEMQFqaaI26jMnXeOvauIgXlb4rThkRdcxCrYND6+x4RLatDYPGL0RRT5BRBA7IKnYdpLwxpBASdM1rihDRBOTxE3sqAdWHJcOhKNVFhPnLHeixWdNzJeSF5r1XoCgU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d2841be-e5aa-4bd3-6329-08dddb4c9bc0
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Aug 2025 16:07:05.5890 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8Nzt0gV5MJ8iGTYcrHlhYSmdpjUAfGVdluGuRj5tLwzpIwr0NTdkK2QswEaW6xEtq9lEeG5juZehmZjE9+ta9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6633
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-13_02,2025-08-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 adultscore=0
 malwarescore=0 spamscore=0 bulkscore=0 mlxlogscore=999 mlxscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2507300000 definitions=main-2508140137
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE0MDEzNyBTYWx0ZWRfX0AND8sB0/5k9
 8yqYncBypfThYKnr3C5ATMp2YXaM8Tqrj37RLluTifFZlMlcY0GOGBkq/yDfAK4RKTH4qHfrThD
 QOR1kVLdMAguP2tvU/ahV6ReBUKm7QkDCud1i1aulWmp8ZkEi60w+6hTBXtf/hMc8IiVZ+KKVBR
 Ha2m+b4ktrDWs7VGzGM0snyRA6/V9w8GgXC6BpuYg00XUlVs+aX7InNoNyN3iiOwiqTMYDI+QkZ
 FHhdrPK3NMlMCO2V6cogP1OXnxnInZtIp6kFUJSd6NzmX8BbDNX1mOgeWYvnMNXEMBfviztJ76+
 yo716qUYA2/FKHJ4/Sjkkeu5xVae98cSo6uvOts7JlMigcXO5412MJP8zFFQpWYfvh+rZqgahcu
 RZrvqjqKF+97jN/GeKBXgyWztWB1CNoNXdGW1CxqspCQ6JJSyf1YD6to+xYyw3jikq1tPgEy
X-Authority-Analysis: v=2.4 cv=eIsTjGp1 c=1 sm=1 tr=0 ts=689e09ac cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=Qj09V-gdBz9zFUrawJUA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: fBDrzezm0_r6BE1wf4nJ-1oZo-294FsS
X-Proofpoint-ORIG-GUID: fBDrzezm0_r6BE1wf4nJ-1oZo-294FsS
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 christopher.obbard@linaro.org, jan.setjeeilers@oracle.com,
 mate.kukri@canonical.com, pjones@redhat.com, lsandova@redhat.com,
 mlewando@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBdWcgMTIsIDIwMjUgYXQgMDM6NDU6MzJBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBBZGQgdGhlIGZ1bmN0aW9ucyBncnViX3N0cnRvaygpIGFuZCBncnViX3N0cnRva19yKCkg
dG8gaGVscCBwYXJzZSBzdHJpbmdzIGludG8KPiB0b2tlbnMgc2VwYXJhdGVkIGJ5IGNoYXJhY3Rl
cnMgaW4gdGhlICdkZWxpbScgcGFyYW1ldGVyLiBUaGVzZSBmdW5jdGlvbnMgYXJlCj4gcHJlc2Vu
dCBpbiBnbnVsaWIgYnV0IGNhbGxpbmcgdGhlbSBkaXJlY3RseSBmcm9tIHRoZSBnbnVsaWIgY29k
ZSBpcyBxdWl0ZQo+IGNoYWxsZW5naW5nIHNpbmNlIHRoZSBjYWxsICIjaW5jbHVkZSA8c3RyaW5n
Lmg+IiB3b3VsZCBpbmNsdWRlIHRoZSBoZWFkZXIgZmlsZQo+IGdydWItY29yZS9saWIvcG9zaXhf
d3JhcC9zdHJpbmcuaCBpbnN0ZWFkIG9mIGdydWItY29yZS9saWIvZ251bGliL3N0cmluZy5oLAo+
IHdoZXJlIHN0cnRvaygpIGFuZCBzdHJ0b2tfcigpIGFyZSBkZWNsYXJlZC4gU2luY2UgdGhpcyBv
dmVybGFwIGlzIHF1aXRlCj4gcHJvYmxlbWF0aWMsIHRoZSBzaW1wbGVyIHNvbHV0aW9uIHdhcyB0
byBpbXBsZW1lbnQgdGhlIGNvZGUgaW4gdGhlIEdSVUIgYmFzZWQKPiBvbiBnbnVsaWIncyBpbXBs
ZW1lbnRhdGlvbi4gRm9yIG1vcmUgaW5mb3JtYXRpb24gb24gdGhlc2UgZnVuY3Rpb25zLCB2aXNp
dCB0aGUKPiBMaW51eCBQcm9ncmFtbWVyJ3MgTWFudWFsKCJtYW4gc3RydG9rIikuCj4KPiBTaWdu
ZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
