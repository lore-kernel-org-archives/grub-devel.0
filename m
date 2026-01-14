Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 829D9D3901B
	for <grub-devel@archiver.kernel.org>; Wed, 14 Jan 2026 20:42:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vg7hB-0002LL-BV; Wed, 14 Jan 2026 15:42:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vg7gw-0002JR-Tb
 for grub-devel@gnu.org; Wed, 14 Jan 2026 15:42:11 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vg7gu-0005vG-RT
 for grub-devel@gnu.org; Wed, 14 Jan 2026 15:42:10 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 60EI37gC2811664; Wed, 14 Jan 2026 20:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=yvoO5thZqwsfeHTiOIBTZKK/OOG0MIpb1lP6RATRgV4=; b=
 fUTJvNh6ZfFKCST/NK4giY6Sd3QUvXbt0oFDioC9N2AsD2DizZASL7qX3awK0zor
 gH6JAoYBNzossGSP2VBgHWGYBcbAYyBf4njOtl32C6YMH3G/ceUP5QOJz05DWF35
 oh+loh6CRhsPzwrSSfRLaJKetln6TTw78L/uTh/tgYIu9YXqBoC8O4t33pgCqdfP
 XQ8jW3v3K9/MKnjFQWegMEnvBsiU/J0SOBXKB0UmVUSecPi+/bzTrb0wqO/H7Vik
 txEFcRP4D+5YzbPJmvP9K7Z852f5CaxIWFVjs0FWFCp0jxL7Of5q1rVn+0rYpV9z
 WBeLlJyzKtzGkAtQaBmbDQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4bkh7np3fm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jan 2026 20:42:02 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 60EKXUJR034703; Wed, 14 Jan 2026 20:42:01 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11011049.outbound.protection.outlook.com [52.101.52.49])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4bkd7ahewp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jan 2026 20:42:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lj0kacWCDtOv0z8Qu7mw0az6Ar9GnKuTdwSFJZ05p/GVXg22QV6WcNUr3ye3bFvd9yqqisxK4OH8Q2Ng4hrn6r7CIDNHVsv7tU0r9rBTEd+dttzLhJlE+phYzmnRJeGdximFABPHANFUZ0goLMcool8zSGdogQnc1/fQ0J/bQO6usAIais39VOuU26+9O42j7JcO/mCSsY6Jtv/OsB7QC8IKjjwTK9j+tdJtRH0yV7XbJM3PlkRx9x/LW70Zwuf46o4QkwREz7ZlrEj55WoPzj0mUdrNX4VNjoJMk97q20eG+v41a73yog0DuGRNqcnnzdIIcPPZ3Ueq3XPKbQG97g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yvoO5thZqwsfeHTiOIBTZKK/OOG0MIpb1lP6RATRgV4=;
 b=hMMRHtE34CRERyOxlBRzxMu6ayKCZ2+J4CyMlwofTdKScwUUzLLcucX8lZ3AOQprPsbjCcBmAGimTiGyoOdqFYxVY3daNGb+TABrT01TI9Fs6R4iWSeOGsDDMPP1bVnZoQ4xeRR0g81DhQtNJnUnnjH2iwf1djqUqIGbCCf5qQi0de4/qDiA5JZyfMiBAkESSVPp4NxA+N9VWvhWvzahx9Nf4nkjgWqXeN9jDCoV4Mrf6eFWrdiMz1NFJQCt/ike/WFTFvZhHM3SEzC94lb2avfYDkyaUKXWhMRhRb14zhLDnWU46/yYyXzWbbwLMr+P4N8DyuzDIExVLD3HYU3YHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yvoO5thZqwsfeHTiOIBTZKK/OOG0MIpb1lP6RATRgV4=;
 b=hzOr3QgRtfNDIHmPVDgM6ODrKhmTM04Z3OtVJMNysneJqcoPJZ8DAjHNJtu+Zi7SncpCDp6cnaju6ehYoODLHgQCT1e/2hAVwXZyOatBBvMe+5HvK7MfCrkHsVIpimUI115TNalwx+MuhYbOoqLSo8ugynRutb/iUevl2kLxVW0=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by DS0PR10MB997648.namprd10.prod.outlook.com (2603:10b6:8:311::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9520.5; Wed, 14 Jan
 2026 20:41:57 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83%4]) with mapi id 15.20.9520.003; Wed, 14 Jan 2026
 20:41:56 +0000
