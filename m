Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5554C021B0
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvA-0000Hz-U3; Tue, 18 Feb 2025 13:02:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRv7-000073-Fr
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:10 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRv5-0004uv-5T
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:08 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMdiF031437
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=9ERydDIbRxgf4W4cNt
 bgFVbDTrtAaUZlnUQsn+HfGY8=; b=EH4O1ln6y9lbGxMRAGG/l58VqVmoPwVhiy
 39BA1+ISf2rjI0udv9kSbcuYXwwY/sVaISRsJ7Ftl7Hy/oROcikvLF3/0xHSu52O
 BDF1rnEKEtFJzDOveyTuhgTKr8lm5vCs+y9Y7Q3gzafUlGQWcytsxXy1HvowC/Pq
 akF8OJ87/JfCQfWiAXuOYQCNe/OjjnbRy6zBr4E/ymQCnJIL7/i0O4lOBMtHeTKQ
 YdLGquK1vTCqU4PeO11zpKtKpnem8q2PBDAkxSd1veq2dP3i4zkWPRcD6C+QvSPr
 IiB29ssDz6AKJUA2bbZdD9eZO9eFKaTPRm6jORAiDkcVCQjFy5sA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6uku-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:05 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGkVWF024801
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:04 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2043.outbound.protection.outlook.com [104.47.70.43])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cjew-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dw8FGPewhnUF9tva8DR/X2Ivn6Z9j5+RmIUaX4xWmL5xOTzcsHQjJIpaCjqOS8Tkf172dtuPBaG5Fvi11v+d1VLwyBOwSOj7EWf5ATsTYXfHOS6jQGRhUUFDclKQ1UdlbOKmXNTKG8upyv41yeFZND4VQWK7j1oW62tNBjgLsEvAIDvLiV53zf271iXhvLBtu4RgNUhYG5KACrSTZLDhoULKYObq3hMPX1q90vHtUJXTgrK7dQ19ed+A+ZvGS7izn3h3gVX/rJl9OK2Lh+GA0Mfaz8VzA9FGT27yqF/roFNKI6tFlKuOCEO27Qfj9QxDzsnVqWuiIrM0L4EhU6v6KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ERydDIbRxgf4W4cNtbgFVbDTrtAaUZlnUQsn+HfGY8=;
 b=miQjVGLbF6LJeo8LvGqf+cLO7idIE6S/JH+wO0ZyusniEFIhqZUHyVaVc9li+TvEpj4JsSPMg5ulowDtgYR5KrnWxPgXFmcsD/ehA4ajfDSxZc7v0bxceDiBJd+rSvXV8d1v+W5ARIqzrGKufFD/7aUD7ufkBUcaKLFKfzV4gNw4NprpJNBiZ8E/4h9CbwmIIql0lMi5DCesw93TmdxmGzwwAvCuXnRZROSS60f0YRxr/VQNZYy89+wYycfuYbdeqr5ByQ2Eq9MeiZNfYVX65UicZrfbhEF3c5foOzfQ9IUTLrsktu4ruFtFeqInteGLMZY0dipn2jqWneb/snxLeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ERydDIbRxgf4W4cNtbgFVbDTrtAaUZlnUQsn+HfGY8=;
 b=vg7GhrATNh3Jq8T5I/eG5y/NINC0R78UbHBff2/l4OgqnabQFKkpc6NgIUelQLlDOhigbnzpJCPkrjpCi63tduYNoneNmzWI1FvZz6PqCGXfOUGxPKMxz2wihjnxEVa1aGdqWTcKcxsDc5U5r5hbejRbFpEZocSyGBErLkGvs88=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:01 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:01 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 12/73] fs/jfs: Use full 40 bits offset and address
 for a data extent
