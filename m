Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDBF7C197A0
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 07:18:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4yXp-0000La-I6; Mon, 20 Nov 2023 02:18:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXl-000081-6Q
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:05 -0500
Received: from mail-am6eur05on2046.outbound.protection.outlook.com
 ([40.107.22.46] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXj-0004ag-F0
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:04 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ZkI8oTGm35CMbfZLZX30IqPYEhf7mEzj4slxwuU3rLnyTaUy8coRhcCuBaTNk/Kx5MfDajf9I2X+cHzVVEeLYCNrSTsdv0lIx9E6XwHUC+Va2RQ0APCOcNj3FH3m8SAGkD/aupBviREf4wTiiCYUvrU2fTXgcc7BLsV1LhNTa3p3/3XpZl4YLlW8V5+hzMtWPqJxEtXVr7Lrttr+bFMC7o1xnR4JYz+3hIVe74aczzOTGJz610lwWkYqO6U3FUx6LfbJOyM2JvWaK1EkAt+HbqPCpJJ8obMzwOpuvsDbemYYeU/3Ylo6t+lHXz0HOj887bfeqDpljyBmtu9sTI2PQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FgTzsh8K9BZDp5j5yPKV7Y5AVk95Cc5HTTEBNVioy7c=;
 b=Ad4TPqinXo83VC9MPQZeRJP6h8QjJcEeZ60Z8f4uHoGMrMByOjB0j0eZbzi5TCa56HCFXzEQ6nmjFb13jvZifdr4zHR98KeT8oMT9ZABA8L7H/sef7PuFStji1xEVDhj1Ym+GB3h0PhCW4DD8+0sM4GNq81ZtEov6wxmVO/XNnYOL5CNqSc7tIyf80pPJAgY9p4yQKs/VnyFW5bt1YNKLSviXCohpa51XLcH/azhUbJTtPVh/+pCgSj2YRMjeEkS2T2nMrQijCENkqPCveekuhQBjoGQ0zfpkbk5c3agvP57rTjcho33HYpFmvRyhcbgt8OQlPyjVYsfuKS5v1pSwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FgTzsh8K9BZDp5j5yPKV7Y5AVk95Cc5HTTEBNVioy7c=;
 b=EDjUMOaHbTqPL8urSB6aY1OrcPI5rpy0GWD871k41ZyAguRziW6pxu8VxqQvWSaaZejUBERSJHKbuYzvZov+dhq3aLE7CKln3KMZKtgIkwiqNMR2M4q9Pshe/8BGxBqmIdPMPWXtbEpHFx1ACsxrh/JEjmV6d0ZFpXZm3A+TGc5oD+MsbNszHAA9qyqPZEci4bDPnJZAHgVSoilnG6qsmMreweCz4UWz/mqUKYhpdCjcJnZxAgjYzbu85QR39BU+K2IEZRyxQr8nrb2cJE/es17oMeZY4fXvfRaVNT1LgtoE3pzT5pi4NSSPpLURa21j8V7NVVpQqH2tJY7vFPgXnQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::10)
 by AS4PR04MB9435.eurprd04.prod.outlook.com (2603:10a6:20b:4eb::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.16; Mon, 20 Nov
 2023 07:18:01 +0000
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c]) by AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c%5]) with mapi id 15.20.7025.015; Mon, 20 Nov 2023
 07:18:01 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v7 17/20] protectors: Implement NV index
