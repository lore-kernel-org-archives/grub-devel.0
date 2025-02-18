Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49F5FC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRuv-0007yD-DR; Tue, 18 Feb 2025 13:01:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuq-0007op-NS
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:54 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuo-0004s0-Co
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:51 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMbNY014021
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=fhlByNsox2y3GCNgiS
 i9f7eTS31Wk5ASdW9LDdqhQrI=; b=j+z12VjJSZD/wdQTK7hdKzF0PSootxyeVJ
 Fo/OqRvVqw9rIgcra9kuV8a8U4gb3/p8teUHDFgC4I9+itaQp8vkzPdmyoYWk284
 1YDUP0hNuxORsyJnb4f3YJ7SvLjagNUvmtI0DSdKOwIG/yyH0DJIdA4Hchz5+/rr
 YTc9L+SCy2EC6nu/nwj73HSqJ1fBpfSpLoATgyajdHYP2QyyCbYBIAMvrtvrizaD
 HDlGiGeuXIFtrAjQhHzzLMefxQGTxhSo1G6hxmQ17j1Oe/G3e2HM04DTR2OnVQMu
 g+ol6CurEXX0Cp+9oZjDca3BeQ02ikSkHAB73Q8IqIqMfjC4oM8Q==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5mf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:48 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGSR9D005305
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:48 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2047.outbound.protection.outlook.com [104.47.55.47])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc94984-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fbFeOh5aBmP+u1JhXE3USFHcq53tDmUmM+TDE8aDPtR3shGwUNgtANID7JGbBzP5a5fqB8dbh0cVmlCa9DzOEjIqRP+b7rxVf82XgHA74Kq7u8teCZYjpPe3CGdmxLR8oXbSDxwdpY264/B4w6eU+/s1zxY2P/0UrRhganETQDABoGaKbj1DVgQowOr+a6gmGe589xv0YodmypXmgBj8iavxn7rY7r5zNERrVMoAMXbdtq+uuWYKZ2OXn+pgtWYt1sshGZiniCLylsLBuS02iELV/rP+ptx/Bd/7Jv0Kx4i3xht1U/+9YjYH0VA9UpNhGYn/Vheg/K1V/mbyNX2QXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fhlByNsox2y3GCNgiSi9f7eTS31Wk5ASdW9LDdqhQrI=;
 b=mDQSKLHfn2j67aX2O3Dj93S3fMXED4Bm0/9EGly9J2wUIEM49yEmt3SkBrdjQc4C0anTSHBOhnz+6+OWQouYc68uMI+gu6qfiPx/tW1pHv/tzIe5ArBTi8fNLGKyz2bpPIUJvWs1UwY9QYkW7ZDe8c+cMQT/RKnMk4oXwBTXSBcRi1utqElTwINs8s3TMAS+qE61Lguj65RNQHY71/+uPCfJYyKV57M1uR05pm1zTqKnorfmUJe0kFqZn1gD5Ea5kVaeQkBEjp5uMqF4lLRVV7AtfPaH1ithN7smc5urnoJ9cCO+0zo+yHBIoqLF63JSyCk+GvmO2rk6vZWk+KrXlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fhlByNsox2y3GCNgiSi9f7eTS31Wk5ASdW9LDdqhQrI=;
 b=A7+EtdZd2nGCLvGwb/a0G/oeKvGeWxzIUiV6ZZ4H/dHQf8KDYZtyfx8NVqEB9PWAPV7RJxc8LKXyGLZ21kkQHbeBmUL3kRZaOfQgfg82MAKJhQrWRE1ZXZ4lB3mRevMC+6hM/qvHjJpOlpmo0fRDQ7EuI6Hf1mKT0/eOvNS3vCI=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:01:45 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:45 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 07/73] fs/hfsplus: Set a grub_errno if mount fails
