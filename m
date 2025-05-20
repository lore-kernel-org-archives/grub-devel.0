Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EFA49C3DA6D
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 13:01:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHMZF-0002Je-QD; Tue, 20 May 2025 08:59:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHMZB-0002JF-IY
 for grub-devel@gnu.org; Tue, 20 May 2025 08:59:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHMZ8-0001ub-VM
 for grub-devel@gnu.org; Tue, 20 May 2025 08:59:33 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54KCtvvl014416;
 Tue, 20 May 2025 12:59:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=K1wood8qTaBoF0mdIC
 DpuV89h6+QfwYOMtYh4Aifm4M=; b=PBEhpApffsOoYx273nIBBB1USJNZP5Gtdh
 eIBiBO+ioH495+EjSwCwBgZuy0TQxB5ID6FwhdGY8LaUd6hh1diLIJZpmma6durW
 B0LwuKf57bR0xIxwpsnBDEDjr06F9S8ptQZIQuKXyiH16jCBmt8JWBTaYGTcNYKL
 LpqcxTfRgKga3oxArxQ7PGUXfgkVKyeZQ+pAzkd5KXrtHCoSg4xQkO88sGGQ5In5
 xbJ/NuaWrz5GuCCM0QgwFnj5i+vv791fM2T571r76bkHyKkI0wyRFPK9RyTGLi7e
 kfycTAemGdd+AZhCXDCj1dEB4amwd9+HIZIpRmVZUye1Y4MpK8mQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46rdny98up-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 12:59:23 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54KAoAvM028912; Tue, 20 May 2025 12:59:23 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2041.outbound.protection.outlook.com [104.47.55.41])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46pgw7xtne-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 12:59:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VYL6aa+g00pynhs5yaxFvJR2JAYEJXH/yZ3ABSah2TRYYkHSCUbVjm2xfu3zpfWvldhtWnj75w4k245tfg07Ggq1/6qhgpva2MpLwWIn4Hoo4Xgqfpl0qRzzpF7RGdMFDkJLCYH3r6gre8cpwu9OOJpKpfbRyxiNVQeJp36x0hyAw0ha6TTDFj3y7G0M4W2jVnkoJClr1wsj02X5YSC3b7HrW8R+8mJUNT3vRXA42dR/AjrVW5A8jAwETthXX0bdGn9xQVb3AJ9CZewySOghsWOHWw1uS30gAw7tt2mimVW07BgK/3Ys/CpNM4RLszg2659VUVRndxSlGuGoXsJNsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K1wood8qTaBoF0mdICDpuV89h6+QfwYOMtYh4Aifm4M=;
 b=zIKM6Cy74oScRwghNNW7ngiYuP0igXzCx2CS0mcEzto4ALldWa/eSltmnyUGBA/q+19/5zP1i79yVgdbBHQns7ytCVPPsnjzrfBrAKvxT+VAITdUD+nEMwFc35CIBKnms1pLM9f3rk4QtQ7sz2gP1Dw0HL8vr7dMqpJt1GQM1SgfXkpF3nxI50MK58B2Zb1IIPO/eiNWT3rj592H+OxQ76OyWs5PwfEswN4fqq/cqRpNg6LMfTGdkFOGWXZmOqTtXEYBj5QVNAoARCdezH+haYtz646r9wEoUGsB0ZGmOoHOo3c2e4Ot/sMJG71lyvA6oGBu8iwVZUxVC/mgpNIh0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K1wood8qTaBoF0mdICDpuV89h6+QfwYOMtYh4Aifm4M=;
 b=bO3GN937mUYVXD+YBTtOJkIPPxwbayevUe8zF+sA6ZPZb6FhWS4fBx9Sa3UVs0QLXyhlWe61gzb2lPGUDOOVA5usCAXQYVmVxbiMfTR1xfo57Iirp3nGEJYF+/3krgLzNu3LH8wlUOymb4e4qcTYROIY47+UVvEuLWXKLM8Gmz0=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS0PR10MB7400.namprd10.prod.outlook.com (2603:10b6:8:138::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.30; Tue, 20 May
 2025 12:59:20 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Tue, 20 May 2025
 12:59:20 +0000
Date: Tue, 20 May 2025 14:59:15 +0200
To: Shreenidhi Shedi <yesshedi@gmail.com>
Subject: Re: [PATCH v2 1/2] envblk: ignore empty new lines while parsing env
 files
Message-ID: <aCx8o6f1fZD9xDjt@tomti.i.net-space.pl>
References: <20250519181955.94588-1-yesshedi@gmail.com>
 <20250519181955.94588-2-yesshedi@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250519181955.94588-2-yesshedi@gmail.com>
X-ClientProxiedBy: WA0P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::10) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS0PR10MB7400:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b753e63-e285-4d96-84e6-08dd979e22e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?v73OdmHdsmtQdyFG448tMpJHGu/hulgQqqhyQhScKDoHlipNAqy8rK5tLtqG?=
 =?us-ascii?Q?av5QAZ7vLORaCiecn1+CdWWALlFvxpFc/7fHzE/EFlgadTjcr8F2ogQWyq3b?=
 =?us-ascii?Q?9scmHJldkPhx4Hn8JMDrbjOjA9AdwyQ/Y5XleK/LtcPAbyKbqNKzpWALw9OV?=
 =?us-ascii?Q?bhq2JywbMLLo1AURVakbBcIK3KXLNzjaMp49OZo9YLdyjgqovSzm9piVPwNw?=
 =?us-ascii?Q?/QJiQLiq/+lONTiSo+lLtv0vgRQmsyfXtI3Bat7nur/MZnWMv5UdqJSullpB?=
 =?us-ascii?Q?DtJmiqmoXFJPf9LKL78VcDrQzG5jQ4+889krUF9P0RCtbJoq6iGj69yEBsHt?=
 =?us-ascii?Q?IGD+BBzaCDdxOaGHtjqXkOpiPGFqitiJoc8Q8A2yrsukMfJ6MpSzYvAOzV1a?=
 =?us-ascii?Q?4OdkgjMmNf8488J2WENgdycdm42og4I2vUorseKjc/EIPECs1mvUhcz/KbD+?=
 =?us-ascii?Q?z8E3GFiEmNWI06UqjjCLP77CiAWL0Ac/axsZGvJoVpjpAGnaZewbh+bDTiwh?=
 =?us-ascii?Q?YMbIvpGUsvuVxdeiNyDAG57tWjTDERMgCay82I9b7SaKb+M+SDLmmk6gIzo/?=
 =?us-ascii?Q?AedG3cldUztjJF7p/3lHXTCB6u85pjGRTx1zZnPVLzcLxmf4bE24vUtr0vnY?=
 =?us-ascii?Q?RfwPKQXNtKd+rdXqTqDpzWejMhXA0MmAbilu2CvYpZHNVC2sUUAxzyrUCe4a?=
 =?us-ascii?Q?t/dqJc8aMBM4Wm9abL3IhoNrodBVn8quvf5vMOGWoSIkX8l2gEVQdR/ziDoe?=
 =?us-ascii?Q?JY7k+7TXcWSQjLxWx5fiwW7bLaDA53NlM8RR1MudI0k/eRchuo8UhiGaLXVD?=
 =?us-ascii?Q?LI8iKfnci+JIFZUvl0n6+Z/sMQfr2xu91ureEbxxCTjXqCpvaUAgS6AnSEf5?=
 =?us-ascii?Q?t+aVVU2SYBjgCslMPcuVhsQsH96zcEZy10hoKZ0mIJi/lgSnlDbSbyTPbWie?=
 =?us-ascii?Q?80NdA4U+2lvupNkqvepweesBfjAQkly8PMLf2prtwQ57gsykmZgJ3ysXAk/N?=
 =?us-ascii?Q?rYTxz2iCTfYaVMwVz4QtZncAtWknGFs/1K3Ck22g+b93p5xgTMB8299+MxzK?=
 =?us-ascii?Q?JXvgF+cK6R/dUZeXh4Da6x6VbAoA7JUSpm6swVCgGbsVKNWKCwsm+Seb7fRR?=
 =?us-ascii?Q?WRAEYo/gJaBrtJVflR7lY942V4n+QutKeavgE835d6w7Ut7pWcCbW0b9CrwU?=
 =?us-ascii?Q?Zj8WNm3rC0SWerJ/g+UBA1K4lZOu54RaSDVtDOyNJ/lE6tYjXX3aj82OyKnq?=
 =?us-ascii?Q?farHQpyrRwlC3C8eO7z4nbwdcaao2OM1VnAYOt2lP76VToeBynuAVoMk+0xB?=
 =?us-ascii?Q?fvFoqF2kfuuG4TI3oiNFnAPS2UrPW2NHH1BbDcNiQHYuMkbK1d9zglm1ggzU?=
 =?us-ascii?Q?WnnTKsMhguViu2F//2OvVpk8rzGtc7rAHOoyQxNEnruWdPCjcstOtPHGOpCB?=
 =?us-ascii?Q?rfa/Vg17kS8=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Mxgwc6cNKO9Gh5LapaSQ6pjYBbgNnp7xAcEGXN6xgBSTPEZjnsshfzBeotIz?=
 =?us-ascii?Q?J2shvIZXSMEXM4I2cpDDVUsuAha7goxBHqSZBBfrnzzr3BnEaA8WDSlzEB23?=
 =?us-ascii?Q?gKzVRObcWwDXqtLlnjIwW+YF+EYV8Zgla/7k0BX1JhRQyZ6mqn/dxne7hWeL?=
 =?us-ascii?Q?WdgT3jmIgp/awWiQ8hpAzfrabIChIxUwPyG+TBr7cbkQFbO+Apd8be0w8Kqm?=
 =?us-ascii?Q?B3QmtrAAMi2XLYn9wdi3JEcmpaoQdo/xWMDBSzRwY/xUULXWrd3J2FBH4e5s?=
 =?us-ascii?Q?qDMM9P5YCr8kQlh9I/7jglhLI34PjQabMg9e7/GcT3rz1C5yJljF+gJblS1Y?=
 =?us-ascii?Q?SD09L9BAJWvtl7JKMnRklgITBjoyH/AEBBmbWQlwqBWVqAVTCIZ8v37sWj1N?=
 =?us-ascii?Q?ayW3+fHXhaNHiXjZA5JPFRwur90cpE+5MbvJC7O4TTWVo9yRPcZwnggBKkns?=
 =?us-ascii?Q?TAL01khshE1Y9dnern1HDCaBVYdsyIupAPSGPf0aFSuBGFHr3atgtHAc8HYr?=
 =?us-ascii?Q?Ws4vP0yuo/n3pxeKram3cJuuLB/wQ2YSrlXFmnijsJKE3nGZ42wUfc5fZLIF?=
 =?us-ascii?Q?PfvuFE+zf5BnxSl6089380V+GSJQqN8bFGVVKfd3j6qVYDrDqcL+sjEVCn13?=
 =?us-ascii?Q?FiA5f3jal35Ot+65eNUAMts3EqVJFAFw1o+Ibn2m3BCpoV/e70MxONbYmPC/?=
 =?us-ascii?Q?4umZvPnL/dLnTdgu3GL3I40UtExAQO8MGYJmnBQpc+C8AfOQCIgu05jCz+3B?=
 =?us-ascii?Q?3mvEZjJm+9po+uFqrW0knxz30t8PtMUiFSI3Nejdcy14HpWbayLOFLDUuiH5?=
 =?us-ascii?Q?/T1vze+6Y2Q7ljHKxZPNWj8RGAknnYbNbpnoxdOJ33gYV1qC5SZu1JxS4Dfu?=
 =?us-ascii?Q?xdjP8m4otvM++xfFpaH1SsTxeuqVxMKHqDp76BTjlesUXi/k8wnyzaEA2JHX?=
 =?us-ascii?Q?EjR5gShBcbK0jEmdcuaABmhNxJzX/6eq8Hm5xxJ1AdtRyMCiOALE8ArM5b04?=
 =?us-ascii?Q?JK0PrZWhcNKQ9xyGRwO1ZrSH725KPNH/cwkt+Qqm3xyZTLLemhDPBan1JH+n?=
 =?us-ascii?Q?vPCSu5zY1XPLdOP7oFtSZrE8bsy6FRBJUPywi7a4o+Vy/OtHgIjRCMiK+wV1?=
 =?us-ascii?Q?+B85mZdWhQdVu9ISgF7+MwMy0F+j3dyejR7JfRx/3y8VWft6aq/eMPV1N6Wr?=
 =?us-ascii?Q?Fh3rm63jEDzpJBz+qxJQruFeIxag/Af4HRoqS4I/EPZzGhwQC1g/nNWQoi7/?=
 =?us-ascii?Q?szot8Zz2TD90cyW2luapXRbUfkhxmki3igtCE8ZDl5VO/KUl+1a7tjzvUfD0?=
 =?us-ascii?Q?MRoFi7jm6QtPASWpTTfKNVUqkd0wgK4I9f8rYl7gKeJnbQVWk69YcH6oI+xY?=
 =?us-ascii?Q?HJh7q+WlNmJP0gLFdjP2XIbdMqK11k7XKaGkGRRGifwcCubIjdQF3gS1jzX7?=
 =?us-ascii?Q?mwPLT+GoRWPjj29S8j5uOYGd2RbyrnYo/dyQw/glAMQdO0tWCupERw07PSvA?=
 =?us-ascii?Q?oVRPQTRvvr9yMJldraQeCZeRmwJ/MfI85MqgMMksko2UA7iuqrPkhcwCHNdC?=
 =?us-ascii?Q?BKW6wosuttSnBz3AgbIkbWfht1bVwyyH/Usk84Oc?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: t2KwZE7wi+R5jZ5Z3A2YL1YyJHFZQn4bCsbAYTI+xijpa5OB4u1vEQClbzP7927aDGmyv+nK6yKp3LbFXXwJiRCzXkgelD/+uVxbHFDHfYpqaA16At+K6BqWodPGVe5bjlVNQwL+z4CNrueXet9QJkOwNXQkxV3lAzWIDCQRbTmbXJ38PQLPGK2lwbAklBwi2Zv6upvW3sfuvgDUV89mEYsWUw+yiodmKfVsqhA56jJ/OVBJzB7z9EKRIcEnsnrdXpNwRNmURJL5RW5Xjr8k6TjxDeUm+817kCmDPrzy/zCn+psb1gkxn2E7Cfj4C0cOm1sKVHinnVDwcjMd+9cH1ukb5MPWAyOksaNIERWVIvCTnWNcwNKKifU4/P9Ig87rS1qlPKGpLeBGr5Ir8ggijRyYWXJr7cntd7JtYj2aMXeaBda3g+PCpHYZ5vrFOIS66MPWLk4ZaP8/C+KTrePvRxKie9qNKau0dmbNVjTyPUMMwfnyT5NOVgtHy7qceSOj3DMwRQsiApRxCyBP1u8vuPufdeIc5GrPgJDWOyPlxKX7bBpYKQCxt87g9yY970bXXxILEpKpW1r89SbHU0Q0mQEpX35RN48iUBgHSOUSV6o=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b753e63-e285-4d96-84e6-08dd979e22e5
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2025 12:59:20.5925 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5FR/Hip6+EvmN8qR/H8Eqvugg2ZkKq8/tWdPQulmGtfajp68PXA+2jTdRX/2ve7MOP2RHq2Jz0vEDcU7/BBQQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7400
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-20_05,2025-05-16_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0 adultscore=0
 phishscore=0 malwarescore=0 suspectscore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505070000
 definitions=main-2505200104