Date: Mon, 20 Nov 2023 15:16:41 +0800
Message-Id: <20231120071644.14547-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231120071644.14547-1-glin@suse.com>
References: <20231120071644.14547-1-glin@suse.com>
X-ClientProxiedBy: FR0P281CA0159.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::15) To AS8PR04MB7813.eurprd04.prod.outlook.com
 (2603:10a6:20b:2a4::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8PR04MB7813:EE_|AS4PR04MB9435:EE_
X-MS-Office365-Filtering-Correlation-Id: fa31cd8b-832f-4955-7502-08dbe998d478
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EdL+f6qGX6dJQYe8dHVA3yvnae9wdY4NvwBPKsvIV/OWX8fJgp529Z5LJF2uJ6Zzj+2TD7a8CBCiBP+aCJCNQOvyQ5uYLGV0ndc3E5Vw10zygs0i7ijMMYdfKe9eh+OxpTtPFOKpe39z0QFPv0j06kz2Fq61kVyLEBu5HQdR0+VKyU0z96g49x5oUgRtmE+CvbE/fQ78M0wgY4znGgeEyOcMBEtLAQH22BFsk9DsVDPPRiNNuxNCAS64fduR9ePBZl/lawK1TqP9fhSFChW5N8Lw6mnPCK4ECw7DTbeUlG/FZHeS91zYwN9dteYE33n961QzOqHqS8gThV6tWerCLnTyty40y6ED5EbQcemEyJNmyi8+djkM+n3p5JhX0hs/h9BXc8WcjMbPzFljo4egEx4QkYYg2dOLvZ7s3kFyY4jz/hY4rULbCHXpyEgjcvCWF94nBxWP3ZhfwYn6VvxZnk6qHUmd2yEHBWbsQRenmmvwzJa0DjTRXah9JiP74uBkeyl2K5Qmbn1uSyeJfOVOGQhbWqwTz9mlXRcly3io6SageT6xypFeolWbhWMv6L13
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS8PR04MB7813.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(376002)(136003)(396003)(39860400002)(366004)(230922051799003)(451199024)(64100799003)(186009)(1800799012)(7416002)(5660300002)(1076003)(2906002)(26005)(2616005)(4326008)(8676002)(8936002)(41300700001)(86362001)(83380400001)(36756003)(66946007)(54906003)(66556008)(66476007)(6506007)(6916009)(316002)(478600001)(6486002)(6512007)(38100700002)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tx1yQKX6caTL6ll/pHy+tPTJe63tzzqqx0RODkx5nqgcNBRFuPHzgleJpDQl?=
 =?us-ascii?Q?sDe9xTE3tAuHEmUJnEdJLwDDd0CtCNaAScspZDpvePVa8cGXaDHW/MFvA7q3?=
 =?us-ascii?Q?/xup0/D3Ih/glovK4tbnDBJNG+BnIkT3tilfkmOd6jHhDgq9qIFiar20XOuy?=
 =?us-ascii?Q?4hYdIpLUXgF6oO0ekI1keeQ9bLajaQBCpUpRB9jhKuSlxRHzfp4ZpAO69AJt?=
 =?us-ascii?Q?Tzid1tgC78fI3nqbxJXNwYA1IHUXruyZfo7lEiypLmMkKeLVEBNEqjGv/Qe/?=
 =?us-ascii?Q?YZ+2tp9VfcY5zNtwsN3F2omnD1tvKoViy1mucZDctXzmCNkfBgH5tL1tHpym?=
 =?us-ascii?Q?xGBAq4bMGaqL7SPeXhyVoMZFk7TPDL/6V4NHxHbRMFY18lTPwmff7dSQL97C?=
 =?us-ascii?Q?CkLjYAwfYNGQo3JN7QOfooh654oSyExzeKmTLKRXkL/EObkKM2ClCOek89f6?=
 =?us-ascii?Q?BCw+KuTW1voaMzmysoKvytxR3B2S1S47V3JQFAwc+XLlbZSt6Gzle8pXG1E6?=
 =?us-ascii?Q?kf8v0p13e7xqSpk5YWv6fjLCzR1R6mSPrt1wX3EZoiZUtx6HH/VYcXo1KqoQ?=
 =?us-ascii?Q?6S6BAT3+wNtNYelBma/BxiLU/TFJqjXXstYiASIvXYRr/35B3w0wA9CI97H9?=
 =?us-ascii?Q?rBR0uHXKAUFpimv+9O9upT/TLPLOYCK/I8rS2bA9VSwCatGcpkMiK54zWdCs?=
 =?us-ascii?Q?svnQxRWuIfTJT9BIXNX8aNLtbjg6CYl3pvdZxLtE6ppYQdqAdjEY1bz0cjRY?=
 =?us-ascii?Q?RM+CWl8ZzlcRiIXuUduuWmmrvma6BDApiTHY9LRlCdAt2YSka0Lgfuxwh2YW?=
 =?us-ascii?Q?dzklCaz5DCCqg9cCR841SXlnvQH3my36kkLuoEIQPVbZj+tiQCN5KV2cqBTp?=
 =?us-ascii?Q?qtiyDtuI9qT/00f/TBTbNGQ3t3HS8uHwovDBmbPp32PAqgHoHWpzA7K7S+no?=
 =?us-ascii?Q?PkjlKq7jWfpx8KQTle6CJ8L/zWX7IH6T3CaiSnutDr9Ppb+HrIhl+nbe09Xy?=
 =?us-ascii?Q?N/dOPMMp0Mh3b88M7VZH1C7ocq2f8Vj7IyI3esdYpmbcjOBmdkpAwMi/TNNj?=
 =?us-ascii?Q?RiLHEMMcVQ/8vubBbzNC8bCLaHELVqA+NOY86YfAM/lhD+xIPUcueGrxNiDF?=
 =?us-ascii?Q?7gAit8nrwjzqPPV42t+a8zcbysvAUDU42se4YYLj6XDg4FWuwJS7fyQTXcAl?=
 =?us-ascii?Q?3OyT84QCewQ8WFAgBBq4RKCcm11WbtjkluAerLHJFZwW2kC7X2EY2SBcdzBW?=
 =?us-ascii?Q?c0FElzM026GZt1I/V+r+bPioYoHZbo6WLr3moxL/sRqgoVwxoY3UHoVx0z0G?=
 =?us-ascii?Q?+D2ubk80Pp2ZFvj8t6SPrzAYRKexA+nIVJ9QIJg1kchEgzNaRcdKDusLe7yC?=
 =?us-ascii?Q?pDOPYdtiTAxCoapfE1N3MloV/i8/r3oqJ52k4PgY7c+puB85KXhz2nEhU5dm?=
 =?us-ascii?Q?6dldb18Mf6UkFCiBmR9C4RzLR9h8at9RgzgKCNqyDLXwqgFMQy463270eCih?=
 =?us-ascii?Q?otA6uRd7NUH8XXP5i8syRTFoBIKSys6qAbwBXbh2p8sVNGq1yENpqcQi2k8d?=
 =?us-ascii?Q?QhEObz1c7jkUazZ9MAUXbzEB3iv+sn9ApsfEsOfk?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa31cd8b-832f-4955-7502-08dbe998d478
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB7813.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 07:18:01.3445 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XdyHv6luG7s0UJ/+FBzfcdFMYWdkf9NWMpkkUdJSO662cKGJEuzpX1SdTJEt/DFL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9435
Received-SPF: pass client-ip=40.107.22.46; envelope-from=GLin@suse.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, 'Daniel Kiper ' <dkiper@net-space.pl>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIHJzYSAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9t
b2R1bGUuYyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90
cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggMGNiZmQwNmU4Li4w
MGI0MDFiZDUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCkBAIC04MzQsMTIgKzgzNCwyNyBAQCBzdGF0aWMgZ3J1Yl9lcnJf
dAogZ3J1Yl90cG0yX3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9jb250ZXh0ICpjdHgsCiAJCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3Np
emVfdCAqa2V5X3NpemUpCiB7Ci0gICh2b2lkKWN0eDsKLSAgKHZvaWQpa2V5OwotICAodm9pZClr
ZXlfc2l6ZTsKKyAgVFBNX0hBTkRMRSBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKKyAgdHBtMmtl
eV9wb2xpY3lfdCBwb2xpY3lfc2VxID0gTlVMTDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgLyog
Q3JlYXRlIGEgYmFzaWMgcG9saWN5IHNlcXVlbmNlIGJhc2VkIG9uIHRoZSBnaXZlbiBQQ1Igc2Vs
ZWN0aW9uICovCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3Jfc2ltcGxlX3BvbGljeV9zZXEg
KGN0eCwgJnBvbGljeV9zZXEpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgZ290
byBleGl0OworCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3JfdW5zZWFsIChwb2xpY3lfc2Vx
LCBzZWFsZWRfaGFuZGxlLCBrZXksIGtleV9zaXplKTsKKworICAvKiBQb3AgZXJyb3IgbWVzc2Fn
ZXMgb24gc3VjY2VzcyAqLworICBpZiAoZXJyID09IEdSVUJfRVJSX05PTkUpCisgICAgd2hpbGUg
KGdydWJfZXJyb3JfcG9wICgpKTsKKworZXhpdDoKKyAgVFBNMl9GbHVzaENvbnRleHQgKHNlYWxl
ZF9oYW5kbGUpOwogCi0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9OT1RfSU1QTEVNRU5U
RURfWUVULAotCQkgICAgIE5fKCJOViBJbmRleCBtb2RlIGlzIG5vdCBpbXBsZW1lbnRlZCB5ZXQi
KSk7CisgIGdydWJfdHBtMmtleV9mcmVlX3BvbGljeV9zZXEgKHBvbGljeV9zZXEpOworCisgIHJl
dHVybiBlcnI7CiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