Date: Tue, 18 Feb 2025 19:00:13 +0100
Message-Id: <20250218180119.16617-7-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0018.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::13) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 48660a30-9010-48b2-5b15-08dd50464e50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?w9Qtl4NmUQE8k+xkri4kujBTtgly1P+Ixj8oA7u20pLc6SBF6iX/22MJ/1O4?=
 =?us-ascii?Q?L4rk8baf0fIcJqiAJMSflTBGuvc7ywRuRe4T6W9pibc9FwOOjo7r+FEstD9M?=
 =?us-ascii?Q?KuXOgr7Rom+xuUEudzBUh0gx/6BFCaNfhXcOvwNjp8VAlFn0zZb9j2aHqVb5?=
 =?us-ascii?Q?RIhQS3QpAUU4hCqvQAX1Zrle1CNsBFI+Kecdg3qX/zF4kXUmD9QgtgPs3QlA?=
 =?us-ascii?Q?f961EkmpXMmBN/S6sIfX+6VN4K8daoEN9J4wB3LVnA7NTxvaHuP+vbiBy1fG?=
 =?us-ascii?Q?k/FYsWRgzb3+aM0QCuATkSECq8ahq1h+8ziu1ETY0I3J8B4vBltEm5AiSJtd?=
 =?us-ascii?Q?/5ZnQ2P59irTO0C1AlhAvwy0v3fy/4zOZAyQTzot/526/UgdJvYojfhccTxV?=
 =?us-ascii?Q?eaBhDdkEKYVez0xv7nvvUyzJsIoyzGMm/Sc+jKdKvPgektEvgWeZqCcDNJK+?=
 =?us-ascii?Q?cMH9BVtuIC501NaTb8oW2dFe4yHGhyJl29qCkGsSApwfEtB/pYv6l69cHIYO?=
 =?us-ascii?Q?epEmyFrGXELTxq5XdiKnqgIIv0C4YU9NWuogYv8ly0fiqAoPUXCvP5HInkqr?=
 =?us-ascii?Q?pR1vZ5rkFkla7aKlGQpUnsnfeEfjRx1Y9uqyNtGyNO9LrEc5DLQomFjQTUg6?=
 =?us-ascii?Q?KjOHZX9wa+y5Gq+0SaBw3wlLgfOLSr/6pUbZI2pnis7gDoDtjhYdPjcdAXSR?=
 =?us-ascii?Q?6dNI/447RYhiOLxaubft/7m5cqdP7yicyPmt7szfAl+hDR/MeANmpWMK9iDL?=
 =?us-ascii?Q?mcwpnBMuk9idIU/k6aJYGedWt21VRbO2QpR9iIw4C9PYULkW9NO9sCVe6L9Q?=
 =?us-ascii?Q?igUMTb4+5ewpKd0mxcPlVl1mCuM4zHVp079NBKNBdnoP5HAM3tEHufT0KK70?=
 =?us-ascii?Q?jfc1V8K4b2WRYMDToMWxFWBf7kjc2s1lqAmqz2H2QEUiUBmk9wfwlO9ZzcLu?=
 =?us-ascii?Q?iRkoi4Q3+irmmgA8+yV159O2asMcA3m8qppjzVIKKPKc1z+32BJBwBS4jcM8?=
 =?us-ascii?Q?U+Tp1v68OmeH59gygOLILnPV435mP9krOkp83tpO3KjWRfNTdspiPYOZYOJD?=
 =?us-ascii?Q?VZkqv68iZx7YXN6eL6s5gZX+I+AaZF5HgfGnTytXfIhjqGhhl8qaCeYBmeDl?=
 =?us-ascii?Q?VOTUcklzINJcMHK2QCjp8UO3PDoNj7OdGYoNyk6/NQm1TyX1H7l46nTnwzOm?=
 =?us-ascii?Q?8ZDfmis9B/apgETL7ZHtMjswn4keHbP61Enk2bnsKphm23olI6p6aBBB4zCF?=
 =?us-ascii?Q?aUKcwBEVkll8M19yocK8Hs9GCQnThzMcrzVqNCGtn5GiiLOnCXMAXj58w6bG?=
 =?us-ascii?Q?Gh/jjL1PEz/rGrcaNre5ogrEF+TGMmzUPFimIYx40wbUmfxFMIvMezSaURV7?=
 =?us-ascii?Q?QGy+YQuZnciEOlxTtDEPzstrqyVi?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TkfYUXOjLpsn5yi3+pJZOUR7iAV4JKMWunNzqnguIWZW763d4jTBa/8rMcWp?=
 =?us-ascii?Q?2Cd/4mkwtsYL+AMMxwvD4zCH7EauQ48lbKxwPcMmT6GoBmCQkolnI7beJlag?=
 =?us-ascii?Q?/IWqZmH5Wb42Tq7O9vxqs6IZt3rmCNTJvReqvJ6FQ/pDHR8axJkDpfrVJLaX?=
 =?us-ascii?Q?OhNhHdOx1Q3K8EcE+wZ9XhD0J9RCl4gj8qwgKJYTpBiqR5IUR0Z27AFYnE3d?=
 =?us-ascii?Q?iIQUCJ6ARx0JuVRiaNIrUjG+FnaaLQHNptqMsg1lK8onU6m3g/trv+Njun05?=
 =?us-ascii?Q?sPA2qTd7FioLwmjuR3+jOSQT51SU0LHtZLN3mUR9SeY1BM4sGgaIFX4ScYX6?=
 =?us-ascii?Q?I/CTynILkwAoey2/og+wj/b0WgWsj2PWAPe9ejRfQHsZ3YTVBys+4vx05og2?=
 =?us-ascii?Q?wbaYyQPwjkfQ40MIi2LsP5zf3rTa0W04RULvFTf7nworvsXiHAQTrDHSgMgF?=
 =?us-ascii?Q?E/kQDyTGATV9EZYKxWs92neDMjvqahRVztLkUGw5USWrm1mxTSJbYdHtYyRE?=
 =?us-ascii?Q?VGk4P7QYB8KivjkXrK7HYAYlA6kMVFRhjlL70763Y4Tkg4eg61b8jUgpjRCE?=
 =?us-ascii?Q?vi1s7dcHMSp7Am9r8cSNFMT37G5z2fPwslR6BcFzTg5Z/ZNSTZnozKritfHg?=
 =?us-ascii?Q?6rWxlJ4tB+e3iloUTBXrvmFOB3I+c+d0eRlqtN/TVLSSADVwjHJH0H0qsnj1?=
 =?us-ascii?Q?LTkaQ7fAqnBtQj05QXrtIHYVPbyyslgkVhWlzpF7WTyV7tvdzZ78xkbxZJuo?=
 =?us-ascii?Q?ToGZn/tiP14k0NwP+astYH5sEz+bHlstmdpWSRbby4jD11wU2R2pwjUEukfp?=
 =?us-ascii?Q?l18HUAnRA5UrPT+r/DYuXeFvr5v+EZySqk6uKY3pM9EALH1iwUQYZO51lPdy?=
 =?us-ascii?Q?i2ZpCBssfMnInXnYosqTFog+JSmdDeHqT7pJVmXOV3EeqNi58ewKxHTLDa6T?=
 =?us-ascii?Q?a+RHgNsi3W3OnWG3RXfqN7cTfrDaw+MmoqZJmrouqTngyLfgVsfGut697KjC?=
 =?us-ascii?Q?AE4wl7ymxQsc98Eor4ZZ9D46jHf1e32Q2wN7y8rtzUQSCS2aSiqqXKVm9bMd?=
 =?us-ascii?Q?hk9flW/tDUyfGwZswW3b8TSB/38/faLPXN50W/Wk2A0e7Gou+hymqvXcfchX?=
 =?us-ascii?Q?zYMvihedXHws3BaiHMF0VdzC41wE+qYLc9TWXCkwAixzb893UIYyCRzQCI/T?=
 =?us-ascii?Q?JUozsU3hpnZF1DYzT4+rGWIFaxL7lulbdLPw6Hb4krycQugK1ufKjlbFqdSH?=
 =?us-ascii?Q?s6tfyxganxFq/I9AbbDy/ySyDu1IVwToDAH6wM7sajERIDRWtrTsDu6zZYOp?=
 =?us-ascii?Q?bLSlpRY1VzuRWwHhizaFwCOKUQbepmgKKU3jbg+MdFFC55njuEvVqm8mB/S7?=
 =?us-ascii?Q?Uo0O+/wN4bPVf3Ms0VQlDWk+UjtGLJkhZvDajUvOiDvfW2oudKoM1owtapgy?=
 =?us-ascii?Q?WCGsWXRZriQBbvjebq5DOgYAGHhwJxIyevpqN1HVyDvZ7Ab5MdaAS/t9cCpO?=
 =?us-ascii?Q?0pyiUiEK7Hfai9WLkv9zot+Nni82XDKHglDWJr+empTE6y8KtkccLZI+K4s8?=
 =?us-ascii?Q?addl/tRN3//YI2GI1wy1sXNqiTX2PSnGKFQZ21J6?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 3EkqkgdwSJVbBIz/mdK5F+uPUWWbYEPDsQj+vQxuGLERvzuHWWaWHjsdgxEOyVnqPn1i5xRBbzOnS5SU28pjSaZmIpDmKhROkEDpa83NrYDYoJE3FUiO0tDrw5vJKuctLBmEY8w+7a3Eur7waZtHIc8URMA2GgK+wBL4g4zjzfKmx3PkTFVDLq4ZzoxDN8uZZEJyAXGGxbR/ZP6N623x8Ki0tSTemncGVcgowDbKr8ciVlA48rpG0P93M5aO7wpYgIJHNTQz/nOOC84UatBdK4zZMJRC6RjCdVotlGjWb86i96DqzVPHbPHGc9xaGcc23QtFfTpzLTh+jHBfEqbqUH8MzulzfLK+lTBjUTxvGyxKcbf9Tk+xKF6yGZjzgiKVvJFsTkQYOxbAuVjZ3miMWfikYB/a3PmDwqhPzN+oQ+FggTDYVy5bOfj2Y6PvzhWyIAWMc4A1LfzsMOUVWa7Ypasb8N3UHGMr6AR0IQrekejnmJjj3Px9PEVjsVrnuQt1A9DMwRUJtZss5oFkhwDYLwmo6YqyOsrBQtV82PjgDnwqiDyZdhbGKU5OafPW2WC7yO6rIRh3VFaOgUTipy4m6m8tBHci+ARAoweEefpok7U=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48660a30-9010-48b2-5b15-08dd50464e50
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:44.9260 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BQGMMqKytl15FPoanmxywvicFSfpr4glhwwkMou6/doUzJIVgOLJLPyB+M93//6FSxl45g5anEZO350EIdKW8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: VxGhkZDReamK-Oyut-IVdNuEDjUVkv6R
X-Proofpoint-ORIG-GUID: VxGhkZDReamK-Oyut-IVdNuEDjUVkv6R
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcG9zc2libGUgZm9yIG1vdW50IHRvIGZh
aWwgYnV0IG5vdCBzZXQgZ3J1Yl9lcnJuby4gVGhpcyBsZWQgdG8KYSBwb3NzaWJsZSBkb3VibGUg
ZGVjcmVtZW50IG9mIHRoZSBtb2R1bGUgcmVmZXJlbmNlIGNvdW50IGlmIHRoZSBOVUxMCnBhZ2Ug
d2FzIG1hcHBlZC4KCkZpeGluZyBpbiBnZW5lcmFsIGFzIGEgc2ltaWxhciBidWcgd2FzIGZpeGVk
IGluIGNvbW1pdCA2MWIxM2MxODcKKGZzL2hmc3BsdXM6IFNldCBncnViX2Vycm5vIHRvIHByZXZl
bnQgTlVMTCBwb2ludGVyIGFjY2VzcykgYW5kIHRoZXJlCmFyZSBsaWtlbHkgbW9yZSB2YXJpYW50
cyBhcm91bmQuCgpGaXhlczogQ1ZFLTIwMjQtNDU3ODMKClJlcG9ydGVkLWJ5OiBCIEhvcm4gPGJA
aG9ybi51az4KU2lnbmVkLW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClJldmlld2VkLWJ5OiBE
YW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9mcy9o
ZnNwbHVzLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRp
b24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvaGZzcGx1cy5jIGIvZ3J1Yi1jb3JlL2Zz
L2hmc3BsdXMuYwppbmRleCAyOTU4MjJmNjkuLmRlNzFmZDQ4NiAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2ZzL2hmc3BsdXMuYworKysgYi9ncnViLWNvcmUvZnMvaGZzcGx1cy5jCkBAIC00MDUsNyAr
NDA1LDcgQEAgZ3J1Yl9oZnNwbHVzX21vdW50IChncnViX2Rpc2tfdCBkaXNrKQogCiAgZmFpbDoK
IAotICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9PVVRfT0ZfUkFOR0UpCisgIGlmIChncnVi
X2Vycm5vID09IEdSVUJfRVJSX09VVF9PRl9SQU5HRSB8fCBncnViX2Vycm5vID09IEdSVUJfRVJS
X05PTkUpCiAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAibm90IGEgSEZTKyBmaWxl
c3lzdGVtIik7CiAKICAgZ3J1Yl9mcmVlIChkYXRhKTsKLS0gCjIuMTEuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
