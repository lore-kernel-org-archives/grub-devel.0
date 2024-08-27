Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3EB0AC54735
	for <grub-devel@archiver.kernel.org>; Tue, 27 Aug 2024 12:23:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sivDq-0004Bv-7v; Tue, 27 Aug 2024 08:22:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <federico.vaga@cern.ch>)
 id 1sivDo-0004Bj-CW
 for grub-devel@gnu.org; Tue, 27 Aug 2024 08:22:52 -0400
Received: from
 mail-switzerlandnorthazon11021078.outbound.protection.outlook.com
 ([40.107.167.78] helo=ZRZP278CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <federico.vaga@cern.ch>)
 id 1sivDl-0006ze-5d
 for grub-devel@gnu.org; Tue, 27 Aug 2024 08:22:52 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hi5hhmMyKYSrvffyMQO4IslTanSjjXhEHo7StkFsIp+N11MCUx5dVpTRj7MZD1r+qfuImrO4lW0P9fc0w6RySPWGJUbad2Ie4mU+ksQ31vk5gtIH3Gtm+0TE5pBFewTg969SmxARkYf0WyVY7GPhy1tnYUvxP9QX++Dc4qQ7Wu7UY15xYvacADKq207IzZkxx5g/cM5d5FrV2fqJevwGLhWIyJmR2znIhJfshvb27lCv9slrMS7Qbl/3Q7kAe13dF14aiQoQNntIgE+Sj9kw2ZpUpNRiQw7maP1c6pMYCFMIWvFw1FdRT4qJ0NculZHUMyvtpkvC2981kGQpmFbQfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f0IUjMF4XAqUe5ogvZ3q2dZDq/MlRp90zUh/owbzY90=;
 b=q1XJzr8282vFp64uDuQPbCgCUFV7yF7l6a0RVXbyPegY/+eOes2sCB/Kx7iyzQOf4dwMWwy3nXhb1mMCxwUcykYC4bxs+vV4JKs+fgA+Aly5NHh7JEZbb/m51sLJiaaEjfJZZ1B+3H6gr1B9kIgp7prLiYQndWbX7LRNBVtXSlme2fgCDOul2upgltV2QJWF0CHGRoeF365EFCJJGN6GoxvND0t9b/daUtZC4NBCZDqGPYY7TmWuc3QtS9FUqluK5C1S3E4wvh5L5eG06wORaQnTrQvj7qcYWiVqAWuQwlJ9Qh2H1GymeNs5pD+5xEqBZrcbvBE2EXLP27V3OllmOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.208.138.155) smtp.rcpttodomain=gmail.com smtp.mailfrom=cern.ch; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=cern.ch; dkim=pass
 (signature was verified) header.d=cern.ch; arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f0IUjMF4XAqUe5ogvZ3q2dZDq/MlRp90zUh/owbzY90=;
 b=tDQRUZekWs+/CksLd/gNPYqvdnCh0SXqdd5Z7qwYEia0TfjFTpWy75iVwoOyBT/xw+5K4lWy3csVQvAT5yIj0Wymq4pmdYOtra4C4ptYzrSt6yqkUZz3jiYqQobbxFE8Y5Fx+mUx3k5qGI9w3BUq0rv6iYw8P/ikX85m0O/izBk=
Received: from AS4P191CA0004.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:5d5::10)
 by GV0P278MB1336.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:5e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7897.25; Tue, 27 Aug
 2024 12:17:39 +0000
Received: from AM3PEPF0000A799.eurprd04.prod.outlook.com
 (2603:10a6:20b:5d5:cafe::55) by AS4P191CA0004.outlook.office365.com
 (2603:10a6:20b:5d5::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7897.26 via Frontend
 Transport; Tue, 27 Aug 2024 12:17:39 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 20.208.138.155)
 smtp.mailfrom=cern.ch; dkim=pass (signature was verified)
 header.d=cern.ch;dmarc=pass action=none header.from=cern.ch;
