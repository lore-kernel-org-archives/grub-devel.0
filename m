Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E95CCF34A9
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 13:57:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swMKF-0003EA-Lo; Thu, 03 Oct 2024 09:57:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMKC-0003C6-DK
 for grub-devel@gnu.org; Thu, 03 Oct 2024 09:57:01 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1swMK9-0002T2-Vc
 for grub-devel@gnu.org; Thu, 03 Oct 2024 09:56:59 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 493DfYPp024378;
 Thu, 3 Oct 2024 13:56:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=M7uVMAQYtEEImSr
 jcwHF1SypRrZx0plWGzNHPm0SN2Y=; b=HcWjHyqFdFHObmWYNnw8uo3cZIo8a/2
 bLYEvesAbVZmRnGBrYenX73MNiwotAIMVGZw4vNQmwP6j1eDtniEysrFF+sPMNsQ
 0mKyvUO/pkf57N7r1NGbmwc7qSAI6tvzocFX1lOLJW1TgMxnB7wR3uFL6R0115UR
 mBNeOuA5SYRIGkH18EJ780nxA3iZ5VevMF3eMXfYNybrKSu1TCdSlsf+6eNNSTr0
 aU5C/P5AfclyOYy+/l948nnpi97O0i9cjhtTBCkUXuEPOupHHhWbyaXEWY6rjfhl
 WAgoviVyDJnLlsgKPx7hX1Wu4Hcn+d9fCpP8xssEG/9crNdImXd2egg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41x9ucvf8m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 13:56:52 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 493DaTdZ012651; Thu, 3 Oct 2024 13:56:51 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2040.outbound.protection.outlook.com [104.47.57.40])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41x88a13et-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 03 Oct 2024 13:56:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B4pHe41fAI/tl2J+sGkGy3qDituHqm8OXFZuyc+niqv6qjccpDtYV3ziXFHVNcJl/SGkz8x/n1mptb47E4vy1vl3lhUkhQwf+GcS4HLsyCJa24vU/g4a5xgnsdQx+QF5EuxUgd38+afNHQ0DcrMD32F3bKRhbmbwvCe2ivOhILocyxcpgw3d5MQb3nq02t0B9Tip/ThKXngZBYHvmczMQ4GXjvqtq6+PLPU0WEf+OSlLG9nGfZyojWMKla3S6iu55Oltv1zEi6x3icZvbHtdDxpQk5uoaQ8RThMCT0ZpdEl8SoEJjAIAiOz/Sld2TmlS4NnQ+8Iup8TlwsB71mT+Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M7uVMAQYtEEImSrjcwHF1SypRrZx0plWGzNHPm0SN2Y=;
 b=Yh+RKTDWeLgHCL2yb0SSGUCrA85us5P+L2NXwW7LNrS2B1vLdHUvFiNYGI/Wsqqi6juS8igvX2fI5/wHZKHoOORv/HphPgb814XgVhzKlucgFtp7jIqPrN34Kc2efhr4b2vPYNkZOWrW+Y04OXAN23Uvsvp4ZEzWF8aIe1eFcxejBq9PPvExQLBNhVCTt8P8FRE0L2OCkYPdnySlMJklJSKh4+cAPmfUE7p1jrzTvN4LKImjRo6riNQmPMjTZKH2m3eV3VbgNkRsTgPwt3j9uAR4LdjviBycKlf1dG8w0VhP2BVY0XtEga56WZ2gQumzHz17yD17Dd/0MLgxt66d8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M7uVMAQYtEEImSrjcwHF1SypRrZx0plWGzNHPm0SN2Y=;
 b=noFcEBRm6z1fa0ogKLVwiTg0saoeZbDHKRshWPQatk6Kcz8BAnWaByRhWLhwmdqFtZGka/6CM5itxh4yaa39sFnvy78sKNeGPEO02jqPanTdLKJUJfF2CGuy32F0NVrDoPVHZUOnH9k0vPSSuprunbGnDzaeKlREOBHIw74eCnA=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CY8PR10MB6660.namprd10.prod.outlook.com (2603:10b6:930:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8026.16; Thu, 3 Oct
 2024 13:56:49 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.8026.016; Thu, 3 Oct 2024
 13:56:49 +0000
Date: Thu, 3 Oct 2024 15:56:45 +0200
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
Subject: Re: [PATCH v3 1/8] i386/msr: Merge rdmsr.h and wrmsr.h into msr.h
Message-ID: <Zv6inQarwog62blb@tomti.i.net-space.pl>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <51202ba867c2b2f41dc0c5bbc34d462fd5f564f7.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Disposition: inline
In-Reply-To: <51202ba867c2b2f41dc0c5bbc34d462fd5f564f7.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: WA1P291CA0002.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::26) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CY8PR10MB6660:EE_
X-MS-Office365-Filtering-Correlation-Id: 4170243e-d260-4035-ebb7-08dce3b339e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?5rb83QW2pGqCkzRENmBeN/vPqqNUehbtQT4Jge0suzMNlYN+mJFwYBSE31r8?=
 =?us-ascii?Q?reIY/vB+ZwXjblBhjJ6pli4FwRrVzUYfLxAA3Y7aSSjrqtis3IgaJ2xaTOct?=
 =?us-ascii?Q?gyRPiGYahJAn5C2/GaN0DfrnxFhz2Su3phdtWbGdAKoCALxkR8x9wpUNREFi?=
 =?us-ascii?Q?QPvTUdwEfuqFehPELXTbBmBtBpdij0KFH2J6IRYMOC40ck8Qjm3UxpOKnO96?=
 =?us-ascii?Q?6EntqQu1fXXl/Qof1JmuKAsLQo8LiecMhUOv4Ms8kQ4lYd+epslVJ3nlbVPY?=
 =?us-ascii?Q?3Dne7xAvU2LXlbE8wkoC7rzltiUVC+kkvQWUo8M8ehxSz36zQBZPYTRaQaSL?=
 =?us-ascii?Q?f9Bc5fP03nChpzO+p7VUMPZLceDLvcElO4sAI63L4F1OG9GdKCwrZ97VWKy/?=
 =?us-ascii?Q?YFv8oioXrRalMCblZh37uQaRHEASCfIU2ktPbSIxyP/1fKO1appmWFVySKym?=
 =?us-ascii?Q?gf67x7+YwGkIrtqD7QrQAujQP5AFll4rFPJQz454Se0efT3GWioQld08zPYT?=
 =?us-ascii?Q?0nRiuJdcrY2zFjp3ked9Rzcw3y3MmOwrMFxZ2Wt5kd2R9fu2hLym8PY0XCYZ?=
 =?us-ascii?Q?nkvBvkMFxNDX2abKOowpxwAN36pUvx6O5wjlU8dRrKczrw7JCqyz7yaQrwmH?=
 =?us-ascii?Q?Ee076IMRhXj7nPtg4quqSUDgmQ1/JwWcMOX3t2FI5Z+lNllGbtM2EqqI+aiU?=
 =?us-ascii?Q?sY30XYfgS2SioHdDCw8w28hN1egPkZuA6NGvP4ew1fFn9tdhgbvW2kew3kP2?=
 =?us-ascii?Q?RTmXunamMWQktnjH0KtKhMKdAoBP+YHbt8DYWpWKHDdq1b8PDl+DAXklftTF?=
 =?us-ascii?Q?68/pc1Iq8/iMNV2B9I/Nk8CcKmddryo19GLT+u6uIaEV0PWqnJYo9hq5v/1A?=
 =?us-ascii?Q?YgXSqAc/xruCkIWhSuW8oTL9Yq9p3S2Gs3yU+VDf7lJlpqWWYCp43X3Dvzrq?=
 =?us-ascii?Q?QcSNyo2ILRCVjvuazE77sROSxoNPUiBlmpU2rkbwcJbg+Dctapz6ktw/aMvE?=
 =?us-ascii?Q?wu0ybVr14va2syaGtBZQ6IIuLiExwj3E9Ee6XUFc3fVNTK4CB7pEUT+5oipy?=
 =?us-ascii?Q?dG1XxUY6qUHNjQMAKutBPu4eJGs4eg6rnOZONENZUEyEBsF8z393g/piRW4J?=
 =?us-ascii?Q?xrGWGrlDHuovQ0QCDa4J0RE891bS4scd0Bmz8iohfHFBXr4c1yRLQjJXCy+s?=
 =?us-ascii?Q?joC0at4Q44yoR5ci9E1qcoIJn0e2iW9kKEcWji0M5Z6U6xN2Vvuq4ws/vpUi?=
 =?us-ascii?Q?u2pXw4oQfUwWrJPgC8nuw4jKAurcfQyfdgtq+8slgw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HuLOYxc2CEMmaVkPxGIha8iZhVZW1+iktCA9ocOM1jQ2bU+3GTDyNekjz3AF?=
 =?us-ascii?Q?9R77b5JzE9vGnrCk6oJInSa4gacRCWdraz+yQ8s0jSwAN7+guI/9XojWGW0v?=
 =?us-ascii?Q?4TbH7PEtyFm3HXY87V5t7Brf2gEF27xUU/zyza/DDucIHHn+qLHt25zaMezy?=
 =?us-ascii?Q?zCFBS6IkKHDoSbazdKILDeMzfi1V9oISUoqvRofzBk0N4FtSvXik1CSjfS1e?=
 =?us-ascii?Q?/bmoYfVicRRe5t4Fl3a/lLGKpuHkdDvAwR01ccPM9YQswy18zz4f+ivci6V0?=
 =?us-ascii?Q?UoP9I/xhx2FOgYd0rnIH09K52W4p1n/Jjq50QIMl9XNhey3WdiqKpQg/1dYA?=
 =?us-ascii?Q?4rGLHdl5kyXLRUfEcKswEAqFgcFJB49yCHRPqAosTXpSIA93aPjnGc9ImXoF?=
 =?us-ascii?Q?/Iq2yljT6lisIfN/Uz4oYDsuohRGcvKyBYsy/U+kaMfs+YIAZK0z9R66nR4Q?=
 =?us-ascii?Q?aos70TkdsO8SJQT0kDSnggiw7zZlbK4jlVfRfFoepV8qRIt1q2jygkyUCAcv?=
 =?us-ascii?Q?XCU9SMFvQIknm8Nj2VZYqkhbsQW+ejE5gFDSDTdwHuGvXDdrU6Ow0G4QNCCX?=
 =?us-ascii?Q?aAV8yyYu6s7rP691sPUnecL/GIJODhxfRKqgtGHds9s07DGQxt4YHiA9aOC0?=
 =?us-ascii?Q?G9ATLjqMv8F6FZonxTwwhpATHJjO1WJla1U7lcC3iNyAp3BN0Mxutc0K2W5X?=
 =?us-ascii?Q?hgmTdl9WBA1Ur6lJoFHCqTo2vI+eRCQMFtEqes4Ef13zmfMAkdIqSJfy5wv3?=
 =?us-ascii?Q?NAegSda3v8icS1LwsOARX6I1IdEd34U11fRDMj4sj4EzD9cLvgZej0c80WOP?=
 =?us-ascii?Q?xFqLg+azogJZXVQkQj8FoMY0SX2cdzzT4bvpM9zlRClvShbVFQkXNMj0YSOL?=
 =?us-ascii?Q?ZWNsoYnCDS+LTdS96yVr6MwE0N5tr54RnvOMot+fuG5V8YY7oiykJNgAiXO6?=
 =?us-ascii?Q?v8P0UZ71m2f/xfWmfPuDbezC4mUEVpKxjklfuYtW6LmIhuZa3jJz8d1/1Av7?=
 =?us-ascii?Q?yoyvktJgSF3Y7sW6043/VSxQYCjES74lmtuqDka3dVsXdEEDbyodbEcjgIpt?=
 =?us-ascii?Q?NLxUItN6UB9el/d4ccE7Az/L6sUzPX3l1u7NtpYmZbRTkwpaSRNkiX08UzLj?=
 =?us-ascii?Q?rpdHnb164IGVGfDre938Nckt8rxPbkX6JjwqIAj4hgsmXEfzvmYhmeWNaMaW?=
 =?us-ascii?Q?lmdjcnYaDVQJ3hQwh+XS+3kkIjvx87AlkLtwSKLjuTMF4ruACTGoGwwxw3F8?=
 =?us-ascii?Q?lun+z2xaxHzpih32VA11nHTbeaM40fLGzkQGwrxNWa62jhe8T9MX4mryDNqW?=
 =?us-ascii?Q?gbGs5L+EwZM9H5LSerjCndRwl54NPsVth1Tl0bTEyul0M2oDkCvRGI6XbE6T?=
 =?us-ascii?Q?KbEd2RFhfeA575KbsoxOD44Osh5oe9unqfMa4VImYQMhzQLFCep06kL6kZyd?=
 =?us-ascii?Q?zuD9KrmmywN986nhXvvjLNF1S7d4BnA0SdcAJciYgO4ctkOo6c2iCZtrK64L?=
 =?us-ascii?Q?cjw61lwdw9JpNHQnrXzUTBKpCZhK6CGdhB73jy0AjDg4Carq8uhoT3r74Cj7?=
 =?us-ascii?Q?t98DAI5XzImM2jw/X47sMhGTsLpGqoTAOTf3vGvG?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: yOt5rqT4H4p8qCiN4ugGeIr9nZhsSr6NPIqNHxmOSHAVDBFKN67J5Ur0gEX2Bssx7S1NeRVCrTU5vamT5I7eqqokHs970y5eocYfukwCOwsF5BbNmR9Dzxn6j/FL0DpFq7hXb+fOA8c65gV2sKKCslol5Np67AZ/7fyb63kMdI/RSzZB+GSdRWCdD2yNDnDvUsEG7bW+Dz8AzhwBh7/lkzGn7pQm0dIaMVrA5KDh0OUEfuf2Mw/7n0pjT6HA+24WD3NwJdps4rK/xg6l/gmSZqw4FiMEut1n18btn5Aacfd9U++DUyq+/kDINvgbpwn60Uq+X+Y65T3AyjyPYNeguSgXdOK1NvOJsNIzxiponj/DLTOxY+M3I41nIBV9C83UZ+kC48PTXUfLgePnXE6LfmIiOZiw2qrfRauykN2+Pmoi1r0N/rNcUI1R2yPcAJmvD+ZMy+h5AvgxAZMDdH0eRuN/fa6tqo+TghiXrTnGyKkLgZYvmMTR49Gnr4m3DbMGbNFXVMOeQN0FwOcHCpmv8vQ29Hw4yR2kCAtQtenYXdMi47Bu6Cyx0Eo1kEhRAGfFj9L4kuULOawqfL1NH7jUtzT9L+vwR8EuWiETbIVMqCM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4170243e-d260-4035-ebb7-08dce3b339e8
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2024 13:56:49.1752 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /Ej3jrGhAGeg32yoLZ67f3nuEuXY+wGGA8NP9sg2EVwPULTS3sT1hISv5IQ5sa2/WiWkCJf3mpIlGzXB8RVkkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6660
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-03_06,2024-10-03_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 malwarescore=0 mlxscore=0 spamscore=0 suspectscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2410030101
X-Proofpoint-GUID: _K8-p-Gtgldi1AqY6gxHLv7Y1pf3lxcg
X-Proofpoint-ORIG-GUID: _K8-p-Gtgldi1AqY6gxHLv7Y1pf3lxcg
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
 trenchboot-devel@googlegroups.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBTZXAgMjIsIDIwMjQgYXQgMDg6MTc6NDdQTSArMDMwMCwgU2VyZ2lpIERteXRydWsg