Date: Wed, 14 Jan 2026 21:41:52 +0100
To: grub-devel@gnu.org
Subject: GRUB 2.14 released
Message-ID: <aWf/kBwduwWenN+7@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::25) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|DS0PR10MB997648:EE_
X-MS-Office365-Filtering-Correlation-Id: fbf5cdf5-baf5-4db4-875a-08de53ad5b8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?MyeV6ugL2GITImAWjSazXrVa8m0yz6lKkXqczcr/SMCNBJ2amW4gOR4Yrg1j?=
 =?us-ascii?Q?xSX+JL2rcOlltFLk8Qyo/9ol+zre2L9fkdd1M5rXhMb2oM9XUijqFAMBWILx?=
 =?us-ascii?Q?JB5PJlHKfwZ1j7utSqirOnazvoC9Dox2+NbD1z1UCpP1OITics4QO9yMn+ak?=
 =?us-ascii?Q?4u98RsCvS7i3biB/8zce+Sh4mWbLEHTBppQhP4aPCzypWRZAJWLej3juP/+h?=
 =?us-ascii?Q?wlf/retpQRI/oxnDsvvnWjf8MNIkG4XFlb8m8jZy9RzmvI8SPowvjDyBUsdc?=
 =?us-ascii?Q?g6rUp+xFOnStCqAZprVBWI6YWmZ4gGtSVbnDRiuxxM72YC1/cViYdcfCsTbh?=
 =?us-ascii?Q?mfbPxptEcAjpwB0ViMs2x5B/VwZ5JRwkOqncYlcSYrZtVae8judDm35sqBuA?=
 =?us-ascii?Q?wr259ZmHwIriWJUsjIT6zomY35OsWJ2QESkmEXHJvt6U9CG2cnDvVaYaRUEj?=
 =?us-ascii?Q?6+JZZ/Hq9hGj6m4TUSMwZY3vYqDOXvi3zV7qVAIo8uZfWjDV/ib2YbjocFu7?=
 =?us-ascii?Q?3vfox1KJAEDsPuuHFTY2cHnmYIYm62xbsC6M+S6JIh8yo1YMCzQ2VldiK7yp?=
 =?us-ascii?Q?9CKBpEQVZJu4fJMbZkd0pYfVRy5rjJ7ReDlHGd7u89W+7gRTblF7kUOsEqY1?=
 =?us-ascii?Q?KPRlGC1RZ9AgDT1L1YpzTzUBHk/UabwY/M1C1pusc6mpRO0Sv+L3C6UJSoq2?=
 =?us-ascii?Q?HG5Q9BlYjt5QtPG19hChmtx6YaSNA3YfNo3nlr06PzVqNtVusGSVam6/wzX6?=
 =?us-ascii?Q?KBKTRhl5bKwwh28pNwp5XjXF9PsM4ldNa9fx1rOGM7FC+MYYIRZMKOh7RK/Q?=
 =?us-ascii?Q?HbhWwXQktjOFwu90y2WmizJiraX3NueLQroFM7/PPngHjcoRSJfvcp4l3xEI?=
 =?us-ascii?Q?bdF3E+9Xj5nK5+If4lz5dTKOXpclM9jgrV1JDtmZpqvAATR7hxV/usdXjFze?=
 =?us-ascii?Q?mEqEsn+46VR0yB1s+Rb1ZkUu/z/Oj3HrkGKliMyNb5dCWMV49fgEqF0bqW98?=
 =?us-ascii?Q?XIcTIVOP2V39RVg91ix09N7J7lhP/alOeAUG/AItmnxBbL0B6/dCK3l/Zkif?=
 =?us-ascii?Q?J2QnNYiP3KGj2oc/fxCuADvR47Wp81+EtTEiWxoUEzvbKtZW3NrXBHnpslfl?=
 =?us-ascii?Q?bAWXHWBnfNJXUTJ+TnetK2MR0tIsQR3UGc6U1UFcMvwkaIx82SQbq36PozrW?=
 =?us-ascii?Q?tX0QBNv67vwfFjU9F4uv78+IiBnCKj4pTa+CEFxXbXdtPO/kva7Q/Qz3ofwW?=
 =?us-ascii?Q?bgay9RReoCAgCUxFEbpVvKhMq8Da9CxMexElbenwt+Q4/Pkt5p5epQPA4bz9?=
 =?us-ascii?Q?FddhlpzkdtvuaSNyMwIzNXF/9j5WIgR3dOKdrorvw1+j2yw/Nxu6COHb2+Fa?=
 =?us-ascii?Q?3ohcmRHHnObO/kipKYp0GHh85qSOYdrzUxsUYxJd4RL2+NBY9tP70tBqhZMZ?=
 =?us-ascii?Q?xU4a9STHevsS+Jws7kMmXnflWrooPFYsfhTxV3NpVSRus/dhy+dRVG6VSWOT?=
 =?us-ascii?Q?n5i6jCZAW61Q0tNMScF0ffl08J5PBa7K8Za1v7uF/M2YxKHz/mhpm+bsDWub?=
 =?us-ascii?Q?5MoBGghlCo8Zi3zALE4yCD9IVU5npLxymObh3IYJ?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9MUodDfkjjglEd60L6c1+zRiS9o0CE+jdaMnKb8fTRh33hUAXbUHU0G+ZBXl?=
 =?us-ascii?Q?hSd1aMBYncPCjyjYJ8EO0CGtfONU4Fgk42v/pxo610yZoPiy5Fq0RVszmdlh?=
 =?us-ascii?Q?WvgAlyusRE0Oq4REq9iWoM/zcsfKfBXmnSAWgWfXDsX/5dhQ1t7Bk/qvR4Cj?=
 =?us-ascii?Q?X/BPpZN+WJNKvKeAfNbM8RYc8aQtqop7m0qayPqGt1hbL0/bXX0nRk7jtlbP?=
 =?us-ascii?Q?EuGnuPqx3q6QKkd5Sj+qNfR9ob/uR/c6YHIkwpvq8OHQIfEOk+7LwWXONhhr?=
 =?us-ascii?Q?LiFBHlUCVi4CsQkC6uegIlSIXD3GgDdPQM6qCjNZM8U6W6El/90c3g46TcCP?=
 =?us-ascii?Q?74nNmwQIUV8zCRddEWh/u49+xHD8uju/6hkG5YJspS6gZTssOQ5rQYVv9hUp?=
 =?us-ascii?Q?DXcJ8Q8aVgJmOyJixeHtNsWIav5KHcW5W5puc5NqQLoq4EBMfyRPn1hdSdLF?=
 =?us-ascii?Q?/7hPgSUeozgT2GjlihqFwV5j4NN9fUp6ykpBmZLy8iafnVDwFcVs+jmWW5pM?=
 =?us-ascii?Q?ku3+8oXOg6eFuobqRnMd7P+mTq1sLDLgUXMQApCetnwDNCH/WrlEwTemjP5e?=
 =?us-ascii?Q?jCB2LWroWrasMnWcPkeWAXGEqIF9Y0DsiGQgPx50tAKJuLmAa+D3wTJjcKl0?=
 =?us-ascii?Q?9lWnI8MccmkUxECUeB4bB/u1zrcQJSKJphwpcYygdDm40TLKoRIm5Amvarwr?=
 =?us-ascii?Q?GJx7ctAoR9Nvg9bs+bbvZCYjDcIX/WLhCwHIfOG2mUug37lPUf10LP7Y7lPe?=
 =?us-ascii?Q?zKTDdKpVBOIwWIRElqEjfwNXza4zztnlULfXluEQF8N3b1yFTS9tTIPvboSY?=
 =?us-ascii?Q?t/M4ch8ib5mOB2QIoNulsMzWDX0h3mGj0rH3s0bmgASuVCuWIEsKBEpyCNXp?=
 =?us-ascii?Q?TV2IuYzq3dDS0hLBJJ/JzYGg4hJ7BSp0lny8YRs1NYc6+uMOSwfVjgOVs4gj?=
 =?us-ascii?Q?BPMnfyoACt/9BAxhojpHsvvv/1E0W50wBEx1+uJ0hSrfAk5DXya4b8qNbGHP?=
 =?us-ascii?Q?iymoISa6gAB0Ix3WNWgLaDKFFduJBAQGZ3RTq5R4hRrYO7ZZ2fMKnSwUp9EJ?=
 =?us-ascii?Q?1rq562RCHbWbsM+sotZSHSDwpeT/3DN6YYXSTds1XnMqKl6OgwjE0ZohJ1xa?=
 =?us-ascii?Q?tO1dqNdz5gLf8l8128T9m9Wu5fZH0eQeogdvh84Zk2QVtAn4FJWDdoTS1G1/?=
 =?us-ascii?Q?bBihUf2Ff/hlEunIthTY0WSzG0oYNNOPv9wD5v2PaBTzshewydzcEQNjZwRU?=
 =?us-ascii?Q?wiXXZyYyG6213rsQGYc/Eu+KvK3CW0Wgf2dNR2nZNseD/zcQspOe6yBTx0cC?=
 =?us-ascii?Q?DJHOZK4+CvvijsRh6KFw+QECtFpX4stRP6PS/7xfxvK8nVZ5SwtI2ALLLXoB?=
 =?us-ascii?Q?lS7VHKQ0rcWyDolIt/QZfL/lt0St5DXx3GTASF2KA55KAEHCJAaA9lgaRVFM?=
 =?us-ascii?Q?C6obICue2u9QYicPnX6uyLT3wPTaNVPPXmWT8khU96jVPb8DMefvWjGUiCnq?=
 =?us-ascii?Q?LShPR7m63dTvX8DpvETM9z0Xfg4Ln07wBBPOUc4PW7511xNOA2VMxVmLUvDf?=
 =?us-ascii?Q?5qrPyiLFWBgCg1UveEefI2II8tN0i3iaCId5gy8dcaO5Bx45xW9B0U9KtoQO?=
 =?us-ascii?Q?rrEilAqPVapDJ02CFH9A91koMGVspyPYnOYLjzDvvv0sZNDo0topG7mkut6n?=
 =?us-ascii?Q?sbuw9wflQFKIfKLJRjPUIUkKfC8ShC0RXmM4an6uY3STR+9nNoxjY7JzMEWQ?=
 =?us-ascii?Q?Aa12HTaC4Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 08zt6GdXerynJckPOWkd3YveETpurpm0l5sGMdrY9oWOOXdsvyuGe3j8Rdi7QiIRupQfqO778E89NoOMTd+mm8tHaSahOJA3heumH25F89dvyuXtSF5aOvwv1G6wHNJcNbbP626kcXFVxslTv736J/E988uwnbO5wZndgUmPFaX59+ybVHtvQb6v154CCZTckXVsv+qB7KZCzl7IpHeouXHCzxXOImgJgY5Mx+NCjP1jTOrqk9Z1J4wLuB37XJhGtnzeSu5cpFJqMmODllqDZ0BdvuMu4asXiiqpa4WwFvgR84W5NsscVU5fanoQsIMhbCICq0ECQ1sK0Kt39O75EdCAp59eaqThMP+WCtjT6AfGPo2bSu6sBhx7lSwLTrmxzzw5NYHMkN6N28MugsZIdv1QG+tL1N53X2gs0ghFsplwl53PEHnKpF/aBKRtl5BhS0uwhPm+dFNbp7z8m9JCwWNMb8EHNicZ8tby+hB3rRRQNEZCVI557+4ZHA+9d6cNO+j3hjVoQkTqf7nnTCrhg9pJ+gd0y23Z68RDyW8tJ1uOOxwMPysX4qe9aLbx2exZgYlNbBHCR2ry48BKAqA98kIMHw8IZx1g+ZPgYLSXVEQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbf5cdf5-baf5-4db4-875a-08de53ad5b8b
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Jan 2026 20:41:56.6256 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L0eBJ5/wIBpHjbIG507GJ98wjMEkKcZIw0iiVtLGotmXDOa6nxRRC+JCYvoDcEiqoSj0deupso+K3Tx2Ey4g9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997648
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-14_06,2026-01-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2512120000
 definitions=main-2601140169
