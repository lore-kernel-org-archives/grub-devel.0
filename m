Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5409EE75434
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 08:42:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnaya-00062U-1V; Tue, 03 Oct 2023 04:41:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnayV-0005xX-LB
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:52 -0400
Received: from mail-vi1eur04on2085.outbound.protection.outlook.com
 ([40.107.8.85] helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnayU-0003Aj-0s
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:51 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=WrzWBePy3tz8JV/ZiHr2r8aKF/gOUX6Qi9z0E5CFtrOdZFESIGSrTxpMCYYp4oYxOHn4oBJpaUdOT6zLj/kYTcRIQ3MYaOdHq4G+DjRvfRg2bbf7pUhcvSqObkxufdN/H5CfUHEVRgmjZhQvOCF0LylYmWtLrpR4mo3npXsfSsg6N0orEecwI3ecMdxNMKNt9mn5CU08De59xEIyz/TW5DZ36l+nBANd7z0Pxkq5Z1QzIs8MbHpPSlae+8yX/wx2rhCc3Vt/RPtKT9+sFPEFA/vkVI4GtX+nbQZuFf8qR2crm4sMjrtZCkhuc4wNP26iVpK7WX70MRwp2C/VAGHoHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JViTJ67XIvBYUqkrbDtkGjaM1MLAT5olnR0eAgLx6Us=;
 b=GcTP/Nqf+0e6XRbPzFPFaq5dP8KU3g/82aF3X403w0YFzm/qFRrm1s50FGCiL8jQ3kpSOIDhWMYB7VTxfip1J4E5RDNLTDDiOqXCxNTpBqlFRs3qnQSZC0xhlEY9yiLHHqyTqz9ZPmFI5UiW8G0yI0KWefI7brYtdndux4GkAGKSJxgaKDfwek1lll5gXwLQab9rgP/oU46aR7Bx09tEaKvFYYtngqZtaupcW6lB/6v2YZs7w2qP82zmYXIpg1tuVJivQH/nWE5eHffzhz2dz/GfLjijqBO15hP+tjhz2zHXc4SjRPCJ6bMMtqoPDZSswD0Nk9F7i8D4W9ZkvVLsEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JViTJ67XIvBYUqkrbDtkGjaM1MLAT5olnR0eAgLx6Us=;
 b=nhxMxpMBpzMtkgJ/2b96LvqmwFrnaKhjCMVmkVo9zIGi2TLa+i9gbrgLPzZjyUSi75iHavXmGxLjkGgA9FHOigutagvJv9BtYX54lU8RLlbqbQ25e5HJJdVV8C0ats6avI1xhF1xOtf+1kBZ1X/4u9HmE1jkRVGYY+/c+65E31dTPROa5XTlbcrCj9r5CWhF1SPyNi/rwiCHOgrPOlb+bs1YZrYsB+B5D0hcqMfpazGAomloLziFboX87xbFwlh2TTMYVHoglnJ51/cpZNwcCH5CNQ5LRruZ26kU7ZaUDRsRwr+67MiOXoOltgWT9/o77vTBaMlMBM++J/Dgtrs+Kw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM9PR04MB8196.eurprd04.prod.outlook.com (2603:10a6:20b:3e9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.28; Tue, 3 Oct
 2023 08:41:45 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6838.016; Tue, 3 Oct 2023
 08:41:45 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 20/20] diskfilter: look up cryptodisk devices first
Date: Tue,  3 Oct 2023 16:38:51 +0800
Message-Id: <20231003083851.30111-21-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231003083851.30111-1-glin@suse.com>
References: <20231003083851.30111-1-glin@suse.com>
X-ClientProxiedBy: PUZP153CA0015.APCP153.PROD.OUTLOOK.COM
 (2603:1096:301:c2::13) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM9PR04MB8196:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d890f36-bf3f-4ade-693c-08dbc3ec9368
X-LD-Processed: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EETcJTilUqIL6HY8HzHUhvFa0ftR3c8cB9CeitA999Jl+1NA0PqnOTBhgnWaew4M30Kw60ccCoanndMnLEg2xJn2FFoOX+ZIEdx8wHJPDk9taEvCfL5xkDoj0Yo+yfEzePrvmdMgh+/Zkv55fvnW7mUMm6Z7FxsEBMDXyZjEK4bZARpItFAkUlX6DR+VcvD5sXzZ3cn0IkWf/J0+usddcVloFikLEWmvCeK/AZ3i83/x1LUmHY5gaqaKUrtkQGIUsOYQ+3O3ICW5u+E/c5CJME/Idn3QMN2ghPvm1xCs15QeccyGUbd6xA2BzEbxiYkZbQA7kzc5ldsdklNWlBzmrMWnN4w049zWzaCro49FGC/I8YTUy1nW6jt94484lq+IRQ4O3V7ygCkKUhOYrnoaYgPL/hpKIw8Vffaw4A0BwDkU5Xgzw9K0XrI+M2eER8V2imwlONsMatpTIWFwr0TRJA3leS7GjfCOmNkLy4bctqPdVG9OjlRr+K/JlyTW8aoXbD5H9K2dAggXBHY6h3ht0uB1ghvK463UEzDkgKPUoJhca7wrdoDUrasJbpguvVTG
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(396003)(136003)(346002)(376002)(39860400002)(230922051799003)(451199024)(186009)(1800799009)(64100799003)(2906002)(38100700002)(5660300002)(4326008)(7416002)(86362001)(36756003)(6486002)(26005)(478600001)(6512007)(83380400001)(6666004)(6506007)(107886003)(1076003)(2616005)(66476007)(66556008)(54906003)(6916009)(316002)(41300700001)(8936002)(66946007)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TsTTa+V+q4L1f3nFs0f1HrE+S+CCgdPOpsk6guiZbZAclRlzJ6KUf66SwDCL?=
 =?us-ascii?Q?MV1v737C20EfzqnBh/pkfKfAaJttcTwerLyhbV2KZdgPqgso3e1L8lUVDr6/?=
 =?us-ascii?Q?9tffe8JQwOVvNXGk5LGrK2po0xGbn7N888OERs+JNNZRlKfzP5yUN1qnuuH4?=
 =?us-ascii?Q?I4XZ5ATytYrRI1lBT1cwF551i8mFCPhuIBNcfA4E0RMF9qc0DbNSxooASZPA?=
 =?us-ascii?Q?OXXzYRmni32lsudCDlgj2JVGHzC1oI5E1JlxymaynzsECSqeeBpNlmufy0QY?=
 =?us-ascii?Q?Sn6idicdo2N2/PmTcawHOfg48UcOjkEziN7CFq5Ser8h5NKYwedoB1KP0kWW?=
 =?us-ascii?Q?yCg8t9h8dNU4s0E1ZKBCDWVsHhEvQPHYRZPBFQNgsBuIK2sW2FMor40LGEgf?=
 =?us-ascii?Q?bkkdx7h0eON7XrvSw0AZF1AMGt4Wuh5vummvIB+rmfa1Ldh5I4MO+iYuKYD5?=
 =?us-ascii?Q?HVAbzYd126h9CbWvuBscFraJ9BDomVDv3/ERZnixrVpxx3my3qnzjr+ZaFhr?=
 =?us-ascii?Q?Fn6cl4T6ZA2jDQuKn8doJtuN1vIvhN2oRhMnohZ7rKZlSfRl4pWwVymgAx35?=
 =?us-ascii?Q?Km/sUl8EGQ7WBcnSfpd2/cuKPda9c6C4PQF/IHeHNBy3IW5fH6G3aq27wVXS?=
 =?us-ascii?Q?QKmTAYKrjDtobRCz7LEgysI8s3ijBR84iEotIQWnwAZ3NT2qmEYh2NRBaJeB?=
 =?us-ascii?Q?QqfeONTrtGpmj5UdN8a0bEOxATjPcrMcMa7iRuxB38t6qltGMHBnFcebDmdf?=
 =?us-ascii?Q?+lYOhXHNT8mxQ2ykdQeKF8t0IempDSt1ujVIA/VvOpYNBfAsZCBkshBkle7f?=
 =?us-ascii?Q?yrVB/eiGseFn7gJB85DW/Re5qRlhb76dKK7TEg45Ua5NSo34UUVAUJnRBFhq?=
 =?us-ascii?Q?kULbxjPdbewxkdPLKvx8laNWMlj+/qNPntOcqmXss+9x9zpMaLcM/hKy4CuA?=
 =?us-ascii?Q?AU+X1dl9GUjmN/1Y8cSEM4sRTHFUK4NgzCLVK3GufvkIA+1IbiuCD9yZo1q/?=
 =?us-ascii?Q?y5XdSAHP4YWCJnuAGcNpbBNPcD862vpd7ka1Y2aqNo2lggOTAb0qubUldY4m?=
 =?us-ascii?Q?+zPHn7Vqs5oeFuKq6I6/9qgXr3oDpmjO6p35KBMyzqWRcOPBBUZsdECO0VIc?=
 =?us-ascii?Q?pgdzENqiWhWJX02F9MqtnDzEnw2gGBedLVQ1cZ19Cv/H52SiMnctaUHnshTz?=
 =?us-ascii?Q?tqG436sN0ZL2lB8lK/X7mVwHnTNIHCDIHXbr+UZo6skPFPxVy3zU4e1M+4Q+?=
 =?us-ascii?Q?RsXgK5wSdQ/eNPrhZmaX0eycvLSXZQPZnFJA8FjhBKxf8xTONy0Rb6JGPK8C?=
 =?us-ascii?Q?eIMuS22UbziH5FepvlCNVdBTT5zXg/bDL+GrYRfurf7rN1qeFZWiVfK3u5Q5?=
 =?us-ascii?Q?OS+d8FJkQQ4+Zx6ORn4ywpsS2bX7ay3e1lfB4m3OS0zDB7OhZq92ef0Jgy3f?=
 =?us-ascii?Q?YAJJaj3YDTTTJfBPW3mnWquKnVJI734mB4ftb4mdaAStKj0xQWO1OJ3gV6j0?=
 =?us-ascii?Q?Zh2DT2BoqGM87ANOskLzEOJW5Xmma0kOe+l2rTpi/xPso33evspfL3dAgLDZ?=
 =?us-ascii?Q?RIjH9h1osbxc0z8+kKs=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d890f36-bf3f-4ade-693c-08dbc3ec9368
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 08:41:45.8732 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fh0lRhwC3o83K0VtEmY42cT1RKTTZtH6SHhZ1AidPwrpd1Hz+wmKcW+kYQ/lwlHw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8196
Received-SPF: pass client-ip=40.107.8.85; envelope-from=GLin@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.587, SPF_HELO_PASS=-0.001,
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
