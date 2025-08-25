Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65140CA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 17:25:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqav8-000357-EQ; Mon, 25 Aug 2025 13:23:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqav5-00034r-Sf
 for grub-devel@gnu.org; Mon, 25 Aug 2025 13:23:47 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqauw-0006bS-KG
 for grub-devel@gnu.org; Mon, 25 Aug 2025 13:23:47 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57PGuGp4000645;
 Mon, 25 Aug 2025 17:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=+UlWtX2X9hWCnYJiKM
 a6T7IEXYLpgYV0oQXZ1gs/VgA=; b=Vpc9Z5HXELRpO+AM5mw53R3MvbmhQCArZ7
 7h2/KtqBeMCyv9Tqi2uRwdowZ/zNrcgmeJXs68+eReYGhJFw26NvU0dgTLfEyN+A
 mF8otSUgiL7YKLsSPToojfyu/sc4HIFsuZBWJ2VsvFgQH6VwWxdlRHKvz/r2ZgR5
 mzm81wIFKcx3uMLCvzFiR0fEFqOOcVb2zSSaEgJhqTjpf5Qo4a/WcT8Le608QhXU
 oi7Mq2D95kor/u9M2GurL1Yfpeiu6aDrWfvGXAtjXwrH9L5q1jyjBgA76prZ3bI/
 oNxvHjQO8CORjtB46gpQgYFKywvHSljCXoJRYnfx6+c1wRvr0ukw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q4e22tt3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 17:23:29 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57PGrAqJ012325; Mon, 25 Aug 2025 17:23:28 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11on2078.outbound.protection.outlook.com [40.107.223.78])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48q438fjwq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 17:23:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OK3hgkKk+deDsfvVCthPwa5sYOs8nxG5akBjkH9pdTUSlSdJr9bpC5M8Lknc6US9tp0EnpwPiF0Muca3CX2CSPKc5e9m+Cm+iWqNHT0ii2cCG6SJyTZX/4+CEOw4U10+fHq65B2kKbTzM7p14//fMGTnUmRoMjPb9PbwEwX0eIt/Jk4RBifqDWpA2tX+/uhcllsFuVeh8fM4Vnx/mudQ20Fcsff3Fy4tM5X8BMYOHMw70djOzRBtD73K+EX2H238L5AaoJTmrPbaNN+e6yPqHkMG+UoW50BtpfLDzkvRiL+QY3ZcwYdEynYuZiagau1czRThYSmeyl0OMpay5Mr7kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+UlWtX2X9hWCnYJiKMa6T7IEXYLpgYV0oQXZ1gs/VgA=;
 b=nOKYZLRcvYKlQx06ZTpuqsfKvoNNik4w1y0y/1yyTcG/EtS7QtpWITPI698+j1sbTc/lA1WjypvseLfMotMj5pUT3UFo2sM/JbBfHayjZX7TKacXoJTqMJ/uWrFdPcyw7QbUddcLqnZsTMRjB3RO8JD9LxSqiNhQqQ7Xuac02Ra/0aJkhZLfKc4hzHrVddMwNe0D4zddxQcdh97qmrhWLO9Zr2caP/oB9vk7OYTRessmYNuQOLNYNyiiUDmBIi2EHXl4IVzQTv0bAHmd7+PJKHr0UKtAcla3cRz20cru9fqSbmQhz8XzbdMOUyllzzCp2xoU0wS93f08EForoCUL8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+UlWtX2X9hWCnYJiKMa6T7IEXYLpgYV0oQXZ1gs/VgA=;
 b=hcrab5HRxDkH7nutBid5BmOCAd8LOTYTZAmbdB6GmrZVJZGlXoR1PLRDMcbgbhkXctysQO7cbOVUOZUhOKFy1bHBouiLsUovnt1yrQnchS/24jVeE+qsh9abvCwIUq9uFrSHJDb817LYGM67/w+r8CTy+XJ1uRFDxHp8S6MDtVw=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY8PR10MB6875.namprd10.prod.outlook.com (2603:10b6:930:86::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.15; Mon, 25 Aug
 2025 17:23:07 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 25 Aug 2025
 17:23:07 +0000
Date: Mon, 25 Aug 2025 19:23:03 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v3 2/2] date_unit_test: test dates outside of 32-bit unix
 range
Message-ID: <aKyb97co8sgH/iCK@tomti.i.net-space.pl>
References: <20250418145400.55884-1-adhamilt@gmail.com>
 <20250418145400.55884-3-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250418145400.55884-3-adhamilt@gmail.com>