X-Proofpoint-GUID: fjBGKHqQdcR3CE6QitoWBbdA_10jK254
X-Authority-Analysis: v=2.4 cv=X7Bf6WTe c=1 sm=1 tr=0 ts=6967ff9b b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=vUbySO9Y5rIA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=mDV3o1hIAAAA:8
 a=LK_gDSMgkoFM9boPHVMA:9 a=CjuIK1q_8ugA:10 a=lgZHT_AgSG8A:10
 a=Un3ZYy9uxZ8A:10 a=Hm_hK9bJjEFQzoq5UoEA:9 a=FfaGCDsud1wA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTE0MDE2OSBTYWx0ZWRfXy6hfgJFO7TkB
 770sWzkFle4v7LE2J95pK8T2KO6NwwyHy+CVvYykpsBkNop951AQpAsLtC52Dpk2oi8SS90qKfJ
 6LIWtw8hX82Edl6k6jC12VCIQIOW4OBf2WuGuCjwM3/xAyUcYz/MoFOS+ckq234dsbVdDt0NMXL
 9lIcQf1m0yVjD9YpB9WRDx6HO6nqTampBYlb97QCSwH3v93Fpi8wWyVT9iDxjZi3Dh8RUXDX5OW
 pRZfacasmLj7t3IPvn0saBhqL/KCNMz3DO3cYARxBIFYuP3Kf2cMnY8BmjbB16fjjihtiSItRJC
 2Cj7xfzT2Fa413fMWtjnYpV/3Y7buMVrBSlMTuUseagHmN4sf0OXVa9XZrGnRBqBK+baCmEUmwy
 y5LTam+o5FlDTVFMl4UKiFniSBP6YDLkPno0adtAtwesK8hZEm7NRg3Ng6ceBfhqTwQJZyxigBI
 Z+jJSu1FI6t+7rYwGvQ==