d3JvdGU6Cj4gRnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPgo+
IEl0IGRvZXMgbm90IG1ha2Ugc2Vuc2UgdG8gaGF2ZSBzZXBhcmF0ZSBoZWFkZXJzIGZvciBpbmRp
dmlkdWFsIHN0YXRpYwo+IGZ1bmN0aW9ucy4gQWRkaXRpb25hbGx5LCB3ZSBoYXZlIHRvIGFkZCBz
b21lIGNvbnN0YW50cyB3aXRoIE1TUgo+IGFkZHJlc3NlcyBpbiBzdWJzZXF1ZW50IHBhdGNoZXMu
IFNvLCBtYWtlIG9uZSBjb21tb24gcGxhY2UgdG8gc3RvcmUKClRoZSBzZWNvbmQgc2VudGVuY2Ug
ZG9lcyBub3QgbWFrZSBhIGxvdCBvZiBzZW5zZSBkdWUgdG8gbGFjayBvZiBEUlRNCnBhdGNoZXMg
aW4gdGhpcyBwYXRjaCBzZXQuIFBsZWFzZSBkcm9wIGl0LiBXaGVuIHlvdSBkbyBpdCB5b3UgY2Fu
IGFkZApteSBSQiBiZWxvdy4KCj4gdGhlbS4KPgo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogU2VyZ2lpIERteXRy
dWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNvbT4KPiBSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBz
b24gPHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