Date: Tue, 18 Feb 2025 19:00:18 +0100
Message-Id: <20250218180119.16617-12-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0029.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::29) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: c1edd55d-8c7d-4009-a005-08dd50465842
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ID/vS3gzqZ/jZVrMhpofu41ZAcMCBxZEZn6wA0+5yCIDp7Lc88F8TRxo7Yrw?=
 =?us-ascii?Q?qsv2FRWcnXFnZjnveqXSsDGYOxm44NulijktDXi3hgwsQZ98WBNc304Bwylo?=
 =?us-ascii?Q?4zZ8Zwaq8N2nPnHEl1xmIkDbwSxN0INE24DxHap144BTYTyuNFk/YUVfzl/i?=
 =?us-ascii?Q?OObWShLcQiUrtfYmInDEN1xAHL956cJPrpkD+CejqmpU38iMApvBiwVyhCku?=
 =?us-ascii?Q?TP15IZ/GmqYHiiTboIaDJv1XX+JzVMKlxil1ZPISIoTMFsxsG1seT0RxT1gp?=
 =?us-ascii?Q?AplQNzSi5uEWUcuxCiEgmeATU8DqIBeSfYL81qMuHr6sR50MsnAArp7sA+qp?=
 =?us-ascii?Q?h/uIF88v45t9/cnIEKHQAne3JbeVtG9gNAHQFJhwHokRHQrEdbP6/ELkZOHp?=
 =?us-ascii?Q?12hIc0Fixi7hQqxRN2VILlZ5uAmzV8cnmkg4Ywte+hD3cNOfrr2HZdbFSguF?=
 =?us-ascii?Q?jLmG00MyZbsDV00jlC0g6w81PKZ/gwyfeXkdYuKFkkdEdhP3AuAjpf5kc7ED?=
 =?us-ascii?Q?B0ZseoPyH11FT7TKcaNpF5sR7oNpFuGK1yL/aKo9YhMMPfoIIo3zIuey57Z0?=
 =?us-ascii?Q?REkpWq2zYhCDtCAdAYfrvv+h6/f0SiUrjinL8ao0coZ2+6beEsKeceTe/bpO?=
 =?us-ascii?Q?nyOa/dkdg/nzMIVFm+LWfeMFwsYBVUbLufFQea1C6B25LgNiNyoudzgL+ACT?=
 =?us-ascii?Q?ZfNfQhbsovZQN2ToTX4Wf6DWIOfBV1wtkHKr9mntkf9eaAHf5sK2aSBswJgj?=
 =?us-ascii?Q?b2AFCzPoP6JqGtCcIlVSrk7IJZVvM7KwDB+EEdpGqi1hU3GaUFY1pYAC8M+A?=
 =?us-ascii?Q?0yFqw9dco/jrb9jttUIuhSN44qeha/oha05gWS24YFS7gbdq871MToAa149Q?=
 =?us-ascii?Q?xne0Kylr9tDrrG1dGYr3B4v94LT2iNCmIij1KsPaYfOJj6B5wV7BqIrIaWJo?=
 =?us-ascii?Q?+TwB+O9d4IKaNhW3zjyQfZxNk9vO0OGr9wco8fJWXdj1FaYsD4a6dxosfcY2?=
 =?us-ascii?Q?R+2A528z4DlQbEvGh7YTjXh3CCGqa0jrmyPfBdckExabX5nBp2QOqNwTBCjm?=
 =?us-ascii?Q?JAtvk8mOiBTyfE2xcw91Omar9jNlkCLmVw+MCYJH1HpzU6WGrIeclsXUyBPj?=
 =?us-ascii?Q?3N4bHQUMbt2hH7Vd6Z5sbjRmyXhshGqSqqoo2nIWI59EniOk4NiSDLiv0fdX?=
 =?us-ascii?Q?0Cuk52ex1HGtTX0pjVntz2vhZmrPw9C6LwHERWG5AvZd1OOe0DaPg2LDO/Wq?=
 =?us-ascii?Q?gbAjsP+1MKRy/T2/U9kv5bJxgNba6zc9BU1XapISlamdDCUj05ePj+k690cz?=
 =?us-ascii?Q?MZe5E0mLtvZC9b901vbHbEljUdsohOrvTeQOwxeMgxoVEA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?trx/EqR3JDCCzJS6Nygu6Mtgt7YNTQbwMHeN5InyyhvLD/b1uzbN1hT69hN6?=
 =?us-ascii?Q?pbQrB6Hw8zO854jKkl8WfDQSuyNu2FaidDf6lL+Lzszbs0wcVdmTchJMwzkU?=
 =?us-ascii?Q?8dUzuFkJemIaYybCh2PXihiU6EmL7DT5tEaGuwna0E6osCo7Yl/rWNsDjpgu?=
 =?us-ascii?Q?TngfRPEDhNUwuIltwguNCa6PYUzC7Ptklz1HaO3bTDqDO7UCOAEObM2nBj1W?=
 =?us-ascii?Q?rBoWOpTjD+psAVeSKfKrKYW32yeF0sv8Sp5bYt7rnxeTOgCPtj5AWI3hH9Sl?=
 =?us-ascii?Q?3pwXlkB8VYE12hCkKmDf3jQQC1EVGjnaxv9CYkyCwRng8ConrSQqVPXmXWf7?=
 =?us-ascii?Q?Y9k/bp7mz+qdrFasSEH4nFJ5XPwICp6xqiDmZBcVQKCXpRzEEYaUQ274oq0d?=
 =?us-ascii?Q?7zEW6KWCHQSbL44z29Ehy4SYo4AhnN9M3U6nkDhfA1b6IWXdsB6dz2nrgILJ?=
 =?us-ascii?Q?TqeGyX60fD1bEfLmuSCNmHTstkqW1Onw3mjcUEU5VOtTkgZ8OMnRj6JVqnDE?=
 =?us-ascii?Q?Ws+6ipb3tNkYXl/Okmo1FsAMzWBJvFp31EEtz3vW4wv00EoFsE+585I8DBK6?=
 =?us-ascii?Q?OHatfRu65HxV/WQDiXc7D9FPhDrHSMoJVeOBZcH3J/bnbek/poGoAfYEm/WS?=
 =?us-ascii?Q?6faXwLQa8DENmSOSEFeo/G6hTQWq1bHcghoQ44K+JBa1krRo7vJBoYlUU6DF?=
 =?us-ascii?Q?6q2xulARwvW/+eDjSnBEiQzOCTWjdzCQmqHNwNe0EEJo0sMXLoolHo/zHlAx?=
 =?us-ascii?Q?wenMMcUBlZ/K9RJiMS5CLUA8xiZpEBnA8emXha6iXplAKpTHS4teFhXBbjKp?=
 =?us-ascii?Q?/0tZswHNX6TkVzwvjoKo5z7SGI17rOzWXMD6KWG3TXekdSJ8qMea9tEk2whY?=
 =?us-ascii?Q?ZtZ6uWTHHyptYHK4P+T0zGFA4M99HDRisIq8Dq+HXwuC9as03vWd41NAXury?=
 =?us-ascii?Q?RtXvuySENJc8nc6SvqSBaj+rbM870WoTQ5o78lWg16GFdf7NkZVuV0ntRS/2?=
 =?us-ascii?Q?D3HzXuM18nByVu1L+UeBxIO9IrWHZ3jVEV28EmHIktrEfi47Ld0S1sTTBeqh?=
 =?us-ascii?Q?spW+6WG5wttGFUqfYqb58xJRv4Cnrn5SaTTtPiJNOVenqtWuNSW17yH/on1t?=
 =?us-ascii?Q?vwSGVpD8dy8EhTo64DuJcQGbOUUMGeSoSJjGS9/jXZ6i+lIfwI8+AJPHDkq6?=
 =?us-ascii?Q?toa5YAjWt1CBbcN7OMmBc38aE+2RfQU2y2c9JIQ1/SiyLhM22tu/b35BY8o9?=
 =?us-ascii?Q?YMlL1lStokyvWvd9P3F001qsm1kWwCybzsBMu/Bf4oaOE63rYRIOAiMFGKDO?=
 =?us-ascii?Q?vlrIOjXar9AxOMbRHd0w5cQgOODUf4m5kiPREbMYnmWggBqQYOrvN3BD34Nf?=
 =?us-ascii?Q?dpNMcrA42Y5lZuttSGSZxFfNt3OncPnkiFevU9PP+74qNmVGDqB+xjrVncS9?=
 =?us-ascii?Q?pBafSqKj0CyD0WL4sb2BOLSYR+0Y5C4n4bO3jrZzMFfKNwypT48u1IyLQ6LX?=
 =?us-ascii?Q?wuydVA1EkMSiFAdVSFgGIYV5m3HVW3+9fg/oi3OK18LvLk16rbRzCH38kAr8?=
 =?us-ascii?Q?qmM/VoG8o/jrLiCY1PtVpvTmXQguzWx/97HTpfFMu9cIsfDTJsjGMM4vG6GC?=
 =?us-ascii?Q?rQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: rUGzmv46RHjd4cMf7Lzzp95yLjD9W5G5+AH7B+vxDtTXATo5Pv0skZinJ0D/MhrIFA08/M7FDi2VNXg6qQCzUbdkMRJ6jJHUEBFB/mTEsH3ZdPFhv9WrHoZq5DizoA28+dj5op/pT+QfCKaU10m2FxVWl41NjrHvrfSvSC1tyPtcSDE8YYwUchkvqz1HcVBYLFRz7TPqv7Jqw+cbftVCrQFNRjAY+Ct/3CPA0wtlOI6goPBwnJxVRh3VSKUNUobRrRocT4hx99OJ3zqvcE7/dvPE4AOrnZiWfP39wjjegji+gjpX24eGI3BFgvTmcbsQv8KLdsbzmFHC9iEZsPmxe+eu/Bl3D17v5Z8cL+e5V8x+1SYGDw/J+cU+evuqJ+Sisn+RnCHzeOosRzEFqnAnbY1hZXBHiCUlL1+aD4gewvruw+gnNBwwdwyEsQKbNZtWa2gRfm9gxuXGELsBDL8yU0tVlLwe5fXRVzzqj0Hqrl9V44Ntb3lCxT73b6N6FNXXbND1kxBULtSwFGMF255CwR0sj4oF7GPCJoIPkOm8Rp5sHueh4OH5kM6lZrwazx/nblKeUNAQO20M/iRHbK30H1Ul7ZD3Ah+tMzZDMbXfPjo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1edd55d-8c7d-4009-a005-08dd50465842
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:01.6273 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0NuWFKUx85QkdjQ9oTnSrdKliXmVlQXt2sxr/yrc+Qv2wnvcVdZ0SslHZpVL7U6VoZnQ1U8hzBSGqtYWFW3cOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: RV01ifYfDYFanw68h3v4_tGDCFbuRiI5
X-Proofpoint-GUID: RV01ifYfDYFanw68h3v4_tGDCFbuRiI5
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpBbiBleHRlbnQncyBs
b2dpY2FsIG9mZnNldCBhbmQgYWRkcmVzcyBhcmUgcmVwcmVzZW50ZWQgYXMgYSA0MC1iaXQgdmFs
dWUKc3BsaXQgaW50byB0d28gcGFydHM6IHRoZSBtb3N0IHNpZ25pZmljYW50IDggYml0cyBhbmQg
dGhlIGxlYXN0CnNpZ25pZmljYW50IDMyIGJpdHMuIEN1cnJlbnRseSB0aGUgSkZTIGNvZGUgdXNl
cyBvbmx5IHRoZSBsZWFzdApzaWduaWZpY2FudCAzMiBiaXRzIHZhbHVlIGZvciBvZmZzZXRzIGFu
ZCBhZGRyZXNzZXMgYXNzdW1pbmcgdGhlIGRhdGEKc2l6ZSB3aWxsIG5ldmVyIGV4Y2VlZCB0aGUg
MzItYml0IHJhbmdlLiBUaGlzIGFwcHJvYWNoIGlnbm9yZXMgdGhlIG1vc3QKc2lnbmlmaWNhbnQg
OCBiaXRzIHBvdGVudGlhbGx5IGxlYWRpbmcgdG8gaW5jb3JyZWN0IG9mZnNldHMgYW5kCmFkZHJl
c3NlcyBmb3IgbGFyZ2VyIHZhbHVlcy4gVGhlIHBhdGNoIGZpeGVzIGl0IGJ5IGluY29ycG9yYXRp
bmcgdGhlCm1vc3Qgc2lnbmlmaWNhbnQgOCBiaXRzIGludG8gdGhlIGNhbGN1bGF0aW9uIHRvIGdl
dCB0aGUgZnVsbCA0MC1iaXRzCnZhbHVlIGZvciBvZmZzZXRzIGFuZCBhZGRyZXNzZXMuCgpodHRw
czovL2pmcy5zb3VyY2Vmb3JnZS5uZXQvcHJvamVjdC9wdWIvamZzbGF5b3V0LnBkZgoKICAib2Zm
MSxvZmYyIGlzIGEgNDAtYml0IGZpZWxkLCBjb250YWluaW5nIHRoZSBsb2dpY2FsIG9mZnNldCBv
ZiB0aGUgZmlyc3QKICAgYmxvY2sgaW4gdGhlIGV4dGVudC4KICAgLi4uCiAgIGFkZHIxLGFkZHIy
IGlzIGEgNDAtYml0IGZpZWxkLCBjb250YWluaW5nIHRoZSBhZGRyZXNzIG9mIHRoZSBleHRlbnQu
IgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+ClJl
dmlld2VkLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KUmV2aWV3ZWQt
Ynk6IFJvc3MgUGhpbGlwc29uIDxyb3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tPgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUv
ZnMvamZzLmMgfCA0MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLQog
MSBmaWxlIGNoYW5nZWQsIDI5IGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9mcy9qZnMuYyBiL2dydWItY29yZS9mcy9qZnMuYwppbmRleCA3YTY4
ZmNiZTMuLjMwMjZkNWEwYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2pmcy5jCisrKyBiL2dy
dWItY29yZS9mcy9qZnMuYwpAQCAtMjY1LDYgKzI2NSwyMCBAQCBzdGF0aWMgZ3J1Yl9kbF90IG15
X21vZDsKIAwKIHN0YXRpYyBncnViX2Vycl90IGdydWJfamZzX2xvb2t1cF9zeW1saW5rIChzdHJ1
Y3QgZ3J1Yl9qZnNfZGF0YSAqZGF0YSwgZ3J1Yl91aW50MzJfdCBpbm8pOwogCisvKgorICogQW4g
ZXh0ZW50J3Mgb2Zmc2V0LCBwaHlzaWNhbCBhbmQgbG9naWNhbCwgaXMgcmVwcmVzZW50ZWQgYXMg
YSA0MC1iaXQgdmFsdWUuCisgKiBUaGlzIDQwLWJpdCB2YWx1ZSBpcyBzcGxpdCBpbnRvIHR3byBw
YXJ0czoKKyAqICAgLSBvZmZzZXQxOiB0aGUgbW9zdCBzaWduZmljYW50IDggYml0cyBvZiB0aGUg
b2Zmc2V0LAorICogICAtIG9mZnNldDI6IHRoZSBsZWFzdCBzaWduaWZpY2FudCAzMiBiaXRzIG9m
IHRoZSBvZmZzZXQuCisgKgorICogVGhpcyBmdW5jdGlvbiBjYWxjdWxhdGVzIGFuZCByZXR1cm5z
IHRoZSA2NC1iaXQgb2Zmc2V0IG9mIGFuIGV4dGVudC4KKyAqLworc3RhdGljIGdydWJfdWludDY0
X3QKK2dldF9leHRfb2Zmc2V0IChncnViX3VpbnQ4X3Qgb2Zmc2V0MSwgZ3J1Yl91aW50MzJfdCBv
ZmZzZXQyKQoreworICByZXR1cm4gKCgoZ3J1Yl91aW50NjRfdCkgb2Zmc2V0MSA8PCAzMikgfCBn
cnViX2xlX3RvX2NwdTMyIChvZmZzZXQyKSk7Cit9CisKIHN0YXRpYyBncnViX2ludDY0X3QKIGdl
dGJsayAoc3RydWN0IGdydWJfamZzX3RyZWVoZWFkICp0cmVlaGVhZCwKIAlzdHJ1Y3QgZ3J1Yl9q
ZnNfdHJlZV9leHRlbnQgKmV4dGVudHMsCkBAIC0yNzQsMjIgKzI4OCwyNSBAQCBnZXRibGsgKHN0
cnVjdCBncnViX2pmc190cmVlaGVhZCAqdHJlZWhlYWQsCiB7CiAgIGludCBmb3VuZCA9IC0xOwog
ICBpbnQgaTsKKyAgZ3J1Yl91aW50NjRfdCBleHRfb2Zmc2V0LCBleHRfYmxrOwogCiAgIGZvciAo
aSA9IDA7IGkgPCBncnViX2xlX3RvX2NwdTE2ICh0cmVlaGVhZC0+Y291bnQpIC0gMiAmJgogCSAg
ICAgIGkgPCBtYXhfZXh0ZW50czsgaSsrKQogICAgIHsKKyAgICAgIGV4dF9vZmZzZXQgPSBnZXRf
ZXh0X29mZnNldCAoZXh0ZW50c1tpXS5vZmZzZXQxLCBleHRlbnRzW2ldLm9mZnNldDIpOworICAg
ICAgZXh0X2JsayA9IGdldF9leHRfb2Zmc2V0IChleHRlbnRzW2ldLmV4dGVudC5ibGsxLCBleHRl
bnRzW2ldLmV4dGVudC5ibGsyKTsKKwogICAgICAgaWYgKHRyZWVoZWFkLT5mbGFncyAmIEdSVUJf
SkZTX1RSRUVfTEVBRikKIAl7CiAJICAvKiBSZWFkIHRoZSBsZWFmbm9kZS4gICovCi0JICBpZiAo
Z3J1Yl9sZV90b19jcHUzMiAoZXh0ZW50c1tpXS5vZmZzZXQyKSA8PSBibGsKKwkgIGlmIChleHRf
b2Zmc2V0IDw9IGJsawogCSAgICAgICYmICgoZ3J1Yl9sZV90b19jcHUxNiAoZXh0ZW50c1tpXS5l
eHRlbnQubGVuZ3RoKSkKIAkJICArIChleHRlbnRzW2ldLmV4dGVudC5sZW5ndGgyIDw8IDE2KQot
CQkgICsgZ3J1Yl9sZV90b19jcHUzMiAoZXh0ZW50c1tpXS5vZmZzZXQyKSkgPiBibGspCi0JICAg
IHJldHVybiAoYmxrIC0gZ3J1Yl9sZV90b19jcHUzMiAoZXh0ZW50c1tpXS5vZmZzZXQyKQotCQkg
ICAgKyBncnViX2xlX3RvX2NwdTMyIChleHRlbnRzW2ldLmV4dGVudC5ibGsyKSk7CisJCSAgKyBl
eHRfb2Zmc2V0KSA+IGJsaykKKwkgICAgcmV0dXJuIChibGsgLSBleHRfb2Zmc2V0ICsgZXh0X2Js
ayk7CiAJfQogICAgICAgZWxzZQotCWlmIChibGsgPj0gZ3J1Yl9sZV90b19jcHUzMiAoZXh0ZW50
c1tpXS5vZmZzZXQyKSkKKwlpZiAoYmxrID49IGV4dF9vZmZzZXQpCiAJICBmb3VuZCA9IGk7CiAg
ICAgfQogCkBAIC0zMDcsMTAgKzMyNCw5IEBAIGdldGJsayAoc3RydWN0IGdydWJfamZzX3RyZWVo
ZWFkICp0cmVlaGVhZCwKIAlyZXR1cm4gLTE7CiAKICAgICAgIGlmICghZ3J1Yl9kaXNrX3JlYWQg
KGRhdGEtPmRpc2ssCi0JCQkgICAoKGdydWJfZGlza19hZGRyX3QpIGdydWJfbGVfdG9fY3B1MzIg
KGV4dGVudHNbZm91bmRdLmV4dGVudC5ibGsyKSkKLQkJCSAgIDw8IChncnViX2xlX3RvX2NwdTE2
IChkYXRhLT5zYmxvY2subG9nMl9ibGtzeikKLQkJCSAgICAgICAtIEdSVUJfRElTS19TRUNUT1Jf
QklUUyksIDAsCi0JCQkgICBzaXplb2YgKCp0cmVlKSwgKGNoYXIgKikgdHJlZSkpCisJCQkgICAo
Z3J1Yl9kaXNrX2FkZHJfdCkgZXh0X2JsaworCQkJICAgPDwgKGdydWJfbGVfdG9fY3B1MTYgKGRh
dGEtPnNibG9jay5sb2cyX2Jsa3N6KSAtIEdSVUJfRElTS19TRUNUT1JfQklUUyksCisJCQkgICAw
LCBzaXplb2YgKCp0cmVlKSwgKGNoYXIgKikgdHJlZSkpCiAJewogCSAgaWYgKGdydWJfbWVtY21w
ICgmdHJlZS0+dHJlZWhlYWQsIHRyZWVoZWFkLCBzaXplb2YgKHN0cnVjdCBncnViX2pmc190cmVl
aGVhZCkpIHx8CiAJICAgICAgZ3J1Yl9tZW1jbXAgKCZ0cmVlLT5leHRlbnRzLCBleHRlbnRzLCAy
NTQgKiBzaXplb2YgKHN0cnVjdCBncnViX2pmc190cmVlX2V4dGVudCkpKQpAQCAtMzYxLDcgKzM3
Nyw3IEBAIGdydWJfamZzX3JlYWRfaW5vZGUgKHN0cnVjdCBncnViX2pmc19kYXRhICpkYXRhLCBn
cnViX3VpbnQzMl90IGlubywKIAkJICAgICAgc2l6ZW9mIChpYWdfaW5vZGVzKSwgJmlhZ19pbm9k
ZXMpKQogICAgIHJldHVybiBncnViX2Vycm5vOwogCi0gIGlub2JsayA9IGdydWJfbGVfdG9fY3B1
MzIgKGlhZ19pbm9kZXNbaW5vZXh0XS5ibGsyKTsKKyAgaW5vYmxrID0gZ2V0X2V4dF9vZmZzZXQg
KGlhZ19pbm9kZXNbaW5vZXh0XS5ibGsxLCBpYWdfaW5vZGVzW2lub2V4dF0uYmxrMik7CiAgIGlu
b2JsayA8PD0gKGdydWJfbGVfdG9fY3B1MTYgKGRhdGEtPnNibG9jay5sb2cyX2Jsa3N6KQogCSAg
ICAgIC0gR1JVQl9ESVNLX1NFQ1RPUl9CSVRTKTsKICAgaW5vYmxrICs9IGlub251bTsKQEAgLTQ5
MCw3ICs1MDYsOCBAQCBncnViX2pmc19vcGVuZGlyIChzdHJ1Y3QgZ3J1Yl9qZnNfZGF0YSAqZGF0
YSwgc3RydWN0IGdydWJfamZzX2lub2RlICppbm9kZSkKICAgICAgIHJldHVybiAwOwogICAgIH0K
IAotICBibGsgPSBncnViX2xlX3RvX2NwdTMyIChkZVtpbm9kZS0+ZGlyLmhlYWRlci5zb3J0ZWRb
MF1dLmV4LmJsazIpOworICBibGsgPSBnZXRfZXh0X29mZnNldCAoZGVbaW5vZGUtPmRpci5oZWFk
ZXIuc29ydGVkWzBdXS5leC5ibGsxLAorCQkgICAgICBkZVtpbm9kZS0+ZGlyLmhlYWRlci5zb3J0
ZWRbMF1dLmV4LmJsazIpOwogICBibGsgPDw9IChncnViX2xlX3RvX2NwdTE2IChkYXRhLT5zYmxv
Y2subG9nMl9ibGtzeikgLSBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpOwogCiAgIC8qIFJlYWQgaW4g
dGhlIG5vZGVzIHVudGlsIHdlIGFyZSBvbiB0aGUgbGVhZiBub2RlIGxldmVsLiAgKi8KQEAgLTUw
OCw3ICs1MjUsNyBAQCBncnViX2pmc19vcGVuZGlyIChzdHJ1Y3QgZ3J1Yl9qZnNfZGF0YSAqZGF0
YSwgc3RydWN0IGdydWJfamZzX2lub2RlICppbm9kZSkKIAogICAgICAgZGUgPSAoc3RydWN0IGdy
dWJfamZzX2ludGVybmFsX2RpcmVudCAqKSBkaXJvLT5kaXJwYWdlLT5kaXJlbnQ7CiAgICAgICBp
bmRleCA9IGRpcm8tPmRpcnBhZ2UtPnNvcnRlZFtkaXJvLT5kaXJwYWdlLT5oZWFkZXIuc2luZGV4
ICogMzJdOwotICAgICAgYmxrID0gKGdydWJfbGVfdG9fY3B1MzIgKGRlW2luZGV4XS5leC5ibGsy
KQorICAgICAgYmxrID0gKGdldF9leHRfb2Zmc2V0IChkZVtpbmRleF0uZXguYmxrMSwgZGVbaW5k
ZXhdLmV4LmJsazIpCiAJICAgICA8PCAoZ3J1Yl9sZV90b19jcHUxNiAoZGF0YS0+c2Jsb2NrLmxv
ZzJfYmxrc3opCiAJCSAtIEdSVUJfRElTS19TRUNUT1JfQklUUykpOwogICAgIH0gd2hpbGUgKCEo
ZGlyby0+ZGlycGFnZS0+aGVhZGVyLmZsYWdzICYgR1JVQl9KRlNfVFJFRV9MRUFGKSk7Ci0tIAoy
LjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
