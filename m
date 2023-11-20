Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 928FEC54FB9
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 07:18:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4yXz-0001HX-Le; Mon, 20 Nov 2023 02:18:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXx-0001E6-LG
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:17 -0500
Received: from mail-am6eur05on2046.outbound.protection.outlook.com
 ([40.107.22.46] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXv-0004eR-Vq
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:17 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QH6hTLa/qIoTgQTPsiP1GxeCM6FGs9DGxf9Y29pTcOUhILhJ4Ct55TX5POl4RUeakwPGNS6WW6jflIaXWKGTCUDVBAHPTYBRLReRndthGpubnX7A0m+Lu6CtLKRyRmzhTDbdA150dyD+JiBrOJsfI9eubbPZJip/9loWI8it3kgqjxGHrg2Ar4to0Qdt1mVr2Ha49RY46Uwb+LeIaFWGwWfZnKy2Da6a5QjvTekAxug4szrPxgyTlCkouM3eGHANqgLTysx2e07agG30cWRM8DkZDy06coj3ZL9o0/JUJ6jv8KXU5FxxLer9yUyqq4oUgUC0qpwX81NazQuAaPmbxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JViTJ67XIvBYUqkrbDtkGjaM1MLAT5olnR0eAgLx6Us=;
 b=VMxAwBBRDjPojZzB/ZkksbDEl1C1t9nwfo/Tgll/N4y1aJO4mBa3r5dKMnZUCwMLXLb7rVVThow2CqIWBpePmKDE/cx4+LQyuhHl6Vw6r6tEPzsZDxjr87skodXzPPNN8LRgcOXrhjn5MZDmp6gCfVaZnDa6+8zAU8L28tnWz4tjl20Ch2hXc7PuvpFb2GMy0fX15QmGcDRFAfMmeF+5+WlNn/IAfXxoIFX2Tv1gBYpc5WT6YxvW9chwAWgice6v3xvF6VgCtqaVZgrU8a3/hmJnlnqgPPBHEQQL8KVeQWC4F+wKGoTnXS/EWRDJbF6VFLjZ9L91x2ao3NqLPiHzJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JViTJ67XIvBYUqkrbDtkGjaM1MLAT5olnR0eAgLx6Us=;
 b=Sd2XUsmFw5LqCVz0FYy9YEmqXQG39a7pgtPuLIlpuqlardeH22aJo8yRh8+ojCBwAYcOu+2Ou2LJkyEIP/DSgB2TLVDQm0oP+Ci8tD9F0lucPST+IRg4X754VulCJCNJYZ0OWjIkRKliL+bNRu8h+PsRAd+R+1lilH1ph1BJAG+xIGUjLp1MjCXYZ+1ggbpujxWZDHKeJvlgtK+qSvlKEYxF6/PR/SiFU9lluTDdYnJUimOqbBjzazJqJsaegZrEQsOPzq3OY6Ip0Sy5oFwuNTEQObq3dsk3gPXlGJ1PNNPQCMbxpc+SRV+PgySSMkg2SkOeS7/P993yN3xrop4kag==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::10)
 by AS4PR04MB9435.eurprd04.prod.outlook.com (2603:10a6:20b:4eb::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.16; Mon, 20 Nov
 2023 07:18:13 +0000
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c]) by AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c%5]) with mapi id 15.20.7025.015; Mon, 20 Nov 2023
 07:18:13 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v7 20/20] diskfilter: look up cryptodisk devices first