X-Proofpoint-ORIG-GUID: fjBGKHqQdcR3CE6QitoWBbdA_10jK254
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alexander.burmashev@oracle.com,
 phcoder@gmail.com
Content-Type: multipart/mixed; boundary="===============6035206085442030609=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6035206085442030609==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2L/TyCUjBEoZS4wD"
Content-Disposition: inline

--2L/TyCUjBEoZS4wD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

GRUB maintainers are proud to announce GRUB 2.14 that has been just released.
You can find list of new features and major fixes since release 2.12 in the
NEWS file.

We would like to thank all the people who have contributed to the project.

The tarball is available at https://ftp.gnu.org/gnu/grub/grub-2.14.tar.xz
and its signature at https://ftp.gnu.org/gnu/grub/grub-2.14.tar.xz.sig

Release is signed with the following fingerprint:
  BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166

It's also available as a signed grub-2.14 tag in official git repository.

If you do not have xz support alternatively you may consider file
https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz and its signature at
https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz.sig

If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi
flavors) it is available under https://ftp.gnu.org/gnu/grub/grub-2.14-for-windows.zip
and its signature at https://ftp.gnu.org/gnu/grub/grub-2.14-for-windows.zip.sig

The GRUB documentation has been also updated and is available at
https://www.gnu.org/software/grub/grub-documentation.html