Received-SPF: Pass (protection.outlook.com: domain of cern.ch designates
 20.208.138.155 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.208.138.155; helo=mx3.crn.activeguard.cloud; pr=C
Received: from mx3.crn.activeguard.cloud (20.208.138.155) by
 AM3PEPF0000A799.mail.protection.outlook.com (10.167.16.104) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.20.7918.13
 via Frontend Transport; Tue, 27 Aug 2024 12:17:38 +0000
Received: from xguard (ag_core.activeguard.xor [172.18.0.6])
 by mx3.crn.activeguard.cloud (Postfix) with ESMTP id 9A9C785299;
 Tue, 27 Aug 2024 14:17:38 +0200 (CEST)
Received: from ZR1P278CU001.outbound.protection.outlook.com
 (mail-switzerlandnorthazlp17012055.outbound.protection.outlook.com
 [40.93.85.55])
 by mx3.crn.activeguard.cloud (Postfix) with ESMTPS id 8DBB87F634;
 Tue, 27 Aug 2024 14:17:36 +0200 (CEST)
Authentication-Results-Original: auth.opendkim.xorlab.com; dkim=pass (1024-bit
 key; unprotected) header.d=cern.ch
 header.i=@cern.ch header.a=rsa-sha256
 header.s=selector1 header.b=tDQRUZek
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f0IUjMF4XAqUe5ogvZ3q2dZDq/MlRp90zUh/owbzY90=;
 b=tDQRUZekWs+/CksLd/gNPYqvdnCh0SXqdd5Z7qwYEia0TfjFTpWy75iVwoOyBT/xw+5K4lWy3csVQvAT5yIj0Wymq4pmdYOtra4C4ptYzrSt6yqkUZz3jiYqQobbxFE8Y5Fx+mUx3k5qGI9w3BUq0rv6iYw8P/ikX85m0O/izBk=
Authentication-Results-Original: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cern.ch;
Received: from GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:3b::10)
 by ZR3P278MB1527.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7897.19; Tue, 27 Aug
 2024 12:17:35 +0000
Received: from GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM
 ([fe80::8b3b:9623:ab83:5c3d]) by GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM
 ([fe80::8b3b:9623:ab83:5c3d%6]) with mapi id 15.20.7897.021; Tue, 27 Aug 2024
 12:17:35 +0000
