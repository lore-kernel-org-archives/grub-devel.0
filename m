Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3BD77C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxC-00075t-QX; Tue, 18 Feb 2025 13:04:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRx3-0006Vx-Ny
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:09 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRx1-0005I9-MM
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:09 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMVDo004559
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=m1TVqDW7nCfwBfmCOb
 HAYGZmZeISm75czzoWXTpiLt0=; b=NTjMjwwoExIpZpEhkm/TIjq3rlsL4LcBYu
 i0YfZYKnTk+AmcSRNQ4QSMhvMDH98APMhlPr232rtheJvjhXxGgnfgYOpBTzv/4U
 5b1fsmbiv59Yrlll/wDmAm64eo2HxWTlxRmUwdrLhZm264bqhwVO6MQOczWWHZJO
 IzLlDhk7Z2jMpHwO1flKd4TjAiCvK84fW1/wtVAnzywWnREW0UIq9bbi7/shO+tu
 10RWfFxyOPC6d3M0wzkVDDPE2UdE+79+ry2fGpDfCDFHRftSPNizc1rjx33hMh/G
 cq8umLMZdpipEfx4hm2DLTGCoGl4YnBQK1e1yrM4hqihBV5Fgenw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjybyg5y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:06 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGbj0t038698
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:05 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcank5n-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bZtzuUUkosjrKIGuv1O+uzvXmTWsYoa73K4taMznJ8Szfki9DyptnoBFuzpTjI1KHUQ8+gaR+kHFzRu6HRwh186MU1cLH6MEE8sufxiDoGcrJ0TRAnF0aYUXgILSl+Ybyr1gJaQRJ/uCBjFHBUfLEWvskU78G/fay4qVtWE57Hv3XSu2AxrPiRXVGnXaV9J+jGne41j5RmiVXDR/xHy7HfkbBj3ZHAo0isojg9UgBrnLlIfD9fkTD3ZeY6sbCC6HtnYSsF8pY9DuvByC5chD3xgC0yLjUsBynDdLdAHbxnqAx6EwWPWBh9zsCG3eqhWs7bIEcUS7jKTLUlb2/3XdXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m1TVqDW7nCfwBfmCObHAYGZmZeISm75czzoWXTpiLt0=;
 b=EcriYvnVm4TGmEfIbG+TYIz774A9k2Ytlt3GSPdSQXch5aiDMEZgcTTQ3xg+DcHbZLq4IPAPzCCihFocXaivIrLR7x2RbLvRJJrte7oXllcMEsrdU2n1F6bNvkJnLZwgQdZX2tsBYP7BndLY5JkHHgUHtba50b3d2OFEg9sWH3CQFQNBOUK3JIZgOsK0WWCnFNxJ7A0NRUns/gd1dB73b5XehNqv/hULort42NPsxTQcXGh7658I6gXLN1TVCsx+Bs+xdwjrc9bwtTGIioFByBl884+yIOHg9lZUwFzu/OwMa0LPAZ4B0rGg5KMTMRM/BPo2L1MmvoFFgS/Eb92BvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m1TVqDW7nCfwBfmCObHAYGZmZeISm75czzoWXTpiLt0=;
 b=a5r2U8kE3tSCFji31ynlMFZn33ZeYqij4L052rmnJDn2Ym/YuuiAoszf98cZxnz7gPkBIBaQRNv6tfmCOjawkkPFky+Z0mUdOKyR+e/pLVVyBf43HN3/IGmlzhltclBSd/HnIkswf51THPt7bcek6zpjtu7Mf/GZ4OEJniN+XuQ=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:59 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:59 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 47/73] commands/hexdump: Disable memory reading in
 lockdown mode