Daniel

--2L/TyCUjBEoZS4wD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvlwjIJrN2s6yDbCijIGJ8ZiMIWYFAmln/5AACgkQjIGJ8ZiM
IWY69w//Tl7PfBlUJDQsmQBGJ0biwLQlw4gF5b05+IcybSWJ/TGG4f97pqinaIE7
SWLVpnvGlJIXxkipHN8FghQpA9eRCloDpwagmflXQTqod347RWt7S1yLU3MddOAJ
MRwIrS7K2YRyk3dpA4DD2T9nC7T0GMKA9aF5+AjAF8ATTmHWAQGg6R1vOb3KYg/H
v0XKNlZ8pRe83m1YsJY1QLrj5ceZ3AdWZWJrna/P2xYa9GLa0SlONrlk/lwQ3CD9
KHVwOvEXv6R6eC0XIb2gE4IIPP37LHhjhLHs9wNqQtRjg/WnVX2IbJtWDKFjFarH
vXFRGCjyNRxNw0kqHelTjp1ND2da6dweCk62xjqXOXoqmKwgS/O7ddweM8YcEcB2
XEP4KZUuJNo4PrRB1GVxxTdz7XmtJ5lazFXtQwgRYTuxfxZhm+b21KUWOudaySnN
2K54AxTkxdA4XwZLaLjnRItRv5CUxH9CPcIpbpKkjGS8bDzUXnqDaZVaJ1HQDSq5
zWB45JBHj/zOjr4Gjgr2DZvR2iyypIdB9DeXBwjV6zyMggoqqG1OqlkFZ0Dw4Oum
TyMcgD8RypzeVpr1g3HWXsK60MU9xVgz0j81L1sXJmwhuc8PW5UPoWCFUCIH9E+B
mktN7yLgb28Oa8DIQNSp4pwKuLZQlyQCVCmG7nj9reNv1i7sZMM=
=R3pA
-----END PGP SIGNATURE-----

--2L/TyCUjBEoZS4wD--


--===============6035206085442030609==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6035206085442030609==--

