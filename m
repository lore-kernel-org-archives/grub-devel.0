Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6B8EC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvn-00024J-Ci; Tue, 18 Feb 2025 13:02:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvj-0001wA-Rx
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:48 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvi-00051Q-2b
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:47 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMV7t004577
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=98rVN+qvEhMtSZF2nd
 8o2UnGazY6aJpGpIGwVFn+tok=; b=g0IUshOkjPPWs7y0HtP1ZKjrxtqv6OhoSZ
 e1YcKrZxNHuT5Jt6e6/Tfb3/b5WOmppdPnGKdKIvYhl2te5h11kAItLD66lrjQrQ
 w/x0M+5coa9Gb55XPRPZHlpeQQB0+iQ5HGhGWzETYIuS7zWK0FOcZrWkwy66+JrP
 UIHjMxREU0wtbopp/ZAq3ZsgNwwzwF4ujmPIo4YTemYwlbLNioof/rZDE09cbCif
 e47IkJN+iPJVOPpc3FD1W2FRe+fwe6J6pkYLVrND8FvTMwmK+NZWNv7FjxjEL2v0
 DZ37fThQHGI5ZJeuk63syHQHa65Y7H5EEjUh2G1HPzfgHWAnvpUg==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjybyg38-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:44 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHJNg1034483
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:43 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2041.outbound.protection.outlook.com [104.47.55.41])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9ca9v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=doLWlY3pPPEUjkJGqdMoG4ELyCYzAwy1CyGS5/rJGMfeYNfSTCwIdxZ+VYx5AE4j2rD/1z1vbKIHFtMn4RRptwCiF9NTlIUMnw5u3i/2DAqzSnBknqcdGCKCEALoEkRtb4ci9+ZsPcaRR5fdQrhjAr7g5Ub/P2qY2BEN0iCQns3sQ4g/VJ8cLGobG0oy6rTTtVm7algHhU13IAYpvdWaDozIvaB0psgJHnJn0dUtXH05T3jGFb3yWP2sla1qRPy6VSUiVYgM8DwWGd0rsJJMj6Qe9CGiBjjwsJndNOqgBpXIULAMvIO9jilRY3WdIQgODTvmQtACNmKQP03Z/J8g5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=98rVN+qvEhMtSZF2nd8o2UnGazY6aJpGpIGwVFn+tok=;
 b=Lnamh4JN129lj/ZAP5n98e6BitQ15ZSlydiZcPXhU5li/ezSFuOCfO/nfFk2g3EDy7RdWfYL4S1fAyVVBSfvcI585w/ZKM2P09B64fIOMGxjq9RkDfg3bCl5tS8e5wuyeYC6EycANt8TWSWEi12mjtc1ChAP8Nq2XoULQ2wNC0x0xaFBUCg0v6k4fNAG1+Tz0XsHA36vzy/sw24heaznjDz/sk2uXR9RwQXVkYIqRlo3z4NyEt2GM6qo9eoHw8deDJrj4gAsAuX4Olt8OXrB8GH6l4gNAdVg+d4qIlKVeZwD/ZxH/5y+3pbJWepnOGXmFXbpGVHIeW+VXDlW/lPSgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=98rVN+qvEhMtSZF2nd8o2UnGazY6aJpGpIGwVFn+tok=;
 b=R8ZV+1+OkIf/5wYyJplxNyCQfy3FUf76hqAlxmCgfhFQX/PKCxXkmxM/kQJl+5Opf48fX4mOJoiaMDLQgI2AZ50sBrTTeR98/GG6mnfA1y9hjs74wrQo6o4RR++NKDJJohNfHDjz738jAiGNj9Yp7TsVtPjluAWfUDIIEO5v5IY=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:02:41 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:41 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 24/73] disk/loopback: Reference tracking for the
 loopback