Date: Tue, 18 Feb 2025 19:00:53 +0100
Message-Id: <20250218180119.16617-47-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0007.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::11) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 6393c51a-2a4c-441e-c635-08dd50469e8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ZrbhFT16q/0MGe89rEjbPBYQyUgqLbZQI/ueUlOeW8myNg5ZomJI2nll/fCV?=
 =?us-ascii?Q?kTcy1eTiRn7ZA63R5azYCingKsCZDm3G1MI5yRM1waHWqZZ75vMgYUqHCgYb?=
 =?us-ascii?Q?ig7kDQIe3+dER4foeMSceONaqaAy1NMd0avwtQlr6XmcddkiI5PGXSVlIM3L?=
 =?us-ascii?Q?wq2Pkq/3lf9Z49c+5Ymg93ys204nW5wQg0BjsGZwxQHDImCyUF4wfkAnxgkj?=
 =?us-ascii?Q?uJjEmKIsi9RRciQu8Xois8+T3/nbSdZulR4dIPl/K2Hyr1ko0U4hNy7/Hykp?=
 =?us-ascii?Q?6zATf91t7RsaJN4reg9/D6Dp+KDHZPq1kZ1rHU0FZg21OKxljXTzM2iSmHle?=
 =?us-ascii?Q?8gQ8kdgVtkDZbg18zTEXhg9wj0XspmZAUrWaVLzfQIM25ubcStBrk1SfPuT8?=
 =?us-ascii?Q?vXTGzbiZvqwUqJqCaML+1TQMC1xykpdocXqJJEJwD57RQeO+rnwHYrjMoIWx?=
 =?us-ascii?Q?wd7upSdYGUfSfDD/TjKaW0vvIC0CZfjj3/6IGbFFB1ctDTB8vyXMm1uUgMbq?=
 =?us-ascii?Q?bPZ5H7bgyihjrjEx6VXO1UAaeNhU7PKgL95exGHJpcZC1j8+sipPJVCZ6iyt?=
 =?us-ascii?Q?TEQdEtLCfzrHSAwOagESRDna4UwTUM9sivNKmPXYSTLEJLXR44tke4PJIJKq?=
 =?us-ascii?Q?EUhjsRepPX4dwmypaERuPM3CF6LDLJ/cwNljQ14wFzSZYc5N3TxnDSyslhxO?=
 =?us-ascii?Q?iinHNwe1DBw+mxdXJgCJtTl7c3qBSSK/vGo10Mzefyy0Na7a8dJP+lPcNfT3?=
 =?us-ascii?Q?N7NMKJzsAYs0nJPPGhRV1cER02Wk09dgAGHd350VY4KbJzKptTF/2p/Wrs/a?=
 =?us-ascii?Q?VwPq4Za9w7Y1qQ65OlDTP422e4FUaY2KRZOU+iSNqJiRIf33aUpgPLBtTpRB?=
 =?us-ascii?Q?XjfflVFOm9toKZOM93d/ZV9DTCbz1xHXJS62m5DWGEXTrrQV3FIvEWXX2SNe?=
 =?us-ascii?Q?SRLw4VWEcyD+2/VSCkge5y5P9w9Y703KOA8//NKXTuWCEMOC2t4vJkgz4ZqC?=
 =?us-ascii?Q?lYQFSMZoI9KsFvLxCz0muWJEk2E4NW3jzQ9KtktnHpP+SIz7ZRsfxsJevYHz?=
 =?us-ascii?Q?mURKUJqR6B03NHq4OdDBMPcocQEhU3bWrwCPyBqyt+6kgWhv6lVmFI4QSBRG?=
 =?us-ascii?Q?i3MsmX5HrPo5SxmiEiXFtillVY6qe5PI6Jo9egY0RMWEVRMf0HLYbPlwTqcz?=
 =?us-ascii?Q?c6/bJldJW4guQnpPGIeeiUmpyW+nv3Ga+tVSwESGltZwxuuRukZnL+/iAFEd?=
 =?us-ascii?Q?O/TaVmdDPDaVMvNLdoLMpJLl0d4peq52vXIKFtShIugul5X4KRtyn3tzA4Q9?=
 =?us-ascii?Q?wZb/OQJuyeIPivhKd8KvraEH64H97R5CuodCdDevVHxuJNDYO/xBJjWZXC8T?=
 =?us-ascii?Q?i+H5lEtOa9AJDDwR9a0KZYzi1/hk?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8FCwLXCVcWlgwEbGnLHwvMXqt8smL+wTxNtWpS2ps4RQ6hw8aJzeTjqjqvEC?=
 =?us-ascii?Q?6UFAAap8jDKQiOfIaF8BLoPr2k8yVxNVuJb0reeAYPT96XDmdytqHt0vk1Uy?=
 =?us-ascii?Q?mid6NmCXjhURoFFbpwLQVfxlNLOs31V/lOxd7d91lVnxjiQDVpZPDwkIwV7P?=
 =?us-ascii?Q?kp39YrRdLkzloHxRa4v/jxBV7A+8agjv+S9asGKh5ZOmsLOP1bWIS+hZxtIY?=
 =?us-ascii?Q?G1mzsS7m6YNBY+hrjWS35owsiIF4kT5cGIYdwSs9yW9MNvFvUF8lfnMiP/PL?=
 =?us-ascii?Q?JAUttixIsrICn+ireL2ZbdOsFRKVbhF00riQ2kQCkMTrT7dTFtRzq+FdCBx5?=
 =?us-ascii?Q?iMl8S84EMw/aZyq8lShAtFtzi8ie145iLtweE8UyYfpbRjdXoxSwQ+QCcyOC?=
 =?us-ascii?Q?lvGZ+v4NFwvO5t0IpzDRJB8NjS7FWPCS9Rc/TjcijlvzO4xLz0JMq/3a8t1Y?=
 =?us-ascii?Q?0TDJQJUl/b9xcImcB/iyiv6wZRLU9iFReQSGldTRcC54aPe8yR8LdaoANu/l?=
 =?us-ascii?Q?fkKV16qKKWN5s7Tk1wions5tkrLHJthnCF3cFQwEsKj9rFqkfQhU0ZXT5/me?=
 =?us-ascii?Q?Bvy7XQ5c/yQmnUkzkTNBo2UWiWBN8Ou/HiGdaeQsWzIU2f4Y4l84FH+EgPyJ?=
 =?us-ascii?Q?gs9nDvm9FlqNf5GCfVQmusqUcOH4EQUihdqdNbf/Av7RbJIlwUd0XCdOis7L?=
 =?us-ascii?Q?lSW2RGYp8a/pnoSoQRNRmqcsGMZl9smPGtje1yoFxjbLNUQ2sZDE3ksKa9LD?=
 =?us-ascii?Q?NW2pqEup4Zxxz2JEm8kwEEKjD02lcdp4dLDhV/B5xPNQn0Adi9f7RcPcuVlK?=
 =?us-ascii?Q?2Es1T4FyibGnhbHXcgUJ+1uSxQbvgNOd28d7FNZ/nitYbO3CAktjaEk0l6R7?=
 =?us-ascii?Q?FslbSrar8sQj5X/8Qy9BMCgjOOLc6UHePz1sshc0lRTtzFEVDDqXyYTxHbwf?=
 =?us-ascii?Q?bcfPafiC7Nhd9u5kHngOXTLhSv6a36xasLX+tcjKYttuGjUrfDCLrUE1UEOs?=
 =?us-ascii?Q?bAJKII5shXEkMfk/2UMY/tDPK77u8i8+kwMcijPoZr7nBwgskRaYonrAt9xW?=
 =?us-ascii?Q?DWLM2UEzONsYfENAaa/Pk80tcMp9PHP1nuWykh43bBTUEOsGzH3lAopZ5O5L?=
 =?us-ascii?Q?Yi5hB3sAe/HLQy+D+oiRhr6V6nXt6LjQvyDAuFGP4f3n9sOkACGR/nItRWFp?=
 =?us-ascii?Q?VFfvqOt4ZCA6BxttIyXMHfPeRvUs/fwyjHRzoV2z7pQ2mXmpkvGaqCFE6yWD?=
 =?us-ascii?Q?HIR/S/yogBDs/eGaFgF0cv3LtgwuniLFjRA5whqf3K2xrl8sBzcFIZ/YPuCc?=
 =?us-ascii?Q?RuwTas5/y9JQN6KZVVCRlF+lPluCjBzPXnVOwBCzeUGwwb1rKo4s0vbHdGe1?=
 =?us-ascii?Q?CibEFBV98fgcCJbrq6YQ5QZtSs2IMTNOF0nqYL6gnR3c4O5DDeS/0FgMnkbR?=
 =?us-ascii?Q?uV8tkR0uBlzwFzrNXWgf17sIQHaD7dyV+FLXXgqXR0BILKJCRJid1x3BtD5d?=
 =?us-ascii?Q?7rP5noQeO4BnJuMFXM/TYMcG/iRuIin/5Xc29OS+RxQpjz+W9J18C3eL+FFH?=
 =?us-ascii?Q?PFUQsooa4WX6n63aKDEXTQJDjnYvdmsLB8mZyArkWJgsmBejvVpsxZ8SsG4E?=
 =?us-ascii?Q?0w=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: kz4FNDb9uaVNnsR0xgWjV1mQy+QU2cHtqPqSse0o4a06PnafEj/thqg/fQUoJQ77ioaY9pGsoweWtSYpBlB1bkSKsCiA+zwGIAcbBAHoE3R2SbxmAXsVgoYIs0FeyYSF6OntScZv/k9yQK3H99XALhyIMWouxkrVgCsFPlGt7akNR8/1I8VuBifzjh4ZWnrhLo4AB/fhMGPsvWhwPQa5+Aad/Qw08z4zVHCYGSP1X5M6MT4oceWKqipGRG1RVR0g9HOpbPVCtVpeDCuSWxlqzbMUaCBJWbAm8zVmWTqs3LuLqOgR7yy+4OEZqQejocl6mu93tQSSJyB1fA4EfbSrORZ+4B5krbI5CUcXQV4H/uIpt4ttyt22JDbW4XWKaETGnOXUpTzgbkNHxRn1yJcE2TZR8I+X8QrzNyNysnocslddCj/UnRe8yp7BBRv8WmT3Jzp9gRLXjhj87/n4Dmeky5jL57nz7R6wwv/E39VR6FBqSV0amgVziBkH7kV1Uh6m/JiKcmoU1Us5iYv7fuLC1cr5FPxYoHydTP+yLLc6oZGw2emM2F7JQPZ6y5iRAbSEFKHbAWVBM0W5hWV1nnMVSjVF+3hDgx9a21udaKLuRHM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6393c51a-2a4c-441e-c635-08dd50469e8d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:59.5253 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AXj+I1rakvFzoI9cECh6Av9CLsxAIDAHvvfK04ghf/RB6+idV91Ql82DR0TOv0TQveLm6bQKF4p/MoDV0m70ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: Y38X6Ro0XQnP-NMAIRFycFPBuA7LChuY
