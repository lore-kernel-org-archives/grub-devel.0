Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08699EE49AF
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6C-0006Hn-WE; Tue, 22 Aug 2023 17:39:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6A-0006HK-L3
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:38 -0400
Received: from mail-he1eur04on2135.outbound.protection.outlook.com
 ([40.107.7.135] helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ68-0001Gu-8C
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:38 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=a+30zuxhVHBWo8w5LwzNDy+tWr9L+KIGu9ZnYTuI6rw6ut/J76Mb20TLs2A3sW/vQGe2FnyCL/0NUxXL3OPiLnjOjR2zMrcZiHxflLunEeUBOlUJLMOWJ+tOGP6IDHbfn1OXJ7g1kRK61Z/8D7g8tf2xBLLjeQngFH2gEv+fi3XMBaiPlwTMNI3eR+Z+WZGWaVU243yyNWA88w1quCwFRj0XSFskp3foPtmADsrzVaPCC/dP7Uec5oz7IBUGVl0zdqtvvQtu1OnAyPbgVwlqKNVzOkIKP6msrLKrC2ljxuIhbXyEXJIQZtZCe7DtYndZAZRmNT6uyDQTNqwWzlGvdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CL5gnk2iFfa2+Mqx9mmBeF3nWotxTrNiYPBHyoiZu3A=;
 b=ROmbKh4YZ2kbUyFufwJ/yAE8FZ5bcqn+bmYqF34w407XJaSMnQJ0PQawXA3879OhRhDrHcTeJs6rvFwG66e7UBC37KzVBYzXMw7adwuhVy2+exYl8IG0OOxUs1G+iXma8kNmbP/4sPKvBCguinDdi/uVuW6wJ7uEqFrz2I06VOUiCWlg928IQYC8nMWW1Z/6v6AkFxYZGw5OqggFeN3aWzke58UuuWPvwsHWHOPKqGf7N3SkWOBxwVl7WEWMbNfzu87m98O6Pp1u355YhzvEx3yUmJ0TsWV8kK5IQs9N0THPHbwRzu2gISCvqv4+p7dBH1gyj5SrvHfraKkcXlvlFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CL5gnk2iFfa2+Mqx9mmBeF3nWotxTrNiYPBHyoiZu3A=;
 b=suMHgzj67a7C5Ir/oRfWfHDGSpHdP3zHxhdTNfRxcEv1AIcmCegR+Xc+6V8F60VJLwcMblkgHHtIJVBmLGccueCzaC++heskmfaml8ryEMtEm0tcnWTDF0RVaPlR8+ixgEmx9KGdCyBRndmWuy+4/gTAkAR6ppOb80EfTRW9LyM=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:31 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:31 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 01/16] partmap/gpt: Add grub_gpt_partition_get_uuid()
