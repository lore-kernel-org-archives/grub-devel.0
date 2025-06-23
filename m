Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5302C77B7C
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 17:45:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTlEI-0003kc-U7; Mon, 23 Jun 2025 13:45:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTlEG-0003jv-GM
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:45:12 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uTlE8-0001C8-Ua
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:45:12 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGXWij001355
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:45:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=pleTu15jbi7o5t7YXE
 Uk7p/jvg4KorPCJS1blQg6Vqo=; b=fshn58WDOax8krRnMnOyP/BtjJDoO6PHdE
 I3QtQYbYuT7DWqTJ+7KjdIlhuYfuBEgEOxilPseyZYuvKPi4nmZkqiggiCwn6J6+
 8ovUYI2S1WBgbL1tmT9FFIXYoghGI2toPL3wHfTNxBMheILoQFsa2gzQ8aXSIoNr
 qTjvFqSUhNLOYGDJGIDuJTcoeWJ8vj8AbBSKwa6Y0aR00MjYnty0DGyrxoNnIEr3
 RpP6cegSObhqGP0275CR/PVSWgbFW/U3p4M4wUkpI/5in0rMXALurGhXMNLNgljF
 PDtE37sKBdKGFDNeWmf/EMlNsKDF7mW0XMkQqZxrqoHOq5rJIKXg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47egumj6u2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:45:03 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55NGoFx0025574
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:45:02 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12on2049.outbound.protection.outlook.com [40.107.244.49])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 47ehvv547m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:45:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VVaTz/y+gBWSaOJP4jBtvIOQm5F3YtRAxvk3h8dELMQJdRiZ/iHHv/1kXeMtZzfxlMFvPrVjQtXfznES2/OMNjU2hbswGEGSQQn6SkfSipTsxaeLzssuxqIiLgTdXikMQlzaFRy0PVaLSxQJqRxPzYnkEhTxQDAGVajz+wFn2ENzdRRDKNAaoSIxRICKvlvFkwIrNkWA30Ydka4hU3zDTvXYiv6zVMPgxrcLTn3c8pH04Pn3WUHXE942nyUI6E50sZ1Ngu3repTdTvTWnyXuW8xryaIZdGD8FZlMcAy1RhTT5WohN2Kexm8UpVHhduN1wq/+42giP6OtxycJk/yIIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pleTu15jbi7o5t7YXEUk7p/jvg4KorPCJS1blQg6Vqo=;
 b=a+O+NsPCs7B9TSjHdycrRa4IdCfDkhOR0Fj/vARHOKnSPZiqIPc7CqOPNoS8Isk0uQhoQx9atgQha9nmd0w14tgdfDmuc6Moog4ChRAoAJgktHgsFEQMJLUBcdqZDjwzao1O2TC+pDH44TBkpqoTeTfJor0Z+SMjlGGr/nUJiBlwwpTJrrGGRgQ6AJVj1PjYSDjH6gzD7Qu4ivTGxfoCcCjvt32/O64A3SxImq+/radO4umbROiibhz+ikXqMovc5aTix6tgSn1fNYD8fi5x2jmLu47jTXgmZuqLzCrEnhduKjnvGf3emtf6mTkQGQZVzEVG42Tt6eJ2bg2JKmeN6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pleTu15jbi7o5t7YXEUk7p/jvg4KorPCJS1blQg6Vqo=;
 b=ktCJYrMjRAHOiyCQpawRDnsWZbD6Ap7pNpfx7hie1IAqLbeox8mLAVnfvn9P4SPA61x0DJL6c4N0wzzoS+N1ZEmJKyX9J6yed+QIiaTej/AorWQrE6FBck+xJ6VNSuTs+t/a3WcRroA04YEJpl8QwJlQIs8K6+arZsTeT7YO+7Y=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SJ5PPF972B28679.namprd10.prod.outlook.com (2603:10b6:a0f:fc02::7ba) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8835.27; Mon, 23 Jun
 2025 17:44:57 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8857.026; Mon, 23 Jun 2025
 17:44:57 +0000