Date: Tue, 27 Aug 2024 14:17:33 +0200
From: Federico Vaga <federico.vaga@cern.ch>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/1] docs: Document all GRUB modules
Message-ID: <crdqlhd6v4klcst7bbluqub64c6lhnysbwn5zcjupssxjjxp4k@j4recdxa4jyp>
References: <20240804163251.4676-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20240804163251.4676-1-adhamilt@gmail.com>
X-ClientProxiedBy: FR2P281CA0080.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9a::13) To GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:3b::10)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GVAP278MB0230:EE_|ZR3P278MB1527:EE_|AM3PEPF0000A799:EE_|GV0P278MB1336:EE_
X-MS-Office365-Filtering-Correlation-Id: b97723d1-4515-4d7c-3bdc-08dcc6923e20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Message-Info-Original: =?us-ascii?Q?iJOMYlUKw81UOG4KglOKB9mUjYEc36hwbfOvEXZ+YwmpL3yST6P8CJSoI4gH?=
 =?us-ascii?Q?MxHkmRfjeJhu0lNv9f7gSg+pLcgmk1MbZed8N+U1fahlKFq3qcYGjmrM6Qjy?=
 =?us-ascii?Q?x3Hkf3GriwsJzBGayjIqGK+Fqgqk6bd9ngAQdPyCnKB1RhIf3J9bjtoPueEc?=
 =?us-ascii?Q?QbuYPYxWCYZvjp0Im7cioY/VPerYwqTHoDNmfNWcK0SF2tpcJAyJvzIHhKpQ?=
 =?us-ascii?Q?iCSj7mbCkt2jHIuc40Wcxt7JIBY8mTNrY5DIwjn/leJsfxD9zVS58Tdm8xrU?=
 =?us-ascii?Q?3yWJAOkolQner5m+1SzjaSH6fBayIBstOcwsiMoVu0Hwg44e4XneEnMWGoZs?=
 =?us-ascii?Q?5sZp4Wh8sjpzs8uBd2R188o7MywFzJV5EqsjFxKTQZg8up0UCiga8KV1iMg7?=
 =?us-ascii?Q?GyeQxbqKVhSVRJk+OQF/mt1vvcS37ua5mEUGL6e7F99ARs8MU8bZWkFBW0rA?=
 =?us-ascii?Q?EXQRkd1jImRhX0NRg/g817wRS6/8mmypxSiNo4BCyexWfF7ChQ0OrwfI0Ti4?=
 =?us-ascii?Q?o4UCcFNmWg37QWhJJ8RxuXW7RSfx6g7ag+P8pJBg0D9oFDlB0aDBHNRHE1Jw?=
 =?us-ascii?Q?SZVSVqQETq5PaEEuIPw7SEkI1G1K+1L3KlfgBg9rqwFHWViWP0M8JkmMlk3L?=
 =?us-ascii?Q?1f3dwtmUwRVKzEbCG9JLoUQwSTOyQpoTQ7f8ShO+D6Sn6gPHycmROKpU6nH4?=
 =?us-ascii?Q?NDSSLOsjtlKnTd8zZlkxmXJUbjJ9jMOhzba1NJRrNmLousRw5/jZOswWg2sb?=
 =?us-ascii?Q?C0mi5ZeAQMhtCfKli9HNy3dn70D63/tllATDFP24vjGIWns65KPr/N1JIrnu?=
 =?us-ascii?Q?cBKRsmDupjodtylfR7lJB3PepSkLN6fAHeCSck2GoIJGzDYNp30KkOxcSqDw?=
 =?us-ascii?Q?bw4RIy0b5clxj9rqg+W80RBeYn8HDq+w5CNoW4tt0NYGUyfasQIaWQ0SVZfj?=
 =?us-ascii?Q?rnERBQVyhErL3LgW4M2FNUu8D9A4hzSHiOtzA6l6TJdoiC6s2HG3jiopYUqL?=
 =?us-ascii?Q?B96CZkjteoNSbgWvk3vnLq7RGpn+DdIU0xXM5orpTikQL4JILyMNnJqMZNlA?=
 =?us-ascii?Q?wXtkjP59ozXnSIjJxP0ykMoaWDzR0dg5WTAj7NwIaq6djiZEeE2gpyTVclUt?=
 =?us-ascii?Q?hOHcGjLQb1BE4dT0eJ/EsAkRSXglndttGdnjOow4qq/nUnT7Qx31YAz6yrHO?=
 =?us-ascii?Q?AlXj49W/BzZ93fqFfAol9lTweeTLYkRlymfvBTXs+1Vv0EBR9Qh+BhFFCA5L?=
 =?us-ascii?Q?A5mX6sRyur9NcH76bYtZYCpZIH5p+9eRhsQJflZbJRzM2N0cBusAPbbtLnUw?=
 =?us-ascii?Q?QxAtPhsOWWVRyXjz1yLCR1rh85uxgzdWV0F5iuaUy6EZvTIfylq6vqqm8oXr?=
 =?us-ascii?Q?BJhTAnI=3D?=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1527
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM3PEPF0000A799.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: fbb7fe15-f25b-4660-fb22-08dcc6923bf6
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700013|82310400026|35042699022; 
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?jvjhThJhmazrRnZBqu156VU5o4M3qhdbAPykZXeCDX+KbEm0FG3M2x8xV8yj?=
 =?us-ascii?Q?0q2Wax1RrpqpcahSDIAH5zyf+q8H3EjWVO3dDuMSy5R5chCD3Qli7hma1yWS?=
 =?us-ascii?Q?VdMlO5bVWJL/Vu1OnZExDsv0JbtBpv33TCegtQefhHW5SNVU/8MeSVxVS0P3?=
 =?us-ascii?Q?nZ8aNBnkuKAC0JdKJfvbUGExOkbQsdt+fdAqLDUPbVFrkoi8SmmzBwHqQf34?=
 =?us-ascii?Q?oqX/ofpARw5JBJktUCUJHA2HdyQs1ZzJ7LbIsnmTYtHZuO26QvzRPPY7Tr++?=
 =?us-ascii?Q?sLTHpP99mrIkEu9BPXAB3gTXVAvqZeB7orGO1AFihu17YEWDZ10kcj0ElIva?=
 =?us-ascii?Q?YNmE8qm6FhbQzjEY5+L01m5Rlh+R7ACnkRkGU2RjUrpYHOOufgd5wFHSZIY3?=
 =?us-ascii?Q?X3e8inMKIBj7p2v8n7+fzuNzNTwUh2WtBPYzxO5BWpNf/MJ8pjtq+mY5iUXr?=
 =?us-ascii?Q?HdhfS3t7ccsI0nhS+YrwHw2Nzzemwa8/Tyq0lV50ikgg31n4lD/UWqrz37ps?=
 =?us-ascii?Q?HFny7VkybUzlbZQ12L3vtInM1I5c/0QeVO1asnFL2DA18YnkX8AHPyDC7FoM?=
 =?us-ascii?Q?YjxLMFgt+pBr13PizPNLKBx1rhCU4nWkZTLKb25aKA6hvN5XHoWKlrhvXYwT?=
 =?us-ascii?Q?8wrq9JkSpBfLcFYqUY/mmEmFEkQmMvNjFG9l3lq5vPmr69QUfdRaVnLL0+aj?=
 =?us-ascii?Q?n6HCl46LD6YeabowtPl93fQ8Pcn+m5zw8tKYUHBh1P34QPqz93y62VmbUOHO?=
 =?us-ascii?Q?ZWnCzig3Attjl+FU3diSyBUx1dlhjaLM8Sz9dEGAWguaVxty00KEweLI6ojf?=
 =?us-ascii?Q?k8UiXwrkEV9eghilU2Bx1P2IuZg44OZeBy7TKswPhnG6piehcbrKfLNEIasF?=
 =?us-ascii?Q?EY1Lf2pXNFrLYHUAYFQdAgV3Z+Ina2Y2TpkkJOXR9mhxKvyuY0u2+uiZLSpv?=
 =?us-ascii?Q?F6xv2mrObNah4jCxTJDmeikxKPuLNi36ZazzMUwGug/sD/iKCHnymPQn4G8H?=
 =?us-ascii?Q?l3z9lHz+t1tS8BxTGRUylcDZGuQGRCuhuRgOI7ZveAtazD6o1svcs/xSrD9S?=
 =?us-ascii?Q?IA6HMULjwyeerSJMxuL/uUOxJCI3wCb9GAytVmMLmcemIa2l1ontSypQuvAo?=
 =?us-ascii?Q?dLDhEtJRiskhlR/97AlAnoG9zPdOJm6ZrbzOI0yiuitI/67FMjRJ2D7vS4u2?=
 =?us-ascii?Q?eBj849Hh7lBY5e66DgVUuddn81UN2bUE2VpSOHQpL7SHiA3u0rfSV9qDPTXg?=
 =?us-ascii?Q?r38mIHBid8iD/6bgUPXC1bPNBXMh9Z2urAK0RTZR8lWBeDbUOpP/ZekQeSfd?=
 =?us-ascii?Q?rtDrgj5OYBwNgDbTRmIaiSqveg44bQIR2vH0ZkA/ucy+Lh+2D61teBoomWbZ?=
 =?us-ascii?Q?UtHBTyAa5v06EWmR8WYyeSxRtakeFPVwTICs8hNJnhssFeCffjZw2/Sw65Jk?=
 =?us-ascii?Q?E119hg9MFlm60gKU26/VbsvkgP6k1/4k?=