X-ClientProxiedBy: WA0P291CA0021.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::25) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY8PR10MB6875:EE_
X-MS-Office365-Filtering-Correlation-Id: f01602c2-6a5d-40dc-b66f-08dde3fc0ec3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?cjRg0nrh6WgBsH3RUj6ZHT4iBph5c3rpQnNdrOASsR068aEL1TFnxnDbQmY4?=
 =?us-ascii?Q?ValjoDNICKnBjI7neTk9J4SkvEZSPr/S1kE8RdD8Ce1po/5X4KL5vCGihkY5?=
 =?us-ascii?Q?I+Zg7BoYalk0Arql/b/nbWkUwp4fX1dy1suti27BI+pZy7OTML02AfhoVytf?=
 =?us-ascii?Q?gCScDVp6oEOLilWrtkuV4iKlmi39BA9Ts4HtIsv/26Txrlwp/u+dzerJgsWH?=
 =?us-ascii?Q?RFrE0XGFvcbsNUMmy3QgUKHC95c4MnKWSfLqk3xZosmjAiv+m3i1bCiml4fQ?=
 =?us-ascii?Q?MSrzvNfSR3E36YRysvPHhChUrZemZ1kZWnuTrjfXlcT4jvyIqiBDMKViNvCI?=
 =?us-ascii?Q?yaFM383vnMzOB9l/sfS/SUytLeEpDtRw2uxrjI0BVSZWm9Z3IGlRZdhOp9lg?=
 =?us-ascii?Q?bzko+2JR7Kj0B83vBt0i2HpjyABQdGZj8ed0jpq+wc3ZnDgBDEDOspGIQKL2?=
 =?us-ascii?Q?LK4+rDlArGMTf6oWWBOUXzdrzlR8zZsRHE18CDw0zlN3NEVwUfB1+7sPWtsN?=
 =?us-ascii?Q?0ihLN5D8adgmseMLQYcrJ8XO2xn3SDAlHW6ufuo0NMAajYOEqKLvzU8Stwbz?=
 =?us-ascii?Q?1e+Gurs0dKbKhRhfuhq0g4IwMIqfHYBrlsvc7gSsLDZJ3B4zR3W9hmmi5+G1?=
 =?us-ascii?Q?c39/QlSoTMpFrxxU6HMyA3TkTr+W+1OQs5P3vG6p5tpFXzm2lZEwRlCiRUfd?=
 =?us-ascii?Q?dStRv4TYVqguUzwj2W1iNG9qkGFoczw/cnTCRsw4HdRQkicQd9+Zr8LnMi5R?=
 =?us-ascii?Q?H7PgD+oIZB7KGs7xYr6D5KB0DEaxZHLr37G2VeFWvdL8WlGzkZj9XR8j9bIz?=
 =?us-ascii?Q?XGlEhNpsa9IRDWd9GhHzHl+Wtf2LOy1d05Ah9NYiLx9ydXPzP8dIeo3oYItM?=
 =?us-ascii?Q?WfSIlDVdq6HZ1SpUEXlMOKPK93AQRwelLDcDC7ebpHAgrLspfeDIYUPQjEvh?=
 =?us-ascii?Q?SQuo8Smb+53bH9NY6wAoCqmaLsD7cIXocrAQ9ct2ilqoLVhpkE7bHN8DWgvk?=
 =?us-ascii?Q?CiHu87NWlmK/dq+iYC8Z1pkNoRx+fA3WLO993zrIfBatIxmkD5l9miz4uHVu?=
 =?us-ascii?Q?V2d9AjxmdgCSUvkcXGGBZ9ySXUS6bOnN8hbOkZPIwwViM6mzEBvpmNPWNDZY?=
 =?us-ascii?Q?IEVMZ3/kF3GUsKgs4CHteuSlX5xZWQ2Pl4Z/4IgSlYfeCl/FTbSjReCaaaOf?=
 =?us-ascii?Q?Y2O4KikjebWgMz6dGCTa8Us7u8l8uG0PMwvRdfPxWmirOUypkb7CwNCJj843?=
 =?us-ascii?Q?TtwukNS7e7OssLdIq3TvEM1G/bq0zLGhEmWOtrWwqvh+ftwYGsDaKWm5HDg5?=
 =?us-ascii?Q?7o7wprc5fcw1RZ91rpsatHuCUr7G1eKOTqe8hIw2E3KeqyPRKWQZmOfCcbzB?=
 =?us-ascii?Q?oPRA/c2zkErWAkZwYChkndq7NBNIKD7S2XSsmiglitAaTNr6Hl1slnJQh5oe?=
 =?us-ascii?Q?/KR+OMOT2qs=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lkJ8nyLEgUcQOIMubcV49WVwkhzwBdeRMRdLTHcZIt++oO51Wak1bxeax8PY?=
 =?us-ascii?Q?16YY8Mb5EMPUZcRUb4nTPjnEQ73YEYcoe2vcDxH0DfA5HEb8UA0yml7Kk06a?=
 =?us-ascii?Q?SgxT2pUWzZbFKpb/CIgEDkzOy0ay7OlNILiKMczZ8BKOKFN/lhwvICvbh85c?=
 =?us-ascii?Q?45vcnjgYtGk1qz/ENYR3RQOzn0ED++Q3XxotgTiXWDCpps9T0NTFG8QBU23K?=
 =?us-ascii?Q?7+Qo2Rgzs8cObG0dP6B61DpfARcY8XZym9yoiRhXuwiwHRwfFGujN7vWKRiY?=
 =?us-ascii?Q?wW4po60fT5nSzb4jjbCdRpstjo8x46X++fMDJsJavMuLOXSHZWtWw5nO8Z4D?=
 =?us-ascii?Q?4s9v0M9To40VjB7U9k6GV24cCm8JNfSci9IhFArqpwa+2xn1Zqb+IIDK4RwM?=
 =?us-ascii?Q?TmihJIMhQp7EdAQaTjPN6F2+L01xROCMdoh5Kpt71Ds064qMeSofZx/S9feM?=
 =?us-ascii?Q?X/jIJOhtZqX/i0NYJEheOSLm4fuFc02MJJuUl6P18zlZgAJKgiwbeV8cPy9q?=
 =?us-ascii?Q?4YlobGE+TS7VzrrjT7TqmjD6t1aG2Z6WShZzd9+Gl0JjJciIKyxBdt3grxmP?=
 =?us-ascii?Q?PLgqjz+hjiLNmpby3KYV8qOhPIxdhJ3xnLOHHqafYZIqOW2sXYc3GPAXmadv?=
 =?us-ascii?Q?ebdLKCy9ZMYLhLGKB/GKM8yC5nE2FeDE49PwcVCR4I1xI4Kyf5e2Utx71FbG?=
 =?us-ascii?Q?08phICKQfxIBaa+LO6mqmeXQgeA/6XKSlzVJHz3/ViY3zMqRtjHjxbUcbFjV?=
 =?us-ascii?Q?5jajyLl3m96iqmajD3zni1E/jfJSTwpiVtLt1JPc7W/4dnCs3HJKIpTpSBLC?=
 =?us-ascii?Q?yuO040TJNT+Zm/q0SGJNNzCUvKEw5HHPogd0r2+XtwH9VBxgKjYCGfebN6U8?=
 =?us-ascii?Q?kH1n1N9AYNsOUg1Os4RuPtyj1zJnpiiBBgOtqvoF7MLLAhv+gC+q8PWFU15M?=
 =?us-ascii?Q?FWZjkkUTB8Jixm5M2/S7mIuNl4KwcQvhHpMVi3Teg/dqIcIWHil/uYSgoqP9?=
 =?us-ascii?Q?uBdKch4XLDN92j0fZ3rM8fngtxB5w9mqIgw5hzJbFIAOIboZemNrV9eGjkY9?=
 =?us-ascii?Q?PYlxR5SdJUshbF4wXt5Ok2vAYXTJoxvwK450Qq5iiGPojJrymlFOptuBd352?=
 =?us-ascii?Q?g7+UC6p6inVvohKs6qM7Qdz04q7GGC0/nQ5y3SZMOd2CAq+6b+oEkLD87iKt?=
 =?us-ascii?Q?hFZdpX0M1vJx/dUPBy/L0++Z4g0lHxxEvHo3JQ7cO4vC40DRik4FdgskhNBS?=
 =?us-ascii?Q?7FEqj0hjlNohLhJU+HCHtARszgNjWLTL7V7+IYpRbEpBj00js0gLk+hJNAES?=
 =?us-ascii?Q?ETXReWVsLjqRVpjP6iys64/kCAKe9FGp4JxgHB6v1DtRK7eiEh1qlAXlg662?=
 =?us-ascii?Q?Hgjg74imdBgvL8VtNKQPrhQRKrRmrwJ/E8//5tNtl5IyR4U5SUhCN27TWYDd?=
 =?us-ascii?Q?rTGdNu6nIpg7ZaLWpwk/6Fn6yB/3HVDs1e8oxSlvmQPnpHTB4afDSs+3+v7b?=
 =?us-ascii?Q?pun85tWzb6qW8ZU5ATRixFklhLZzGVZ78OoBBUiKOBkD/Os9698PK5nOeXq0?=
 =?us-ascii?Q?BtQjKqzVzoeQoV8VF8+/yrdiLsCLi6JsFhgsx2OC?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: t4wdyY2r5488n9wFAxWrMCPUEeUzqrdxI0H8jEclukzZ6aHO6lJbwBeWYLmusvy35WC+iI2tpMk3cMknnsip1NNrW+lZrZFjtojM9s44DPYP8qxTJTAqunzB6IdyNmWjyOpsv4+w/4ZGD6PRMIVMpOtfJcS5IWMEGz4Z62iKNcQNtWMKG+VL+lRwu9aawA21vawUlvpsqUwOGNB/6BEuMpqGrz5gbQWJ+lLV6W35SzImUIWisZTyccmWq1hMVsJ5ReCUyKFiWwRcyz6GaZ7w8IMDNVT4dCkYHwmp8L/u9q1AahvM4TG1UHu1IL0bXJoG/1ihUcBzitKnBWQ/GmB3nRhIeu/8Pv5irBwWVGKj9lZ3j3q7Mczx/3kqPRBXjR6a+dxGG256jc/T9/FpDpM6egMrn6SIbK4DuVtgRwyfHN80COBVQI3w7+bVA108Y+h3uBy8sXhqP7AHByG9hohl48iPWy+CqXpJ68Yk9h4DxtyctCLLWciEnrzz+xA+PBzCNypONye+ewU83vK52psArmHuokovNGPqYtSv+dhyvqj+MZE/13r4UJ9/MSQujIeK20zwAu7lmVbAjzYrxwdV35ycEQH+vmVW2bXMMbPMWfY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f01602c2-6a5d-40dc-b66f-08dde3fc0ec3
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Aug 2025 17:23:07.6533 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dgMSsPe4vujSoEQ7l8ujZ4smPgRI4gzNNv2FnXjCgFn0MO90h9k3puPAbGyjsdSnowq5RnV0PuZ+85TfOAF5Ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6875
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_08,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 malwarescore=0 bulkscore=0
 adultscore=0 mlxlogscore=999 spamscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508250157
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxNyBTYWx0ZWRfX+mTXd+MZcYEs
 tQCSLMKw9dy0R6rgR6dU+05/j72tturfHRALFQhNqrwjxuoAESXvsXixfmUcJpG9tgMLRzIJknX
 X5X14Pbccq+pCSZKcli6dLjX2oy8HVL2X+2oO0hz6uGx5buiCUjczyqnm/Q5nQgYsaqZJaDVKkH
 2YgdsuC5EXSx2ZP+M4J1M/mzWYAVksqLj9RqyfgqD+IPQarnKg3dQeRNVBaN/Ezzx9vGFr8btiF
 3QVsP0q5UJ82c+BXl15LG1CyrUgiBQRe7RnXbhBoXebNsoKPos8T2/gWZiuOgS1PJplfB7keJgh
 7TTSJRijzLRgBX43dMtW5JYTHZU+KxkLN2LquATiassCHDAL9ZJyX+Ud20JhhMHEFmoILyYo0ZT
 JfsNMW0dfzEEZRYbqshk79ikOU/6Tg==
