Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08EE0EE4996
	for <grub-devel@archiver.kernel.org>; Mon, 21 Aug 2023 08:39:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qY0Qx-0007uq-8M; Mon, 21 Aug 2023 04:38:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1qY0Qw-0007ud-Ch
 for grub-devel@gnu.org; Mon, 21 Aug 2023 04:38:46 -0400
Received: from mail-ve1eur01on061a.outbound.protection.outlook.com
 ([2a01:111:f400:fe1f::61a]
 helo=EUR01-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1qY0Qs-0002ZF-OB
 for grub-devel@gnu.org; Mon, 21 Aug 2023 04:38:46 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kLwHtO0G7s7pd8SSlFAOz0TSWt1ECf4PmR6kC8G/Hi0ZehBxiNyPoJcntEkDSUIJ4FCS5DymIgVoEJ6qNgHa8OS6faru61F8EOI6Cw+WaQPwO0ew2HrebK3LwCPbVZ+Dp4uSsYtfYHD2hP6h4P0sx0efQlhldOhzuahmS+xkCqJfwJhezqPk5pc1zLBEyM1QHJc74GfjcptE/9eGRWs/f93vEVSpJCZXq7Fjlt11G2EZd0Zh05pmY+uuq9I9LTfJAIxp51ADi+x1NbWg8RxHgnkXvlQHX8HYD8KEmSH+/Nz/azsRIXOdGr/7r+Bsarb/Jz9OICbkJxglaM860YWAbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=29daYAAg+n77ChRSWtw96Er/OB0QLFf1Xt6ZvMKGT68=;
 b=BYTb5lfMGzdd9/Ow91xAjncAsOlnCw2kJFzz6YVnIeRIbRg/jsGStjipHZ23gWQV19N5l20MzuTJClFLfWIsXhbHhGGB6CK8XKg73U8Cas9c+MbPbwCtL3H1s2JLBYW7rn9D74v6ryGnJO1FCIF6PlUH4lgQfvJe/+nAlPqo6xZgEcewRz8jt0bdHMmyS55ZaqRGeNgzjUhbJg7NFNPruOcY8mdqP2d8ZMnpeU9iC6z0Sdyubf4rbhKiVDBrx4TO0MJEMmQ+BUW+lvnNQg1OFAo4/Xo9gmDr7XOcGiK2q62Hd3fI97jxO3NPf3Bo+p6ZwlcQudvnnQ+/0IFSd+4W6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=29daYAAg+n77ChRSWtw96Er/OB0QLFf1Xt6ZvMKGT68=;
 b=q+ze3aZkXbgWPsMduLanZHCscBjnUhGRdMDrY9oTTO+0XhqI/gy7zk8f43ehUJBsdCf1SncUGt/QPMvcFe/mXFeCy9xSedN3BK20YKjLsyHrNoewovQTSC7P+JrTY22S7ruv9yzGzLVlxLxrszwFl2vZPRKb5/Wnk16OFJq0Tl6tjUU5u4YjAWBK9H1WnOkcCZ5buLtTYVkrWK3aJFcBntufVcyXZDW/P25pMIWx6mGZXNliQG7DNo9j9lp2bUNHNIzhhQRzmjSQJiz8+NhbhHRwmTRKyi2VDrothFAtKjhgpmhP6YSH//hD4Ixv1yQc4EEIdsOOkwYddU2MBgnq4A==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from PA4PR04MB9390.eurprd04.prod.outlook.com (2603:10a6:102:2a9::17)
 by PAXPR04MB8735.eurprd04.prod.outlook.com (2603:10a6:102:21f::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Mon, 21 Aug
 2023 08:33:38 +0000
Received: from PA4PR04MB9390.eurprd04.prod.outlook.com
 ([fe80::6780:f256:d5b9:fdbd]) by PA4PR04MB9390.eurprd04.prod.outlook.com
 ([fe80::6780:f256:d5b9:fdbd%7]) with mapi id 15.20.6699.020; Mon, 21 Aug 2023
 08:33:38 +0000
Date: Mon, 21 Aug 2023 16:33:28 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: regression in cryptomount -u
Message-ID: <dxvqtgmuhwmlqrunj5jvg5fzw6zcwghqkeef5zl34mwwnq4fa5@lgb4mfb7tmgc>
References: <20230817105037.13760a4a.olaf@aepfle.de>
Content-Disposition: inline
In-Reply-To: <20230817105037.13760a4a.olaf@aepfle.de>
X-ClientProxiedBy: TYCP286CA0151.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::8) To PA4PR04MB9390.eurprd04.prod.outlook.com
 (2603:10a6:102:2a9::17)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA4PR04MB9390:EE_|PAXPR04MB8735:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c67012b-2ada-419d-f8f5-08dba2215106
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5PZ24ui3OfQcIFDuAaSYBTPKJbcTHhD42DQqfrgcXJE3zGGtJIyomjX80gGSSxrkivDW6WNS2GcVmk8J9Qw0TLoQPhUW3Y/4IAHFe48OQEIeIY2LdyNUbLuN6nP0uH2o9a3Ck31lwFqAj9qFLHaxb8k76NqiCCXlq2EhGWLTpG8Ci9hprdXPfI6fLu2C0KjwNyld4r6o820b6KsCN5EG20oDsNDXUmGc9rPHRdhupN2eLDirkdgqH1erewIWAh5Ub8WY2llzZ7F9EO1vwiiX1pytD5lbvFhR1qXFTwz7BubjNzMxf4V7+yuR7CNTuG+tLfggz8VqJ8Yq5oq4gTxBE125GPJYBJHn46wYkOLqx31Nm4zvaFnx8ocqiD2hiLweqAJbwnedDjVoLHyhaf8kIwfnl9Y0l+cY+XJ4g2zvmOG7A4go/lx17qnhCdH2p47ymAsTAJUgZeOy88vwYmEgxoNAqiQS2zFLSYu5Xq8dxiysK5jXSgtdKvu1AO1o9dmV69H+AHaG63ynYZhik+sMOQpj0IvVj+bazEKeKpsszMA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA4PR04MB9390.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(7916004)(366004)(136003)(346002)(376002)(39860400002)(396003)(1800799009)(451199024)(186009)(66556008)(66946007)(66476007)(2906002)(478600001)(8936002)(8676002)(316002)(41300700001)(6916009)(5660300002)(966005)(6666004)(6506007)(6486002)(6512007)(66899024)(9686003)(26005)(83380400001)(33716001)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?c/YKvD493Z5hLVqCl/4+AXuwY0L24izNRVUlzq1rBAa/hm25Oit5ZfTlOy3X?=
 =?us-ascii?Q?6xs/ZXYn+9jiDPsmecHwMO6Y9S3nHH2nzFKsWihr3tf+hotAOf3BGxa0QHBO?=
 =?us-ascii?Q?QYo1POcoe5ggcxDAQSqNOi4mzD9SpjOrRE0cmTuvCb86n7TSLwPMPhKhOfkv?=
 =?us-ascii?Q?5EqsJMMTI0ml6ZoixufLPTVECQtGP0+U+83BL76a3WLAT4Pfiv13qoLllzyX?=
 =?us-ascii?Q?xlnRogwcxhvDXsbyT/7lNJMdiscviJHLeCw99aBLvUzZgxO6xzWW8t6m4Q8D?=
 =?us-ascii?Q?NfgeQRkGLzSLcg33XrBVrO9YQ2xlvZxq/OLEWN5B2lhMPXl6yhApRkwUc2il?=
 =?us-ascii?Q?cAPIJ2uPlrfincBbjsi0Lutw+ZC7is+ySTltEfLkYpDbxCEWl4znyy6p5+DL?=
 =?us-ascii?Q?XV3+yqwUH/TBbd9zq89h982l53gu4UkTN4FIOLmdYXn7oD3te3hj/e8lkLhb?=
 =?us-ascii?Q?UZFr/GK71r/HdDy8ep/EkbZIMthR2azugHYH9raxZZm30Jw+cGA6yEeJ6BSL?=
 =?us-ascii?Q?sGiMhckOrmzh1rnUyv0PooElxLgPg9H8tFRk5kA+hawNpjXIR0YLgL5UIBrP?=
 =?us-ascii?Q?iMk/gUY15qsYEYgCjwA2o1G4gB1+A5hpgmzk9hIG9t3Jxi/63uecJYVR46m/?=
 =?us-ascii?Q?7rPZR3qvuPGs/cfpsGMYOBjPmC0Ukt3PgiYW1uzWqEknfddC/+GvDwi1ZMi2?=
 =?us-ascii?Q?wRMEE01b+MV8301mM8PshA5Jny2jwU/YDWSVflMn/RI/tQnFGk0Elz/vPcRz?=
 =?us-ascii?Q?ssvvSW6TI3fBCLw+ssiUaORaBPa8ANJCmMeUgkRqGTsZJQSAu2vKGJh2Owrj?=
 =?us-ascii?Q?Bx5Vjaf3SzhO2uKklZ+KUci/kFB/PLxHGXl8HtAaqouqmV1VvshhO0iQl96M?=
 =?us-ascii?Q?gR/n4hfADsXaRvh9v18WG3lrI6oAk8Hz0MonDc1c6em4wm/RTdGd3hWuJh29?=
 =?us-ascii?Q?83aLTuqUoH3Ri/r2BOI626QWspw0SNLEuGA2fhFrb25MBoiWthn17ew/l/dB?=
 =?us-ascii?Q?t9op4NhhtT3fW+37pe+1EMj6u10A1wfVxWwUOcGjwnDUCpEwPoVJHF4UAbXa?=
 =?us-ascii?Q?R4Long/WH/Kc1lETV/q2N4TUOkEKD0AdpYkmn3C6zI2ScU9w9wTXs9LLjlz6?=
 =?us-ascii?Q?k0pYDOk9G9HoB0/45R+cKbqVgnkv8rdkiRh8UK6BtOeXqqilu28q5gOKRlV+?=
 =?us-ascii?Q?UMeQjkA2r7xbg8QGtsnB8XYvQnr+Q3wEo/hfl6adPejz1qdCWNZRSfA5PUGu?=
 =?us-ascii?Q?SeEZg3ZV6r5R1Osct0n70yyAzB7OKALjaGKEpP4Kva++OsasDPpxzhEhiLMw?=
 =?us-ascii?Q?V4Wevhg+7gNjewEz8WoEfjMZCMjCdq3f2sDyYgjK8XQL9KzIkftZ/LiXUYyX?=
 =?us-ascii?Q?wzL1zP2W3zVmEbgmKJHvK0NI7wzjZm5krKlxbR24RmKcoIZNjOXHs900bTQk?=
 =?us-ascii?Q?j4sbBP/zjEyV0zRQkiGBof1agGr1suu+kL6c0+39KNmrXnH79lZrtj0erTIi?=
 =?us-ascii?Q?l9N615BSrau3nD3gqg5qYdeseXbO8Hq7tucj6ewbyAzLXP4WxW1Lm6PqxU2Z?=
 =?us-ascii?Q?Y4xBbif16BnnPvo1iR25l5Bc/353k94Ua3FPhRC9?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c67012b-2ada-419d-f8f5-08dba2215106
X-MS-Exchange-CrossTenant-AuthSource: PA4PR04MB9390.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Aug 2023 08:33:38.1570 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 21wPAWWGtx4OIgoNUrlc+fptkKmWKZsEB6531JIjzQePwzr33/TUzUnl48oPiVwH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8735
Received-SPF: pass client-ip=2a01:111:f400:fe1f::61a;
 envelope-from=MChang@suse.com;
 helo=EUR01-VE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMTcsIDIwMjMgYXQgMTA6NTI6NThBTSArMDIwMCwgT2xhZiBIZXJpbmcgd3Jv
dGU6Cj4gUHJpb3IgY29tbWl0IDNjZjJlODQ4YmMwMyAoImRpc2svY3J5cHRvZGlzazogQWxsb3dz
IFVVSURzIHRvIGJlIGNvbXBhcmVkCj4gaW4gYSBkYXNoLWluc2Vuc2l0aXZlIG1hbm5lciIpIHRo
ZSBncnViLmNmZyBiZWxvdyB3b3JrZWQgYXMgZXhwZWN0ZWQ6Cj4gY3JlYXRlIGEgbWVudSwgd2hp
Y2ggaWYgc2VsZWN0ZWQgdHJpZXMgdG8gb3BlbiB0aGUgc3BlY2lmaWVkIHBhcnRpdGlvbgo+IGFu
ZCBkb2VzIGZ1cnRoZXIgcHJvY2Vzc2luZy4gSW4gY2FzZSB0aGUgcGFzc3BocmFzZSB3YXMgd3Jv
bmcsIGl0IHdvdWxkCj4ganVzdCByZXR1cm4gYW5kIG9mZmVyIHRoZSBtZW51IGFnYWluLgo+IAo+
IFdpdGggdGhlIGNvbW1pdCBhYm92ZSwgdGhlIHNwZWNpZmllZCBwYXJ0aXRpb24gaXMgb3BlbmVk
LCBidXQgY3J5cHRvbW91bnQKPiByZXR1cm5zIGFuIGVycm9yLiBBcyBhIHJlc3VsdCBubyBmdXJ0
aGVyIHByb2Nlc3NpbmcgaXMgZG9uZSwgdGhlIG1lbnUgaXMKPiBzaG93biBhZ2Fpbi4gSXQgbmVl
ZHMgdG8gYmUgc2VsZWN0ZWQgb25jZSBtb3JlIHRvIGRvIHRoZSBhY3R1YWwgcHJvY2Vzc2luZy4K
CkkgaGF2ZSByYW4gaW50byB0aGUgZXJyb3IgYXMgd2VsbC4gQXMgYSBzaWRlIG5vdGUgdGhlIGVy
cm9yIG1lc3NhZ2UKbG9va2VkIGxpa2U6CgogRW50ZXIgcGFzc3BocmFzZSBmb3IgaGQxLGdwdDMg
KDQ3MWVmZjYyLWVlOGEtNGI2OS1iNDQ5LTAzMWRkNTQ0OTE5OCk6IAogQXR0ZW1wdGluZyB0byBk
ZWNyeXB0IG1hc3RlciBrZXkuLi4KIFNsb3QgMCBvcGVuZWQKIGVycm9yOiAuLi8uLi9ncnViLWNv
cmUvZGlzay9jcnlwdG9kaXNrLmM6MTUxMjpubyBzdWNoIGNyeXB0b2Rpc2sgZm91bmQsIHBlcmhh
cHMgYSBuZWVkZWQgZGlzayBvcgogY3J5cHRvZGlzayBtb2R1bGUgaXMgbm90IGxvYWRlZC4KCkZv
ciBtZSB0aGUgZGlzayB1bmxvY2tlZCBhbmQgY29udGludWVkIHdpdGhvdXQgcHJvYmxlbSBkZXNw
aXRlIHRoZSBlcnJvci4KClRoYW5rcywKTWljaGFlbAoKPiAKPiBUaGlzIGNoYW5nZSB3b3JrcyBm
b3IgbWU6Cj4gCj4gLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gKysrIGIvZ3J1
Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gQEAgLTEyMzYsNyArMTIzNiw3IEBAIGdydWJfY3J5
cHRvZGlza19zY2FuX2RldmljZSAoY29uc3QgY2hhciAqbmFtZSwKPiAgICBkZXYgPSBncnViX2Ny
eXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAobmFtZSwgc291cmNlLCBjYXJncyk7Cj4gICAgaWYg
KGRldikKPiAgICAgIHsKPiAtICAgICAgcmV0ID0gKGNhcmdzLT5zZWFyY2hfdXVpZCAhPSBOVUxM
ICYmIGdydWJfc3RyY2FzZWNtcCAoY2FyZ3MtPnNlYXJjaF91dWlkLCBkZXYtPnV1aWQpID09IDAp
Owo+ICsgICAgICByZXQgPSBjYXJncy0+c2VhcmNoX3V1aWQgJiYgIWdydWJfdXVpZGNhc2VjbXAo
Y2FyZ3MtPnNlYXJjaF91dWlkLCBkZXYtPnV1aWQsIHNpemVvZihkZXYtPnV1aWQpKTsKPiAgICAg
ICAgZ290byBjbGVhbnVwOwo+ICAgICAgfQo+ICAKPiAKPiAKPiBzdWJtZW51IHggewo+ICAgaW5z
bW9kIGx1a3MKPiAgIGlmIGNyeXB0b21vdW50IC11ICR7dXVpZF93aXRob3V0X2Rhc2hlc30gOyB0
aGVuCj4gICAgIGRvX3dvcmsKPiAgIGZpCj4gfQo+IAo+IAo+IE9sYWYKCgoKPiBfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