Date: Tue, 18 Feb 2025 19:00:30 +0100
Message-Id: <20250218180119.16617-24-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0017.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::17) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 7de9fe75-5886-4e77-7f54-08dd50466fcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?fkPsSnIc4DxceF7puCs2meZEMXWJytcwya/L+TGSKon6Gu20uvCNYHWvLqPv?=
 =?us-ascii?Q?DgPVHT/iHuhbGKELu9HglKplP0U6dwUk8OBzu6vgXhAJr9AuWjX5wJdxukm3?=
 =?us-ascii?Q?TWje8iVAzAqoowfq2mfxFUnf69U83/m/wsRFfj3goWk+dWst7NYY85Brm2lp?=
 =?us-ascii?Q?TDiScdaTl+2bFQB1ADOPG5YWaQNZnaGMFVXEJ71CzpWfm/g15bujG7h3AAkm?=
 =?us-ascii?Q?yZ0/bsFz1/BdHovv0VBoSiXjtV7ZzUT4xb/qGDeJygG1PbH4lFflgPHCzmEF?=
 =?us-ascii?Q?ok+Cts3dQ5AH4rxHFAX/MjGp2omciQ6qzvvyVn/SsNbtQfCxb5aoaMhYT1ao?=
 =?us-ascii?Q?10Nx5ffpnppAqIXE5f3x06jIyET1nrfgDaYT/73xHREK/p50I3YNb3ZZrWNj?=
 =?us-ascii?Q?XcEkUwMw3IXXKEe7L06/ZvI7QXeEnRMwhZvE2qw57bFQTkvN1KLbO0W1Ibt+?=
 =?us-ascii?Q?l6g5FY+ONkNHGG6FD7dyNkXPejkSP7Uiau7yW5EEhZi+UDrHUwaHBBTHPUD3?=
 =?us-ascii?Q?qbyb67WH/TLu5+OwAOLtw9iHrrhIFaqtkUyDZaj8nQptBOr/A3i1WwdHctNr?=
 =?us-ascii?Q?poNJX+gB453/IuEhs2DuIrpsUbtg2FvWyIvPA/zPXOiiJqmoDqhCgpF8q0Sg?=
 =?us-ascii?Q?KcohIhVp+TWnSmeKpQrBHIAYeMMnXe8vEM45s/lxFOe9K3XNa5OhvNmKq/4u?=
 =?us-ascii?Q?DnlXhQSIDY0VTw3JjFSDkPyvojfhVgYc5C+jMj09KJvXThCtJ8T6wWjK2676?=
 =?us-ascii?Q?U03lxmcJmZhM0QSy8Lxgp1tDURsoSTnxct6BUT68cCzb1cQjCScFBJ8gQ7l7?=
 =?us-ascii?Q?K8P38om8SoYx5wRRETDDiF6/KNwbJ/yP3uA5Rtw1wdijGirXY+JHVETbMCjO?=
 =?us-ascii?Q?TTN5f204WhmMmVwNLclok2SAv10btf8ipy6ACauBgLVNXJP1tKtCKu8ISylC?=
 =?us-ascii?Q?UPzcGJVp6N6F77WbwI3Gin+lpWokbwwM8cEIxDSlGNxA9c7bsSN7pMR7qK88?=
 =?us-ascii?Q?jul7vN7Ntxz8mZ/7OKimcvpJ7dDmjGleyZB2tDf9+tp/IK0wMhQFKNS9yf1S?=
 =?us-ascii?Q?nGpd6t6Ctbgsa/PAxviszpWNS4+RB0qPaZw4mwSnKSOsEG4mzjOaLWMwTC4y?=
 =?us-ascii?Q?Z2k9KlRwGlQ6lpdOaxtLRdL/tgF1eLfks2m4Lg4/P2Lp0ZN5llJM+5/25/Z6?=
 =?us-ascii?Q?wt/aYCx/F3x4rqo06IVV2UV+i051O/35wqXlEvwCFJbQZDMPAnatLaAk9FF5?=
 =?us-ascii?Q?yGR0rCxPbAT4CoE3Xjk47c/lV1q8qKeVXlhWZzOIvO19ek80hMj3OtOFl1KL?=
 =?us-ascii?Q?WWQ3AduRwfJiTAYsohbscRjVvQGDLTtNYS4wF6nB0a1Zf2OjhdlIi1pXcgWv?=
 =?us-ascii?Q?2LVNJR4PE75h0whX3gcqjMwQbqH+?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?llbD6VQ+opP8tgaeElWF3SlsW0wbxVcOw3PgUBd/yK2iBvYAg3RiG5M1c1Ig?=
 =?us-ascii?Q?SX7sQm2c/u7q1raehZZcVyu+zg4ipaiufJKUtCjkKn1mgn/rsEG/tmgyEVWL?=
 =?us-ascii?Q?DbeNpJTztmjWzPuQSPF0rXhugkW45HRLxXExendmj+kKxxt6ybyFDbuKJHV1?=
 =?us-ascii?Q?oNSBFO95mqNAph0Ptoo4l06q3td5Dsc5ULFYtK3G8PSEcOv2vJZ9H5plCBI7?=
 =?us-ascii?Q?omsAGIHy+2KRiIx7K+ChHwh6+4VtVWdW7LAo6IluQzteLbYfrpHhvlelJiK1?=
 =?us-ascii?Q?cpN69qUHAlutEMFrtGzmzmpPa1A13oow25h+XwRd/fPQ15NxKwPd3S+dnUC/?=
 =?us-ascii?Q?PlfWl1w8dE5ivr3yEc1uf+FuIjpWVAdbPKCAeQlQNLn22kPcQLnJLR4gpcro?=
 =?us-ascii?Q?QayN0Fa3wDJfcSXkvJ2eB9duvmfi6RagjAzIH0Sd7y3fLpblKmw7Q3Ixsw3G?=
 =?us-ascii?Q?hoz7KHBJVjXb2KcRn3mK86XGf8IPtJM+/q4ICT3ZQ8BJRGSmIrFUk0ZaUskZ?=
 =?us-ascii?Q?GBnLnlj/FioBy59qDlDKYfqVL9dFZj+iWOQQSJBBkccbWjRw2xWy4qZkxht2?=
 =?us-ascii?Q?HrNWpysT+f/LYACR+QktJcFGuKR+yz1A85d5f37u1DSBG+PqwH4ZW4PKlX0i?=
 =?us-ascii?Q?eSA7UPs7A3xOYcwQ9537O7Mt4S5n5lUEBLlzpqMoRtwWzWoub4EL2n0EnNOm?=
 =?us-ascii?Q?Xax1lbkpk2U72V9eDDLM95ZIfNmS73YNazhyXr8nc4kfbYMbHSivDKrVMhAu?=
 =?us-ascii?Q?zbXQZ/cU7xIb0euKTMnD7NYwRErISqGJcpgLg6PC4qxOvuUV8zG6cjb8C+AP?=
 =?us-ascii?Q?VMqJPVMFbfT5Jk0k11qS+wOiIpPZ1eK8FPkOzByCCblcHuN69Uo2OfCrvqDG?=
 =?us-ascii?Q?A30b/tPlNsDJ0+PZzQVfshPOVeCy5DhFKBnyIoopTvqnBsaxIJHUZ7/Q7vfs?=
 =?us-ascii?Q?xHtWvXDR5bagtqXU+mWD/nLpHZihZVvRzWzME9fgrhVL+2hQ/+KsMY612mHP?=
 =?us-ascii?Q?3Rj4H1/UU9beSsQrS8lDlZ7Exs6ChGhyP/V2uzloONM+eN/iX+OVOy/lh70Z?=
 =?us-ascii?Q?Dn2XVuQC+HwU/gMc+exQVbQF0lopH4LlaAcmxU+oDKXFqvtksgN7K/6qWUpD?=
 =?us-ascii?Q?TRPHatx1/lcRJLUHM3PU95XH1peCnTC78bQuQ1XknJeYWU12IKHoVM9UJzZH?=
 =?us-ascii?Q?F9K3moJT0lLeJg0ipgSrvMdmO3r3qVUVOTNTTThYHz/8LHY9fP9u53XFdJuI?=
 =?us-ascii?Q?LkSdX4HCZ897mafpoiumZklo5IcUCMF9gePwM2ojq8LRDTF8TL+Pz7CUjLvz?=
 =?us-ascii?Q?DKsQJvtSWQaNvrpub7fZHkxNUj/QkeGITDqqBWHS8WLfwvendrqhNA3EYAkA?=
 =?us-ascii?Q?Dx7sETe2VJ4a2x2Me1kvfvO/gjDGEG0KV2w1fPrRQqK0IRT2YuygDo5lHFbK?=
 =?us-ascii?Q?7XBYQ19HWWsKUG6BuJGd8RvFHPVR1+Fy4iXxrnJXATYP968rvbIy7mFqGVFd?=
 =?us-ascii?Q?yHFJLwbeVfYU16DPDSvlEUr459mqTFGO+txbo3Sx48zHK1LLmhJ73N/i2Zjh?=
 =?us-ascii?Q?NsoRTVVYeBm+mV8QeH2lUnvm/BelwJaUo18ZtIUgvP10E6s9LCz9kbeMZiGs?=
 =?us-ascii?Q?ew=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: xMhR42FKudYaguaFp75EU5mP91Vbpni9rzkTBF4RQKVASD5cDIvQADtjrjg4jPA/EGitHDBA3LSo/Mdkhdb53GTl7e5d0DmVG5xfte6xkXIXfznBUaUsp4oJvwAWWiI16PQRjufDlkUcnRiqMyvoFZPmvYXAVRIM5pMpTeKorx2HN31BlitfcTAKFTh5vH+ZY5MCrC2dHgsmLiHGm1Hq19IUAzUXaTVBw0Rre2IgYaGkKadjcbdC7JID3GayoxiUtJF3IqrxyaH0z5AWLn+7twefbUvnRDh3U91jbLMCd9Ri1Q8KGC7tJAbnhUl6A1I0JWmCsnwlnqPP97WVL6R0NNA9V+WlVVvnMg6UtI0OUm/B5EhT60um9uA6h2K15141tpCyc7fAAgO8zmCuhiK0sznQ/lc15RCupGmcW2n4JAtMFZ4IOqdC+7QFsa9ZNdU52wtncDoP4pduJuhXPmDQ038SJin6/NZTd6WtPLI0ihVKlx6C5KcX8WzueKr7/3itlc7/+VsjEwZNeWyXsSl7GfEWCUdJIgendMDcacnb5xBI5QzAhRR99TdOLvBeRPgNPX/jG8yLgSXwvuRZbXT/muIgQQtM1iEvVZlpm/VmDdQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7de9fe75-5886-4e77-7f54-08dd50466fcb
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:41.0757 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ddGSWYlGb6Ssr9qLgQW5/uTkM0kKE9q088/zmB+rVAggsZVzRSsjpU+xs/U3jVUxOdMTx7Xdne8azuVrKJO2hA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: L0AZ18BxhaN7zn3_CelmSzCteBfTt2C4
X-Proofpoint-ORIG-GUID: L0AZ18BxhaN7zn3_CelmSzCteBfTt2C4
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcG9zc2libGUgdG8gZGVsZXRlIGEgbG9v
cGJhY2sgd2hpbGUgdGhlcmUgd2VyZSBzdGlsbCByZWZlcmVuY2VzCnRvIGl0LiBUaGlzIGxlZCB0
byBhbiBleHBsb2l0YWJsZSB1c2UtYWZ0ZXItZnJlZS4KCkZpeGVkIGJ5IGltcGxlbWVudGluZyBh
IHJlZmVyZW5jZSBjb3VudGluZyBpbiB0aGUgZ3J1Yl9sb29wYmFjayBzdHJ1Y3QuCgpSZXBvcnRl
ZC1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClNpZ25lZC1vZmYtYnk6IEIgSG9ybiA8YkBob3JuLnVr
PgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0t
CiBncnViLWNvcmUvZGlzay9sb29wYmFjay5jIHwgMTggKysrKysrKysrKysrKysrKysrCiBpbmNs
dWRlL2dydWIvZXJyLmggICAgICAgIHwgIDMgKystCiAyIGZpbGVzIGNoYW5nZWQsIDIwIGluc2Vy
dGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9sb29w
YmFjay5jIGIvZ3J1Yi1jb3JlL2Rpc2svbG9vcGJhY2suYwppbmRleCA0NjM1ZGNmZGUuLjJiZWE0
ZTkyMiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svbG9vcGJhY2suYworKysgYi9ncnViLWNv
cmUvZGlzay9sb29wYmFjay5jCkBAIC0yNCw2ICsyNCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9tbS5o
PgogI2luY2x1ZGUgPGdydWIvZXh0Y21kLmg+CiAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+CisjaW5j
bHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgogCiBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7CiAK
QEAgLTMzLDYgKzM0LDcgQEAgc3RydWN0IGdydWJfbG9vcGJhY2sKICAgZ3J1Yl9maWxlX3QgZmls
ZTsKICAgc3RydWN0IGdydWJfbG9vcGJhY2sgKm5leHQ7CiAgIHVuc2lnbmVkIGxvbmcgaWQ7Cisg
IGdydWJfdWludDY0X3QgcmVmY250OwogfTsKIAogc3RhdGljIHN0cnVjdCBncnViX2xvb3BiYWNr
ICpsb29wYmFja19saXN0OwpAQCAtNjQsNiArNjYsOCBAQCBkZWxldGVfbG9vcGJhY2sgKGNvbnN0
IGNoYXIgKm5hbWUpCiAgIGlmICghIGRldikKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX0RFVklDRSwgImRldmljZSBub3QgZm91bmQiKTsKIAorICBpZiAoZGV2LT5yZWZjbnQg
PiAwKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9TVElMTF9SRUZFUkVOQ0VELCAi
ZGV2aWNlIHN0aWxsIHJlZmVyZW5jZWQiKTsKICAgLyogUmVtb3ZlIHRoZSBkZXZpY2UgZnJvbSB0
aGUgbGlzdC4gICovCiAgICpwcmV2ID0gZGV2LT5uZXh0OwogCkBAIC0xMjAsNiArMTI0LDcgQEAg
Z3J1Yl9jbWRfbG9vcGJhY2sgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywg
Y2hhciAqKmFyZ3MpCiAKICAgbmV3ZGV2LT5maWxlID0gZmlsZTsKICAgbmV3ZGV2LT5pZCA9IGxh
c3RfaWQrKzsKKyAgbmV3ZGV2LT5yZWZjbnQgPSAwOwogCiAgIC8qIEFkZCB0aGUgbmV3IGVudHJ5
IHRvIHRoZSBsaXN0LiAgKi8KICAgbmV3ZGV2LT5uZXh0ID0gbG9vcGJhY2tfbGlzdDsKQEAgLTE2
MSw2ICsxNjYsOSBAQCBncnViX2xvb3BiYWNrX29wZW4gKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJf
ZGlza190IGRpc2spCiAgIGlmICghIGRldikKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfVU5LTk9XTl9ERVZJQ0UsICJjYW4ndCBvcGVuIGRldmljZSIpOwogCisgIGlmIChncnViX2Fk
ZCAoZGV2LT5yZWZjbnQsIDEsICZkZXYtPnJlZmNudCkpCisgICAgZ3J1Yl9mYXRhbCAoIlJlZmVy
ZW5jZSBjb3VudCBvdmVyZmxvdyIpOworCiAgIC8qIFVzZSB0aGUgZmlsZXNpemUgZm9yIHRoZSBk
aXNrIHNpemUsIHJvdW5kIHVwIHRvIGEgY29tcGxldGUgc2VjdG9yLiAgKi8KICAgaWYgKGRldi0+
ZmlsZS0+c2l6ZSAhPSBHUlVCX0ZJTEVfU0laRV9VTktOT1dOKQogICAgIGRpc2stPnRvdGFsX3Nl
Y3RvcnMgPSAoKGRldi0+ZmlsZS0+c2l6ZSArIEdSVUJfRElTS19TRUNUT1JfU0laRSAtIDEpCkBA
IC0xNzgsNiArMTg2LDE1IEBAIGdydWJfbG9vcGJhY2tfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwg
Z3J1Yl9kaXNrX3QgZGlzaykKICAgcmV0dXJuIDA7CiB9CiAKK3N0YXRpYyB2b2lkCitncnViX2xv
b3BiYWNrX2Nsb3NlIChncnViX2Rpc2tfdCBkaXNrKQoreworICBzdHJ1Y3QgZ3J1Yl9sb29wYmFj
ayAqZGV2ID0gZGlzay0+ZGF0YTsKKworICBpZiAoZ3J1Yl9zdWIgKGRldi0+cmVmY250LCAxLCAm
ZGV2LT5yZWZjbnQpKQorICAgIGdydWJfZmF0YWwgKCJSZWZlcmVuY2UgY291bnQgdW5kZXJmbG93
Iik7Cit9CisKIHN0YXRpYyBncnViX2Vycl90CiBncnViX2xvb3BiYWNrX3JlYWQgKGdydWJfZGlz
a190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAogCQkgICAgZ3J1Yl9zaXplX3Qgc2l6
ZSwgY2hhciAqYnVmKQpAQCAtMjIwLDYgKzIzNyw3IEBAIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9kaXNr
X2RldiBncnViX2xvb3BiYWNrX2RldiA9CiAgICAgLmlkID0gR1JVQl9ESVNLX0RFVklDRV9MT09Q
QkFDS19JRCwKICAgICAuZGlza19pdGVyYXRlID0gZ3J1Yl9sb29wYmFja19pdGVyYXRlLAogICAg
IC5kaXNrX29wZW4gPSBncnViX2xvb3BiYWNrX29wZW4sCisgICAgLmRpc2tfY2xvc2UgPSBncnVi
X2xvb3BiYWNrX2Nsb3NlLAogICAgIC5kaXNrX3JlYWQgPSBncnViX2xvb3BiYWNrX3JlYWQsCiAg
ICAgLmRpc2tfd3JpdGUgPSBncnViX2xvb3BiYWNrX3dyaXRlLAogICAgIC5uZXh0ID0gMApkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Vyci5oIGIvaW5jbHVkZS9ncnViL2Vyci5oCmluZGV4IDFj
MDcwMzRjZC4uYjBlNTRlMGEwIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZXJyLmgKKysrIGIv
aW5jbHVkZS9ncnViL2Vyci5oCkBAIC03Myw3ICs3Myw4IEBAIHR5cGVkZWYgZW51bQogICAgIEdS
VUJfRVJSX05FVF9OT19ET01BSU4sCiAgICAgR1JVQl9FUlJfRU9GLAogICAgIEdSVUJfRVJSX0JB
RF9TSUdOQVRVUkUsCi0gICAgR1JVQl9FUlJfQkFEX0ZJUk1XQVJFCisgICAgR1JVQl9FUlJfQkFE
X0ZJUk1XQVJFLAorICAgIEdSVUJfRVJSX1NUSUxMX1JFRkVSRU5DRUQKICAgfQogZ3J1Yl9lcnJf
dDsKIAotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
