Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58DCFC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxJ-0007j5-LP; Tue, 18 Feb 2025 13:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwq-0005o3-R4
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:56 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwo-0005Au-Q0
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:56 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMcgY014034
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=qN0cKDpV6lkg4hrnrO
 HS0CgSuBBOrHOStCiGO+unZf4=; b=GLHLnNGJL4nOdVGctKqANgw7ws4KAXvvAG
 Dph3yiUWH/RP0tv6S1wuTF/HY7/F09EoEdxWohxf76keTJ/rFj/TEU8Ypc/+FZe5
 5l2aan0UeoXb/dsV+VACM41oV+mOi8XYx5hfh1NoXWkFfoQtFVnX4vSmzFOUSCqH
 hjvsiCbLAol5sNh20vv2VmThQBvBRsTkGcH7lKXobql1OMcY4XIXQ00bPV0GKECw
 a6urZ/DPLW6fAGxQ9vypcnUqrX/dltPcTNSjLKvcq2CPISSX/USahQfB8LqjN7ih
 zl4keVOF7kH7Bc2FH39WEJK0g3gdKsH0elcwEn/b1mrbjUb1qLxw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5su-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:43 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHgKV6024959
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:42 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2045.outbound.protection.outlook.com [104.47.58.45])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cmpw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k2oLJfft8EW/CsHMRbEmeTXSSGf5Gbak4ErZOevRaB+2hVhDNwLn1gXdbjKCGPM9uXyWIqBshFEUXn0d/3qP9kEIcN/XlF/midQP4gYnddiQJrZaQXwG16gcbeq3CVxcxtqfvNad0yp+TP0UP4Z3xp/fYthRexJ8eQTN51pcofIjOwx+WfelF4a47/a1nnvRtppnk3LkMbwpdL99kyiewYWs9TdfE4jI87Z2wm1PVHieZ3hhao1XM0MHjMMkAFtXDQIUpXCjpbI0QVkPIe2I9pGPm/3pGmqz3j4gbsK9e8UglQlJMYyA2YQuVczVuLBeJUMl1DwAIjtBz6sKiwkWuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qN0cKDpV6lkg4hrnrOHS0CgSuBBOrHOStCiGO+unZf4=;
 b=F5U6ECJuGSv33ZgWtOuzVP9vEhJyUGhQX1C5nrwvcppV6s42/KCHFCBnEaWJQRHD4U5QPa2ucHBG+ulf63DlghJl6PKhRHMDIv8vxpoEISfMZRN1x1+kkcqkuxfmI4BAmjd7Mag5Z5QBnszTdF4wtstKvdRLb16E3Ab6OJbpNdT+pCH/WSzZNC6SuktE+9e2Ct1jDmY2iSEdGPm/vxL/A8HTZOhKhAu0gV+vgQvFKxn2/ZvKhsf9//BnwHndj5wHVwopyCZqe/gxli+svUcRikF9PEGsIXfliBokkB6RTULE3vOMcSL3bsSqRpH1hjTfWauroUz0YYv5CQV04WKvuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qN0cKDpV6lkg4hrnrOHS0CgSuBBOrHOStCiGO+unZf4=;
 b=rBpAh+onq2hrW7aEpyvgYDWWsHdPMWF1rX0YIjlzq+6UlpDkxbGW2zEd2Rzt03yu4oBSrp/kLUJcl9+RNT+rHuolJzZUEEYh9K8hhxNoKlHWzCgn55UOM9D66io+fB7hDRWMNJCep7En8DE2s8+5qirsUb54DtuuXhkhiEOOc4w=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:40 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:38 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 41/73] gettext: Integer overflow leads to heap OOB
 write or read
