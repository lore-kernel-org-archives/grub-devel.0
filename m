Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E5BDCCD182
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 17:09:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4Mmk-0006ch-Fr; Thu, 02 Oct 2025 13:08:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v4Mmg-0006cG-C5
 for grub-devel@gnu.org; Thu, 02 Oct 2025 13:08:03 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v4MmZ-0002lI-J0
 for grub-devel@gnu.org; Thu, 02 Oct 2025 13:08:02 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592DN09c001264
 for <grub-devel@gnu.org>; Thu, 2 Oct 2025 17:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=ljxJsZ8t1/I2JnYw2S
 diYOMEwT6CMLzyl1c8Rrk4WEA=; b=HYhZNSmN8QiRSyXLmHNSgHMsGJEVCVEeCq
 5B3WaHs5QnSKiTtDzapu/IXowKP1EiQiohvy3ZbBKqHiWq0P3V2G1I5wFKRTFMXV
 EcQnj2/7JUIBIjbSlcsQT0uLNCNunI0jxNI7y8mjq0cvHUniJfDUkhRjrf9dpqGM
 Mq0jOaTAX0yh6SrwIGWbOrUuVEfKXDvUY7G/YdHSSty82uFozsXkVd/T+0v3dKZ3
 HSmNhlqovv8b4/zPJH8kZJuLGhGF905o6j4rRFys+pCNN38E/9fDmWKa7QfabPOQ
 aBdFU4X40Af30b8Vuaiqbal3KnXMAEh/WnbYxTgE1mvJSs/xcgRA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49gksxbtb9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 17:07:46 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 592GXr3g003459
 for <grub-devel@gnu.org>; Thu, 2 Oct 2025 17:07:46 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010010.outbound.protection.outlook.com [52.101.56.10])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49hw1815tw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 17:07:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wdK7pza9hWhlEunmZXMTd9W4IvWTf9hbao2aTMVoEWABQJDZTahgCy7twMh6qayygTlRSDMVJDHMKSnxLIXbOTId1ZE+oWHaRasbzy6O8Ymru0wP8rvWn/JBvSGDr5jhDYW9sbx9THw8yoFanP++ilaZzd/f+GTgPzpA1IaoxfanuYAFPN1Pl5ZmbF6Gvsyf6Ahl3s4dz6wcC3nmUfDqxIXISe0kg1hCH66zoTkZuzuM4HbYuITCWGPCLYpo+ERuI6X2NN0zhKOoUq298ou5UK24TPb46Z3uwtc6VHgSNUk65/SveYTCR+X4cUpzIFiv8QcBFi+DOcajx6iH7XDYFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ljxJsZ8t1/I2JnYw2SdiYOMEwT6CMLzyl1c8Rrk4WEA=;
 b=MYWFjpuNe3beUhOGB+43pTTeJideSXnlda4z6OUcdZxA8I/JaJehqn6nORiyxpxT7pRZaXoICzFYLL9KTV8BsieWoVtlo5dDF6IBDMxOJhXZrJVwIv2tiWgo76n790Agy2v+ICpZgTdX/77BwZnILRaVvK42NcP0b2Ixsfs+f8VFMwxNWCa4PBdYMjmIDQIzW7VGDL+IDOQGLLqrUXvVHZm8y/L57EjXp7/JUFBLh4NedLUJBaA085g2xOZLnjIeWpND0wMSv2yjcg/YJwm/CvMrVEQauVzbNFEbTRzR/ZQjl6nxMokqj1xsablzkK5qg+pNWH8AhavHZwwlNU9aVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ljxJsZ8t1/I2JnYw2SdiYOMEwT6CMLzyl1c8Rrk4WEA=;
 b=JfZKRPU6qBcokxJe66+7+EdwlUH5ND3hulJDusDpuUQyrttf6uTri4YxteX2guX8M1mBUZ8n+UHk9HV1+HxUXKEn3hRTuxDmHdSoQbtp2Xlg1LGXx8ZY8BKl9HxARjND3rFvxDQvR0R7nLgzTOs1hovzG+6IMdqRkczdXXWnrKs=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by IA3PR10MB8563.namprd10.prod.outlook.com (2603:10b6:208:571::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9137.18; Thu, 2 Oct
 2025 17:07:40 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9160.018; Thu, 2 Oct 2025
 17:07:37 +0000
Date: Thu, 2 Oct 2025 19:07:33 +0200
To: grub-devel@gnu.org
Subject: Re: GRUB 2.14 release
Message-ID: <aN6xVc+IKdPkUEPf@tomti.i.net-space.pl>
References: <aKh8nBqM6go+xNKo@tomti.i.net-space.pl>
Content-Disposition: inline
In-Reply-To: <aKh8nBqM6go+xNKo@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0032.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::21) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|IA3PR10MB8563:EE_
X-MS-Office365-Filtering-Correlation-Id: e5394ffd-3cde-4bfb-764e-08de01d63010
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?65IlTdb4gmU4iJE1lBT7b2FGSNTB5my0LFkGoD2DSz4Gs+sZMhPzCjFu4Q/A?=
 =?us-ascii?Q?pEdr7t9Z7nhp/WdJLFCx/cdjGuI9gmohe+2cRDHrxJ91pC8rrtmBM1zqYpf5?=
 =?us-ascii?Q?bj+5wHNrERaac8/OkRzJvxsv2eMVp0YmnVPRA9c9TshXKzfNzauszUK4192+?=
 =?us-ascii?Q?3Kh4qZf5bQGNn//sB+HFYtjAwu30BQtAENaw+0BB5Le+fy/Vekf4/VYFpOz/?=
 =?us-ascii?Q?HJkREhxsmorKgxidRi/o6hILLo+zpD7CwvqQR+7/pdwT+xpUAbcbCxED8hPa?=
 =?us-ascii?Q?eJDfo+Kjz339DYf+4QuYndszmNdB6xuJxl8Ddq1yN+XPNOBwl4b1VMNGY42K?=
 =?us-ascii?Q?g2hppRomfmb2N8d8pT192Bz2nZj4QzuvmO27lZ5M7TpOeGMyRJYztYLaoq54?=
 =?us-ascii?Q?HGYkAC/B/zZlP1msXp9xPunZgVW2GRg90ek7rs9Kq+bdrIB2CD2prker1ZQf?=
 =?us-ascii?Q?wH4UlGmvsfXaWPBqXOrRa347Aw2Hg2MgiGrcsgvKdny8xHj86T3I8LeP5nAD?=
 =?us-ascii?Q?p8A8wxG4BG/iWisQUlof/EyF8qaBghgasGrIdu4gAL7X7pG/oYOEcMLle4hA?=
 =?us-ascii?Q?+8tTFpX2QzlqtXI9VBinBpr7Mirl0ez6ftHUd9JR2caMZ0MKFHbLq6VMuDL3?=
 =?us-ascii?Q?hUiil/ivFsLftLIEyhPUZxWDBaJ6jDujM9G4bTUSpyahF4aoGRuf7FTkdFhg?=
 =?us-ascii?Q?0zMPVUttlfONyr+1Ve/CbQD+skZwu0K4iKFJakCvDnwgcZyfYx7wDSUhpjiW?=
 =?us-ascii?Q?+ie0MpScUB2Vy95TFw2zxfprDNUaIGwJbavJGjelzbBw9FYOoqnP7dVho3sz?=
 =?us-ascii?Q?EWwv6co+RJaZcHrQWXFGQE/AX6PRRFET3uhjKkepUyT4X6g4VrigqsShsEt7?=
 =?us-ascii?Q?mLUThNYmdkV7ruH2N5I8FHIGnLuPPWd4/KmjIp9t2sNPPe+K21AJeK3DcFJb?=
 =?us-ascii?Q?4Z94fJZgkEvbLRys59TF+uR80u7GT3RqWEeCfhmbs4q+ySTmKCTIihN5ITX4?=
 =?us-ascii?Q?qKpgjwWicjWKxzSI/0UF61rUzgUX1aQ5Gu4jCSKoiLXmlmiW6++cb275gZgA?=
 =?us-ascii?Q?xEDNKvglG/GvuypwTNUTlLTy3HADy61ovvAlcB5uIUAMKejvKuCq311nLiAg?=
 =?us-ascii?Q?JumY+/Xcd1D9FuV5n6GxGI9tK7sj0GJ4F4+1vwdzuSgFnlR8lhf0lr33HXFi?=
 =?us-ascii?Q?s2OTcXbYUFL+h+kYQUXZLG5Bsf2TyLA9pgEHioIwk9T+XlHo/cq+TJZKxJNG?=
 =?us-ascii?Q?J+Bn15fyEQCvxJ4qjfd68kHsmmYGnXpH90i+ooZLurvgpyxdjKU2MaCGuw5Y?=
 =?us-ascii?Q?IpquBiAA4bgTsRTUIm2oefHMrjhNSjVynMSP6Vin8kH2uHjf16oTxW1b3qe+?=
 =?us-ascii?Q?SqrZEaGPxToONCoQ6PyIM0rxDU3nH3YAa/nzZvaJjWFHkU+NwUp/E68ba1Lu?=
 =?us-ascii?Q?2WZ5iFm5XWgf269yxueDy6IQaA1ZNk1S?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ih+k6TyUe3Z9sLY8o7LogFE+UJxGf8HY/R3WBwtgTT9ZK5Yag0JDA3rl9j6q?=
 =?us-ascii?Q?EKplTFNqHoXx3xbJoHMB5Na+2RsLyplSge9TpuSZMwTlfeRQgIZYSXzZ3fWR?=
 =?us-ascii?Q?Ls3chxvS1c5KX98qK+vNalFjR35Asa1ZLVf0ZNsOiHf87aI05oi4LZi202Qm?=
 =?us-ascii?Q?0p4Sxwmu3eaJO4vl/n2MlusFLlwZSR4OdxGH7Qm+m6I0Rhtzk+bA8/aLyUd4?=
 =?us-ascii?Q?5Dffz6xALhHPESnWTVUQVShtanYgGH96deOyhMxJZiTOeetLBoq1xLDEijzB?=
 =?us-ascii?Q?RZX8v1N25GWx0uV2qMKjqdwuwXaR8hlXBRT3OYb5m3pG+OW8PzbFiEEBERkY?=
 =?us-ascii?Q?oZH4LqZ884Mv9l4g2QdCFDnkyTxR6ndTeDJEcFpdka2u81tAYrLqOwZljCND?=
 =?us-ascii?Q?euhcB5djlA/Ym2BzH7h3XWnBMYcelCOMOVVO7+A94wOeYSs8ByERLt4LCJBK?=
 =?us-ascii?Q?O206lFDmkVcxhau2ssEjO4+F9oTCSKISR9byE3jrUbY3p8HtBbha8puWape9?=
 =?us-ascii?Q?Z86lVx2vhGrtqH903YGJEHnEMTX0fgRUW2xGd6S9iiqP8oNBXkkySXb6HoMV?=
 =?us-ascii?Q?UPo1nRyA1AsgZ1OJAARzOU281WqJYRzuGGlFdXpJYQ1hq7TBGCOWvLi4pDwr?=
 =?us-ascii?Q?5zmvPavUfBKZh1j1jbssMQfvrx86vr+TY25GwrFWoXTbwDLu/hXBA7PQxVO7?=
 =?us-ascii?Q?6KBvvGcZfxfoVq1vQajLZEwJ9DFiXAOahBCdZADwkfTFz6h18P3KPDdEXqMq?=
 =?us-ascii?Q?B1lFDVPf+9tpZ3jVOS41RHqTbLqqRjm0Z+qlTP+JmXOfabG5UHyNowj7VbSW?=
 =?us-ascii?Q?Cy+sty0fHnZYpI6My2ogOjk+x3nU+0MucQ/FK9NnjmGK5NxUd5vGeV51+dz+?=
 =?us-ascii?Q?hRVMI4ooEppI2vvzMPi8ErV3SOxX6Af/vY4RPSKAK/9I1gMCcDWbjS5ima01?=
 =?us-ascii?Q?M6l7lHRi7hgYXuofeE8zNr5EAlYxwF86qfKHP1EMyu7nDGv7cGytLVNh0XJO?=
 =?us-ascii?Q?lRsBbBVbgIp8WveHCGVDZtrgIg2sWvrn8zjyvCmXvWQYz3A0mem0NnX+V0oW?=
 =?us-ascii?Q?ccgMl94muAQSSbB5ZeHq/OLWhf2EBF0+tjLj/iYuK0ezGRHNqiZJwihRAXr/?=
 =?us-ascii?Q?/EpqATaeKRgzDd46tom5geuGjPw/vRTX8vsHg00dg/guWJLDhn1ImyaKyFrH?=
 =?us-ascii?Q?nPjrAUi3N0d7JxJIAc+8RYaOUWDW9fC0cBUkm0CvWa89lK0VBRE8zKC5fOes?=
 =?us-ascii?Q?46QOwTX9ZL/0213U1Cd8nzQJaers/Z7Tv2gUGO8TgHX4V4Csht/KEpZDGa1A?=
 =?us-ascii?Q?EKHrYXgQdKlHYeqKJN+MRAW7KhK8rtliYXysjIoDs49QgSXDk7m99obVmbJX?=
 =?us-ascii?Q?htTG+1pMA1ZMasX9crSSGjE715XoxbqDZxGLLNtvWN0kDeYWW66ca0WQfE8O?=
 =?us-ascii?Q?mT7B0s0pgfZfJkpsykyG3XHgoaEr9yPeLDITOJK/med2a1Zai7F74+mnA9Rz?=
 =?us-ascii?Q?tbSPcIINwkwNMqhykEZnYopR6TBUWjfXFQyZ3tfG+vImUuq4bWBUBODQUrR5?=
 =?us-ascii?Q?UH4MPKKlK/rX++Gvc7rfs9MwPmyGHQDWA8oUlI6d?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hOcOOnIK4Ut1rq/B3k36lTdd8u6qaPu52FCEJgXW1O2wEtu87/PGimmA5ocQLv6tVa98cEgsuy/TCb6eE01jkJ+KDLvjyPlqRTNYu0rsmIbQ8aqZ7QXW07wdAN9reXP8pQZM/USIPrb8uWjmphFPLK06Qeav+awNkXp3ixTcIS1XPKqKht5UrT1D6BY3Oj13EKlJHygBDiVK6Zn+D2s0fDM7gW7T+Tj9ddK3GMjud4SJhGS0KXpWR77hZmlcY/DMC1LdnaoSgVYFe8S8Dnx7LcyhHG1AmMawX7jC+m0b848lpXISNgz8VjFbJdl4f4e6vYedgKW5XkbrkcU/djEMN7tDvQoxRfIBZxx8FeqzNyKXsmKP3H2ZkMTLMvFxCqPdyp/G9CtN4BJmwHcFuvebG47rzbGDZspi44zPRJJtZnxIW9QEO0RdLYPGjXR0YrfKnt64NriFvWg6JnydgABaOPBLwwptjGKDh8IehRiICxsrcxIOoVf8rH0quYWtt6JKLy7bOr7chdhcS2qyeIVj/dd3A0nOIvwHZ9gmVtvJzpBZyRzwnH5ZUI/8NV4qswUkxs1kfndOMMFzibyLdBhiVBEyYyQ8OTTGamJGokAH9s8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5394ffd-3cde-4bfb-764e-08de01d63010
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Oct 2025 17:07:37.6718 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9UNA7/OCD1Wd5quKjcWt+f/uuVNKV+IuB8c0elXmkHevHG176qqbkJrDa7uQZR4njvmNsqxLzgkZdJRilsvH/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8563
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_06,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0
 mlxlogscore=849 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2509150000 definitions=main-2510020146
