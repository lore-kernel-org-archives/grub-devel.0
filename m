Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C3EBCC4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 17:47:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8OeD-0003Zt-6d; Wed, 29 Nov 2023 12:46:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r8OeA-0003Zd-IX
 for grub-devel@gnu.org; Wed, 29 Nov 2023 12:46:51 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r8Oe8-0003VL-O4
 for grub-devel@gnu.org; Wed, 29 Nov 2023 12:46:50 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ATFmjTF024179; Wed, 29 Nov 2023 17:46:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=ke6UfBj/4LZOwyPNYHa1xrO4bdC3Zj2Blp2K8y1Ib3k=;
 b=ZjZr+KWRsRPWNTtUNtOmraDiat5qTo9yfai/Nfmg04caTq8cDwySGCl9nfQvDNiF2w3v
 5YbIYTVrZdEjYPqR/ocjjkDQEMuaNUtzXXGfLrLTJuN9Fk3OGDIxKwLDy8HEOT3xa4Tz
 ZMbNav8Fojky3T7YrMjBM83KzBGHNFMTXdrlyyPYuO4vJl2QnhFmvqkSnL93F0zSU0Nx
 ZsaNpNQz74L8UFidvxLNImch7YNmkdEc25AXukHEKTGKgblNl+2QoIRbXTO3i2xhm/sU
 dj33xERTDBc77GzlXa9fCXZdb2ycuNCwHZCXttwR249H7Jemxxa6QZtVMtr5Jx5jZlVe kg== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3un5txvyee-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 29 Nov 2023 17:46:36 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3ATGoThK001372; Wed, 29 Nov 2023 17:46:35 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2169.outbound.protection.outlook.com [104.47.58.169])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3uk7cf7bwp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 29 Nov 2023 17:46:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=F2JjIg4fyol/Aduzj0pnv2yyvBGGtcjDxNwE9xlfDe/EoRRkTrHRdhX0vv9wgADkmYRhCY6AxJNumNkHxBqVzjiJpbASlvyeilSu5tbtjiHdOwbOXwcnXJ28Da2krRIRJrqCiWijDB+OhPMtQRDZTZy9JnpJSrjxZ2ZcYYZppC8adyQ08yosO1joar0juY25jFY8qkonr2OrpOaQKVSlWKzrEvu8eUdEu3vTjWp0cWKeb/JJrOuZjqi4AjjzWqILIuY/lcBFCFOIYLmviWmk3XTmr1JuNf4QSu3vfztNYm8r6db8odio1wea4YrLwFdYV0m0caUjmIQkf5hLrC0tog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ke6UfBj/4LZOwyPNYHa1xrO4bdC3Zj2Blp2K8y1Ib3k=;
 b=EI3H+1c7TX1Sk52el3ozj+SNbUPgtVwi6Xqv2IliQSM+KHI5z9q5hG185dUzkw+N4MQ1BqwGsO40xfcLMV77DxC8yufOY8F145UXUC8BcT+HMj7qTagOyOmWf8ugVG+ckiI2KoeD9T4Entb/hLNSDk1Cfz+5rg5I0+ZdUnTt6ymE4RrXLGDVl06tg6eFSxQAVrIWsBnsi1avliMYbMdJm3fJqOMA8KWG/3s8rPDofEVSZKKY2WcG1wnrPWUFNZNOjuq4FRgMuKJii4IpyfEdOsFYAadHXQPOKOrpmr4pPgDH+CVo9jrQw9vEX2m5Z8zcMTxabWh2QGfbTGMZEo7cDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ke6UfBj/4LZOwyPNYHa1xrO4bdC3Zj2Blp2K8y1Ib3k=;
 b=KMm1urs9luSP948vZx6eXjbv+Rd30+hEyZXwNHLANTM1QTHe8ZyEJkazJQKM9UdPeFWY/aUs2FI8/xt1Lx/l18rJMBjHao3xEpkguNV9n5FjM4Z145XzoXU0mQl3XtzPC7d5s9NBxVXpd1HAZ/hfm9FguRGsyGE29bFDm37Xl6Y=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by IA1PR10MB6244.namprd10.prod.outlook.com (2603:10b6:208:3a0::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.27; Wed, 29 Nov
 2023 17:46:33 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7046.015; Wed, 29 Nov 2023
 17:46:33 +0000
Date: Wed, 29 Nov 2023 18:46:28 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: Re: [PATCH] templates: Reinstate unused version comparison functions
 w/ warning
Message-ID: <ZWd49BLOblcOWNTs@tomti.i.net-space.pl>
References: <20231129124255.3819125-1-julian.klode@canonical.com>
 <20231129125159.2kr72yp4mctgwino@jak-t14-g3>
Content-Disposition: inline
In-Reply-To: <20231129125159.2kr72yp4mctgwino@jak-t14-g3>
X-ClientProxiedBy: WA2P291CA0029.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::29) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|IA1PR10MB6244:EE_
X-MS-Office365-Filtering-Correlation-Id: cccd7845-39b4-4b08-9eae-08dbf1032043
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ObUJ4K7n/N4GT56xo3pyO8hAfPOtvhwyQ4ZuNOUFwsRQzchKQGNVpKoiDcOI7Jp+ir/56y04kGJ2tXNDMU1qcXQcbMXsnFYft6MLiSrDEME7laSUzvZ4TDgk/8n+0mdErGEUpEIZvd0U+USX7peMrR8XyYLEmsuF8c5rEwdL4q7diIN3WqCLuJkqfH35E8VQ+/kVBcaQ87nHiMRC6PQSHc8SLIPcpKEdH2390hhHwu/CsVRwnQ4OYreU1gPOaw/WB4km702ua6evKfOKS0FFGM4sLl/Lxb7jKVdWBPBJi9PbacI8G9nt4fjtXpN5toIkpRzB/kPX155uyEZ96f5o9SxDdjxQ5gY/igkkCOBGboY2fY/vefuSOJDg22HXCXjnzBsv8kzrRnCKEcFvgbWMAp6I7AiP+KqPVvCkRS6R8awd86DTsJDpgZ5ij+Vz489VfrPJC/TLI6Hgmfutg4X9C0CJWXMGYDFI76tjcuv/GPhVa/G01LxsYhYaftV8c/we0SWJq4nGP7gflzQKyVOLLF3YghsbD92si4Jr8DfvHGo39UePjOPGQxRKjbMk3t8s0cEEGm1CNQjDFC/8nBQZoLnLxfDxMZ3ehZjhfSKJf85zI9w8jwGGj7Y/HFmOIJTB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(39860400002)(136003)(376002)(366004)(396003)(230273577357003)(230922051799003)(230173577357003)(451199024)(64100799003)(1800799012)(186009)(26005)(478600001)(38100700002)(6486002)(6506007)(9686003)(6512007)(6666004)(5660300002)(86362001)(66556008)(2906002)(41300700001)(66946007)(83380400001)(8676002)(66476007)(316002)(4326008)(44832011)(8936002)(6916009);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f927gzGfHdcS6OXqOC+kW2T8C9WQJIcrprNYMn0ZwwPbgsoXtLXOXASsYZSN?=
 =?us-ascii?Q?uHtk5o+Mz8ADJ9Oc8KJ4wTtdkv5X6LW6BW/6J+527AnVFe5Kj6Auq7h+tyO0?=
 =?us-ascii?Q?/hCliH4YP/5tjLgnKa2hIRN6h3cnRlqdozOhUHNVoi3eBvRmQCWJjmL1eahE?=
 =?us-ascii?Q?aE94bBFULSoA6LSZ2FGNZ67wSYw2sMQQqxqO5CYoxhEjzY2Hj4fJRn8y60n8?=
 =?us-ascii?Q?3rTvy8322k323Rwsh3ZnVK0CgUbBYv+8Hjzw+SD62oSKtUJPqsvhe3MMExZs?=
 =?us-ascii?Q?GEOLltajRcoBlwxHTsZGt8dj2diG6J3OYl1ktYvekRasl7wmmxGHwwGjouX3?=
 =?us-ascii?Q?m4Fp3LCU7G0ZFGack7SG+JzmcArrMpiQtFkm3BFgDT5/Qq4X0k0nR4zLNjCQ?=
 =?us-ascii?Q?gXnWy4zIlhx3eQco0qvE/xMFC4DUyJ9j+PaNHmwUxRnwYRixzwo+RKP4EHJW?=
 =?us-ascii?Q?3wQAYQ6zUvYxmrZap6lHZgY5Jc5LGbhdkomiNX0AOQjsFOqQoBTUz0RqfXMk?=
 =?us-ascii?Q?rQne36QuIPESVvx+pujiSBGZI4lRqLGVzEckxRVJtiQcPo6iCBDG6ITaRcKc?=
 =?us-ascii?Q?Kh9ZYDcZ1Fo+7azmfPXlnPyjjW0zc/EeViKE90xOSgfOHJ6Ry4oAAA8RdEmR?=
 =?us-ascii?Q?7bNnn+jLIAszhYBeWmGVs1p8Zqrbpz56ivSAKJijVMqb/BXbt94JtnT4xiuQ?=
 =?us-ascii?Q?oOkBBCrgGe34hv/fHcTWPuhr4XEFM7D/nXsYz16tVUPUNAxAJHO5LLPB8zvO?=
 =?us-ascii?Q?LpRJAp5BQ0sxw921wFru9LHCbPaxZY77stN/jFAuJB0oCc6aOPq+h0wL6mcd?=
 =?us-ascii?Q?87UTz1+O1CxW8/gBwQ89nzFJf3YwWRhJoTIrAkF5tot205SOW7zxsVimzBBK?=
 =?us-ascii?Q?PbiGyvnv/JpQU3tBjrIAz1TTSKFexBBYXy40clfOWdQpT7lxXWZbZhteccsv?=
 =?us-ascii?Q?JEil96Q57Ld8yZYUJ0jtIrWZkNKUag79csTaTPSUJYZaB31ycO7khlLOUn2i?=
 =?us-ascii?Q?Jk8Rul7DhkEufeYPRe92LoVf93p+Xrw7JM1clNjsyy/gkH4QWG8coPEL0LT6?=
 =?us-ascii?Q?zRVZkQHS7Q8m9U2dRLHkK5lfM+b0efH+q+lCMYGpXxHdBwGliZr5qOzK/Kux?=
 =?us-ascii?Q?gkEZkw1BWE7CaFYqKh6v9jHYuqjL1CyPDcIXH04FFNuVzDBWzMkb8XIW3aMs?=
 =?us-ascii?Q?wh2xrAix5e9IR06RUMvxeVqm99EkpDa+S3zz08ntgzXMebBlwdJ8KplZyegP?=
 =?us-ascii?Q?9B7R1MDb4cLFq2+sCovt2ixiX8tFvcRrvHxAyuDLqMkKaHz2UxFE513ZJjN3?=
 =?us-ascii?Q?6khAD8GddBgE5Xw14LeCfOAP87z4WDO13alGstA4iaF/Nel2GaOc5hCNtmUg?=
 =?us-ascii?Q?niLB0x7bgcL+XCQYUdyD46XqCGJYlPq5WTxvmstaeK8w5bCf7XMRzCdx9aKF?=
 =?us-ascii?Q?er89Qd8ClnpIlBU7JNc8qO9QUVIFUWVXqFALDM9KUriUsajWcIgodzQ3rI4g?=
 =?us-ascii?Q?h0AMjpKL5MLZ7g+C9KPlp5VeJP5Z6AvSwV9K64qX6ZoRh9i0ArHfrQdiqot4?=
 =?us-ascii?Q?zvDn1fyQhb2zfo/ru9vxESjHsKs9lQR5IWU8ts6T?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: AqZhhKTOaG9NkewRemUcW72fXUi4eebANh7k6Sxjdc43Uih6QK3g2FChiBPaPMh3tPIr1+Lyer2DS7RwMRKHPK3i0aFvUY0IJD6lmP93/rfVfyxi3bC6HYenLQwhdGR0evnIfG1iiKqJwLhjH8bF7ISAkVR1TirLXP9tgY2mz9StAGZXkJO+iw2VUaJDe4MXlkI7QJBn3157B/UQzrGR6RyEmaAdCZQEHWzColLOz8ge/v67DCJiHY+3oyvnTXUDJpWTGYSgwfAB2HpOInS5tZ9CUXkjHGBG1l1KCwoVj7L11ll5qinBoXNgRvNtaVHjFSmiwqPix8My7D/Bwm7m9ay6hr/ez804De2LjzPua5Ey5MHZ0lJMAHiSVPc1PzQePBOLxWrLs6pRcl2RjcvMlmWukgiS8tLcQLmrmYGsVDWNPPw90s10rpx7CcVchkTQ8KXQnMB9mYJ+A0KGUJVAa+94tSsdz0/WBH7PE213xkxuXDQ3oeRbJKESSAq/tSaEVeiFvqFSrZaWlI4ShjJ6xtMNV8nWXZcTdLWYKKUffY6qJN+0TAVf6QpKENubgtTZLt3bJwGxWiLIUXuYuV1h0Fd8z1Z+DoOjJJW0+rTUyEwkoVHr+oD/nrS9bwNW3jLBd40MSuNIlaKXbrDEAc1w9Zcvlwv7YQc/hd6DbAOn4g7WWTDiio05rMAh6gr4Hv0I4GcbAnzyyU9dBQ0eXbXXnMEFIT4ZcRqYwz9PS0Q9r7tvTUUGy5ihSUelDxQGRmPzitnCV5UXsqeErIhPZ5yF+vuVmKnJFedSTqq1jCG8sb3nro9g10OTJUDc045w/A98
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cccd7845-39b4-4b08-9eae-08dbf1032043
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2023 17:46:33.2323 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mGaflkSSvzUxzDqhPbeN/s5LeYMu9O5TPdGiwUF8UXMeWcPwhYXsNY9mph6llf3crn2nI3ecZUGOigX3vZ2qbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6244
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-29_16,2023-11-29_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 bulkscore=0
 mlxlogscore=999 adultscore=0 malwarescore=0 mlxscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311290135