X-Authority-Analysis: v=2.4 cv=S93ZwJsP c=1 sm=1 tr=0 ts=682c7cab b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=Q-fNiiVtAAAA:8 a=yPCof4ZbAAAA:8 a=3pVDgdu6pWYHj4MEmWMA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIwMDEwNCBTYWx0ZWRfX19izvN5BrTJN
 2GGuFi1+a3mj4SrbH94ID2v9yNJInCMDOALKq0Vgmj1Y8ADoHnakCydxX7yCDPcUyym85f7pbIs
 g4YvgN46iskvPozkhpe0M8lGahF3RbnmgSjiRd9RKPQFUWk8or6sPw/2yfhh/RoAfT4/B0UlEJq
 +YiFYLQXLethudjdaWdrXS529AJjAI++qQBL2lIDdhSdEwFbi9rr63MIBjVE93pjKYmA9cNvWRx
 VOV+xVoDHX6KLLWqJ1iRwJ5u+An1V3AlNbh6xjZJw8KU47CGzZf7AisNjoAFR0kjIkJVCs9D3oU
 1JoM6oeZoAm5O4/rQ517KgjoIeJadjggtpew+5VB6jISRAhT4ucSqdotIUe/7++S4Ts56Y5XgtQ
 mof25zCdguM8Sv97vHQdhbJSLJVm/OzW+zXCSq0V8EX4FpSNQUA53NyTOfmMVIlZpi9GKgM4