Date: Mon, 23 Jun 2025 19:44:53 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] Revert "lzma: Make sure we don't dereference past array"
Message-ID: <aFmSle0r6m5pT8a3@tomti.i.net-space.pl>
References: <20250623174232.1082512-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250623174232.1082512-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0038.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::8) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SJ5PPF972B28679:EE_
X-MS-Office365-Filtering-Correlation-Id: 293876a7-f51f-4a1f-29a2-08ddb27dab60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?twO16KOa+enIKyTO9/bS06iaK578ElCczkIM2aA8Gmzs84zEo6ZirPQnx4Kp?=
 =?us-ascii?Q?osgisN8R1POUUZ1gB4p37iikj3MMsxBvGKyXI5Yb/CvCq6NL3hz/g5YvWjeg?=
 =?us-ascii?Q?F9p4GNZUFNEC5xVTFtTYbZVv1RoxxqzqUmeQ0UmvhBL1BPBPt7awBN8oReMg?=
 =?us-ascii?Q?qAsO6prS4csN3hlV6lVC+X4VBZFHOTpD+0FV2P9ScHERhLW+isrWIxn25F6s?=
 =?us-ascii?Q?++QuCCCyEu5SN0Zkspkoc61FKqYHJE4NCuLWpYBVWFCddz1GIbfLnptaGk/a?=
 =?us-ascii?Q?rK7EWiHY77xZumH7b/EejU/ux3InWo/9Ongi8di26ZkNkdXPZPFPfj7514hy?=
 =?us-ascii?Q?suLD2Zvo8BtFrh3py+220o7lhCv1eQMIwC92uh0Rmu6wEfPGE5K8Tlkgk17B?=
 =?us-ascii?Q?IU3Rc8AdCCfj9Gymcj3JaZY+2HJwm495LPt5rWja+GktEIefsGYvLfExxB8E?=
 =?us-ascii?Q?0fCtSF9TCJNEA0+n2hfUfWiy4CwFjj7fIWfHFsOvGDPTf3PRBVB4JO153szb?=
 =?us-ascii?Q?jkdBkttf2b1w+Qk8C+0jZ2dplmK+roeSYH2OWw5DrWGTxnM/qAGi25zpwo/W?=
 =?us-ascii?Q?n8HdIuTKaZZWlZAFgF1oFpQCoFq7jzYxEhFSVVc6rnGFtLdfLB9LQ+I1dmCb?=
 =?us-ascii?Q?WszE2TbfvCa2JrHUgYbisa1P6O8oMi6NNxC2ROpF93tDxznwArBxs8ajv7MS?=
 =?us-ascii?Q?WiBmk7HhI5YZSqLaru9vlVRX8g9fUuqjIflmh05tOYmAwFP+/PSFiE4VeXVl?=
 =?us-ascii?Q?neu2kgyp6XWXEu1OQsy3/yQBuPpWemJ9faPw8bK/seKxNeLueiDklvFrkZqI?=
 =?us-ascii?Q?2NTAb0jnuHNwi1kk4/vpiuh4DJxyY2rZE9HS0W5p5Z9+D5Xqw3E+Vkx8r9zu?=
 =?us-ascii?Q?99xCkQYUsCuhVatfQplGNdzJbj+RNywBrSQqX8DhXsFzGfkn9PF98zUAyVvH?=
 =?us-ascii?Q?xbz4GOT+N3C8hp3S81u3DJRcWirP6Y9ZS54KEml6jmnfi6HahoS4p8/cZCiQ?=
 =?us-ascii?Q?tKcyQcE7MyETv58zfdEOBONL2IcyiT7CIaVyZWnlIO+jAlK4365nuTh0fdJT?=
 =?us-ascii?Q?I7s6dTTkNgK/7iKmUGfv9+YzRtiZoTnye5zFX26Yykxj5qp42SQycjNayPra?=
 =?us-ascii?Q?4gmz9q35yRRMnubDqzjXW/M3IlE6DO0/EYuy8yc4a9/EQkBhvc9KGXWuCvSQ?=
 =?us-ascii?Q?9v0P4XbVEVYEEpDVye0LE0lT9daBGnJgfElKQSaDQMU3mn7PPBWQwSbY+rJn?=
 =?us-ascii?Q?kz9+xjR1wCp3Cht62h1esncyD02u23QAlQf2wJb/jxarfmBXNMkmbTzDPs2B?=
 =?us-ascii?Q?weysk4Cg0QjMdCkMtsoEuLiuP7Ltlkux4ftTZAUnyBzXIVpDDEIJog/YqN05?=
 =?us-ascii?Q?MeSNyH+j4AYwpdRdo7GKcw453JMRzUjpgTUoqivzk1vgiaTdeMAqfgRICK2e?=
 =?us-ascii?Q?9CU0yRAY2Tw=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?i20Wk8pe3AX6fwNnk9ODTx3kbZAAJ7+2eCMG2KyiBB5J/dIr80IV/qwh9Y7T?=
 =?us-ascii?Q?wRfKtJ8OVO+pkkQDdywDhpmnuPc2xyKqS/Hkf4eAJEWCia/hYl6FhWqnRVIC?=
 =?us-ascii?Q?QQfc2zj2YBjW4l+okqem43RRNIFMCp7lEYDORjFQS8OkLxlZlqswMovXet6n?=
 =?us-ascii?Q?ps0GX3RTsQhrJKeGQNtpWIqKhi0D3/fg91AWwzWPLnVcRNC0gIyabZa3AAz7?=
 =?us-ascii?Q?+Z+j+SckpHBOM7RuZF1lYz73omNfAI2/0rilw71vvrDgL9Oiy7uQsKKspgf5?=
 =?us-ascii?Q?oUcP4AT800JvSKsYujpwXPkY0T8UBBwa9pYHAHJXLAy1r9Kc/1ikMaCFE3iT?=
 =?us-ascii?Q?GwLNyitf72k37g9g4/fwE1bETm0GUtwR3g+u8ZWzhgA3ofK/7qaZFeqzG0RZ?=
 =?us-ascii?Q?5HDtW5B/aPRJBYidAKS1NnjTd3wIOuiCsXEJb+foznTA+AuIUHMFDaW2nyds?=
 =?us-ascii?Q?2+JDApyW2v6VzB+gWAsg3oujGEw+lgQjhr4B9COK3WS+L5rUrBXqr6Im3iyM?=
 =?us-ascii?Q?OmKYVnfggfq0wgOFty0roPnaXCW9dHlpKBpgAtCyx1XyQj8vyqvc5qxAHCTl?=
 =?us-ascii?Q?dfGOo5Yx/BFo8UE3n+74ltUXjMBjU0p7i/WwjDUbDw6CRcwqp6YJPUqXfibc?=
 =?us-ascii?Q?YBmBwSHtr0mJePlB1ixryNRkY27VgryU0ByliZkdtY4TT/ZvWLR7yAxmLA85?=
 =?us-ascii?Q?KJ/nXg/pq3g+5yBubA9KbgGbZy/OUwho55GQa3z0ad/n4WwW+v/pL/cbeyGm?=
 =?us-ascii?Q?MEPa7A+5lIfMd2PZTB53ftNlaeD/Dd3gGcTZEUncPsxbaUlXWfQFzEQ2ANII?=
 =?us-ascii?Q?Jc0N25oWo7iZd8b+8g6Ojr3AvPLWCRLX8RR0UF3JgfNDVcRHAg3I5dCgpEE+?=
 =?us-ascii?Q?lWTZo0Fr33sR0rAvAd9J8lUanRJdpIoOLvVbBvy2kd1crgH9aSc7+btfCaZH?=
 =?us-ascii?Q?1jSAx8F3ltBHSPBw+MGyIeLvHd/V/mdv3/kiGZgkVAO8ru94VmJc9D9DH0Wh?=
 =?us-ascii?Q?aWQJS9jgWFQUdVD/gwQXrOeR7F5t8Lq3gggFzw/ZQKiq8/pzXqse3dVpiBhW?=
 =?us-ascii?Q?hFtzR6ZWQ9CGBzb+F0RP0TfzWTOgCTxdwq10k3ztY12dh9YqxsGdA3jJwAzF?=
 =?us-ascii?Q?ff6w4uGQK4SGI05bjYqUqcKTHuiLTFfdhHTiv0J3yVlTRMWZ0Ks8RgtCno5t?=
 =?us-ascii?Q?lbv88e1ZjzjDb8RKE86U55omvmd1kszWyc1i0jJt3LUjNRUmCNMAUzc6QM1k?=
 =?us-ascii?Q?dHxcsTj0npPP/51cZSDLSeT3mch7pnYfbCAbmWyFU81B7LPeuT1fGrV+T7/h?=
 =?us-ascii?Q?TSFvHNMUQtl+/47FD5BCH/IxlrV1/GcOJA2tgx6V/Z07zevLMiFAFdXN7VsK?=
 =?us-ascii?Q?4LTYGv7o1Y3G2qyGS+ZH3NqvNK/qouRc6okh+fE90WW/VI5nKkVSA568PQg2?=
 =?us-ascii?Q?ZEgYuARPzE5JkNGfx8fkqWQhlxdoxHE4Qr2CBZxmOge2nAsNUvIO9f57idbb?=
 =?us-ascii?Q?hI0YwFnE+ae95YVZdSGYxAFTb3UAT7QLL8XyXBMdlEFC1owK3tcA7PwYJ1CC?=
 =?us-ascii?Q?ydWptJEBgKYxhjI+lDx/9YQQxbztOd+nDo3f3Vpz?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: k37oL+1KO/FCv5lgW1kRpI8BE4JnS2KCrHro2lWgXcMGDRdc0kjIbJJ7lV1S/yZB4EDIARjrKG9QoB+3SWEgmrVfTYV56sWLrVaZpan0KChT3ictUjOiuc/TuZKZPMae7LjHB6tW1Jnfxdox5xQaDhVe5SRIwEQe2eOQMfFDHQFB3WMuvokIGPrCm89IfrM6bVkLmeAGTWgRoHdBInvo2vYjCKrgecJfu/GNtrIVSVXZg1b3l2ZIl/ZFSa53uIxB8Dr15OCxs47ZP5m1u2NU6YJw/jCjk80Jd85/ta92HRB485ao3ueDJ6JpQYc/GcFJ+HleI/giE7bZSgQT1rhyJe2O+9YU2l2+AwVje7zK0UmYUPOHSKogoLC1ciJ5pptdF49paYpECT6NnIjxrErfJ1tEeeYwhkRa5La1laN9aGUayYwbaC7rzwUbdCcUkUFh0KK7JAsaEazxdUQVi5pmWOYUNAcYqq6UopRLTOYPomdL54eBpbmodyeqmpCZ+xPFXXoS4C3BvoEsNSByzMyAwaflK7Fo+dqBPkO5Ctz/sFPWilefAL9DrAC4micCfPu10GevOo5zWMgAD6l4whWcHIszFlYrRygSMnzZJu79K6w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 293876a7-f51f-4a1f-29a2-08ddb27dab60
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Jun 2025 17:44:57.3441 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PECg3tXV2WqgA8HTZOEpZr2MXZFuNteZXawSLhKhWDqOxEy6rmtmADOlwIQGBbFxOYfDvcLssLJGhU1uYM0Pwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF972B28679
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_05,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 spamscore=0
 phishscore=0 adultscore=0 malwarescore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506230110