X-Proofpoint-ORIG-GUID: sWPTnSL-QxnvuwJ7M6er9w6QzkgQn1Ii
X-Proofpoint-GUID: sWPTnSL-QxnvuwJ7M6er9w6QzkgQn1Ii
X-Authority-Analysis: v=2.4 cv=IauHWXqa c=1 sm=1 tr=0 ts=68ac9c11 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=pGLkceISAAAA:8 a=HTyyZPckrlyElj6dHbQA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12070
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 masayuki.moriyama@miraclelinux.com, andrea.biardi@viavisolutions.com,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTgsIDIwMjUgYXQgMDk6NTQ6MDBBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21h
aWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwu
Y29tPgo+IC0tLQo+ICB0ZXN0cy9kYXRlX3VuaXRfdGVzdC5jIHwgMzUgKysrKysrKysrKysrKysr
KysrKysrKysrKystLS0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyks
IDkgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvZGF0ZV91bml0X3Rlc3QuYyBi
L3Rlc3RzL2RhdGVfdW5pdF90ZXN0LmMKPiBpbmRleCA5OTc3NGYxOTkuLmM3NmYzN2NiNSAxMDA2
NDQKPiAtLS0gYS90ZXN0cy9kYXRlX3VuaXRfdGVzdC5jCj4gKysrIGIvdGVzdHMvZGF0ZV91bml0
X3Rlc3QuYwo+IEBAIC0yNSwxMiArMjUsMTMgQEAKPiAgI2luY2x1ZGUgPGdydWIvdGVzdC5oPgo+
Cj4gIHN0YXRpYyB2b2lkCj4gLWRhdGVfdGVzdCAoZ3J1Yl9pbnQzMl90IHYpCj4gK2RhdGVfdGVz
dCAoZ3J1Yl9pbnQ2NF90IHYpCj4gIHsKPiAgICBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSBkdDsKPiAg
ICB0aW1lX3QgdCA9IHY7Cj4gICAgc3RydWN0IHRtICpnOwo+ICAgIGludCB3Owo+ICsgIGdydWJf
aW50NjRfdCBiYWNrID0gMDsKPgo+ICAgIGcgPSBnbXRpbWUgKCZ0KTsKPgo+IEBAIC0zOCwyOCAr
MzksMzMgQEAgZGF0ZV90ZXN0IChncnViX2ludDMyX3QgdikKPgo+ICAgIHcgPSBncnViX2dldF93
ZWVrZGF5ICgmZHQpOwo+Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fc2VjID09IGR0LnNl
Y29uZCwgInRpbWUgJWQgYmFkIHNlY29uZDogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfZGF0ZXRp
bWUydW5peHRpbWUgKCZkdCwgJmJhY2spOwo+ICsKPiArICBncnViX3Rlc3RfYXNzZXJ0IChnLT50
bV9zZWMgPT0gZHQuc2Vjb25kLCAidGltZSAlbGxkIGJhZCBzZWNvbmQ6ICVkIHZzICVkIiwgKGxv
bmcgbG9uZyl2LAoKTWlzc2luZyBzcGFjZSBiZWZvcmUgInYiLi4uCgo+ICAJCSAgICBnLT50bV9z
ZWMsIGR0LnNlY29uZCk7Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fbWluID09IGR0Lm1p
bnV0ZSwgInRpbWUgJWQgYmFkIG1pbnV0ZTogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfdGVzdF9h
c3NlcnQgKGctPnRtX21pbiA9PSBkdC5taW51dGUsICJ0aW1lICVsbGQgYmFkIG1pbnV0ZTogJWQg
dnMgJWQiLCAobG9uZyBsb25nKXYsCgpEaXR0by4uLiBIZXJlIGFuZCBiZWxvdy4uLgoKPiAgCQkg
ICAgZy0+dG1fbWluLCBkdC5taW51dGUpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX2hv
dXIgPT0gZHQuaG91ciwgInRpbWUgJWQgYmFkIGhvdXI6ICVkIHZzICVkIiwgdiwKPiArICBncnVi
X3Rlc3RfYXNzZXJ0IChnLT50bV9ob3VyID09IGR0LmhvdXIsICJ0aW1lICVsbGQgYmFkIGhvdXI6
ICVkIHZzICVkIiwgKGxvbmcgbG9uZyl2LAo+ICAJCSAgICBnLT50bV9ob3VyLCBkdC5ob3VyKTsK
PiAtICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9tZGF5ID09IGR0LmRheSwgInRpbWUgJWQgYmFk
IGRheTogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21kYXkgPT0g
ZHQuZGF5LCAidGltZSAlbGxkIGJhZCBkYXk6ICVkIHZzICVkIiwgKGxvbmcgbG9uZyl2LAo+ICAJ
CSAgICBnLT50bV9tZGF5LCBkdC5kYXkpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21v
biArIDEgPT0gZHQubW9udGgsICJ0aW1lICVkIGJhZCBtb250aDogJWQgdnMgJWQiLCB2LAo+ICsg
IGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21vbiArIDEgPT0gZHQubW9udGgsICJ0aW1lICVsbGQg
YmFkIG1vbnRoOiAlZCB2cyAlZCIsKGxvbmcgbG9uZyl2LAo+ICAJCSAgICBnLT50bV9tb24gKyAx
LCBkdC5tb250aCk7Cj4gICAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1feWVhciArIDE5MDAgPT0g
ZHQueWVhciwKPiAtCQkgICAgInRpbWUgJWQgYmFkIHllYXI6ICVkIHZzICVkIiwgdiwKPiArICAg
ICAgICAgICAgICAgICAgICJ0aW1lICVsbGQgYmFkIHllYXI6ICVkIHZzICVkIiwgKGxvbmcgbG9u
Zyl2LAo+ICAJCSAgICBnLT50bV95ZWFyICsgMTkwMCwgZHQueWVhcik7Cj4gLSAgZ3J1Yl90ZXN0
X2Fzc2VydCAoZy0+dG1fd2RheSA9PSB3LCAidGltZSAlZCBiYWQgd2VlayBkYXk6ICVkIHZzICVk
IiwgdiwKPiArICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV93ZGF5ID09IHcsICJ0aW1lICVsbGQg
YmFkIHdlZWsgZGF5OiAlZCB2cyAlZCIsIChsb25nIGxvbmcpdiwKPiAgCQkgICAgZy0+dG1fd2Rh
eSwgdyk7Cj4gKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoYmFjayA9PSB2LCAidGltZSAlbGxkIGJhZCBi
YWNrIHRyYW5zZm9ybTogJWxsZCIsIChsb25nIGxvbmcpdiwKPiArICAgICAgICAgICAgICAgICAg
IChsb25nIGxvbmcpYmFjayk7Cj4gIH0KPgo+ICBzdGF0aWMgdm9pZAo+ICBkYXRlX3Rlc3RfaXRl
ciAodm9pZCkKPiAgewo+IC0gIGdydWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwgKzEsIC0y
MTMzMTU2MjU1LCBHUlVCX0lOVDMyX01JTiwKPiArICBncnViX2ludDMyX3QgdGVzdHNbXSA9IHsg
LTEsIDAsICsxLCA5NzgyMjQ1NTIsIC0yMTMzMTU2MjU1LCAtMjExMDA5NDMyMSwgR1JVQl9JTlQz
Ml9NSU4sCj4gIAkJCSAgIEdSVUJfSU5UMzJfTUFYIH07Cj4gKyAgZ3J1Yl9pbnQ2NF90IHRlc3Rz
NjRbXSA9IHsgNTc3NDk2NTIwMExMLCA0MTA4NzAwNzI1TEwsIC01MDI5MTc5NzkyTEwgfTsKCkl0
IHdvdWxkIGJlIG5pY2UgdG8ga25vdyBob3cgdGhlc2UgdmFsdWVzIHdlcmUgY2hvc2VuLi4uCgo+
ICAgIHVuc2lnbmVkIGk7Cj4KPiAgICBmb3IgKGkgPSAwOyBpIDwgQVJSQVlfU0laRSAodGVzdHMp
OyBpKyspCj4gQEAgLTcxLDYgKzc3LDE3IEBAIGRhdGVfdGVzdF9pdGVyICh2b2lkKQo+ICAgICAg
ICBkYXRlX3Rlc3QgKHgpOwo+ICAgICAgICBkYXRlX3Rlc3QgKC14KTsKPiAgICAgIH0KPiArICBp
ZiAoc2l6ZW9mICh0aW1lX3QpID4gNCkKPiArICAgIHsKPiArICAgICAgZm9yIChpID0gMDsgaSA8
IEFSUkFZX1NJWkUgKHRlc3RzNjQpOyBpKyspCj4gKyAgICAgICAgZGF0ZV90ZXN0ICh0ZXN0czY0
W2ldKTsKPiArICAgICAgZm9yIChpID0gMDsgaSA8IDEwMDAwMDAwOyBpKyspCj4gKyAgICAgICAg
ewo+ICsgICAgICAgICAgLyogUmFuZ2VzIGZyb20gMDA2NCB0byA2ODY5LiAgKi8KCkhvdyB3ZXJl
IHlvdSBjb21lIHVwIHdpdGggdGhpcyByYW5nZT8KCj4gKyAgICAgICAgICBncnViX2ludDY0X3Qg
eCA9IHJhbmQgKCkgKyAocmFuZCAoKSAlIDEwMCAtIDI4KSAqIChncnViX3VpbnQ2NF90KUdSVUJf
SU5UMzJfTUFYOwoKV2hlcmUgdGhlc2UgbnVtYmVycyBjb21lIGZyb20/CgouLi4gYW5kIG1pc3Np
bmcgc3BhY2UgYmVmb3JlIEdSVUJfSU5UMzJfTUFYLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