Date: Mon, 20 Nov 2023 15:16:44 +0800
Message-Id: <20231120071644.14547-21-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231120071644.14547-1-glin@suse.com>
References: <20231120071644.14547-1-glin@suse.com>
X-ClientProxiedBy: FR3P281CA0181.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::14) To AS8PR04MB7813.eurprd04.prod.outlook.com
 (2603:10a6:20b:2a4::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8PR04MB7813:EE_|AS4PR04MB9435:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c97cb36-cb04-4023-4d52-08dbe998dbc3
X-LD-Processed: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: CseNsKxp07o6Q1qezXcFSQxH/E7I902fOgIXoMXChiU8pABwoEluLzajgQbv5RijGWN6c7U+iDDmjmisZJxEa7MG+W1P5/hPnUWNbm338A9iY2y7vGMrm51xBtoFYEOApTpLk//S6I8/zJy/t1PRvWpcJjNiW07UTGVcsGYB73e6RDPkJv3YZzhxzAWVGtzOPaB5rQRFfoAg4+gUvtzthz9bvAeTR6EMGFoeJX2hT6u1TUu7bkexTRDbKGp5uX/LnbqciU5L+f1+mwqTCLl51G06qwQ7lO0ngJkFwi3gqlz0N4VceE6NBEq0A9yxA8rSIxo3Tqs8Le8cucw4by42ZoWpg2iyXGzHlNBcFwHP4xPEKgsdDESyO3I+sfUxr6PH3/BpqS5QgCeL8Q86Vgq4kVjiwkVYQlEkvh+Fs+AxGGYfQ6Oa8LnZPDG9Wwsq2v+z/CVBeslHrIhm13ml/t/WrqYpK6B6J312Lppqz/Za2ilLEICmyCELvUvtQbSSAPUeiNyirpYqUh7laZ6E9wn8nbFyvZB24NSNsQPfdHdSFYIfE3ViJc/4R1AWPXhSyxHR
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS8PR04MB7813.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(376002)(136003)(396003)(39860400002)(366004)(230922051799003)(451199024)(64100799003)(186009)(1800799012)(107886003)(7416002)(5660300002)(1076003)(2906002)(26005)(2616005)(4326008)(8676002)(8936002)(41300700001)(86362001)(83380400001)(36756003)(66946007)(54906003)(66556008)(66476007)(6506007)(6916009)(316002)(478600001)(6486002)(6512007)(38100700002)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dOfTYWRZOY6+0jlEQ+PPMRx9Bi2DrGb2KY0UhoSJH6f9RL8MJnwAGg+z+apo?=
 =?us-ascii?Q?8PzwDygNmkj3m78IcfQF6aFOa20Y6+i9K/w/5m3TRLkMnKyXuS7jW4fZuJ1R?=
 =?us-ascii?Q?Pr/H/zAJv/Ya1O37XBy8KIt8oXhVIpTmnJ40NNLE7a+0KmmjVIz25L9bqM4b?=
 =?us-ascii?Q?O105J2BACjt0IL1EqIMONap+Y9Ph1yRHlrK6nKUEHUNatTsoc1oxFlJbbj/v?=
 =?us-ascii?Q?0r1VmhTmx0Q7YKFMn6BYMs4adskMTRfZjHvC6hMnwHZ5YH2QaGhyjCBz+f2l?=
 =?us-ascii?Q?yf0tNwzzMm5l0B3q3exuXuI3bSJZlDmuC0M34VJT2X2LNPYeIfMU88hgmrL8?=
 =?us-ascii?Q?NAnLpBKuyTxqksw+RzAhoMwWqDl9P8K1TaKBDfVY/oM8k0gsfzTxqLrgLysE?=
 =?us-ascii?Q?f55Tad2ZFpjBkYXW/2NCeryYVO1PblVdTT8+q65zgA1sXB/VlH77UIeXvxIA?=
 =?us-ascii?Q?iAiFumuG+OsVPL1LdEQpvOXc873oTI8x2cmvUM9SfWxac/pkAYPHQyZwr++5?=
 =?us-ascii?Q?EZUK7nwbjWv2jAAy+Bu8rlS+ImPSHhsVf5IuEblhveO/cjN5TccU9L8cPw2W?=
 =?us-ascii?Q?XMKYFiZnKqKCis2/M/VX+Dl0LM3OavcvdY+REPhwUIWoSKgCb5gItUYVR+Do?=
 =?us-ascii?Q?gYgFUGiLUNx6UapZ4Nf7/NEz1edHiky+mq3E6edwYKLOqWh1ah7ViVMPR/8R?=
 =?us-ascii?Q?Qua45lRPt4jYNLDYmI3oTpJOEB3fX/kMpQMWl5ihRf8G5Hj2R/bE9JN3K49U?=
 =?us-ascii?Q?Icj/rRMfF5Le5lqgq02dd13wpFsVf70u98zZQuvGM0i9rTLi48iMWIOlQEZ9?=
 =?us-ascii?Q?xvzuG2ISSLeyxczX+y5/e/SttqFf8pEZPtG0jzfwECqyuwye2V4D2mZNg1ob?=
 =?us-ascii?Q?X1KfiPa01JaXEMk84/XDfopc/xu6QbJaig3JS0IsifJoG4r2n8YHoiEpfXKK?=
 =?us-ascii?Q?m0/qsSqts5inYjhL09gBcvHY39id7B7AuYOVZiBhUqGtHFBBeY+p69E8LDy+?=
 =?us-ascii?Q?U5E6qG+S1ZQVtGQ7nJBLem/eSRDkMpxYtujL9Zj7jsjYhVw5wHqnBjtfYrCa?=
 =?us-ascii?Q?FVkuvSlcuSC7Y1sLvjprb0/3HcmeG8g5HjAsIl8Bg70TRzqNddWEeEe5rEGh?=
 =?us-ascii?Q?rt1z7u0CBP+huD+5V5e7ID2tyl+nCxb4kdIV14HdqiNRUO37jgik6Xoo35SU?=
 =?us-ascii?Q?fvy588OIOE2oURl2uLI9LaVqHofHt+NI9gB6IHP/COptEyfEpmR6oAjWaAaM?=
 =?us-ascii?Q?InoV4m8YPsLL2pyMJ5Qw+giJMBrmq+UDjX76krqKyJTAnwcXtaJ3WnqBuIFy?=
 =?us-ascii?Q?kWZG0N76iuBEC7KKRbRCgzWtB3eyFbe3+phPt1K3lf++xJsQVIu8+Ro/14rv?=
 =?us-ascii?Q?qWrdBRzR1Sqn1sBe+QHqjMvpYBKok16KzMmuIiwICeNbM8g+ptzbsS+VsAT2?=
 =?us-ascii?Q?k4T/5j9hbh7jcUkXAlwYywSKYgFzJWYrHI/NaTmAgPaSq3Z0VLAi335Jb+v0?=
 =?us-ascii?Q?FW/DhkTMdoxKskstwqK7hX3xTfbI5CB1akFSnUlFn+vaEL+E0Sdym7Osca12?=
 =?us-ascii?Q?hYx4o7dcErkbT+tunaH6CWsL4LqFEDccrMAf8ZPN?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c97cb36-cb04-4023-4d52-08dbe998dbc3
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB7813.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 07:18:13.6144 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8KuWVYEYA+lv9Sqd3PjSzM2LHrM5x3vu/sQTFA8mdgY089WzSsTH4uq96eqIGum0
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
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwg
Z3J1Yi5jZmcgbWF5Cmxvb2sgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAt
LXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC50cG0KICBjcnlwdG9tb3VudCAt
dSA8UEFSVC1VVUlEPiAtUCB0cG0yCiAgc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IDxGUy1V
VUlEPgoKU2luY2UgdGhlIGRpc2sgc2VhcmNoIG9yZGVyIGlzIGJhc2VkIG9uIHRoZSBvcmRlciBv
ZiBtb2R1bGUgbG9hZGluZywgdGhlCmF0dGFja2VyIGNvdWxkIGluc2VydCBhIG1hbGljaW91cyBk
aXNrIHdpdGggdGhlIHNhbWUgRlMtVVVJRCByb290IHRvCnRyaWNrIGdydWIyIHRvIGJvb3QgaW50
byB0aCBtYWxpY2lvdXMgcm9vdCBhbmQgZnVydGhlciBkdW1wIG1lbW9yeSB0bwpzdGVhbCB0aGUg
dW5zZWFsZWQga2V5LgoKVG8gZGVmZW5kIHN1Y2ggYXR0YWNrLCB3ZSBjYW4gc3BlY2lmeSB0aGUg
aGludCBwcm92aWRlZCBieSAnZ3J1Yi1wcm9iZScKdG8gc2VhcmNoIHRoZSBlbmNyeXB0ZWQgcGFy
dGl0aW9uIGZpcnN0OgoKc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IC0taGludD0nY3J5cHRv
dXVpZC88UEFSVC1VVUlEPicgPEZTLVVVSUQ+CgpIb3dldmVyLCBmb3IgTFZNIG9uIGEgZW5jcnlw
dGVkIHBhcnRpdGlvbiwgdGhlIHNlYXJjaCBoaW50IHByb3ZpZGVkIGJ5CidncnViLXByb2JlJyBp
czoKCiAgLS1oaW50PSdsdm1pZC88VkctVVVJRD4vPExWLVVVSUQ+JwoKSXQgZG9lc24ndCBndWFy
YW50ZWUgdG8gbG9vayB1cCB0aGUgbG9naWNhbCB2b2x1bWUgZnJvbSB0aGUgZW5jcnlwdGVkCnBh
cnRpdGlvbiwgc28gdGhlIGF0dGFja2VyIG1heSBoYXZlIHRoZSBjaGFuY2UgdG8gZm9vbCBncnVi
MiB0byBib290CmludG8gdGhlIG1hbGljaW91cyBkaXNrLgoKVG8gbWluaW5pemUgdGhlIGF0dGFj
ayBzdXJmYWNlLCB0aGlzIGNvbW1pdCB0d2Vha3MgdGhlIGRpc2sgZGV2aWNlIHNlYXJjaAppbiBk
aXNrZmlsdGVyIHRvIGxvb2sgdXAgY3J5cHRvZGlzayBkZXZpY2VzIGZpcnN0IGFuZCB0aGVuIG90
aGVycywgc28KdGhhdCB0aGUgYXV0by11bmxvY2tlZCBkaXNrIHdpbGwgYmUgZm91bmQgZmlyc3Qs
IG5vdCB0aGUgYXR0YWNrZXIncyBkaXNrLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5A
c3VzZS5jb20+CkNjOiBGYWJpYW4gVm9ndCA8ZnZvZ3RAc3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2Rpc2svZGlza2ZpbHRlci5jIHwgMzUgKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0t
LS0KIDEgZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyBiL2dydWItY29yZS9kaXNrL2Rp
c2tmaWx0ZXIuYwppbmRleCA2MWEzMTFlZmQuLjk0ODMyYzhkZCAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svZGlza2ZpbHRlci5jCisrKyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwpA
QCAtMjI2LDE1ICsyMjYsMzIgQEAgc2Nhbl9kZXZpY2VzIChjb25zdCBjaGFyICphcm5hbWUpCiAg
IGludCBuZWVkX3Jlc2NhbjsKIAogICBmb3IgKHB1bGwgPSAwOyBwdWxsIDwgR1JVQl9ESVNLX1BV
TExfTUFYOyBwdWxsKyspCi0gICAgZm9yIChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBwID0g
cC0+bmV4dCkKLSAgICAgIGlmIChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJU0tGSUxURVJf
SUQKLQkgICYmIHAtPmRpc2tfaXRlcmF0ZSkKLQl7Ci0JICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkg
KHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKLQkgICAgcmV0dXJuOwotCSAgaWYgKGFybmFt
ZSAmJiBpc19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCi0JICAgIHJldHVybjsK
LQl9CisgICAgeworICAgICAgLyogbG9vayB1cCB0aGUgY3J5dG9kaXNrIGRldmljZXMgZmlyc3Qg
Ki8KKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5leHQpCisJ
aWYgKHAtPmlkID09IEdSVUJfRElTS19ERVZJQ0VfQ1JZUFRPRElTS19JRAorCSAgICAmJiBwLT5k
aXNrX2l0ZXJhdGUpCisJICB7CisJICAgIGlmICgocC0+ZGlza19pdGVyYXRlKSAoc2Nhbl9kaXNr
X2hvb2ssIE5VTEwsIHB1bGwpKQorCSAgICAgIHJldHVybjsKKwkgICAgaWYgKGFybmFtZSAmJiBp
c19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCisJICAgICAgcmV0dXJuOworCSAg
ICBicmVhazsKKwkgIH0KKworICAgICAgLyogY2hlY2sgdGhlIGRldmljZXMgb3RoZXIgdGhhbiBj
cnl0b2Rpc2sgKi8KKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAt
Pm5leHQpCisJaWYgKHAtPmlkID09IEdSVUJfRElTS19ERVZJQ0VfQ1JZUFRPRElTS19JRCkKKwkg
IGNvbnRpbnVlOworCWVsc2UgaWYgKHAtPmlkICE9IEdSVUJfRElTS19ERVZJQ0VfRElTS0ZJTFRF
Ul9JRAorCSAgICAmJiBwLT5kaXNrX2l0ZXJhdGUpCisJICB7CisJICAgIGlmICgocC0+ZGlza19p
dGVyYXRlKSAoc2Nhbl9kaXNrX2hvb2ssIE5VTEwsIHB1bGwpKQorCSAgICAgIHJldHVybjsKKwkg
ICAgaWYgKGFybmFtZSAmJiBpc19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCisJ
ICAgICAgcmV0dXJuOworCSAgfQorICAgIH0KIAogICBzY2FuX2RlcHRoID0gMDsKICAgbmVlZF9y
ZXNjYW4gPSAxOwotLSAKMi4zNS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