X-Proofpoint-ORIG-GUID: 6InSdGT6ZWRkSisXg0knv-onOVPN44rL
X-Proofpoint-GUID: 6InSdGT6ZWRkSisXg0knv-onOVPN44rL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDEwOSBTYWx0ZWRfX8TOhzAQ6Jkfk
 8r91fYU6OcKlOR6jFDIp18KOqcKA1LzAzicpepBI4iuU4lyhU+cfBsir0ab1ZnHcpiwNLm/PqDe
 1+7CHwdpZqmfFNJuQFtSij7SfQgAbYOZkSIrD11289sVJGkGzGGuLuu3UjfcN0CDEGrwbNu8teI
 D7cKwApegM/SZxm8g+uv8obMGhusUd9P7OcHocOtjO7QRPZWmF9ULf4mWjZJzhUTG7cwRU18J//
 InqFwrbQgfknc1nusq6/HjW5K6Lh1ILm9da69ozsPfMY3xr1trtEy7HwSXkAWZpEHyEbiDys4h7
 19REPmuhVrpsBX3ckbpFq2cx567TJbiu7AywJE89H2viVJ/v5EJiQklZyzTwozcLlFqZ5Q9POwB
 Yik4XAJRgnTj8Rh5Z8uO2e25a/FfyKBeM14f68vPfxF76+V/AY7ZC8tFwOCb4RlUeT6CsimR