X-Proofpoint-ORIG-GUID: Y38X6Ro0XQnP-NMAIRFycFPBuA7LChuY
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpSZXBvcnRlZC1ieTogQiBIb3JuIDxiQGhvcm4udWs+
ClNpZ25lZC1vZmYtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvaGV4
ZHVtcC5jIHwgNyArKysrKystCiAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2hleGR1bXAuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9oZXhkdW1wLmMKaW5kZXggZWFhMTI0NjViLi5kNmY2MWQ5OGEgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9oZXhkdW1wLmMKKysrIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2hleGR1bXAuYwpAQCAtMjQsNiArMjQsNyBAQAogI2luY2x1ZGUgPGdydWIvbGliL2hl
eGR1bXAuaD4KICNpbmNsdWRlIDxncnViL2V4dGNtZC5oPgogI2luY2x1ZGUgPGdydWIvaTE4bi5o
PgorI2luY2x1ZGUgPGdydWIvbG9ja2Rvd24uaD4KIAogR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYz
KyIpOwogCkBAIC01MSw3ICs1MiwxMSBAQCBncnViX2NtZF9oZXhkdW1wIChncnViX2V4dGNtZF9j
b250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQogICBsZW5ndGggPSAoc3RhdGVb
MV0uc2V0KSA/IGdydWJfc3RydG91bCAoc3RhdGVbMV0uYXJnLCAwLCAwKSA6IDI1NjsKIAogICBp
ZiAoIWdydWJfc3RyY21wIChhcmdzWzBdLCAiKG1lbSkiKSkKLSAgICBoZXhkdW1wIChza2lwLCAo
Y2hhciAqKSAoZ3J1Yl9hZGRyX3QpIHNraXAsIGxlbmd0aCk7CisgICAgeworICAgICAgaWYgKGdy
dWJfaXNfbG9ja2Rvd24oKSA9PSBHUlVCX0xPQ0tET1dOX0VOQUJMRUQpCisgICAgICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9BQ0NFU1NfREVOSUVELCBOXygibWVtb3J5IHJlYWRpbmcg
aXMgZGlzYWJsZWQgaW4gbG9ja2Rvd24gbW9kZSIpKTsKKyAgICAgIGhleGR1bXAgKHNraXAsIChj
aGFyICopIChncnViX2FkZHJfdCkgc2tpcCwgbGVuZ3RoKTsKKyAgICB9CiAgIGVsc2UgaWYgKChh
cmdzWzBdWzBdID09ICcoJykgJiYgKGFyZ3NbMF1bbmFtZWxlbiAtIDFdID09ICcpJykpCiAgICAg
ewogICAgICAgZ3J1Yl9kaXNrX3QgZGlzazsKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