X-Proofpoint-GUID: UFc-CB4PHcC48D9a8D1dmQh7ANNo0_u7
X-Authority-Analysis: v=2.4 cv=N4Ik1m9B c=1 sm=1 tr=0 ts=68deb162 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=P54P060EQmhebrU06SEA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: UFc-CB4PHcC48D9a8D1dmQh7ANNo0_u7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTMwMDE2MCBTYWx0ZWRfX+uy4wsUiGcdI
 LX1HXu9yuCo0uEjVc9lZxXnPOKDsrFOym2O+52aJdizOGi8ZL9I7BpRuwV9KRDqI+PMrwxvvLeH
 7mC2Gewngy5tHnMTFT54FmGNMQTNQInNko29hRJsb6+E8dUzDpuWVlIQ1NRFeCJtaEO9P3VrM5T
 VmNn+KnvrEEPXqu8rtnu54Eu5yZn24dWhFC3Kpht0Ws/GND8wBWvTMjHPE/PVg/FiL1sudtas/N
 gcTB6wJwrz/KxVudS4eE6lVXxQOMV8IRL4w7eNYWtjzOE4WWSK+T0nv4qaXSsiDLu5LuG5QWAkL
 A2HedXSsD4bb60Pg7oOECIqlu2AZqwekBOWdB3269P2AwEWWwzsmvx+z6ywizTzwDDrmniwtYnu
 dDblCRE12GW+rSXHCiljsCiSRt8c2w==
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBdWcgMjIsIDIwMjUgYXQgMDQ6MjA6MTJQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IEhpLAo+Cj4gSXQgaXMgdGltZSB0byBzdGFydCBwbGFubmluZyAyLjE0IHJlbGVhc2Uu
IFNhZGx5IG9uY2UgYWdhaW4gd2UgYXJlIGJlaGluZCB0aGUKPiBzY2hlZHVsZSBtb3N0bHkgZHVl
IHRvIGxhY2sgb2YgcmVzb3VyY2VzLiBJIGRvIG5vdCBsaWtlIGl0IGJ1dCBpdCBpcyB3aGF0IGl0
Cj4gaXMuIEkgYW0gd29ya2luZyBvbiBpbXByb3Zpbmcgc2l0dWF0aW9uIGJ1dCBpdCBnb2VzIHNs
b3cuIFRob3VnaCB0aGVyZSBpcwo+IGEgY2hhbmNlIGZvciBzb21lIGltcHJvdmVtZW50cyBhZnRl
ciAyLjE0IHJlbGVhc2UuLi4KPgo+IEFueXdheSwgYXQgdGhpcyBwb2ludCBJIHdhbnQgdG8gc3Rv
cCBnZXR0aW5nIG1ham9yIGZlYXR1cmVzIGV4Y2VwdCBvbmVzIHdoaWNoCj4gYXJlIGN1cnJlbnRs
eSB1bmRlciByZXZpZXcsIGUuZy4gQXBwZW5kZWQgU2lnbmF0dXJlIFNlY3VyZSBCb290IFN1cHBv
cnQgZm9yCj4gUG93ZXJQQy4gVGhvdWdoIEkgYW0gc3RpbGwgaGFwcHkgdG8gZ2V0IG1pbm9yIGZp
eGVzIGFuZCBjbGVhbnVwcy4KPgo+IEF0IHRoaXMgcG9pbnQgSSBhbSBhaW1pbmcgYXQgZm9sbG93
aW5nIGRhdGVzOgo+ICAgLSBjb2RlIGZyZWV6ZSBhbmQgcmMxIGN1dDogM3JkIG9mIE9jdG9iZXIg
MjAyNSwKPiAgIC0gR1JVQiAyLjE0IHJlbGVhc2U6IDd0aCBvZiBOb3ZlbWJlciAyMDI1LgoKRHVl
IHRvIG1pc3Npbmcgc29tZSBpbXBvcnRhbnQgcGF0Y2hlcyBkZWxheWluZyBhbGwgdGhpbmdzIGF0
IGxlYXN0IGEgd2Vlay4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
