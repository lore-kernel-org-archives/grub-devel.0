Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9BCC4C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwW-0004lB-St; Tue, 18 Feb 2025 13:03:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwN-00049x-5W
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:29 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwL-00058F-5R
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:26 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMa0v001535
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=erEk1At7hvscP+BkHe
 fErXMm9sS9c2RZIEvuH1U8RJU=; b=WJn0j5MlICYXk6Pf7C+2UVyGfWfhKwBUED
 psQ1T64fTYSSW9iWqIszukzt13iNf+UehMo2cNavgzNToenRXclTuxXFSiGNDhkU
 GC9OSfAj10bC6SUFC461QCFXC9HmDmzAc3Exc+ysX22B2MUljpTpxRiFEvVPTUmW
 Ku/NQ0WBJgMaXlOHh085CGpDZ8nbgBWJnZLBBbVdJWPc9dxJZstRJjmBEu3GJAZ7
 JV2XPVMXkz6SqYBPWYp+hYEDEWmWNTC24f0lrHnsw9ltOKSk5RA4oFHhLiXzbZrG
 WlU3HIPnrK36ae0ANXSy4Yx5O/6KxmTUh6YTfvCSlzCJlYvq43Ug==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tkft77am-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:22 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGt8P2030488
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:21 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2049.outbound.protection.outlook.com [104.47.58.49])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95wsm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fSUgKvL+N85JaQOrOxO+1fbltMpyVFWrPlgUW6b/HSfHxFCIByuYv8H4LQBoQXXZhqVAvfnGfSe/aeHKVjzXEuoqfz73jCwS7k66f9yeJ/9MKDiY9h5sj0mw6naUIdhXHPJWWEP7mINWhliP3MBcOBfeLp9/or1KniIqlEdc2R3PPqMuJZzre33Q3Ku1rFEvACKJxM7zCJk3X7g+hqNue7jQOPKivW0Icia21dRq6riXxqIOizo/3QHn3gP6wUFsDj3L3kXBfIIkWyJ6CuvO/jJalNNLz3r/Xb/+/l8FXXrk5ShxsknaejdU8RotgZbX9pTM0G96f8VDENcn6oAFBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=erEk1At7hvscP+BkHefErXMm9sS9c2RZIEvuH1U8RJU=;
 b=JAOd05MKUoMqnGL+YkmsQadQvJjt+CvDPmcArtZeiLODbqxm6OsI0YJCcbxybCHW/4Bi/mvWBnN6WwZotXjo7LRQ0pKgfaYssuKOUW1gMNHWlCbq7d0Z7j+fobe+2KXqTtfSNXJnu+QUJ49lNCF1AFBGhJa/XiY9HQQutr8pU8uOIxeVjBpLR4r3M4esGriktyZ75Nf1n0rmIAaJvAAs0KzfSPjJkFUymH4LFv/AksbLQUW92qg5Cr3OQxgiDuONjSrLENl2eT4CAFMW10H+zL3iaEoHkFsFoH9jOBZ9dpWF68T5eJ75xrUrTdm+4xw+yHAG1KDU28UybEpvN2T/QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=erEk1At7hvscP+BkHefErXMm9sS9c2RZIEvuH1U8RJU=;
 b=snZncgz2QLy1TnwfXRFaoq7Zk/rRLdyQns2W+v3GakxQEhoUkScoz6ZQ5MJXs5Aij1uak2Nw6XAczwFHLYT/UPYz2NMdOcAkQLZXyPcODpL+bq0JU/+md3VtsT9KdHtiC4pkqHSLDcf4zr2IeJhBS1ObDxL8x/+HacpIBx7NVhQ=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:18 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:18 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 35/73] kern/dl: Check for the SHF_INFO_LINK flag in
 grub_dl_relocate_symbols()
