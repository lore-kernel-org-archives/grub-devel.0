Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 444A8C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRuf-0007Zp-MT; Tue, 18 Feb 2025 13:01:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRud-0007Td-D9
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:39 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRub-0004qp-Dx
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:38 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMVlr004551
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=sIPbA7odfPeO9h9EQ2
 g++XJfka8f2rfekxcDkME9BzQ=; b=WshySCiBBhXunp6nyRuxHug+CweIk6n+ET
 oG8yYN46z9DK4RkB+XZ0eurR46kj7uCAl2NjpxWdmrl7QV24SQcY2qlvN103z+wG
 rkUayWnkqZyoF3s5ctQblx5LBsZifDDs5U4o289EOdYhZr5Zo7+ZiJG8h1Vh4+3R
 EfTgy8b6luP5SGyRKlRp3SXZWBKlXyq6ovpfzeeqE/WqSI0BxLlYJ6wD5roOqRMQ
 5DT+NfUiZQ1Z/480nZefAbsWf6M+g9lRbp67j8+zJZ50vNjiOyDW3yV0tVGnWDGq
 M5PBxspH0BWDCO/trGn+6FlL7wm8sWXshqxCiOKgRY/RUc/JasVA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjybyg1s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:35 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH51Fj036683
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:34 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2040.outbound.protection.outlook.com [104.47.55.40])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9c8h8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aA4JdsEAPdxy/i3G/sYF3CseUbWWzizHUzotAEu5nbVwab5LHgnvWlTXpyk+ZgyU3oT76g7jwPOouqI3QfgWKibqfuBh6NGm45Cnb1ohaKNbe4JIXW+mrk6KvCkM28yVKVteomaAZhiszP0Vhxf2QJ/FeKI8uW/EM9vkXPMdstQpiMQId38SqMioae27tKcLTwujAyc5lqAgDTgwOpeVuRvAkYJP7fSnpWxTsauWH4PZqbv9VScVSICENZcKx7pya7SXCzVtGl5AwVE5JZWsyrpqfEySojeoSG+R/gS3JCRAuhSRYotASDluTwNx+hrWmOLrI9S4l/BfbtokqVM2/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sIPbA7odfPeO9h9EQ2g++XJfka8f2rfekxcDkME9BzQ=;
 b=esWEGu9Zh89txKHPG+o7lZ/F+96jtW3kVU74ZRDrWFD2sQi+UEBzwvxlrFTz9zBwmTB3V+xBSrukslSXkv0e10H8egeTxCXHbs2ZVr/w7tDQ/FzHlgeDHGcSdxNlp1F2x3xfqiV4ReOPL+DMk4/e8dTRBkyAlcZntpUNdGTj5H2UkXaJrxZ2f1LVvo7E0wxiIUuGS8Nvpm2R32qlidOv0nmzy2GQ3G9dUN3nk9ZuCo3N7Bp9aMIgP1OqA/YCW53TeQm2YE2dTBOKdZvaiK3iquIvt2DK4RnNIqgCLpaaDNhUN/W2xf5WAQHvm/17Nl4aoYmK+Tp62Ebwu2fmcZ5aLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sIPbA7odfPeO9h9EQ2g++XJfka8f2rfekxcDkME9BzQ=;
 b=LhuKzVh+GKtONnBJNX157DhGM9tqqUNFw0kxYAs2opSdkmC3aOHQodvRjpJ2YYXlvMjyPBsPI3afdfwqIOov8MlvzSUaEMarJa7enwx1ZVZefGmJE7zSOlTksf97BPr9GIs6KUzBw5nayt9WMUB2hL67VEVL2dku8h1YTV+LTf4=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6097.namprd10.prod.outlook.com (2603:10b6:208:3ae::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.20; Tue, 18 Feb
 2025 18:01:31 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:31 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 03/73] fs/hfs: Fix stack OOB write with grub_strcpy()