Date: Tue, 22 Aug 2023 23:39:09 +0200
Message-Id: <20230822213924.183321-2-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: dca46b1d-3476-4cbe-45f3-08dba3584507
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: utJpemfLy0PzM6dWPKbDH9mm/16qeuROrh/k098q5br86xIa/Cnmm+AG55LTN0J4UrZvSwkemokmdFGss0FuNdKjlJ3OolLywBsuEiD/LzBQsTmm48bmyHQdV2T6NkFhj5vYOhdVvf5GtkNIKx4/QXlD2MMF7AtRrtmkciTpSpdmpaeTmZhDM2MeXkObdZcMEaXV6QLZ9uIf/2/0uu90Tos40fHPOoXwKAHacbHOFX1vf/joAtCZZN7clgc8LOCBuQp2iP8q2DnUT9fPd/cXRW/AlAthz48VTAnafFSr4aXUwCiXDAx01tsRWBGupAI1pYaM9NLsKCz8Q/sASb1IRbiVVyaQ9Y22expk5trN3ibYge1anMSA6l6cgdU3U/bv92QVqR5h8zQRlUSSgz8lAGEIR1XPCBC55CuX+09QHBPzwoGnY97f3HSDLMJtzFJlarMfWrNZIFylmJyD3nSGZtVFjxG+EFbuvIL6PmZHeNPz5fuohZfbl3LrZtYjjuo3SJYBZ2aDingjDnoM4DJIvSKAF3/9aqX9NWMZVLxBK9XeG0CZxGa3cqZEqDAePd0d/ZjFlCcHzPheOAAqD1/agJsF4ucyHpe3HLbuS3gWZS1on/MVu/7Qdqfnrk1CS1LA
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(83380400001)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZbUS7h08b1fRBlftExVp2hRB7G4wVs3+zG1wqJLihz1wYCG8QVUrQNV8yH1y?=
 =?us-ascii?Q?C8X2UByQiDEN9MOIk+UwNEEh5voVz6QmI1+BI+fnd1+Ri0hEpNmTYORFxsON?=
 =?us-ascii?Q?gTh9GlkJztfwKg++Vn+wygFRAFjSn1n60ym8Gd7yYuLA3qyFgJ3k8brdUBLR?=
 =?us-ascii?Q?y9+XaswIXrg0ZpDRoiwyPnwy4SouxoLhuXITGL6FhW2SHQEzHFGWsodYFLcN?=
 =?us-ascii?Q?LNbGHUBw0+yNcnbpAVApmwLLKHU7bD1nGnUK/sNlTH5Bcs8+/gHFPXLlovLT?=
 =?us-ascii?Q?ouCM0nfP3N+Twog7XbE0uJKn+8UprW5NIuIapZxE5aackZZxI/xiGyUhDwKn?=
 =?us-ascii?Q?9JgOfYypk4wKTD5QFmuILe2wGAWA80tWLy5bVoB6+L610Exw7vYIizMr8aa1?=
 =?us-ascii?Q?kOhFKY42mvFgV0XZ1nxaZVpNXk5ORoVR66xWfO8aoPP4LWCcBdcmCBNqk9yk?=
 =?us-ascii?Q?v6Wyv9O+4svqMHyBq9COdXn9/lUqF77SqBeOa4BIwTGivWkvty8vh6/MfQnO?=
 =?us-ascii?Q?+Y2kb439T4y6Q/GqC89RAM2BynAKrB3YNplfcL6+1F4sCGB/VCXS8tHpsYY0?=
 =?us-ascii?Q?TjAOyQtDriBZ6sML+Ihe/VJQugCSLuIO7Z3D28e2yb+j5qkHdyF4ocK6zFdw?=
 =?us-ascii?Q?FTXxx12bKtYaIwJaq9Ye9mDfIwW4zeXQEcZQF4S/hzRvOBNYuI3nBJVC5Yze?=
 =?us-ascii?Q?fGgdJ4bP+szXWCB2leL1O/RF1PetaxKs2mISnSnqM4lEl2dUWgbnBBXLv9Fj?=
 =?us-ascii?Q?H2BiZNWLWeS5lmaRPqqtusQFKXtVpg7gMJA2IRZkjRs+83/epWzlUmYOjs9G?=
 =?us-ascii?Q?/+3Q/BEG/uRHRnsQ/mL0kLiudN0/w1G8ffjnqX0HBzZrcDStOqTalGBD/iKh?=
 =?us-ascii?Q?5x5y3itk0b/O05UnpDn5kKTOaP+7lEIGVsgghCC4FPcYoE5V9JmqHw3MQA/6?=
 =?us-ascii?Q?rcbvEvwRns/WWHInnzh7YTXTbutvv0suLtw8yXKOdG9aoRPieIZiFCK77PQl?=
 =?us-ascii?Q?fFBD2DyQkgpTTIb2wftdXfs4s3s3ROpeoSKZ4HrYPxb6JCtogzzAkjbDdmHm?=
 =?us-ascii?Q?ESPjZNXqEMt1OsWdd85w23qMHFhHRbvGr4H344m/Y4EbcPB9l+z53GDdxjir?=
 =?us-ascii?Q?29HhVooa/W+85d+JAM20RnIWE6xwUODwcIF0dHzJx9wNglsL918rom0KYlOA?=
 =?us-ascii?Q?ym+BwlfbCX2+W4ecu+5Mw8JzPyGEgy2CckUGFG1B38cIhUq/OVWhnX8+iHIk?=
 =?us-ascii?Q?I7lnCA/jZELfQFFxtm/Z00mj57Qxuzj2/qZFvXWvDn1uHsqjOkOQ898KmyRZ?=
 =?us-ascii?Q?jY15nazFn6EQQ8pXf72Wi7MvUDtXWs0uJLYYdjV38b/2rpdJMxgx6n+bnOdC?=
 =?us-ascii?Q?5sOZ7wY6dsqgYm1HLMiGdakiGwyeQHER0lOe3ch+gaLXiHAtskKPpeL03s5a?=
 =?us-ascii?Q?//T7ImY8tJcfvaawPh8ErGKjgSYI0Fhh7nUsEsM7a81grXGUONyeN1PTUAYM?=
 =?us-ascii?Q?zZEyRB9OBTT+iJqFguaz3YRHOPplyVZ8yY/Ddnvk3ipVYBm7ajUD/MA20aWo?=
 =?us-ascii?Q?OylW74dH+W1fJ/fvK3h4ADpV2YVbhxEbIolhQYTZoOiNsf3xvi4pRw94RSIB?=
 =?us-ascii?Q?NA=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: dca46b1d-3476-4cbe-45f3-08dba3584507
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:31.4812 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y8gB6QS4t7dvVKJTN9usYjlvgLEXEN3LptEMZzVTI+Qzcib/0xn7rfAT5cJQq0bkR6ca6cIP50VAb11RruKqw/pNcwQWlshuoZdUYicj1F4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526
Received-SPF: pass client-ip=40.107.7.135;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

