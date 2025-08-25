Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1E4ECA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 14:47:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqYTk-00039W-95; Mon, 25 Aug 2025 10:47:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYTi-00038i-E6
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:47:22 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYTc-0003Q0-Q7
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:47:20 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57PDkmlT004256;
 Mon, 25 Aug 2025 14:47:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=JYWT1k1iWX5pigvbvE
 juUx0F1pswnv3+djA+sXbZAXA=; b=FVU9pyDfot0dVZw/JvYn4hf/qq/lzxaA3P
 zfgqJE9i6ZeweQi+rcQqBOwxIEsuGSyq+JktrM4Hg3VBmfY3tAvVMuGP7apfAs4y
 86G2/xmQpyb03yqq0i2rZ/wu4iCMwWd374L1+WV3j0N39toiZybDP1XEnvQkQxZn
 aab/50SMjwa7NBoGEWUXkDMBwL2b5FM6O3nBZQ6Z+GJs51ziXmXf0IfEqaoygAZ1
 OQ/R092KtlQ1O1StZTDl1YmE5xCCw0ZRYXeSJ4oMVS7F0TCOc9ztMXazSWbvyYs4
 fqJkX8rRY4jrTxGpLnWtra6m5Fj+ik0nayH9xwXZd5YstLFYj7nw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q5pt2fmq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 14:47:13 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57PEUTZ8005068; Mon, 25 Aug 2025 14:47:12 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02on2062.outbound.protection.outlook.com [40.107.96.62])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48q438gve8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 14:47:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZcePs10ZPJvufLLboqgiI4YifdgKmQIsPMSReyivbxTXkYGk6C0PCOqVwNcNzs+29F8weshMirqbCJnWTWeoogzR4+eUnTGV54QkFTrMIUP8uR27SyCup9syUAIxAdWIfiVOZwn1zBAqxJR5q3iYdDKUC0DAxfljhupefEIV4lI7s5NKplkE6/A6wvpAYRIJugyCsNpomnrSTYv+I/VtNWDE0AC6aHuSc55S2xfiUPfueobnxIf4hiLqvH5jLSimloIwzR8rJB7U+Zu1aqf/xg9danHpp4Xat3ouELXHeaA396hU++N2lYDbPrJM1r///BJwg4c8OjPXmtoQ9Z+8Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JYWT1k1iWX5pigvbvEjuUx0F1pswnv3+djA+sXbZAXA=;
 b=EXmzadmC29vHRkuphN2WiTp+4sApheGGUNel/kDBrl1ITIs/xH7t4uDDkykrcEYSgfuJt7kGewU/HOrInaNhfSddpxSr+3BwyzZYy8dARdGygXbV9piBpDwgyif96KD0uokQ+wbss44/yCkPup9cm8mXHeWxjVDuUpbuSe9JH7Kfk9Ynn8aVDTzX14Gi30YZn2llQRkUQodoXJLfBmWt1W9/MD3XH1/BCz+C+4teP+BQCI2UftN3bJ5f6z+8BmqIt8rK4ABg5pVhz9c0wJTcIns7R6OSSz4QZK5si639LXqINqG2t7l06r11vI0MCgHr4iyIo/k4JMoyzs6k8YZeJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JYWT1k1iWX5pigvbvEjuUx0F1pswnv3+djA+sXbZAXA=;
 b=mkZQkNYb1VdYjmvKh+191+HxOrfiie6Q0lmbGB71wTqa/sIoTXfy20mDhIOrqmcMimT2HRWO1MLjmuVWJn5X3H9JIjOii4By+oBiaSIVhBZlje0PodNYcJCl+/7QLMa9umCyK3HI8OH0WCeTdXDh+wzhZDlsTROOBf2V928JfB8=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH7PR10MB6985.namprd10.prod.outlook.com (2603:10b6:510:27a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.21; Mon, 25 Aug
 2025 14:47:10 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 25 Aug 2025
 14:47:09 +0000
Date: Mon, 25 Aug 2025 16:47:05 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/4] Several GRUB documentation improvements
Message-ID: <aKx3afKxzNEVExxJ@tomti.i.net-space.pl>
References: <20250825025014.128526-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250825025014.128526-1-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0042.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::14) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH7PR10MB6985:EE_
X-MS-Office365-Filtering-Correlation-Id: 72988bde-9e65-431e-dd1c-08dde3e6450d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?+Xorvo8DEW0mCEDI6VrfU9GXZSF5cP4D7FNa+T+7soNso4VCh+kbhlUseivB?=
 =?us-ascii?Q?+em22tX+d5vKFTWJhvMjSaWz+rpYFxATW9aifBXh+tRhsSA65a6Q9hT8/RJG?=
 =?us-ascii?Q?ravA59iuF9LVGmSqJ+DVNFRJSApTtpxC2RHX7WkMqUwOMPYO7BIu0WPQxyx1?=
 =?us-ascii?Q?QvQgN0pW3EQWBBeCiZPpgd7eX/UtPbLfuW5MtqlesjiSVFxV1qdmLQ2tAQ67?=
 =?us-ascii?Q?Oy/0hgc/P+mCzu9ArrYQuR63C1IFr99JVqGx+m6nY+nCK8SumkW7wdbfB42A?=
 =?us-ascii?Q?feNiTEfNiezvu6a48VOX66+p9IxaNUjdBYoY8ztCXm3bNvUYvGl/60YjrHVY?=
 =?us-ascii?Q?euqagVTEfD+2cnv9p5Ull2Hbduna7TJ6oeIQ7XeOErzwAXH9lArQSXoIvEHK?=
 =?us-ascii?Q?1r5Y6KP1tsE111KXrZAXafsZL+w/wEgW7gXjqOLIo4FqMGLUaN+9SUOko+x3?=
 =?us-ascii?Q?I7+rlpjlMnX2ZZyRTwhjK029V9QLmwOlUHO5WBlB7W84AWOxZg6dxsBGyjSA?=
 =?us-ascii?Q?C06MH2UBnvEWgXfNynt3jy7ssEGiqk4ZtfwjFRNG7JvZtJvcnaybrhq9P4RC?=
 =?us-ascii?Q?Gazjf/mldSuBvhcZKGQqCNfXoZ1CW5WugqdvNMU7Paeo952fbYat2VS/Zbxj?=
 =?us-ascii?Q?cvDsFU1mskf3QWAlEjCbk+6vPntGnoV1eim2wr2dACu6XOaDt9guNW0JMozF?=
 =?us-ascii?Q?I+I4XYVeMVH5OY5CC4Zj5iNCjFfUDcRGhyPEZ1iqGvtrLD3yEXvdB4lDiNPl?=
 =?us-ascii?Q?zShUOIUb/KL4vgtShppDLq+UuN8ZEkcKccWUZGGc9fBm/+yyb12GfA1KLXP4?=
 =?us-ascii?Q?p+AA8IPxEHrIh0WAsHBZllLp1vYsKyTc75hn8Cq5+1IY/uf+jhUbkDYH/70g?=
 =?us-ascii?Q?EGEaiZ6SMiNaqQq12TUhknXusfgO97NaqSShgEyxOafzaZ3hdiVkbehY2zyw?=
 =?us-ascii?Q?c46slqDVAg7tAvX9IUFxCGdMSS7rUozSbkSuiGBAYBtbA2kK3KFDzdX/4J/A?=
 =?us-ascii?Q?6lkES5gwLbXfh8CXJuot4Fhx1esVI+pRJrdT9Dnmh54kApD1qIodB2T2EnaA?=
 =?us-ascii?Q?Nfk6exEiPIUN0xbcsIGpk3wLxJ0P3Rk4tzrBvSQRvLpbtfSfN1LGO58+XRJF?=
 =?us-ascii?Q?LgFcX8/shYu1Z9wl88cMgbE/7icUKuBllz0vc3DkXUgZxeXOH+0bWWar1VTu?=
 =?us-ascii?Q?St4jeVg7KEReoY3OClENia/J83eiIQ/TOX9gRbVOL6JE/3Q9jyP8QyHVC56T?=
 =?us-ascii?Q?d8zlkEhufHTdqqk/UwgS8xossAY1TUqXSRMEEAClu8o1T6cRpa+vAiI/6lEx?=
 =?us-ascii?Q?nLNi7suNjRHnE00rmW5j3vQ7tPN3OMkdMy4J038krHlPqGlzTf9/cYLx7PeE?=
 =?us-ascii?Q?oGRG5YpLGrWRNZ6U9As6tErCdEPzlBoKXW8CAkjRcovL7tHAzw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pDrmDJkAqHLSULHBywHiTIcM8w+dzdkc8egvshrQVkAdJAy/v/Kk5ZB56+nQ?=
 =?us-ascii?Q?AprdYKtUY2fytcgVEx79DgSVObHz/vE20j+a26UVn4qY2ReqM6wme3Xsoj32?=
 =?us-ascii?Q?aZToDynZBn2Y5cT3YIX6CJoCA0JHCz+ZNi2xxV8LAcfB7K5hlAK3OcOo/oEt?=
 =?us-ascii?Q?H4cze4jQVhqtjePEGGb/mPmf1woO+kJQwxdcKchBWNZkBTtiyJ33VKQi0b7y?=
 =?us-ascii?Q?rByuEsVouPgJSQ5BC5vZHqw4W60o4XyO0KDUw4V5Kjc2rNQWcwYO5sNqFtt2?=
 =?us-ascii?Q?T2mIiZDTmy4lr5GttvcUtml2V/endHsDDoFiabydwIdfbMM3mCXG/UQLBXUS?=
 =?us-ascii?Q?tFUMxmZ+SZnxpqOm6eLfVMcnHa38Aw1yoEPQdmQ6W7WmSsTsdTwAFAspUV47?=
 =?us-ascii?Q?1fxuTPfBOy7Pe/x1UB94gjEX3QJKzktOLGWAW1152QxNdVHCNRsMkuWchZyU?=
 =?us-ascii?Q?zqMPAAKado3aa4PbObRWDenuqL/p1OK20ayY/jcVwa4M1ieUGYVhL9yLn3aH?=
 =?us-ascii?Q?Xf7jMnK0Zx9lqMVRJ9AEY2zrdrjpM3zorfCiCla23JImMsGyJuuILactv3DS?=
 =?us-ascii?Q?hIRO4Z3kTfCUZFX3np0QL5nHIYfXVWkARxAH18FCbjZSWMs4V1G/p4xPSwcd?=
 =?us-ascii?Q?IZuL+uK6fzdfmV8zL6Anw8JA7nQhiSDbd0Gjq+UruOMz0urNL8mazlxqmupd?=
 =?us-ascii?Q?BtwI6KAfYI423Ko0Otzk/JGwNhl9JhAragDAwrpELLs9sbdH3ttVZF2HgIq7?=
 =?us-ascii?Q?ccjHgErmO+kG0q6zXBMLxeLcHbcqiArzBPZrclxUcqu1a1GJMPp/BH3/gPvB?=
 =?us-ascii?Q?n8K4yOkrU53KbPvtDBgAboXAMye/kRMq99tGB8jjxuwAgmBOgq/cuUhrGGFz?=
 =?us-ascii?Q?RyMU8sCQxc6b/iiZF9ojCeiWlgrFjM9avKOXOn15WOVjCYVFad3cMhzB9X3i?=
 =?us-ascii?Q?FOPN4PYu5EciK1yzH1PcFkYLrwRr5pM3c5oIHsjtzb3nP/2cwEqjJphNvK5f?=
 =?us-ascii?Q?LbjMYp4nUDkjm9tO3xJvHaNltyFXIDdGban5DmHX+5zU6X2msGJWVY/0QZxx?=
 =?us-ascii?Q?/aT0oIhPVkWdjMO9euMuhK8tzBUKV32JfjaPymXBYRMkto19CF1HQ3BzwEQt?=
 =?us-ascii?Q?K4ah1Y6AEHYZfXq15yWF3hkr6yg49J+o+PmzP4vylmYG92H6GwCJjP2hVWhZ?=
 =?us-ascii?Q?U7WtBD1JBh4kFqyrUnMqxIWBOVg4PYo/4m5lIrV3BvnNt/AVNPMj5dlxGdZj?=
 =?us-ascii?Q?2+gwnNiW+kbmxi1A6Dd5ZfwCzrf0Lb2J1n8qs4GgOfZxdwXMjEb6a41GCIm4?=
 =?us-ascii?Q?MAiwiqtDIlw6HZDGvbOPEQ1UhTJjpFsn/K5CAh6XmlAfUeShX6LwZfwNxUWf?=
 =?us-ascii?Q?o8HdtQlDKzOh5mUmvUd3/pSgjKZLnwUE0mH4+9wYXsKzpn140H8eP6hoOSou?=
 =?us-ascii?Q?LqeUQ3AAs9Xu+QDFg0AT04SysX6fGYM4Q0fYHNUFKY4Uod2n4Xk01OTS8/RB?=
 =?us-ascii?Q?8Oef42a7WVFreeiQzC5rPF+UszTsiGTlGiQOJFhKDnDQJjqxDcv52pfXFOmD?=
 =?us-ascii?Q?Kc34YfuJBEBhUbIVbBuNz1ju/LnqjzcXjniCH/vV?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Prq21w5bErmIosm0cO8z8Hi5hAAvKup+Cow+BANEhookpbJBjjMbComKgsMAu0dUX5qWFYMJACVcDsylu4p5NcVepb4iOJGHcd9d7dp9UOuzcR7Za0FzNVIIyfJ+DYqfSVmcV5RFCFyvA0akaj3xv0o4OpI6QA06xF8yDBeGTA4DPpVnnrBZ+BPdpEFOposgI/Kgn0EVvQM5t+i6kqV7fXDvDTuEYJ64g77/sJTl2CMHlD2YqdAugkkE5OVD5IgPxNuO1dC4WscWWSk5PBT6XfD6ALfsq5Cjs8mE/9nMg6h0dvfslTKXdXp2DjTdtVs9IMXyIsVb0WYxIcrY0vGptyMT1CzXDUHR/VAYXMH/xTOIxQ60lSPcWp+IqXMWrILmqctX6/+IXvCeYqk4n+dphpzyTJJljINv5c+ekAKba9djJWO+ie5FXz4o8U/3P8fZ/DxkYlbqPBovEFokGkIR4Usxtoaauu66hSsIu4mRg7Zp7llbkp3GIHjOqyE3/TT4Aj/mPaRgQAGpSVtQgTAOffhqtZKn/l+p04TBJvEA/zP8StvliEUjgm0P1e9Lilp6DA5B618cVawFyqEYvaiaCYJKe1RhKQmwcQbcaFHdd8w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72988bde-9e65-431e-dd1c-08dde3e6450d
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Aug 2025 14:47:09.8603 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2bj1o6akclpQI2a8QqIKAy/uiMq0WLFBp93unPGh/oGAYhaDznIIibr6dCViI+7CA9/nGilU6+oFgT39W9kNpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6985
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_07,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0
 mlxlogscore=999 spamscore=0 suspectscore=0 malwarescore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2508110000 definitions=main-2508250133