X-Proofpoint-GUID: Ga5WwRv0_OWR1SL6OxUoUADceaFg4nff
X-Proofpoint-ORIG-GUID: Ga5WwRv0_OWR1SL6OxUoUADceaFg4nff
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 alexey.makhalov@broadcom.com, Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMTksIDIwMjUgYXQgMTE6NDk6NTRQTSArMDUzMCwgU2hyZWVuaWRoaSBTaGVk
aSB3cm90ZToKPiBGcm9tOiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2Fk
Y29tLmNvbT4KPgo+IEVudmlyb25tZW50IGZpbGVzIG1heSBjb250YWluIGVtcHR5IGxpbmVzLCB3
aGljaCBzaG91bGQgYmUKPiBpZ25vcmVkIGR1cmluZyBwYXJzaW5nLiBDdXJyZW50bHksIHRoZXNl
IGxpbmVzIGFyZSBub3Qgc2tpcHBlZCBhbmQKPiByZXN1bHRpbmcgaW4gaW5jb3JyZWN0IGJlaGF2
aW9yLiBUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayB0byBza2lwIGVtcHR5Cj4gbGluZXMgYWxvbmcg
d2l0aCB0aG9zZSBzdGFydGluZyB3aXRoIGAjJy4KPgo+IFNpZ25lZC1vZmYtYnk6IFNocmVlbmlk
aGkgU2hlZGkgPHNocmVlbmlkaGkuc2hlZGlAYnJvYWRjb20uY29tPgo+IFJldmlld2VkLWJ5OiBB
bGV4ZXkgTWFraGFsb3YgIDxhbGV4ZXkubWFraGFsb3ZAYnJvYWRjb20uY29tPgoKUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpUaG91Z2ggSSBzdWdn
ZXN0IHRvIHVzZSBncnViLWVkaXRlbnYgdG8gZWRpdCBlbnZpcm9ubWVudCBmaWxlcyB0byBhdm9p
ZAp2YXJpb3VzIGZvcm1hdCBpc3N1ZXMuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