Date: Tue, 18 Feb 2025 19:00:41 +0100
Message-Id: <20250218180119.16617-35-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::13) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 43220c84-16ea-47f4-5b62-08dd504685e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?1A/f1rcO6/Ta9qCuxtpGVFbvq39kf5oBxRGb+UTedvNEIuoObnFxWLd7dejq?=
 =?us-ascii?Q?oRG220mEEX5U3CnaAcMj98FnoABwCxSmYw60wZRQbW8VFz9wGzWszG/LTbHY?=
 =?us-ascii?Q?G/tlJdYGPl305tKSzrxfY3W/sh5YP1r9WpIw+ZG957ZT4ROYJ3DNSR6p3+ih?=
 =?us-ascii?Q?psYYL8JTtNJ+ZaUQV3oOAiAJEiFKlHOGvnWxmXWsM/cShYR101zjHbGwcuOz?=
 =?us-ascii?Q?zU5JnAGU/Ehp9KRp6QBXw8lOy5n/Hfjgr55sJ/YWCP+pCU4ijruTQzqnEwbl?=
 =?us-ascii?Q?PDpjsufQ39lC+xDWAnrpmcmrbuTIyrneUwV/pNcaVGhKY9/jnCsX7H+Zcbs9?=
 =?us-ascii?Q?rTdlcsV3P5xRWOgjH/42ShLx15q5ZzPwD2fUlQwKUuRD1bMHMFEQQvzGipKs?=
 =?us-ascii?Q?4FjBLCXxuiSoihTZj3Qz/hObqoGcVHnlcQkgaNlQW28amoUOOckgV65lMghF?=
 =?us-ascii?Q?8EX+D1ticqBTYdIj8ZFVMdS6RsIf5Hzh7brPwI5/zQhHyBMCpsJEaNSJDVF+?=
 =?us-ascii?Q?X632i7/fZ7isfRYCwel9ChMOquL7gxl1evIoL49o3AQkQcm/j9RX+7O/NejA?=
 =?us-ascii?Q?qUMyiUoG9LLFiSmMO8a+gBl1i0f8lJB3K0dt/Xlv6WbwWH5R+W9QWca+MePY?=
 =?us-ascii?Q?UWO/bEkj7gGft4WChx8f5mjaE+8cgPtcxtrCXRhgWiwneaxNTun9KF0W9nzM?=
 =?us-ascii?Q?KxHelDCwLeGgnJV/Sd6a8i7UcPC3wGvkxSlnQvH/ZYy3tVsoPrBoak0vTv2a?=
 =?us-ascii?Q?UkAttKIPsKuL9vj8qeQu83/CsE6h14+bGX748Ut2CJ7D5UZO7SVwMLq6Y5ho?=
 =?us-ascii?Q?BzShZHcacwtMzuOAzc0ZsxsAJR4WhwojABttL47TB8uZ060pkPeeChfQWUIV?=
 =?us-ascii?Q?GWBI9quTxIOdzxBMa69g/mbOOKal7HxLz/kRXPG1ZCIOsX8QdLZKob87HTsz?=
 =?us-ascii?Q?c8BHfB4QkoXU5AIK06p1kXq58OvFAa/NgPnfTw9pMgsMr6Rnciq3F54t8AWw?=
 =?us-ascii?Q?hD4tW7vewCPZBDeqkxHRHSFxpWywH2vOVRAUyeCps2otPvQJRRSMEeFny6hD?=
 =?us-ascii?Q?/v1oNsmgI8J5hylqvAhSDgTJtJOWF3s7P+SB1UmhElOp7tVuJGvg9b3KcWHp?=
 =?us-ascii?Q?8rg+hD6VUygty1r2Mtm2wXuvPvWzsBsa9odsVSdd0zhk7EDIRkUtPTRPuLbb?=
 =?us-ascii?Q?b5vnq7+OmsFjBJ/5SepuAOS4MJY7hRcEBeyAbto/Ytt6mAkGKs8ZyXskqnha?=
 =?us-ascii?Q?tw0sGqxGrQ2ZEvNpdNYrjXcFWVvP8gwCWkQf9SHn631n1P1IEIAGcHVH09e9?=
 =?us-ascii?Q?az/miXwHzDIu/mGvm4xzzVUBzPYAUfpsHFzZvjVrE6avVA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?a3YpqV07uP2bIuAX+roAcxp5yhRj5R6knYmgUF9UB1lFiok2oarSN/84iko6?=
 =?us-ascii?Q?q7cARmS7jZA5qcoMvdU0IoyCvv710/8xnXqRDV+r0+12vsPomHDzvtQQHVRq?=
 =?us-ascii?Q?hqoVOsW6VTQAsZT13lxgXtsRAv2z7rB7xw3tQOUhLwAhV4C0tiCN1K0tT8sE?=
 =?us-ascii?Q?YNJDRVQAAljC2E1xjzGz6vrsDxl2CL+czefwJY+Yxw1fFp0PXG0GJHGhCLFt?=
 =?us-ascii?Q?2plmGFxBE5I5wfvuQ0VqHKjPWWVk+URbLL61/5YGUvrrvteMYjzB3nANcENq?=
 =?us-ascii?Q?9PR1XdYqQ85hDgSA2CXWjqwpFbviZ9gG3MtuOZ2BESaAn/D4awY9mDjrJSww?=
 =?us-ascii?Q?ZI9M16dRta+4twvOWrxvwRi6/UIoUp6mZYnX607PIHAVk0eW1SaLc8GDXqt/?=
 =?us-ascii?Q?BIi0P/L8wc5o0BL9LikhXpqBs8z2sU8svq+nGZ1UfbWK8I9BYgeyVW42TdUi?=
 =?us-ascii?Q?UmcwjXzI8fXRxHCFx4q8HuRE1WmE9xCgT97B38yJRec69Vi/HPTLu8LyRxYH?=
 =?us-ascii?Q?3zJJNMIHyMKzjgZsflmwpFgnj1/wBPH6oTxrUP+c7f5jSu7RGvJvFaK0r7zc?=
 =?us-ascii?Q?ca6fKld0fXWvz4/u280u7SIYfRpU4MVNBpFk4RnC+gYLvPvgsJqO35BKa1y+?=
 =?us-ascii?Q?DRgXaJeJKRCFV4YMzm3kZXVaBdzW4BLNCsgwZxZ0jkZptH4xtw0G2lQ+V43z?=
 =?us-ascii?Q?8SiN8W3ayo/Mf0VvymYtrcfJlWiz+NjEX+0jofrmhQNKY00ixF+4TBO/FGJ2?=
 =?us-ascii?Q?pSLlRY9qQVjeJIgJSJeLBZZ54xkHdeW+K12SSVv04LDpYr93ct4FYUxV8P7h?=
 =?us-ascii?Q?pRkZ//LRdcPRXK2V9hkrQ9ASCtayuxRcUZEf+6AmJJv1cVFlXu7zIAuPWh2x?=
 =?us-ascii?Q?b06qxHLvc4dXdazjLvCEdVhkdT7RlA5csSKQ1rBuaaEd0s7kxopqwlwjvAzb?=
 =?us-ascii?Q?mqgVutPIXwF3qdlYvmZmumt3PzpMOJW4B+lcenNuHMYuCra6TwIOgFjlIYKk?=
 =?us-ascii?Q?Dc1a2+jMm39aV29TApTUOLFg3I3SqBkWL9g2Ur6FQPjEJXk4w6UZavDMwodd?=
 =?us-ascii?Q?uKG8WA+RgoVvADsyd2oCUApDyWPgZDmkFtxmrYjwfUyc2u1koiBS5ocKew/4?=
 =?us-ascii?Q?FP8KEK1DXhMkk4c54fvI4tc6/C/7F94NsRZWwNwdxO7KNnMCQA5vGE62OUvX?=
 =?us-ascii?Q?3Fwj/+XULE/4SDmw+N2mkjtGPoEFzdIoPQPCh+kYDtqVcMLZJ0+6xPUPseDs?=
 =?us-ascii?Q?3l3zZUHuM/1UvM1vbK9/uw5JVdZCLgvLj4U2Y2sc6Bv0G/3dcZ+KWOs9IDnd?=
 =?us-ascii?Q?9Tc4o+a6yb6LzqJX9dqMrrp07xjYO62QMh8c+APBUsZHL+7TTS/hMGAn+Gce?=
 =?us-ascii?Q?zGkcRRYX9JH0zXYoiv6WQpY1txsYwu2EcmF2T1TFxpkYj99tQg1Ge84D0I+4?=
 =?us-ascii?Q?GnF1dXk8otL2sp9+TPYNTPKK/kmxCX1+VQ5Ff9g7y4BvSI/JiU5OeKARZ2/T?=
 =?us-ascii?Q?stnwc79+uhluvG7Yqr3zqe7XzKRjMxb8te6UJMTgMRnqS57uIqhxVN8jxr6j?=
 =?us-ascii?Q?NSjFZYfIjIvsKq6c3j6DfXnCXeyOwjH47RzAc/6B3AGz6ngu3vwcLJ+6TV+a?=
 =?us-ascii?Q?nw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: gnKG57y+QsQ1omTHLD/MYuUFTmALZOqVvdH+Zmh4B9Pez2+I0ZAirTw898Op+D9bBJAbHMeP54QCC8YNwTP4qDrrIlgXPXfAUaSgv/K0zv5DHLX37ynFbcL3pEYdLHOkbav+tDPIuF3/jaJZdQ+ygux9Z+uLwyraNgpvhWuDnioHTmXTc/O8NkgOXke+yLN3NkSMjT6/UUzFlZUfqfmgwbLrG14hBQL4fmGm+VtwW/b+3ClRbprS4oXSpORAbjewR2HIi6cfV4Yo1GHxirvM4cCL/TSZ30lU3QOERtf/3T9kXgzMh5Y3n7aNdHYgwsjZR/n605UqVRCeqsFf5qi9TsMaGH03bFIkMp3J5ILpigu0vGC0yt8w+uzjWl8Ik4xE1/aa8nyEi9RsZxpQ8mrE3YuOKPOSMeF/6yJTzC50ZcW9tMK/bW6/HPLSwM1KhUd5snM7XlhPxE16qQO2fYEqkGnV97FMN9my2Do1RJbrTc5IPczRyVS/4tXiedXkv+kPzTq/xi6EiDdHENARM6jLzGv3euHa8jSp5GrRY8+Q5h1o6wEHp20iGR6ds12k0dIjUIbpEZ/Xwl72QFnzkkM9U5aTZnpyWZISZkAvOlNmGqI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43220c84-16ea-47f4-5b62-08dd504685e7
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:18.1704 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3crNTU8/jL2JfIHK3gQ6uraLb42FX8xAtLesznk5Ctb5oJGlNSihimM2y1NM2rnmZiofvDLEcz00idpSBudN/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: EoRvU1oegMAwAK67jig7yN03-5Vi1Rlg
X-Proofpoint-GUID: EoRvU1oegMAwAK67jig7yN03-5Vi1Rlg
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZ3J1Yl9kbF9yZWxvY2F0ZV9zeW1ib2xzKCkg
aXRlcmF0ZXMgdGhyb3VnaCB0aGUgc2VjdGlvbnMgaW4KYW4gRUxGIGxvb2tpbmcgZm9yIHJlbG9j
YXRpb24gc2VjdGlvbnMuIEFjY29yZGluZyB0byB0aGUgc3BlYyBbMV0KdGhlIFNIRl9JTkZPX0xJ
TksgZmxhZyBzaG91bGQgYmUgc2V0IGlmIHRoZSBzaF9pbmZvIGZpZWxkIGlzIG1lYW50CnRvIGJl
IGEgc2VjdGlvbiBpbmRleC4KClsxXSBodHRwczovL3JlZnNwZWNzLmxpbnV4YmFzZS5vcmcvZWxm
L2dhYmk0Ky9jaDQuc2hlYWRlci5odG1sCgpSZXBvcnRlZC1ieTogQiBIb3JuIDxiQGhvcm4udWs+
ClNpZ25lZC1vZmYtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9kbC5jIHwg
MyArKysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUva2Vybi9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwppbmRleCBhY2M2Y2NhZDYuLmRl
OGMzYWE4ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYworKysgYi9ncnViLWNvcmUv
a2Vybi9kbC5jCkBAIC02MjMsNiArNjIzLDkgQEAgZ3J1Yl9kbF9yZWxvY2F0ZV9zeW1ib2xzIChn
cnViX2RsX3QgbW9kLCB2b2lkICplaGRyKQogCWdydWJfZGxfc2VnbWVudF90IHNlZzsKIAlncnVi
X2Vycl90IGVycjsKIAorCWlmICghKHMtPnNoX2ZsYWdzICYgU0hGX0lORk9fTElOSykpCisJICBj
b250aW51ZTsKKwogCS8qIEZpbmQgdGhlIHRhcmdldCBzZWdtZW50LiAgKi8KIAlmb3IgKHNlZyA9
IG1vZC0+c2VnbWVudDsgc2VnOyBzZWcgPSBzZWctPm5leHQpCiAJICBpZiAoc2VnLT5zZWN0aW9u
ID09IHMtPnNoX2luZm8pCi0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