Date: Tue, 18 Feb 2025 19:00:47 +0100
Message-Id: <20250218180119.16617-41-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::8) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 16cacf93-f45a-4502-bc07-08dd504691d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?jcvq9B7xO/yr4MD4hL6B4ggmzIyPBySUbeSd5/4CNuGPqklHeWLZ/lfgz3rj?=
 =?us-ascii?Q?dE7mM/TypFrN3mErIPmS8IvZyc68SWzFfnYduHR93IrrsiDIeASRUj3AO2nd?=
 =?us-ascii?Q?TXgFroqEwQsxbf6aRdrXpC/vUe70x6KZD1c7nNZJygtm3di8e7lwBSbluSvD?=
 =?us-ascii?Q?gToCXgdv/9B2SldkJSc0O99Kep41suckXaatojUZV5LrbypahFKN+xD5ZZL4?=
 =?us-ascii?Q?J+shwQBa7YKTNfkJW7IhQDzTJsgZfOllxApVzqXSLqZnDqoYwZ6UTr7RgUDz?=
 =?us-ascii?Q?28Jmxkm4pcURPtIcqjLy4/VgsZ51JY6Myh/EfRKRunz0ACT/0SoxjvoPCWqn?=
 =?us-ascii?Q?JTel6h3g4b08lAAPUP6ZGNuWe9Vc93du6gcGzvMfTU0BgitXhKkgwg2I4LHA?=
 =?us-ascii?Q?I2QqBVktC1tJdBtRRTZan4nB3yTslLAHD6QBa/Yxsda1D3/SxGrAN0lFHzTx?=
 =?us-ascii?Q?OOxzPf53ZsvHGDuvz+A8/Pn9f5pCmPTgujTG35G4mPQa2kwu31IGeDE48DQg?=
 =?us-ascii?Q?QMuBzr/znbUosp5dBKSk1qZ0aJBtcZCqfCKouEOaKZQcXZ81D8FowcviLPak?=
 =?us-ascii?Q?VHVgcvxH9FZ8WkMJ+GeBEl3wmevYKDK8zQgGwj34/sgG7godvKQVMO+PBNyv?=
 =?us-ascii?Q?TbBb/TThwf/DByGXPa6oA6iqlrK9OP+MItFF02ENu9/NXR2JKauTeWH4BbCa?=
 =?us-ascii?Q?wix4MZcVVtonBH8SvDLZxe5lphS0IoBj0PoYmHlgMGCp4j5VRbdjuPyS22wf?=
 =?us-ascii?Q?REC2t0bzm3XaOEMmAbvKuvzyKbtDwnclqY3r18e2l2BaynvolLnqwt2isMJ0?=
 =?us-ascii?Q?gGBdyERlCeWVGMPtugsgFuba8IstMHfJwZiUlhKUaHj3dT2M0b/r3UbsNlqK?=
 =?us-ascii?Q?D+4+ce5E9cy1D/Ea8vDbod+rr/b0vPgAhTd3eNCZRV4qpz0Em95I9772sZNv?=
 =?us-ascii?Q?zspTXtBZp2oQ+CEEpG0x1zNUtg2+aRdfnUSLR16+kGgkXK4+SavjfmPx4kGX?=
 =?us-ascii?Q?4ywB0wLFyNQ8f98y/cIHgfcpbp71DtBD0ohXm1msseHKT111/oeN4Ovzh1wP?=
 =?us-ascii?Q?wSm8BDg2ufx9pPPp+0zxBUCLSLpfaN4KWPs1f0C64LsTd1L7mjDIKkDjvxYP?=
 =?us-ascii?Q?2QEhOZNSvZdvJuLtWoVw894icLvTsVyck+xstHiRs5zwGN2yM5AQOCXPenCv?=
 =?us-ascii?Q?csiCB4yqOUXvGPwDSjbu1bSaoSwb7HZBPHFmjCgeV/dML7YS5Z8E223o66Dq?=
 =?us-ascii?Q?3ZI4N7rXIOPTmz4IuVoXaB73ieal+Dg3rZilkMWShk1c9pN8jlRb3fk3YCDB?=
 =?us-ascii?Q?tlbOGwPjplcbGQ81DYyjL84Nax8a391tbWWR8wod74Lh4hAxB6mvibjP8ubh?=
 =?us-ascii?Q?AJWtKOOLWRCj91aOndur8IHc0Ywg?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CiAIWLqExgMTu1kEtBzykfdU1En/Ch7QzD7drCiE8pBpctqpk2eFb8FSOx08?=
 =?us-ascii?Q?JkVqRDMp9duUPVV79Nytb/j7sy98hbDni3mqbrBkMZIIWG9j9ijaH2bBM6iP?=
 =?us-ascii?Q?bbMazNPKFxO9XFGySt7oPIgU2o0cDmRa+g7e0qDZR+LsOlpFz/plvzFOQDxu?=
 =?us-ascii?Q?BqBLhA+ybHziizJI8o1ojOk1yFNMd5g0695iU+/b55S9dTZ6EhocCIqPKuOj?=
 =?us-ascii?Q?MxKKnfp/GAY3hFIhQAVOfwFieNHpf2r4kxvKmVmtpBguh/y4dtwpISbCifov?=
 =?us-ascii?Q?wIfinIpz0TKCccrU8DHx4cgdvb/w32e/mL7BuOeGRm6vxkuZnwQHRgbriqGF?=
 =?us-ascii?Q?2a+lkTIbr2NwZS/2+39r8bRec6OFZ6g7dGd1PVC1x+acDSaXIl0gxbuhp4Lu?=
 =?us-ascii?Q?NwZMx2fdGjyLMtVOK2NrKVp2eJkS51Dy0nlvTX8qbXKSSupwoN2wy1cFWmtA?=
 =?us-ascii?Q?pSKJp20Yd0F9mmPS3Bt1TYQ1V5C+u9Hb+v4ZSx/mdKGzzqLJnlWuCO+6ioy/?=
 =?us-ascii?Q?ve+P6ai/6C6wrK8g/HjYMzF9MHr/ZdDhhRRbeV6wvFfV30gC7OZ7MwM6odvo?=
 =?us-ascii?Q?b9Es1LmAUnQ37e6aaplf4/3W7xrdLBCgJ5b97vTYBFjf3EUS1ohhFPH+5z8/?=
 =?us-ascii?Q?asfDxe8R8ouk/FwozENioZsoWyGVhSpViTlNNBxsGosKjmQmgSbQFEB076C2?=
 =?us-ascii?Q?nyUs0ZtJPGMhQK3Rsvg/6Z5IiuG8bYLaEEL9HhW6ukIsnosmVcu2JtxqFgWT?=
 =?us-ascii?Q?5PLGu3hF4nnI0WuYoshRWT+DKfvISri7bozEoZEZUH3GvvcRnVEXisaaSPqx?=
 =?us-ascii?Q?oYfb9rhWJtlVShrP70LZj66Tf3Gd85PhHu7njjX9PW396dXUKdwGPffVvG+E?=
 =?us-ascii?Q?jT8aDJyt+zJy4jpTK+/0IZHpCS6ArT8CJpZeo/rU4WhCzEaQSjQPKPjZEs2x?=
 =?us-ascii?Q?gLoUkR91Afnh+wtydmLzjtJVGLI0FhWyKfJAqZcF4+hz6K/Sc4wX77+K/Rw+?=
 =?us-ascii?Q?f/xvyiAdeB/ENwal9EULlefhZGBuzrt8yKD6ko/xJf7F2Msl0AwhJoIunxua?=
 =?us-ascii?Q?zIA8N6POR8etUCZ6xqmm4YjtqvPFuCkoZpwehPhkDbHqvrCzz6dJUqWx9pds?=
 =?us-ascii?Q?eXVYgHgQa6+u9JqGXEHSXtTt86cX9fQMbsje1LNhIZBD2ZbQpOiBOgyxdVzF?=
 =?us-ascii?Q?ugsXGdIyH6ZZRp0qk25iZrX9XJamOYs3iHI6OuIuYvbvXmwTP4VkWUq+Mg1W?=
 =?us-ascii?Q?xZ3yBKcd+K4IHJN+JmjH939pvujL6UtwLSB2glJuAvhuv6EuHfIkE5h4mAAa?=
 =?us-ascii?Q?jqPjPoo6/cjADMVlKqU3YJSZ1aQe105FpnZTPxcHnrQjMFUqat3t+mOE+rfU?=
 =?us-ascii?Q?uLfduEsF6h1Jmr+BY7xKN18wo2UkGjxLeVOdM3KsA8nC0ThQz5nMEj88Sq8I?=
 =?us-ascii?Q?tUGkpQyvNVWmVK69TO+7qeiqSz3pCVscGH9E0T2Gk1XyfL5FX5sWppsZMpdD?=
 =?us-ascii?Q?oFSB1XHzcem70NKuEN6iKEqDPoVBx/LXabVULjyMKMw4LTKcmwDdj8qFo8S1?=
 =?us-ascii?Q?Fz+FR5az8hNwnHwCbOwCoepRwYNUjHQVhnYd7hgu4oQPvYsbA1KKf9SXcVzx?=
 =?us-ascii?Q?Gg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: q1z3nlJHpZHW8anyPkqZO8nnbCpGkJBjoZy9or5f/7JSsVv5gZfjBGkon2qNjgalTRjYzD6+h5HOw1tUGbYorqTqyGRqSLxhYLiqSpes3WW8PUdBqXuV7f5xnorYuVOWoWazCIR5wvSJeI9sFPQRhB03nDOS17brrzeCu6nFBkP6V8RXSkahKav5iWtCPVJGVN+cMqM5gioloA0R0HsCL4SM+H+JiEcjYTSjvt/ufQfHmtOGIzrwXiK1SVzSqlONiwYPWQTvBzL0FAiqLdPW51T6YVpQ5CjHyDTZJrMy8OP8Qrnjqp7r++a8FXRpCwVotF8LjmywaSEa6ORj3kUf/hRmBXvh8XrbQ/rJ5kKXRg1jAdeZOtBszqwXVKaxgt6ospYPan8yb4k3ZAPt63mv2ELZnwjqSxnIe0UBDgBT7xXmEfPNYqoEOBGH2HvkZWom0CzNGdOVQnNIGw1xk9rkN1Wo7EPTDLBaCJYvc2ci1eqsqvzESD0PhHZIwIAMoi1uUKvnsvAHGwS28q2T7sFLYHl+lRyAY0YJG70fy1MUnXNMYmtU7R2Crg52YZKXapK5fB9jKR5gFnOwXaj6C/SyAL1BidHR3GVkeZ2qTY94Rew=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16cacf93-f45a-4502-bc07-08dd504691d0
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:38.3419 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2LMOyC9+9Qk82uLduX/WR65kAD9E2M6Ubmej+GpgFPsRNDxpDDzqfIPAw7xEflJsgky7C+NYG0YSlR5e7laGoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: xdW5ePSSXN4GIjsl6Bb0k5Rcg41baJdG
X-Proofpoint-ORIG-GUID: xdW5ePSSXN4GIjsl6Bb0k5Rcg41baJdG
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpDYWxjdWxhdGlvbiBv
ZiBjdHgtPmdydWJfZ2V0dGV4dF9tc2dfbGlzdCBzaXplIGluIGdydWJfbW9maWxlX29wZW4oKSBt
YXkKb3ZlcmZsb3cgbGVhZGluZyB0byBzdWJzZXF1ZW50IE9PQiB3cml0ZSBvciByZWFkLiBUaGlz
IHBhdGNoIGZpeGVzIHRoZQppc3N1ZSBieSByZXBsYWNpbmcgZ3J1Yl96YWxsb2MoKSBhbmQgZXhw
bGljaXQgbXVsdGlwbGljYXRpb24gd2l0aApncnViX2NhbGxvYygpIHdoaWNoIGRvZXMgdGhlIHNh
bWUgdGhpbmcgaW4gc2FmZSBtYW5uZXIuCgpGaXhlczogQ1ZFLTIwMjQtNDU3NzYKClJlcG9ydGVk
LWJ5OiBOaWxzIExhbmdpdXMgPG5pbHNAbGFuZ2l1cy5kZT4KU2lnbmVkLW9mZi1ieTogTGlkb25n
IENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTogQWxlYyBCcm93biA8YWxlYy5y
LmJyb3duQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2dldHRleHQvZ2V0dGV4dC5jIHwgNCAr
Ky0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9nZXR0ZXh0L2dldHRleHQuYyBiL2dydWItY29yZS9nZXR0ZXh0
L2dldHRleHQuYwppbmRleCBlNGY0ZjhlZTYuLjYzYmIxYWI3MyAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2dldHRleHQvZ2V0dGV4dC5jCisrKyBiL2dydWItY29yZS9nZXR0ZXh0L2dldHRleHQuYwpA
QCAtMzIzLDggKzMyMyw4IEBAIGdydWJfbW9maWxlX29wZW4gKHN0cnVjdCBncnViX2dldHRleHRf
Y29udGV4dCAqY3R4LAogICBmb3IgKGN0eC0+Z3J1Yl9nZXR0ZXh0X21heF9sb2cgPSAwOyBjdHgt
PmdydWJfZ2V0dGV4dF9tYXggPj4gY3R4LT5ncnViX2dldHRleHRfbWF4X2xvZzsKICAgICAgICBj
dHgtPmdydWJfZ2V0dGV4dF9tYXhfbG9nKyspOwogCi0gIGN0eC0+Z3J1Yl9nZXR0ZXh0X21zZ19s
aXN0ID0gZ3J1Yl96YWxsb2MgKGN0eC0+Z3J1Yl9nZXR0ZXh0X21heAotCQkJCQkgICAgKiBzaXpl
b2YgKGN0eC0+Z3J1Yl9nZXR0ZXh0X21zZ19saXN0WzBdKSk7CisgIGN0eC0+Z3J1Yl9nZXR0ZXh0
X21zZ19saXN0ID0gZ3J1Yl9jYWxsb2MgKGN0eC0+Z3J1Yl9nZXR0ZXh0X21heCwKKwkJCQkJICAg
IHNpemVvZiAoY3R4LT5ncnViX2dldHRleHRfbXNnX2xpc3RbMF0pKTsKICAgaWYgKCFjdHgtPmdy
dWJfZ2V0dGV4dF9tc2dfbGlzdCkKICAgICB7CiAgICAgICBncnViX2ZpbGVfY2xvc2UgKGZkKTsK
LS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