X-Authority-Analysis: v=2.4 cv=S5rZwJsP c=1 sm=1 tr=0 ts=6859929f b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=M_QePeqaXx0xWAGz3hgA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:14714
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdW4gMjMsIDIwMjUgYXQgMDU6NDI6MzJQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gQ29tbWl0IDQwZTI2MWI4OWI3MSBlbnN1cmVzIHRoYXQgdGhlIHZhcmlhYmxlIGxlbiBp
cyBhdCBsZWFzdCAyLgo+IEFzIGEgcmVzdWx0LCBHZXRMZW5Ub1Bvc1N0YXRlKGxlbikgbmV2ZXIg
cmV0dXJucyBhIHZhbHVlIGdyZWF0ZXIKPiB0aGFuIG9yIGVxdWFsIHRvIGtOdW1MZW5Ub1Bvc1N0
YXRlcywgbWFraW5nIHRoZSBjaGFuZ2VzIGludHJvZHVjZWQKPiBpbiB0aGUgY29tbWl0IDE2YzBk
YmY0YmM2YSB1bnJlYWNoYWJsZSBhbmQgbm8gbG9uZ2VyIG5lY2Vzc2FyeS4KPgo+IFRoaXMgcmV2
ZXJ0cyBjb21taXQgMTZjMGRiZjRiYzZhOTUzYzQxYmM3YTAzMWIzNmRmYThlOTA2YWZlYS4KPgo+
IEZpeGVzOiBDSUQgNDgxOTgyCj4KPiBTaWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25n
LmNoZW5Ab3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