VGhpcyBwYXRjaCBhZGRzIGEgZnVuY3Rpb24gdG8gcHJvdmlkZSBwYXJ0aXRpb24gUEFSVFVVSUQg
b24gR1BUCmZvcm1hdHRlZCBkaXNrcyBieSBleHRyYWN0aW5nIDE2IGJ5dGVzIEdVSUQgZnJvbSBj
b3JyZXNwb25kaW5nIEdQVAplbnRyeSBhbmQgZm9ybWF0dGluZyBpdCBzaW1pbGFybHkgdG8gJ2Js
a2lkJyBvdXRwdXQuCgpTaWduZWQtb2ZmLWJ5OiBWaXRhbHkgS3V6bWljaGV2IDx2aXRhbHkua3V6
bWljaGV2QHJ0c29mdC5kZT4KLS0tCiBncnViLWNvcmUvcGFydG1hcC9ncHQuYyAgICAgIHwgMzYg
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIvZ3B0X3Bh
cnRpdGlvbi5oIHwgIDIgKysKIDIgZmlsZXMgY2hhbmdlZCwgMzggaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9wYXJ0bWFwL2dwdC5jIGIvZ3J1Yi1jb3JlL3BhcnRtYXAvZ3B0
LmMKaW5kZXggODc3Y2VlZmMzLi5iNDNmNDY5ODcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9wYXJ0
bWFwL2dwdC5jCisrKyBiL2dydWItY29yZS9wYXJ0bWFwL2dwdC5jCkBAIC0yMiw2ICsyMiw3IEBA
CiAjaW5jbHVkZSA8Z3J1Yi9tbS5oPgogI2luY2x1ZGUgPGdydWIvcGFydGl0aW9uLmg+CiAjaW5j
bHVkZSA8Z3J1Yi9kbC5oPgorI2luY2x1ZGUgPGdydWIvY2hhcnNldC5oPgogI2luY2x1ZGUgPGdy
dWIvbXNkb3NfcGFydGl0aW9uLmg+CiAjaW5jbHVkZSA8Z3J1Yi9ncHRfcGFydGl0aW9uLmg+CiAj
aW5jbHVkZSA8Z3J1Yi9pMThuLmg+CkBAIC00OSw2ICs1MCw0MSBAQCBzdGF0aWMgc3RydWN0IGdy
dWJfcGFydGl0aW9uX21hcCBncnViX2dwdF9wYXJ0aXRpb25fbWFwOwogCiAMCiAKK2NoYXIgKgor
Z3J1Yl9ncHRfcGFydGl0aW9uX2dldF91dWlkIChncnViX2RldmljZV90IGRldikKK3sKKyAgc3Ry
dWN0IGdydWJfZ3B0X3BhcnRlbnRyeSBncHRkYXRhOworICBncnViX2Rpc2tfdCBkaXNrOworICBn
cnViX3BhcnRpdGlvbl90IHB0OworICBncnViX2d1aWRfdCAqZ3VpZDsKKyAgY2hhciAqcGFydF91
dWlkID0gTlVMTDsKKworICBpZiAoZGV2ICYmIGRldi0+ZGlzayAmJiBkZXYtPmRpc2stPnBhcnRp
dGlvbiAmJiBkZXYtPmRpc2stPnBhcnRpdGlvbi0+cGFydG1hcCkKKyAgICB7CisgICAgICBwdCA9
IGRldi0+ZGlzay0+cGFydGl0aW9uOworICAgICAgaWYgKGdydWJfc3RyY21wIChwdC0+cGFydG1h
cC0+bmFtZSwgImdwdCIpID09IDApCisJeworCSAgZGlzayA9IGdydWJfZGlza19vcGVuIChkZXYt
PmRpc2stPm5hbWUpOworCSAgaWYgKGRpc2sgJiYgZ3J1Yl9kaXNrX3JlYWQgKGRpc2ssIHB0LT5v
ZmZzZXQsIHB0LT5pbmRleCwKKwkJCQkgICAgICBzaXplb2YgKGdwdGRhdGEpLCAmZ3B0ZGF0YSkg
PT0gMCkKKwkgICAgeworCSAgICAgIGd1aWQgPSAmZ3B0ZGF0YS5ndWlkOworCSAgICAgIGd1aWQt
PmRhdGExID0gZ3J1Yl9sZV90b19jcHUzMiAoZ3VpZC0+ZGF0YTEpOworCSAgICAgIGd1aWQtPmRh
dGEyID0gZ3J1Yl9sZV90b19jcHUxNiAoZ3VpZC0+ZGF0YTIpOworCSAgICAgIGd1aWQtPmRhdGEz
ID0gZ3J1Yl9sZV90b19jcHUxNiAoZ3VpZC0+ZGF0YTMpOworCSAgICAgIHBhcnRfdXVpZCA9IGdy
dWJfeGFzcHJpbnRmICgiJXBHIiwgZ3VpZCk7CisJICAgIH0KKwkgIGlmICghcGFydF91dWlkKQor
CSAgICBncnViX2Vycm9yX3B1c2ggKCk7CisJICBncnViX2Rpc2tfY2xvc2UgKGRpc2spOworCSAg
aWYgKCFwYXJ0X3V1aWQpCisJICAgIGdydWJfZXJyb3JfcG9wICgpOworCX0KKyAgICB9CisKKyAg
cmV0dXJuIHBhcnRfdXVpZDsKK30KKwogZ3J1Yl9lcnJfdAogZ3J1Yl9ncHRfcGFydGl0aW9uX21h
cF9pdGVyYXRlIChncnViX2Rpc2tfdCBkaXNrLAogCQkJCWdydWJfcGFydGl0aW9uX2l0ZXJhdGVf
aG9va190IGhvb2ssCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oIGIv
aW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaAppbmRleCAwMjBlNzE5MjAuLmU1MjgzNGFjMiAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaAorKysgYi9pbmNsdWRlL2dy
dWIvZ3B0X3BhcnRpdGlvbi5oCkBAIC03NCw1ICs3NCw3IEBAIGdydWJfZ3B0X3BhcnRpdGlvbl9t
YXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkJCQlncnViX3BhcnRpdGlvbl9pdGVyYXRl
X2hvb2tfdCBob29rLAogCQkJCXZvaWQgKmhvb2tfZGF0YSk7CiAKK2NoYXIgKgorZ3J1Yl9ncHRf
cGFydGl0aW9uX2dldF91dWlkIChncnViX2RldmljZV90IGRldik7CiAKICNlbmRpZiAvKiAhIEdS
VUJfR1BUX1BBUlRJVElPTl9IRUFERVIgKi8KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
