Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E58F1C2FC04
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 03:13:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWTSB-0007Ee-SD; Wed, 16 Aug 2023 23:13:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTSA-00075B-LQ
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:42 -0400
Received: from mail-db5eur01on2054.outbound.protection.outlook.com
 ([40.107.15.54] helo=EUR01-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTS8-0006tL-2v
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:42 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Cd88xosMqzx9gK7xJh9yE2Z7dD/IKGejNm5hRF/a8d/yEsh62WkmZmUpGfuyZfBZ/B7I8gFFf4gug9GaiwnvxbPP+RQKRCdOibIHyZud01/7y54f1UuuU/nfqrl2VZRPh/MiHdtD4WVrdSeeL/XZJ815qFfPVyb0j+xwMgxmAeMlRz4ZkoMJwpeCRn7of3mHWBmlUPwIcaM9CGUj1GnCzrrAe/SMuxRDsrxegksatpRifturgugK4G7lXmR+OscF2eeQERosBcm6Wa3h5nPIKrvpwIK3pDvaWIjgVVJf2E/DZVxhjt8nXpwpLwiUSfxzUJgSuJR138nbwVRJYcPfyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JViTJ67XIvBYUqkrbDtkGjaM1MLAT5olnR0eAgLx6Us=;
 b=Nq5Ptb0l6uTvGfeWXtBsV+7nAMXRJxzWDg2wktgmr4vN9sK1YWZnnwUthDc8auBDrnFMsHsZ2iXbns+pMdzthq+NNWzD6kf55sCCk88rPABQCyX54wY6/Bs0ct1zIYvnP8uPPjxREK01cJPo2aK5uF7t5N7BNtPpm5X9LxoJwXE97uUqPiuF1sJ8rkMe6xgPpm2nssDZDoAg3N5zLAxcZ9hII17eSK4yo2+PQkGPlxJK3Qgb6r3dyQlzmu4GcWzwQMSszTZ/+ReCGFfUlGWFk0dWwLsyNxCq7RJaabIrLOhVt3Idt2dsz9f5IGlxQEbIePneHNS/55pJKgsdHPaj9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JViTJ67XIvBYUqkrbDtkGjaM1MLAT5olnR0eAgLx6Us=;
 b=3jCdd3Z6djQOh5xYwXVIoi5oczlTEuM+xGvm5bv+khB+J0Ig53q9BHAYUVQXWAY2Ik9jrEXRs/HBr8dFDDc9215SyXHfBgm7qL3XNC4sG5ONYwnMiHmiDyV1tdJfVLxYygJtZH8gaUd8hBCT/SbJERNVY+i/C5P7J1EX936etWJ+kbySAqk1tXuTf2FKZaa5VMnj2EBAu/welr7IgPNALGo8iGMosfXqyzgLNgbz4LIAUSAkl6jZTtyl9aGNpZhhfgZBAtnccBlI4Wl4P0HXNCefIk5uxLD1+LSRu1hcSbDdAIKa+Aii+G16S7Q+oRflhsl3qB7rcKGKpAYiQCRvQg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM7PR04MB6872.eurprd04.prod.outlook.com (2603:10a6:20b:106::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.29; Thu, 17 Aug
 2023 03:13:37 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6678.031; Thu, 17 Aug 2023
 03:13:36 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 20/20] diskfilter: look up cryptodisk devices first
Date: Thu, 17 Aug 2023 11:10:10 +0800
Message-Id: <20230817031010.5299-21-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
References: <20230817031010.5299-1-glin@suse.com>
X-ClientProxiedBy: TYAPR01CA0138.jpnprd01.prod.outlook.com
 (2603:1096:404:2d::30) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM7PR04MB6872:EE_
X-MS-Office365-Filtering-Correlation-Id: 3847927e-31fa-445b-0ce6-08db9ecff24e
X-LD-Processed: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UQ9BtOXI8NdYtDsEfWssKF+ZRNKaAfTi0PEHdeVo8AsUSQUG6lSFiih7i/b/SEFmO2GfGBFkx2fM9WJDxWNouXJdCuQpXJAUufdKqW8ZM3m0CB0r6cDH+PXdvWQAfrZrTjFvfMW9l/zqC7hEy4bjF0114TCU4nnwov269KY3bkxEq1ghhw/wykN58/ch/eUqQGf/HNxV7MF3n9s4/rRhwIwp9lMxqitdvyL0Ci1xZxStrBBQOYczhQo/Oh71qjIFwGA43HfCzX2YUR9NLBCa623eblez+ogYjmFUSa3Rv3casDAd9/JX51L7EkLXkTlFs6JPsd8P/ZDtY6x14IxVeqH1R4k3EKWzOGrq2JeV1UYhlEV5JDrhnNqpK6qQSgjqbczICP5/2mTq8fM2UjAkp8LRQv1MEpZB+oB2denuDEEQbLmhWy+BtOVGD5TEPBEfv2Hp0ua8FvWBK0wI4V/TFtDz/ISN28pZNOnXZsy0LWHbgfRxfiVLVNjSILZKEIvTjQCEUMSLcI0pEPLlWuBeSFXMr6AkBSw7TlToshHv0PNUXxnF6veGoiXKDSDVUttu
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(396003)(39860400002)(346002)(136003)(366004)(376002)(451199024)(1800799009)(186009)(316002)(54906003)(6916009)(66556008)(66946007)(66476007)(5660300002)(41300700001)(38100700002)(4326008)(8936002)(8676002)(26005)(2906002)(83380400001)(478600001)(7416002)(86362001)(6512007)(107886003)(36756003)(6506007)(6666004)(1076003)(6486002)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gqkuC+fLfnSCLrhOGcoNW0wkGasuY1qgtXQ67I0Sy4KZ9pa6IQTJFjTNZzRi?=
 =?us-ascii?Q?cJmxCa5jRKnbQDjPG707qKyA139cwSpZRs5M9sT8Uoax6K8URIcStFkOWJVn?=
 =?us-ascii?Q?te2PNdq541Y15uT90fZtk0AQomc1NyAPD4HyM83+huy027S9oFvCaA1oIOBc?=
 =?us-ascii?Q?HBk/k9jQ22NEZ2x7NOt5PcKAhvMJIFPBUG7TEC8byT1DBI3DCCqYrfxQrIJY?=
 =?us-ascii?Q?mqz7k30QvgbUzgzH+AvJex1Y4+V4CrGhq/e5sNexBj490ospL2poAfOnv88i?=
 =?us-ascii?Q?cr7qsfu5s0v5lgWzjXtJ2IxxxWoYMvohWuTdksvo90FpZgCsFpdjPK7RT4AH?=
 =?us-ascii?Q?yKhCvwY/QDY0dBr0iznwpgNqSbFIioQL4cfHx6sw5pABa0s+irpFlEe8JM4c?=
 =?us-ascii?Q?wR9GRvpGWiwrleQgfA0FLBFGRnNzoIrLq7ZzkR42IgNoGumxeInlQKEtrPmt?=
 =?us-ascii?Q?Zu1kxXdqqgOZQimirXfc5vrdmsmlkYf9RqIiI24XqDe/OXehwd/GA6Dmnneh?=
 =?us-ascii?Q?9+kCPfbAla0NwgdQRFLs6typNGGBmVi8sBFHVif8D3C8cJtBtgp3i/kDzi2t?=
 =?us-ascii?Q?tS3F6gOA5eA0tXB9RKNNyOoa0SBpH30tOkZPJE0TP67fw3aW6VKNnbZXJRM3?=
 =?us-ascii?Q?LlmPpQQwJYf3E+UlIbh/67ClPPD1z6cikiw4HtEAzellMKQ5D7xs7VX6GRJC?=
 =?us-ascii?Q?uF3TogoM4hYCGtverUKmaCVEhXB+BxcAQbMS8mpzh/+s/Ywjk3L9+b+D344b?=
 =?us-ascii?Q?79HQr/DBUNAn5OQzOvZKT64e0jEue4K197qNSexOqCPNuzw/u+03hziBC8el?=
 =?us-ascii?Q?0rbLlA1sny+PStyjwJ6J5dmuvsEqXBO4zrRXM+igAx0QD+g/5RWut82dzEw0?=
 =?us-ascii?Q?yGG6M3GS33AR4h1Rheb90hx6rXqhimPQo9G+TqYI4mEBwbRp4i/xZcIZtdUh?=
 =?us-ascii?Q?XpHsbwslM+kd0u/Bn0lZL7qnWYUuThGwi8DJmxH4QyKXV99jLWACwOaOvA/g?=
 =?us-ascii?Q?t75TCVQCjQfwpJjMklokETF49qk5fO9M1gO+5H/Z2oMIGq9lEjLzdB/tr+Fd?=
 =?us-ascii?Q?Ql29/Yz7h3heyZe92K6zUahOmT/IxFtkUm6S1fEO6L9Qe1qHuCnk/DdQ6F8i?=
 =?us-ascii?Q?06LcK79EP/o7Ald97vUm2F4tlxDa4Z4KQnnX791+QA28Wy6s/5rrh23Ifg/2?=
 =?us-ascii?Q?AQ+pySgSYpSwZZJQS0YLQbcLH2wyk0rCzBz+Ykks/anPAkoOQzfllj8kaajI?=
 =?us-ascii?Q?Qoy7pXWLMayJHuLcmAaomEZyjQcDqbZB9ObLl6T2hp29NUna9/ETboUG5YJN?=
 =?us-ascii?Q?WqKE9OH7/QG33l7TrHeokGZ62GaVDRt7Won8pAL9tztJDfOWwLEBKtkeJES1?=
 =?us-ascii?Q?EXIH7fkWSdMigJO6gYLemsWD8maoo049KpbnFhqg8rI3BPW/3exfgf1lhOkX?=
 =?us-ascii?Q?+3R/IRp3xYb2nOT1zhJ+kh8nTlMNgSg3RXQ3c2prx9xep9NaTkk1p7ePHBIJ?=
 =?us-ascii?Q?jN40FohWtzfiwZoTUJasYBs78Sl2KzWDyleKGGZOUAur6diAQTfDD359gKLI?=
 =?us-ascii?Q?DHDro4EP5EvWL6tOquul72NbxIjeygYyib9sMAMc?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3847927e-31fa-445b-0ce6-08db9ecff24e
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2023 03:13:36.7013 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xODMb5yAs8TmdOGa+X9KSNDwfrcdaGp/j3GAPHv03yf7JgBxsr8HtDlTFQr+kKuj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6872
Received-SPF: pass client-ip=40.107.15.54; envelope-from=GLin@suse.com;
 helo=EUR01-DB5-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, rharwood@redhat.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, Fabian Vogt <fvogt@suse.com>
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
