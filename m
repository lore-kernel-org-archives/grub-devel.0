Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99BD2C021B1
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 15:42:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tl8gU-0004NA-8T; Thu, 20 Feb 2025 10:41:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tl8gO-0004FG-K9
 for grub-devel@gnu.org; Thu, 20 Feb 2025 10:41:49 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tl8gM-0003AD-Az
 for grub-devel@gnu.org; Thu, 20 Feb 2025 10:41:48 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51KFMbvt027040;
 Thu, 20 Feb 2025 15:41:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=ydGpUqZFSZElIO6GS4
 ORxlU5rNi5ad06y9e3Kg/DenM=; b=kB9Sfce+exDByFZbTVH4uUYjhxYmmAIt/E
 eD//zydGSyxsXU+q4e62UEWaF8UQ1cipVmE1/wpmttw4HZJh6i+jBc4MqRR3o7OR
 EazRJALvL89iEBuMXpHo0vp7safMCKEx8o3pJ14+I7ZnECZY8Uuucr3YLI/tg9oL
 F+CapxDulr0WbvIsViOg75qwJ6oWPyiw6TYo4F9fQxirYSiMsq5ij4zEf16xVeRm
 eC2G828sBmSdLEn0MucYoXZ8S+lXh8E3AgnW0dJK9ZLz/hRshh+AszPmQLSrIGRR
 L/iBrB2+VEyOxu18awemLfsWnWi4l7kJBxBlMOdzzGuJdTEYa+XA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44w00pvbwe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Feb 2025 15:41:37 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51KF2A4N009872; Thu, 20 Feb 2025 15:41:17 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2169.outbound.protection.outlook.com [104.47.58.169])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44w09e28n3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Feb 2025 15:41:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fxdO/IdjF5SlNdKS0mPl7FfSrH1gJ6oETo9ulmDa5sizXmewdBEGU00sZ7rTA949RG1rihceWpQLM1b/qS9YtGeSQ+nlFQz/kncqnojZ6WdTjegTEQl8Cq174rsyD5YWDJutIqQkIN+oG5Go4VANWonoMihidqXRNWT0rGZz86PeP0kKLTwsWzQNXy38aOpDwJ9hjZVXvsIhDzlwk4LgES9mFvPsw2KIUvBaeYXZAyWfQxxWWkgIrDk8Fim0+s9kjJpmgFuT5ULZ2PtvBcsoN0vMsUQIQ8RuWICvdKxorTDw/MFvY1tlx8gjmS8zGJHVGHd1UiqeTDhNfvr75eb76Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ydGpUqZFSZElIO6GS4ORxlU5rNi5ad06y9e3Kg/DenM=;
 b=bWM7DJEoz4FJTG3INdG9eJ7ER904PzYBBcWTxnXEw6YY/24s2Z1WxlsHXOp0vJ6ZTkJOPzrl/7kMco4aGtJyWqjPAJ308BV8LaL81PNNu2I/QFUn3FXvrvwk6jQ811/15oL+/c9mX1tcYKS72IzPyykl1HvAo6w97SntqTG24IdenX1bmEYGWfF/xbLSD+8K0YhintdvTbEceZlxNdEQTCtgXj6WaSteBHi3QDJMUnyofhQP9nDllMPSSBxmUPc47HT8KUk9bZZpUz308RCRUw/X4VOrSRwEwr0KtHWKAIVy2Xi9E/ezE/ooQWQbNNydlraxgYeIsK00qMKPzmll8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ydGpUqZFSZElIO6GS4ORxlU5rNi5ad06y9e3Kg/DenM=;
 b=uuTiW5y46ITG9e8sMrRQKChrBlfnvVGrR8GNp32Nm3Gdbfj606aUOQfd0xo2bCcn3xyNcbXEG8n0IYwxgzKChGjLbiuto/whoewfyuABZGiRTrovcKt2IjljtCaoz7MGj7LxJObP8iXo1GeYPHddaRzbom66vuuE4DLefMCo2Zg=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB7480.namprd10.prod.outlook.com (2603:10b6:8:165::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Thu, 20 Feb
 2025 15:41:14 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8466.015; Thu, 20 Feb 2025
 15:41:13 +0000
Date: Thu, 20 Feb 2025 16:41:08 +0100
To: ross.philipson@oracle.com
Subject: Re: [PATCH 1/1] gdb: typo hueristic
Message-ID: <Z7dNFJcbTbqUvQdT@tomti.i.net-space.pl>
References: <20250116122514.211833-1-heinrich.schuchardt@canonical.com>
 <293ce7b9-29ba-4054-9d7e-0c9da9a6d340@oracle.com>
Content-Disposition: inline
In-Reply-To: <293ce7b9-29ba-4054-9d7e-0c9da9a6d340@oracle.com>
X-ClientProxiedBy: WA2P291CA0033.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::13) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB7480:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b23406e-b670-4dff-58ad-08dd51c5018c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?W//aB661WQ6S8sH7rxUXmqGuw3abgqBIWx65F8ejP+r8vA6qZSQeKLyY3KDE?=
 =?us-ascii?Q?rIjuFPrIvWnNq8temV4dBuoQCgGeumF2wv5pBFjSlLA82Zg7l7ptMZgUoOyh?=
 =?us-ascii?Q?jQAseYRCYY61Csg7oqPySdF+zmw4YHorCmk3LGmJowvhMs62T+2oNK8CzujX?=
 =?us-ascii?Q?C1piDpYP+vJRm0mirF6vbnrV3jlade+6crhvU22hd0g2IUw29/SI+dQc1zh6?=
 =?us-ascii?Q?xUt5Jk3t3ClzDPd0bdzPfMgiJrU+ywEXE1sGBIYr2v1Tf+cTdjWC/LhXN+kP?=
 =?us-ascii?Q?oYnBWdv07qX+fDPKyfOsGJoAD07PU919rjoI/u08tLMST3OEVH27vnzYTAuD?=
 =?us-ascii?Q?vlQZRX+iyy9mHFbtYugwNffYHixyB3/nWnjlQsduDyX1Ygu7rxVlTsLV9lIC?=
 =?us-ascii?Q?IteXCmffbXBu7PSsKObLSbsL398I8sd/5bKquwuIX3fDRswn/a4NCZCN1MNR?=
 =?us-ascii?Q?QTE6wwqVeec86tAri3TtbVjKCzeUprR2nGGDXEsnlqgKDW14XCD3QkI5bvos?=
 =?us-ascii?Q?pTd1LCf22H9zJaAMZInSesP7jlGEq1a7d0cZrmL0XcNO+S77wBqc54yXW5y4?=
 =?us-ascii?Q?xkdQOdjQeoLKCTL8sXW/qG1Xld1/9+G07kFvDn/Ysd07kebEVI7x0gHTDPVE?=
 =?us-ascii?Q?BwGWk6eMhG8X1wEzUiuYJnuEiFsehPRS4xQr48CRrD/MKLTq/TaQhZBiaYvl?=
 =?us-ascii?Q?jlFSjAEOOsGlYd5hWC4UM/921oUQyLh2LNXrahpH7B11aJAgfGq8uu2DkY9t?=
 =?us-ascii?Q?UjwGEDpt9cZ7kVMNrsAXGcX0CkfQJ14x4uGz3OPZmIaqFUhrADGJBnB8Aydu?=
 =?us-ascii?Q?9/4fnfhngXeV/txi4ffamHu3Cs3boTFoGiFrR8P+SrXepHE936pPCs/OLfcL?=
 =?us-ascii?Q?72XxvWjXuXa9f+0BhS7fm1GehxYfcqjKLgl/w6K0DlgQmxTXW0vaJXKRNTB2?=
 =?us-ascii?Q?lEmfC5O3E13zRleMEdOkZn3lh9YM8tjpH8UXpsd43r55tjelblyj4/ywHuwx?=
 =?us-ascii?Q?95fD9rxACEnRBZEKvW5htU476RL755pgxGwUBpOn57XbDgmKiOCBb2ZSlh9J?=
 =?us-ascii?Q?PH4RPSuTP8YrvHXUGFZD1oUt5nd9kt4i03M4J6XP92MTi3LauLIvqeTCPusB?=
 =?us-ascii?Q?0LcrnICxLnBYOC4z60I1TonZTgZZgxhLsGcA0DxkamhKE7GdxrCOkjwBnDDF?=
 =?us-ascii?Q?fH6nd8KXhzparE3+6ws3vUSgUDs0ElEJmJ+ZqApKkcmxzC5B0uYleliBgFJs?=
 =?us-ascii?Q?HVh2T6hAIJtlxO+81Xr/Neqfamzw8Deil3LGTkd+5m+W5zK7KJdSFLIkf1SX?=
 =?us-ascii?Q?UTqY3I56jizaQmiCJ6HQ0IPiIvaczpc2RwAaLm3aWzTF9go1CFxr7BEurbbJ?=
 =?us-ascii?Q?yb3u3eRp2iVbJOuSegG4X9enUoFD?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2Ts0haahju6f6KUwEbB5OSsO52C5P9/1pIFyarkfztnNml03DaB6sKTbb0ML?=
 =?us-ascii?Q?HwQuCPL3rdbQFBeEbLGRKmHU3SuWyrGT/3m+S2caUafloUjlLv5xJ7Ep41U7?=
 =?us-ascii?Q?bBI/EhPr95//Qxsr6KETcV5B/DBq9TkAV2XV7RCe0+Y2GaJYjn+uIdmKf+RY?=
 =?us-ascii?Q?NiPRpiKJXhZHxC0qpEDkvdqKfYmYH86dWXEgK486RH1l3ut1PgUJwYpQp3wR?=
 =?us-ascii?Q?H4QVD0Uzscs2w8Pkj+96j6/CIHpHGg0xEPBbuXd6Ca9WtTM6N/A8ngyatDZ4?=
 =?us-ascii?Q?KacSxBoIdBAmscqUiI1QVgv+Qo2FwnE1beV38LUqdQM1JuJd8RBGcM59stFm?=
 =?us-ascii?Q?Wg9GARFVTKB34XLUb87h6FedTMIim3vpe6qyfA/UfM/7E5IjZrUZD6mTrlie?=
 =?us-ascii?Q?LuaI46/DVoCdRlFKmOxTLBd9Uh0+IFjewhRlvd1+LAptLIyH22SSWNsb/XYu?=
 =?us-ascii?Q?FP/trSw5l/tetTjshUrCqcgZ2XPFfDPSvGjd9Sc378GXPmKQaDaRKJqbyO/8?=
 =?us-ascii?Q?oTkK6tRKVb0Vly+BrOW5KYJZAdVJMmuSxuT57il4KdfzWqBdwx4UQqbQ57iS?=
 =?us-ascii?Q?f5z/KUI1NFFLDOodWRkmh5Ggjb73alozB9gXNyli0IhBHlM6y3jps6rXEKF6?=
 =?us-ascii?Q?j/klDIAP1S2RxzuyarzUn+qc1CN+Wpf3JtdcDHEPQLSqpXz6XLStmecZxK22?=
 =?us-ascii?Q?OzlrAA98/8uFixC/mybl3kT6yh0texccmV7HT5O0nZnT+snTsza/pbnChd63?=
 =?us-ascii?Q?NrpHkk5j2fScCA6MEzuxuvXlx4HBCS8qYrYRcmtCi5i3L95qi/4yMzzfLX1F?=
 =?us-ascii?Q?wRKheGRpo00La7Rzp79VfGdNkVx99Pp1NZPuauXw3nWksXhYbeFyVMLjCzYs?=
 =?us-ascii?Q?nGD2ffhHxHChkiX4kDNiTA9nC20uZQDFWQyqhS8EXvcFxPagYWlXDZxP6GpS?=
 =?us-ascii?Q?8Z4ar8DUd1X8Y2ZIhFm2xLsmWKngqrfZOx8s/3eDC646/MxwJ0xECHGds1BS?=
 =?us-ascii?Q?bpwP6hJRi4l08wFE5I7SQjZIQtY9SnOr6/xQkP1Oj1UZLPFXM+7mYBuIU/tO?=
 =?us-ascii?Q?jkhTIBlhhHnRlEwtMr5XjYzFkyMpqEgqTdi6ZSaDlnEtjhWtGcwC/KiCnaAX?=
 =?us-ascii?Q?bPEw9Kt/O3NHzJAaE8Ua3Qz4SOIOLb7/1qG69ovXx0HZI+23I1FQGfrDyW3d?=
 =?us-ascii?Q?uWVj82oJwHilP1TH0eEPDuLVXJ7nm2VPnFOoaFBy+CftW1EGZrLe4ShG5CKD?=
 =?us-ascii?Q?zW/kq2RCWZ/hZMvBtHNOh8Ej4swhURIhS10s4gcGP9XCPWXRHkURv3xXLIQO?=
 =?us-ascii?Q?+kq9H24/fo821COciLmFDlGEvcDXyIiCEWTKo0NUKlkAemzi7T5G2zQo3NhI?=
 =?us-ascii?Q?06HucbjiP+9XOi9wOY2vctnQh41bzh+11rdeVPEIKuPNYNSM/HcZwXy+gWZ6?=
 =?us-ascii?Q?4CGapcg0HTjrVr0LRgeRQD4RBgb6zKzbSG4kvhrPeV4Z2YJ1rd9XUKhXkF7M?=
 =?us-ascii?Q?RHl/s0TnEa8hnPhN0F0y10WSoWSRD+IGUR5Whf205CGDr682JsKuVvEl6Ukr?=
 =?us-ascii?Q?ZbrBLqjAyCzcSrw+LElTBxVMAFf4A8ZOMEUzPCr9?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: oJj2hlFwq/2tbMxkVZ4Cyrn9K5SHDpFcIpTOFnsyYSab+BIdoxJ3Gpx4Hzj2JaxNGhykwcI412FQfCx8Js+Rhu96Hdh/JnVq+GzcJFl3lMY/eSGE/8Z6C87G1KbmtOaXrpgviwunUYg9XhAZYql4YCgEvUC9XPxp7ZwpO+kzQYc9fZlcLcD1wSFMd7bN8L2tLnNI0Wx25435lfmVgP8/dun6jnNUM6cCTIWnrINcPlUhJRREGa/f/zsD7lWM/d7oPdokS9rTvMUODMTjIub2ip6s2+sFF83/QEa7fskEjEI0VEHfuRfYwxk8vhfh+m+/7Fh8MjgnkgoOvhZnhQjP0bzBeVoy/zGbhaOxDIiPNJMDofTATDEAdQ5AQByD6TXtIwT4SVfCKBEvJCy45MoF9Gg+8ngjuF2TXzcax6ylOOhYUK/ll8LCF37cpGrtCeE9JEdKMpChaDVKCF3aTdRWsfP5tAf0f9w5r39C9HqsBA/9NW8+71/ozKG35NjKvzpBCY9IHjs74FpjBKo5qT/BjzISoG2XwtAM3/KfE0I5kVuONaGL+2Gg2HRBDDfRFAl7wDzmpKHaY61E2+kRHiUdeowUKh0otKph5vEWc+6z018=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b23406e-b670-4dff-58ad-08dd51c5018c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Feb 2025 15:41:13.5548 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i902GI+E+8VEeL5IgP4MCxBebZkLxvvBVWwxO8KFMLYw5wiKJ0u2nMOU2vC/fI0Q61ZpTRssjhCrnw+8qVSSkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7480
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-20_06,2025-02-20_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 bulkscore=0 suspectscore=0 spamscore=0 adultscore=0 mlxscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502100000 definitions=main-2502200111
X-Proofpoint-ORIG-GUID: OAU7dT52401V-kqGVG-S6Zpcausj76eF
X-Proofpoint-GUID: OAU7dT52401V-kqGVG-S6Zpcausj76eF
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKYW4gMTYsIDIwMjUgYXQgMDY6NDU6MjlBTSAtMDgwMCwgcm9zcy5waGlsaXBzb25A
b3JhY2xlLmNvbSB3cm90ZToKPiBPbiAxLzE2LzI1IDQ6MjUgQU0sIEhlaW5yaWNoIFNjaHVjaGFy
ZHQgd3JvdGU6Cj4gPiAlcy9odWVyaXN0aWMvaGV1cmlzdGljLwo+ID4KPiA+IFNpZ25lZC1vZmYt
Ynk6IEhlaW5yaWNoIFNjaHVjaGFyZHQgPGhlaW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNv
bT4KPiA+IC0tLQo+ID4gICBncnViLWNvcmUvZ2RiX2hlbHBlci5weS5pbiB8IDIgKy0KPiA+ICAg
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gPgo+ID4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9nZGJfaGVscGVyLnB5LmluIGIvZ3J1Yi1jb3JlL2dkYl9oZWxw
ZXIucHkuaW4KPiA+IGluZGV4IDVlZDllYWIwZi4uYTJjYWI0MTZhIDEwMDY0NAo+ID4gLS0tIGEv
Z3J1Yi1jb3JlL2dkYl9oZWxwZXIucHkuaW4KPiA+ICsrKyBiL2dydWItY29yZS9nZGJfaGVscGVy
LnB5LmluCj4gPiBAQCAtMTAsNyArMTAsNyBAQCBnZGIucHJvbXB0X2hvb2sgPSBwcm9tcHRfaG9v
awo+ID4gICBjbGFzcyBJc0dydWJMb2FkZWQgKGdkYi5GdW5jdGlvbik6Cj4gPiAgICAgIiIiUmV0
dXJuIDEgaWYgR1JVQiBoYXMgYmVlbiBsb2FkZWQgaW4gbWVtb3J5LCBvdGhlcndpc2UgMC4KPiA+
IC1UaGUgaHVlcmlzdGljIHVzZWQgaXMgY2hlY2tpbmcgaWYgdGhlIGZpcnN0IDQgYnl0ZXMgb2Yg
dGhlIG1lbW9yeSBwb2ludGVkCj4gPiArVGhlIGhldXJpc3RpYyB1c2VkIGlzIGNoZWNraW5nIGlm
IHRoZSBmaXJzdCA0IGJ5dGVzIG9mIHRoZSBtZW1vcnkgcG9pbnRlZAo+ID4gICB0byBieSB0aGUg
X3N0YXJ0IHN5bWJvbCBhcmUgbm90IDAuIFRoaXMgaXMgdHJ1ZSBmb3IgUUVNVSBvbiB0aGUgZmly
c3QgcnVuCj4gPiAgIG9mIEdSVUIuIFRoaXMgbWF5IG5vdCBiZSB0cnVlIG9uIHBoeXNpY2FsIGhh
cmR3YXJlLCB3aGVyZSBtZW1vcnkgaXMgbm90Cj4gPiAgIG5lY2Vzc2FyaWx5IGNsZWFyZWQgb24g
c29mdCByZXNldC4gVGhpcyBtYXkgbm90IGFsc28gYmUgdHJ1ZSBpbiBRRU1VIG9uCj4KPiBHb29k
IGNhdGNoCj4KPiBSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9y
YWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