Date: Tue, 18 Feb 2025 19:00:09 +0100
Message-Id: <20250218180119.16617-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::23) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6097:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a9eab26-a1b1-45f5-aa65-08dd50464646
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?szP38CMgMneTZLu2hxwJGHtMC5vssc/o7IIxs2VwnnUI2kY4h9Wv/IugjEMz?=
 =?us-ascii?Q?7fRUzPfXCCPG3IGAWhvZLTm1h9IMZQOlM7XNgchOOkwFKf/eQ8fvd7MGBGQW?=
 =?us-ascii?Q?ntjDH3LW/MW5cfVRWAyTz/uWtCYHQZhnhpc+gKUw3RbIcpFQoLK3kqxRvGAP?=
 =?us-ascii?Q?hu5t8d2PuuEMIb69ynlo0OwyyE2NkNQVOTnZuILm4DcIB+ZXfVWrrIJAXorF?=
 =?us-ascii?Q?KevkHQcET16Ua3f0IYm8RDL1a1rV2BBLvBAftNtLetGebxXYI/REGH6L7B0F?=
 =?us-ascii?Q?PRJav8uHVGlzva6z6J1kMEJ31wptY/v0TT+rsN8dZpUMj+g/j6gaZL02f5Bo?=
 =?us-ascii?Q?ejoGWpXPV94AGAsBv4w54wXQCdCMlj5glRekCNHsf5mJ0HjK4C3An4jqtsKq?=
 =?us-ascii?Q?t1PrP8XdlT1Vgp1aZlTreVlCu/4iu6R2w/kEVMR09BOpmj+KQgL9qUIsQvbc?=
 =?us-ascii?Q?RcnN12GW+fYSSOIyOnoEFCLtPkgfvHqqw+krrqtXIW8ogt5F/bJtY8k79FSM?=
 =?us-ascii?Q?Xj64VSV/EqUgxqyWkFRjyFm3nakwngvxEogWdl9mtJrSPYVTnBMpz58bSU34?=
 =?us-ascii?Q?5WTyyeU0k5sEmpKQGsQuud9Y8mxze3FyGQnVGRbFP1omm3YcUJYfwz5hsikN?=
 =?us-ascii?Q?+dhs+gEI/A1Yyzeq8Cbl0cqZpR+42lpk33IfeZ5ryAd74K2PXFu4kuiElg0i?=
 =?us-ascii?Q?/ddixUQQ4NtYwfXaEEvxhg9+7onFsl8tl90Q5Z1Sppv6Wh1rkPxeYVSg9rnV?=
 =?us-ascii?Q?kFl6gQhpLUmoUzMW+4V8FsDAcMyHizxOOA+zMFpeSELrfCQ4mjLmCG8ZMNGw?=
 =?us-ascii?Q?gzPYQqHYdwg9DbY6+eZQLIT+XrbWrjiRT5B61Xb3koBxdVn4cp/XndbyhsUi?=
 =?us-ascii?Q?/QP2/d49OAh3Yyjv2VA2Ts8KjPpMUyyoHWlWDgtGUN4wbAryX4fObUVXXIoK?=
 =?us-ascii?Q?iTFIfywJc6ay+eX35sTMePSIouota7lJFMYVcQFIZ8hFkM8rr6fjB89YYGY+?=
 =?us-ascii?Q?aGK46UhpzkcbZf92ASdV+gcBNVs449rUgFXJuBgTzWYkzN7O1ZLuGSCGMMqz?=
 =?us-ascii?Q?v6vj4X9+QTQDvIiIX/5wYm10XvbooxZvWB2ZrGrEiX5WDZOMPOW3iFvSJH25?=
 =?us-ascii?Q?ftaWZUVMbXcpXuLYN7D7HTY+PFUx6/gpTh+CyH+2cpDjWvkmvgB8CDrFw5K9?=
 =?us-ascii?Q?8qg2U5GsJAljxezs/GgOLfcJzc97b2zi3AT4eSwwl6gH7zp7CErjo/p03e/Y?=
 =?us-ascii?Q?nvFxs4G1cbVWSupr4/9BLuETSkj5zaP91klCfMzVCwNeI69whUbOKFjoLS1P?=
 =?us-ascii?Q?dTV1+EZtyDWvZKJNw9T0guGl+SGn+r4mTy5NN52A69LaRQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GEcmXwJQUTiI5mkZzTpW9JWoW794EWTVGnI9Cm7WWwUMdUPev03uQ+frKtWL?=
 =?us-ascii?Q?/sYWgoUjrPk4U4+87JTnZfVXlE/QwuNpuSuKSnhhmwop+/zogRc89EB39OKk?=
 =?us-ascii?Q?wWA6CkOnHobOawt13jSEUnS5m1U1FsF8JNhtNoSBjr8tBIoT7MGRXDO1m1X2?=
 =?us-ascii?Q?FIq/SucLYD+xzbTMu16iqAB4XzeyGkTFHUszJOwD62Wgl0QnGAyOFpZiCjLw?=
 =?us-ascii?Q?bJS7GUTLE0qW2ltDFL4MxRWDN/3H04X24KzK01Y3btdosuNgTNSRkQh4zgQi?=
 =?us-ascii?Q?6xk//MlIF3wXGHcknlu7qOAZKf++F7x2SQoUOhzhSkHPS5L5ds38zyUiUh/V?=
 =?us-ascii?Q?t31B5nzszaMLD02dFernAkeSlB3WYLU/592jRu4gM56Z6l7apontl5J+CkLt?=
 =?us-ascii?Q?MnsP05MqDLYOuKJP2Ua5Y08BtbSNFUt8hcHUNjpUdtRTLQ2JJJWajSw2+/4F?=
 =?us-ascii?Q?oIIDAJQC2EerMU45FJPvFoY9L3QTT0w/lE/Ccpj7Cu49VkgBHIE9eFZ48Mo3?=
 =?us-ascii?Q?m3Wb1xTBdXv4WSQRpG8WG2vEVzzc48BUhKWY+lHARVoH8DI0GKWkI3Gd6ZK5?=
 =?us-ascii?Q?2dUlV+njV2inE05k8ldWvKAldvPsWCowU89e5hjukgA06q1WQqfUhkhfQDau?=
 =?us-ascii?Q?nRRJZ5pG5sndofQap6ObnDfjTOJmgYpSkRG86ATJLiSwheq5wqaJmkp/FfCd?=
 =?us-ascii?Q?P6+dXDMrmMWxjjDtZw8KhEt7NgtjGiwCMz8DIZq+6hqO+Ue2hGlsCcFbN6H0?=
 =?us-ascii?Q?g6QJuPa3HtreWlDKMR6Bw0UKkjYUq6sLHyFSOS3VAcwpWE94lHbGNyMITpkj?=
 =?us-ascii?Q?WI7nDRlEZQXmkGyWgh3rhiaDzYOrAJh90C4uRXvnD6AaU2t0NTkRBALXKOjL?=
 =?us-ascii?Q?8ahBW3VYgbGrkPMlFCqCIRp5Mz/5ur5LrS1ETHSAwUmfMNIGPS5AkgDokkoE?=
 =?us-ascii?Q?LRHx8RvUgn8nHeQ0JE6UK65+dxw4b1tAQ9wLnf+YLJRgcRb7lUt4WdNodubo?=
 =?us-ascii?Q?6fHn6axnDk0lrqS4GVD/OFCyA4oAXbytDi070aIbzumk2inIFSy6MDm6gx8r?=
 =?us-ascii?Q?gK3S20the+6PEfCfpw/Lmiv6CSAlSVCDnOW3mQhikr5h+ls6I/tclVODgQ1t?=
 =?us-ascii?Q?gxosbumV7M5M5aMrjxgEmunOLdtrB2C9kempBDFaGZKmoOAj7V2ks0fe1ZKF?=
 =?us-ascii?Q?z7lgkxAcLCo77kiMpxscxAh95v84+4EZATEzEaEPIBREQBVGPqaHi7D4dxoF?=
 =?us-ascii?Q?3sKzL5HJo6VI5zfP8FPb3vhdNcMXAwPk42YwhWKvcWLdVOSh9IELc/S3Fag9?=
 =?us-ascii?Q?8lr3X2vkAnR3imHcQT0rUJTEnNdyDu7p6JE4KxPjuheYGdYRyEq8eV6Ms7cG?=
 =?us-ascii?Q?4r08YWls+zwcO2qSYYjLbmwDaN92Ys21KxMcpH7R11HxJ892bKqRVcTPNv4L?=
 =?us-ascii?Q?ufhHcv5oxY5HYM9bMGaeS+Q7YXet8OoEyMopGVkmIJn8kaa0fikA0ZD5L9k6?=
 =?us-ascii?Q?ku2Zvgend8QBJrPtip8ilBBuAHejmko1nNGF6pZAIkhNmQbK06yBdTBAjEZF?=
 =?us-ascii?Q?409c4Eb+CxmmqXn5Iwi1luEpEECSeVsrfKb9JqsX?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: T1rHigSsZys+y/jJKUVnFsY8++/0FDN5vWerL8by13hJdz/wySrsEfrwTtgROZZvjoaiNMgEKc4STjCM9vyC9+DNblj9iVVrYqiupb4ZEhr2KzWsmEmv+y1LlIWbTlVGNt/K64KhS2cR7LQPt1aWUf7FN3fP2NvrWZsfr+FArIxaQpEIrea9J60zv/J9yvkszI2oHkD+Fpaxtzcw6HNVaVZwBvTMgQDdI1hLMVsnMagnE9aVWZ1UYZvlzgxw9x4xc2ntaR5erAvWSoZYuIsIy6YfC5S1lSlvWsm4GLg7RnEMUlszpK2WeW+mLTkFqmRE58Hcqm2twGZgQVWN/HUns+qFdHNPnuTN7sYbXQijPgfp+9S9gDJFqQnEcCW4vyNMBNECWfDP4MLcSGCy+AwtUdoM07c7fySD/2/Z2IYgW7yHnPseF06rNwLl4HfG+kfPktDqwKVDQzh6R5Q1t0wHqQkgZQ/Z2YC0T+14kmMtKxbXRrZ0Gk7iJiEpHLbUrGe+G8jbsVGjk1yMHqpiA5r49fB/RBXvpMrrPYXBpiNOQU7UTFXaQUYJm0rOLbxZox1fsloEy+8R2a5X8aLgypsUYd0sxex5CgutTxSnaUjP+mE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a9eab26-a1b1-45f5-aa65-08dd50464646
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:31.4335 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G5YvxS0e3isKWnLXUkh+hZd79TW7sPBqf0HWNDKzK3mQTLnWEYxgm3I8S6Z0yFPTWxwKtpDkb/lkfDL6EZh8+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6097
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: NY9Zeh90yalrcoHqZ-yLFx6gbguNf8us
X-Proofpoint-ORIG-GUID: NY9Zeh90yalrcoHqZ-yLFx6gbguNf8us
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpSZXBsYWNlZCB3aXRoIGdydWJfc3RybGNweSgpLgoK
Rml4ZXM6IENWRS0yMDI0LTQ1NzgyCkZpeGVzOiBDVkUtMjAyNC01NjczNwpGaXhlczogaHR0cHM6
Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzY2NTk5CgpSZXBvcnRlZC1ieTogQiBIb3JuIDxiQGhv
cm4udWs+ClNpZ25lZC1vZmYtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvaGZz
LmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvaGZzLmMgYi9ncnViLWNvcmUvZnMvaGZzLmMKaW5k
ZXggOTFkYzBlNjljLi45MjAxMTJiMDMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9oZnMuYwor
KysgYi9ncnViLWNvcmUvZnMvaGZzLmMKQEAgLTM3OSw3ICszNzksNyBAQCBncnViX2hmc19tb3Vu
dCAoZ3J1Yl9kaXNrX3QgZGlzaykKICAgICAgdm9sdW1lIG5hbWUuICAqLwogICBrZXkucGFyZW50
X2RpciA9IGdydWJfY3B1X3RvX2JlMzJfY29tcGlsZV90aW1lICgxKTsKICAga2V5LnN0cmxlbiA9
IGRhdGEtPnNibG9jay52b2xuYW1lWzBdOwotICBncnViX3N0cmNweSAoKGNoYXIgKikga2V5LnN0
ciwgKGNoYXIgKikgKGRhdGEtPnNibG9jay52b2xuYW1lICsgMSkpOworICBncnViX3N0cmxjcHkg
KChjaGFyICopIGtleS5zdHIsIChjaGFyICopIChkYXRhLT5zYmxvY2sudm9sbmFtZSArIDEpLCBz
aXplb2YgKGtleS5zdHIpKTsKIAogICBpZiAoZ3J1Yl9oZnNfZmluZF9ub2RlIChkYXRhLCAoY2hh
ciAqKSAma2V5LCBkYXRhLT5jYXRfcm9vdCwKIAkJCSAgMCwgKGNoYXIgKikgJmRpciwgc2l6ZW9m
IChkaXIpKSA9PSAwKQotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