X-Proofpoint-GUID: 61bln7QFkPTmOTqbJel_FI2D1n_sAxXS
X-Proofpoint-ORIG-GUID: 61bln7QFkPTmOTqbJel_FI2D1n_sAxXS
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBOb3YgMjksIDIwMjMgYXQgMDE6NTE6NTlQTSArMDEwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBPbiBXZWQsIE5vdiAyOSwgMjAyMyBhdCAwMTo0Mjo1NVBNICswMTAwLCBK
dWxpYW4gQW5kcmVzIEtsb2RlIHdyb3RlOgo+ID4gUmV2ZXJ0ICJ0ZW1wbGF0ZXM6IFJlbW92ZSB1
bnVzZWQgdmVyc2lvbiBjb21wYXJpc29uIGZ1bmN0aW9ucyIKPiA+IGFuZCBhZGQgYSB3YXJuaW5n
IHRvIHRoZSBmdW5jdGlvbnMgdGhhdCB0aGV5IGFyZSBkZXByZWNhdGVkLgo+ID4KPiA+IFJlbW92
aW5nIHRoZSBmdW5jdGlvbnMgZGlyZWN0bHkgY2F1c2VkIGEgbG90IG9mIHVwZ3JhZGUgaXNzdWVz
Cj4gPiB3LyBjdXN0b20gdXNlciBzY3JpcHRzIHRoYXQgY2FsbGVkIHRoZSBmdW5jdGlvbnMuIElu
IERlYmlhbiBhbmQKPiA+IFVidW50dSwgZ3J1Yi1ta2NvbmZpZyBpcyBpbnZva2VkIGFzIGEgcG9z
dC1pbnN0YWxsYXRpb24gc2NyaXB0Cj4gPiBhbmQgd291bGQgZmFpbCwgY2F1c2luZyB1cGdyYWRl
cyB0byBmYWlsIGhhbGZ3YXkgdGhyb3VnaCBhbmQKPiA+IHB1dHRpbmcgdGhlIHBhY2thZ2UgbWFu
YWdlciBpbnRvIGFuIGluY29uc2lzdGVudCBzdGF0ZS4KPgo+IEZXSVcsIHdlIGdldCBvbmUgYnVn
IHBlciAyIHdlZWtzIGJhc2ljYWxseSwgZm9yIGFuIGludGVyaW0KPiBVYnVudHUgcmVsZWFzZSB3
aGljaCBnZW5lcmFsbHkgZG9lcyBub3QgcmVjZWl2ZSBtdWNoIHVzYWdlLAo+IHRoYXQgaXMgYSBo
aWdoIG51bWJlci4KPgo+IFRoZSBwcm9wb3NhbCBpcyB0byBwaWNrIHRoaXMgZm9yIDIuMTIgYW5k
IGRpcmVjdGx5IGFmdGVyCj4gdGhlIHJlbGVhc2UgcmVtb3ZlIGl0IGFnYWluLiBUaGVuIHVzZXJz
IHdpbGwgaGF2ZSB0aW1lCj4gdG8gZml4IHRoZWlyIHNjcmlwdHMgd2l0aG91dCBzeXN0ZW1zIGJy
ZWFraW5nIGltbWVkaWF0ZWx5LgoKSSB3aWxsIGFkZCB0aGVzZSB0d28gcGFyYWdyYXBocyB0byB0
aGUgY29tbWl0IG1lc3NhZ2UuCgpPdGhlcndpc2UgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
