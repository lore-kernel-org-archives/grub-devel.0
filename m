Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07B30D1AD53
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 13:05:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t13hc-0004At-WD; Wed, 16 Oct 2024 09:04:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t13ha-0004AQ-FD
 for grub-devel@gnu.org; Wed, 16 Oct 2024 09:04:34 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1t13hX-00008a-Ol
 for grub-devel@gnu.org; Wed, 16 Oct 2024 09:04:33 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49GD0ek3004618;
 Wed, 16 Oct 2024 13:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2023-11-20; bh=EjpicN7eiJ4cV4UiawSDLIqDe3uer+egVwWzZLiDUGo=; b=
 FSNHZjQbwzh2E49xOMdAzRdc6qpaNHttqobCFMnknzQjF9fbHL1j79vQ+i+KeHJL
 0CWKz8U9Yzafrvvy8xlXvz0ellbwKapUDn406qv4DZuStPirGnq83yv08Y6Paa/Y
 u5cUoof58x6GJZV1dRbeMdDCqogrl6N9+3s0kt30EMnOdBTYpLjY81ugBYQFumft
 qlJuELbleyAz56m1OGBnYWTyhgoSvjbNL5j+H9jraI/ViRdcTq/Z2ON7bSTREpRr
 Xx1RUcn+YS6sOFmbvckowBAfeLxCHAJGUAQz4jZuUcVih42qziyPIK6WE6me/Jzd
 uxgs35PoqPFGfmGE0J9LdQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 427hntbqk1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Oct 2024 13:04:25 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 49GBIRhO027127; Wed, 16 Oct 2024 13:04:24 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2170.outbound.protection.outlook.com [104.47.56.170])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 427fjfca8h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Oct 2024 13:04:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hRlOlPQBfLORFK9UkyD7YFe2gqXNlIfwwt8JNLQJEjNLber/WxOB4RnxfA+6ikSVDWq339apzUbMs4Xz7PhqYckoUCwqJY4JYZGm1wH80cULP/T1fPN4tnNDuxghVzogbnaJnqITrZRLSIbFR7u3bCUUoTfszOEsPZdGBp+MCD6LXJVJmSRh9wIfwb7aqgkKVbnJnQl5E4DTg8OlR1r97pp2Br1yCn68QJjnP+bVPb7J/FSfb2OILtwW3qLcW4mKAELMk8nSil+cCK1R6qF8GvbHHm1TaFVd7nook7jpRLEzDqUV80LwidGJ9vnISo/cBd1bSyqx/nahvtPxxFsjAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EjpicN7eiJ4cV4UiawSDLIqDe3uer+egVwWzZLiDUGo=;
 b=v3QKuMror6rZv6qa4yEBX35D/14zbEr6oHFVPyuSLbrZNJSTgvHtLou3me5ksQJrJxmlfr//krXywuuHFnsnzqF9f1RvTRQBFJl91AcmKUO5Re0ToeRoF8nCevUIicTPsOf/0Szo0oG21JiOxMtBDWM6FUjnbHXDUnnEERrOGPZi8cf078WasQHFlPUaFXrjztJS0NdcXxg9CzgSS7IfL6npe6Oamn+12PYd532Wx3LxEXHpVuzjo4V2CnpuITgEeeVd8RT4ywM+e1S+cncvgz5s0ymZygdyyAtFUHVEuw4u9yWyfgC+voWnliSersM7XSL/Hh9G42UANHe2pzno7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EjpicN7eiJ4cV4UiawSDLIqDe3uer+egVwWzZLiDUGo=;
 b=h0JIUHspuOXZO2lWZEBCoiujNxIDz20REjsCI5X6tT9YLjvRhlN9ARiGBc8nzB5BKAHLsv7gYVvHFRwEzOuFt3KMnDw2aQzCgBCRdBFF48D62mP2cuTsOXR0OvmEeNFmvuFONLeM4fa3hxoNBQZbDEasYst/XtPg5aLT3BDFBvU=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CH3PR10MB7394.namprd10.prod.outlook.com (2603:10b6:610:149::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8069.18; Wed, 16 Oct
 2024 13:04:21 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.8048.020; Wed, 16 Oct 2024
 13:04:20 +0000
To: grub-devel@gnu.org
Subject: [PATCH] nx: Rename GRUB_DL_ALIGN to DL_ALIGN
Date: Wed, 16 Oct 2024 15:04:17 +0200
Message-Id: <20241016130417.9780-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: WA1P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::28) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CH3PR10MB7394:EE_
X-MS-Office365-Filtering-Correlation-Id: d182d356-88ca-4658-2a25-08dcede30cc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?a/BliGCHb+tzIBrBQhnGvsu7tyCPdyVtuLtg7YNzy/mU8WGOP4TF125WkmRJ?=
 =?us-ascii?Q?m/AZ49K+5TM1haMEslOeRyz5jGmHhwVkHvnfgK9373qEvSW7FpE9sWZGcU8R?=
 =?us-ascii?Q?vH0rWi4db0fJXtnSxWgl84nOSYN6zPn2v7NKJrCtylaDuToCAU5xIRJKTeGf?=
 =?us-ascii?Q?TP3IUaK9hQBOwVTuHUKGai2oX713bRo7KYYWr9DlfGBcnnO9o8WjudkPNpXg?=
 =?us-ascii?Q?CwKb36ih9Emaovk1huzPsL0ZScthaypIt1FYAqwlHVgbeH2hwJrxurdlEuQz?=
 =?us-ascii?Q?Y4GMQnqodqxJHgx3uLPjY9Y8nvNfcM8WqH9xVjYWusQ1rAqqmOWbbQepPQcD?=
 =?us-ascii?Q?2/K9z9rxinMcrKhpNy80+3aPDhiPYul38K5e8z3l9jz8uBV7gxy2lJHYcAy/?=
 =?us-ascii?Q?etpxXVyILULZNM5fRQ3qb4r1sZ+LwWCMrhIBsKl8MJjdjth1qx3y62W/RqAD?=
 =?us-ascii?Q?3F0vPktLtEeaXqmQnOXwlGJaz16ASp8N3Id5c2Ie7G4xm9AJGKHL30KXTsGh?=
 =?us-ascii?Q?olI3SsoV5KjadOCaDpvu0bljKXsvHvyN03pN9DbvmuReC/Z+/1YeTHRSMaMV?=
 =?us-ascii?Q?SLOh0JqQ18KEiCl9PYbKbV5HnabE4zM0KrEf3xA6D1yU8WdJvpDsdhZvo78M?=
 =?us-ascii?Q?PHpKPRw/ctQa6+C9+VSvtnPVu4neGvnbzsDU+30l2mcUaWNF1Y7J9jJcEKwR?=
 =?us-ascii?Q?LjlNFMsOxj8C3vlXeppkiRzaJU5GvUtC1TIML7C10O4B4OZlOYqHmGA+IITQ?=
 =?us-ascii?Q?DR8qiPFRCdgU1n50Mix2OI3l9o3o0fJnM4UP+hTqJQuZhWI2UCaRXKB+mVj7?=
 =?us-ascii?Q?9pnQEuy/Hpfg1+oauC2z9T2YexqUTxVCM6Ug7qvrdff894zOCVBEIKfKBHzo?=
 =?us-ascii?Q?zrNrR+4A5ePOMU1GiPfOkF+06yEQqwQVvBsSmViP5gBizePqw8GsSFpeZ+UG?=
 =?us-ascii?Q?Zv/KhnxWpQ9hdY5I/ZEtRCns69J3sJddGU+Sn1nx7rvDFZdFuXyywnfNRTLM?=
 =?us-ascii?Q?rfmRE6oSpX5ztZluE2QuqGVM1+BOMz4V5EZZ6neXz5p7bKsDPJineE2sfpY2?=
 =?us-ascii?Q?qDqiKPUpoLK7MOJ+yAl2Lqx3yYcfmsOPkNAT7rv86CZ8fZdu1E2narMZDqDb?=
 =?us-ascii?Q?ujum/dD/UaBoX2ugBvg87qsHb6VBixC1jdJF+GV8ANGM/Zr6uAFQjTEISAEw?=
 =?us-ascii?Q?2VdTqalcyE2us5FPpatkc8268wHabNpe7OVxza8MBQs19P0zFrOGBeFF+jUy?=
 =?us-ascii?Q?2SNkf4rB6O75pvz0qjwkw9kh0/QW3XF2Be/NRkEJpw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2rTnV5HV6llRGsqtg/wfirBXqAN6CMreq8cOrlwteMnREHmga0wGeXLP1U16?=
 =?us-ascii?Q?kVGjchYh/N60NDlM3+hoJyI1BB4bwyM1LJnao31Ce556ZaeF0+c0ktNvE0Tq?=
 =?us-ascii?Q?1i4vaeb64hT1j7JJbNKcw0vq7Qs0GqwZGEP/npGPiheEo8KPEygDc8ZoBIQ2?=
 =?us-ascii?Q?mk3KXpLSb4W5sWn656YK0niFs5QhSVJqirfLqVrNd1WMTx/jUXsWILSqm/SI?=
 =?us-ascii?Q?zda/DQvOypp2X8NG//7JXxsgMteoC6rbh6wjt7MHCGMqKZ+NpqapIYq48gSb?=
 =?us-ascii?Q?UH2KDau68po3FeZ23yQ8YaIn/v6B/LTD1lpghTfwzlGpZZ1nG7G8gx8d1cYu?=
 =?us-ascii?Q?TzmO9tBAyvvsndpMYibLsvKibOZgpX9Z/2t41idxy1Czz53Pejvf6ajTCbOA?=
 =?us-ascii?Q?sgO4njpKdh/uE+cwSs2n2NutPu444eRf5bE7ue/zchrUD52pLXpReJlptyOt?=
 =?us-ascii?Q?dRqkdlcdXaibnOP+PbvrQ9NtK0lRBEU855YCoBcMjR3mP7zkT7F8uadRl5NH?=
 =?us-ascii?Q?Yf+I81db2oFk7wA/SNt7dD2xqpO2eETuqNTG+4XBeomIEM1eXYa/OpKH+Or9?=
 =?us-ascii?Q?IyQzjK5MBX8zkkpCMcEPRB2PpKt/6JuTj72HIWEe9Hvr+21uVeYLrUi9uE+h?=
 =?us-ascii?Q?r0XHf4M/ajDz20pWRdzCGeGdPA2NCfowiq+e/SLyJmJvWd2a2Ms3xPYlrNl/?=
 =?us-ascii?Q?c5g3OKmjV15KoJq1hMWvyAgS0AXTwkPB4pQjnp323udOFvz1qQznQvH7neUL?=
 =?us-ascii?Q?twawdbujSpLdabtMoabuxo9oNHxXkK0HHPciTrqfyITMHCwaxjc3iDvCYGdq?=
 =?us-ascii?Q?iP+RrMnA0SLRXWud6atUs64LZUYP/pGuHiLqSUMw6pEtsy1hdgJhxEN52mTH?=
 =?us-ascii?Q?DTW0njVgHaaYL9EXLMXzrNg4ieUYtbLixArCtr/02sLXESRb0l+jsBRGfzIK?=
 =?us-ascii?Q?FPHGnQ/6T+2o1wdTqd5OS/sSBz0YqX6aRNNJQIKJuPoCwgf7TS92rPPpIIfq?=
 =?us-ascii?Q?ycXl+qvAOKSypk+U5bO8AVj7pHHS/Vk1CCWDCNsuWbqsEqwfsxEvC/xAd3sc?=
 =?us-ascii?Q?EYxHk7XSHVTyOdHeQ0IAJOPv3MubbZBz2iZKm50tOZH1tWUS0mfooZuqUKGC?=
 =?us-ascii?Q?JnGCz6DvcUvFDJ81Y6V7Q1WX+ZLrkWWn6q9axTVtrCdkoO4qPRa2cxOYnRez?=
 =?us-ascii?Q?YBTL1qIBY7n/1pOo5KaVAsZCJNXqvIhCTQsIg03bpeACg9GDWcev/mceXPTR?=
 =?us-ascii?Q?gJhIBQsXoZkY9P1K0ZzuVQpjGYU58fXXf98bWO5Pf2A/JNcjQ6XtRnn23wMj?=
 =?us-ascii?Q?ekVeCMFimvikLbb/xEFJEe/rBUWgZRmmAF9gVngC9fSnXqYr2Vd7LIyENXqx?=
 =?us-ascii?Q?6rAtszMJC8t7WB0LBZqr22w6A6FI6/dg4vjA/9phmER4XhrB3X7YBNX9tTch?=
 =?us-ascii?Q?Y8YxkqsYpBIvbNDvFl194rbU/Qmkzgm6GE5S8zqDmFseN2/rX6rQdkvI10dh?=
 =?us-ascii?Q?qp5L4smUn2fQiqWRgXGDi6sun5fRrGegt3JNY28rJEzH9QpaZQ6k5OcrXSgg?=
 =?us-ascii?Q?2WKnKUi08wbMinEp+KGcwvCisQvjXwfxwdGVrbCf?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: vMJaUC2y9Mx7HvX/7Z06mlh8cP+y6yViTuWzOHyDl75M+VbCTVc2cmr7ThMQ15eErOHg2TcQuOIWxQ8SQACu1beCEs0lfCNhRkesZbZgw/XSiv8om10wh7TiYeJO+HjPztObCmm30YB3IWMNEU2tp2GphpQxt+4iFPIDPqSdvTNmAls8UssGQGaImDeAhXwx1AFMzZWdvySPCvXSJdrF5jqFIaKQdrYMDI2VVWyaI+5N5jLGFTKDEjuiaXDp7sQfcpsE6UAAoWAfW2fErLZDbZgRPbA8aGRwSxyMbr9Wupe9/XjV8wf75Y3Hui7g6CCpfFe+c5yaCflLOl70asG8ZWliKEQK5EMewD0yUkbxR94XIajZsHzrz2Pl63etB/5+sTieZMCkUATBeYhGV21cfKbePEkDPEW+lBz75wXasS1BJJ7dthAKd2npXCgsDp4IBy+DFe2aY0PyLztoiVPjR8MbQreOsicQPEEQe1QRFN9DSCwtVY9ulvdx9lWbIWZrR1BmYF1FKXZgSnoMcQ9GK2gSnntl/8daa7Cj7ZAvnzzh324UQGKw7OELwNvfDVBOtUw44yv1uXxyQcjFMxLXemJGFGpk7BRLtStQGB7hato=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d182d356-88ca-4658-2a25-08dcede30cc0
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Oct 2024 13:04:20.8739 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aokC/eGFhXwA9L2xgdOMIHtV9eTQ3HcWALe1lRM4QP1ynxx93wH3+0cnC1hYcrTBlzfmVYJNneHpwtEn9DlF5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7394
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-16_11,2024-10-15_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 spamscore=0 malwarescore=0 bulkscore=0 suspectscore=0 mlxscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2409260000 definitions=main-2410160082
X-Proofpoint-ORIG-GUID: PFDUD_-jvE_oDOG64CfK-hqVBp-lV2q0
X-Proofpoint-GUID: PFDUD_-jvE_oDOG64CfK-hqVBp-lV2q0
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 jan.setjeeilers@oracle.com, phcoder@gmail.com, pjones@redhat.com,
 mate.kukri@canonical.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVuYW1lIGhhcyBiZWVuIHNraXBwZWQgYnkgbWlzdGFrZSBpbiB0aGUgb3JpZ2luYWwgY29tbWl0