X-Proofpoint-ORIG-GUID: NlDUALGob4LlR1BXSOiPtUGaDLs2Bxnt
X-Proofpoint-GUID: NlDUALGob4LlR1BXSOiPtUGaDLs2Bxnt
X-Authority-Analysis: v=2.4 cv=EcXIQOmC c=1 sm=1 tr=0 ts=68ac7771 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=n0OuyIVTtcVPDsDx1T8A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAzMCBTYWx0ZWRfXwg6pSxU6Me3Q
 hIh/lObjNb6d2uBLnnpxqBZKuGoomknV0WypLQYjPxJ36tXYKvw9AWjq69puUJZlSFu4PcJgDtN
 7YbOgQpR3v85nmFD1axSqRdm52/RF9u7e+heJdXNfvHsxeEKteQFeT8e6ZOlZYysD6WHVwt8hx3
 fTrLwZkjET8PZ/WlruzKQMbSamSH31NejVCYh2KMtWecsPXtHAI2Uof2mIbq+fTiSNKiqZvwyn7
 dFUoAduJmhuylJhHVQiIr5gcsTtI9MiC1xn7hBlzJORiAligm83N/mi2YywAxAZwrZO506X4W86
 FeMOTbx3if+7qIwwvmACfbpYKA7GtPkSvbQ+mxnNV9bv3i7YuPp+rnAnihKByGRV3S+pyz+89XV
 dHtgHMN2
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBBdWcgMjQsIDIwMjUgYXQgMDk6NTA6MTBQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IDEuIFNldmVyYWwgbWlub3IgZG9jdW1lbnRhdGlvbiBpbXByb3ZlbWVudHMuCj4g
Mi4gRG9jdW1lbnQgbmV3IGxpYmdjcnlwdCBtb2R1bGVzLgo+IDMuIENvcnJlY3QgLyB1cGRhdGUg
c2V2ZXJhbCBVUkxzIGluIHRoZSBkb2N1bWVudGF0aW9uLgo+Cj4gQW5kcmV3IEhhbWlsdG9uICg0
KToKPiAgIGRvY3M6IENsYXJpZnkgU2VjdGlvbiBIZWFkaW5nIGFuZCBGaXggV29yZGluZwo+ICAg
ZG9jczogRG9jdW1lbnQgTmV3IGxpYmdyeXB0IE1vZHVsZXMKPiAgIGRvY3M6IFVwZGF0ZSBGdXR1
cmUgU2VjdGlvbiB0byBSZWZsZWN0IEN1cnJlbnQgUmVsZWFzZQo+ICAgZG9jczogQ29ycmVjdCBT
b21lIFVSTHMKCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5p
ZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