X-Forefront-Antispam-Report: CIP:20.208.138.155; CTRY:CH; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:mx3.crn.activeguard.cloud; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700013)(82310400026)(35042699022);
 DIR:OUT; SFP:1102; 
X-OriginatorOrg: cern.ch
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Aug 2024 12:17:38.8655 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b97723d1-4515-4d7c-3bdc-08dcc6923e20
X-MS-Exchange-CrossTenant-Id: c80d3499-4a40-4a8c-986e-abce017d6b19
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=c80d3499-4a40-4a8c-986e-abce017d6b19; Ip=[20.208.138.155];
 Helo=[mx3.crn.activeguard.cloud]
X-MS-Exchange-CrossTenant-AuthSource: AM3PEPF0000A799.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB1336
Received-SPF: pass client-ip=40.107.167.78; envelope-from=federico.vaga@cern.ch;
 helo=ZRZP278CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhhbmsgeW91LCBBbmRyZXcsIGZvciB0aGlzIHBhdGNoLiBVbmZvcnR1bmF0ZWx5LCBJIGNhbid0
IHJldmlldyB0aGUgYWN0dWFsCnBhdGNoIGJlY2F1c2UgSSdtIGEgdXNlciB3aXRoIHRoZSBkZXNp
cmUgdG8gcmVhZCBtb3JlIGFib3V0IG1vZHVsZXMuIEJ1dApkZWZpbml0aXZlbHksIEkndmUgbGVh
cm5lZCBzb21ldGhpbmcgaW4gcmVhZGluZyB5b3VyIHBhdGNoLiBJIGZpbmQgaXQgdXNlZnVsLgoK
T24gU3VuLCBBdWcgMDQsIDIwMjQgYXQgMTE6MzI6NTBBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+Q3VycmVudGx5IHRoZSBHUlVCIE1hbnVhbCBpcyBtaXNzaW5nIGRvY3VtZW50YXRp
b24gb24gbW9zdCBvZiB0aGUgbW9kdWxlcwo+YXZhaWxhYmxlIGluIEdSVUIuIFRoaXMgbWFrZXMg
aXQgZGlmZmljdWx0IGZvciB1c2VycyB0byB1bmRlcnN0YW5kIHdoYXQKPmZlYXR1cmVzIC8gY2Fw
YWJpbGl0aWVzIGV4aXN0IGFuZCB0byBmaW5lLXR1bmUgd2hpY2ggbW9kdWxlcyB0aGVpciBzeXN0
ZW0KPmluY2x1ZGVzLgo+Cj5CYXNlZCBvbiBwb3NpdGl2ZSBmZWVkYmFjayByZWNlaXZlZCBmcm9t
IDIwMjQtMDYgLyAyMDI0LTA3IG1haWwgdGhyZWFkCj4iSWRlYSAvIEZlZWRiYWNrIFJlcXVlc3Q6
IEdSVUIgTWFudWFsIC0gTW9kdWxlcyBEb2N1bWVudGF0aW9uIEltcHJvdmUiCj4oaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDcvbXNnMDAwMjMuaHRt
bCkKPkkgaGF2ZSBwcm9jZWVkZWQgd2l0aCBhZGRpbmcgZG9jdW1lbnRhdGlvbiBvZiB0aGUgR1JV
QiBtb2R1bGVzLiBJIGhhdmUKPmF0dGVtcHRlZCB0byBjYXB0dXJlIHNvbWUgZG9jdW1lbnRhdGlv
biBmb3IgYWxsIEdSVUIgbW9kdWxlcyBJIHdhcyBhYmxlCj50byBzZWUgaW4gdGhlIGN1cnJlbnQg
c291cmNlIHRyZWUuIFdoZW5ldmVyIHBvc3NpYmxlIC0gSSBwb2ludGVkIHRvCj5kZXRhaWxlZCBk
b2N1bWVudGF0aW9uIG9uIGNvbW1hbmRzIChjcm9zcyByZWZlcmVuY2UgZnJvbSB0aGUgbW9kdWxl
IHRvCj50aGUgY29tbWFuZCBkb2N1bWVudGF0aW9uKSB3aGVuIHN1Y2ggZG9jdW1lbnRhdGlvbiB3
YXMgYXZhaWxhYmxlLiBJIGRpZAo+bXkgYmVzdCB0byBpbnRlcnByZXQgdGhlIHNvdXJjZSBjb2Rl
IHRvIHByb3ZpZGUgYSBiYXNpYyBoaWdoIGxldmVsIHN1bW1hcnkKPm9mIHRoZSBtb2R1bGUncyBw
dXJwb3NlLgo+Cj5Gcm9tIHVzZXIgcGVyc3BlY3RpdmUsIHRoaXMgcGF0Y2ggd2lsbCBncmVhdGx5
IGV4cGFuZCAoSSBjb3VudGVkIGEgYml0Cj5tb3JlIHRoYW4gMzAwIG1vZHVsZXMgdG9kYXkpIHNl
Y3Rpb24gMTYgKE1vZHVsZXMpIG9mIHRoZSBHUlVCIE1hbnVhbCwgYW5kCj5JIGFsc28gYWRkZWQg
c29tZSBkZXRhaWwgb24gdGhlICJmaWxlIiBjb21tYW5kIChtb3ZlZCBpdCBmcm9tCj51bmRvY3Vt
ZW50ZWQpLgo+Cj4KPkFuZHJldyBIYW1pbHRvbiAoMSk6Cj4gIGRvY3M6IERvY3VtZW50IGFsbCBH
UlVCIG1vZHVsZXMKPgo+IGRvY3MvZ3J1Yi50ZXhpIHwgMjExOCArKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KPiAxIGZpbGUgY2hhbmdlZCwgMjExNCBpbnNl
cnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+Cj4tLSAKPjIuMzkuMgo+Cj4KPl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj5HcnViLWRldmVsIG1haWxpbmcg
bGlzdAo+R3J1Yi1kZXZlbEBnbnUub3JnCj5odHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCgotLSAKRmVkZXJpY28gVmFnYSAtIENFUk4gQkUtQ0VNLUVETAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