LgoKRml4ZXM6IDk0NjQ5YzAyNiAobng6IFNldCBwYWdlIHBlcm1pc3Npb25zIGZvciBsb2FkZWQg
bW9kdWxlcykKClNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vZGwuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJu
L2RsLmMgYi9ncnViLWNvcmUva2Vybi9kbC5jCmluZGV4IDVhNjZlMDg4Ni4uOGFkMDE1YjA3IDEw
MDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9kbC5jCisrKyBiL2dydWItY29yZS9rZXJuL2RsLmMK
QEAgLTY0Niw3ICs2NDYsNyBAQCBncnViX2RsX3NldF9tZW1fYXR0cnMgKGdydWJfZGxfdCBtb2Qs
IHZvaWQgKmVoZHIpCiAgIGdydWJfZXJyX3QgZXJyOwogI2lmICFkZWZpbmVkIChfX2kzODZfXykg
JiYgIWRlZmluZWQgKF9feDg2XzY0X18pICYmICFkZWZpbmVkKF9fcmlzY3YpICYmIFwKICAgIWRl
ZmluZWQgKF9fbG9vbmdhcmNoX18pCi0gIGdydWJfc2l6ZV90IGFyY2hfYWRkcmFsaWduID0gR1JV
Ql9ETF9BTElHTjsKKyAgZ3J1Yl9zaXplX3QgYXJjaF9hZGRyYWxpZ24gPSBETF9BTElHTjsKICAg
Z3J1Yl9hZGRyX3QgdGdhZGRyOwogICBncnViX3NpemVfdCB0Z3N6OwogI2VuZGlmCi0tIAoyLjEx
LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
