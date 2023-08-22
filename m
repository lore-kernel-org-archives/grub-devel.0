Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6A8AEEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6L-0006M7-SD; Tue, 22 Aug 2023 17:39:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6K-0006L7-CZ
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:48 -0400
Received: from mail-db5eur02on2126.outbound.protection.outlook.com
 ([40.107.249.126] helo=EUR02-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6I-0001Gq-9r
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:48 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KWrPOiIvWpIbcAU7HTFVqxmWTRCZxjcKI1bAGGmctBJ4QaDsQzqgdhCfixRfvWSRpaP3aFrpwMl3LNu1D+qIGsVvVqDlX0khjxo90KhBEzsItMvpJmGYrhENmZ/mzPJdOkglBLoh0ZeppbpQYOhWRGkbFTOvlDNSvxQg+ZOXhAYrU+nwlNHWTVtXcEKFn+WFCoqCDC1s+oWE4wjloWTegjAdadRivenbslyjCKHHXygrhfvVThb+ygiptWhQs5+j8po7Vn1657aAPMQ+SD98xgXAjtg4Oxx/L6DZdYllSUCSxZTuIASAKzbtg19RoGFi7PBpjROOM3a7Ns53dfIH7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7sfcsNf7Re96g9x6HNXSbU5VCaazyDCFeAIwcPdSx7I=;
 b=JjUIR+KpSlYPbjwaX3YQoBhNLd8XfIemz3owIgbYRQdVqvj77BOH/baW8YOJm6B8CVYsJU8hb5mbxGkmYNIqnBPBgy79xVV5dBuuuBP1J5N2weIWNB9I/8oaLODAtkaY75WWLb48I/UJ1LWJ7HaLaU5WiLYIKqvcHQOErtp13W+40VndhvM6TzcE8YUPi8ybKSXHfwdh9gdxI4+Ts2NFmZcPzuoS8lpWjTGYLkL+Uz4Y5pO11xmtey4jUPMgYJjzYMTp8KwI/SEfVIe0U8VTRwYvIFft7GMUQKG+USXlG1Gty514pWrf2kGjflDJJa5n8vjk5jLqguHBfnBvXzK9jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7sfcsNf7Re96g9x6HNXSbU5VCaazyDCFeAIwcPdSx7I=;
 b=0ew+u1KCsB/sg7EolA7wEZ1Nrhh5gTjH+4hWaqx/T5WYHjF+nONjWu6iddCjfec2hn2SCoWlC2REjuAu3f+pR0cEadHGPdVYWdSg54H7ZLFowZoM4qA4LLOFcSKEPvpy6NG6tIIRwz8l4rA8voORYsXlfwTeEc9HPplAtTdUw0Q=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:34 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:34 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 07/16] include/grub/charset.h: Add grub_utf16_{strlen,
 strnlen}()
Date: Tue, 22 Aug 2023 23:39:15 +0200
Message-Id: <20230822213924.183321-8-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f45f554-3178-46c2-2082-08dba358469a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: u2Q+5gYaUcJwd4+cVe7CLNiizVodnrKTJVGCxm5Qb6q7Qf7QozK1NqwS72U3kAfzY4aEmKkMUXZHcsyIzXMpANzJ0Fj9WEm1kvp4yE4DGyOWre5kMC7Mfyt2YLO98zhMLWe10TzugpfGva4DMAJm/NEM491DYrQ6um3UtkmeU3ghiCxLC1RkVxoNEYeDiBJnk6JaVfKAWPf+6dzYwBrHdYt+w/nLswWVBjVLrmpoohfHxgQ+6zkl5fQziAT9qrRvBWhrgQzgLRvRItMDHL+p7z44lrusoggEcmlAFya7UAkyFKp8ohkUr90tn88LhRbJS4OpJnNQ1aixoHubdWMTD1oCsp1FZ5qSycpO50VrBANa9B4h0YPkyK3p33w/agrgrsaD9a6o8oB4zJnT55syhw74GNtuzpOw1De5QNweF4TDiKm4HtMIecbpEy5WcvSgtgB3ALC00Bd2nmmsBoEbvz5ttZtzdstOT1DnRm3A6ytFtmGEiThXFWTJiztZLY0JggHzIeUpryJlrKf5SKdDi9TuoyExxe1Qf9DLLO5kMFmFFHRl/WGTMzHHM5e1earT4J2zwnSCwi9Y9fDiFJWpEhFlg2Scd762rVpBtNZY+LV8FfMLPmbuenjtULjpiXIz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0j03bgpa5kVA+v52sJvCmogJ0BWM5s3gHZ7L8UNR40TRmiA9Y+0Lvv1jQqgi?=
 =?us-ascii?Q?IL465wiJQabWQ42X/PKQU4DNgPR6f/Ei33DTPPSiCyEKuhlerIJHij+kAvMZ?=
 =?us-ascii?Q?7r2BguTwhvbZVHNtH90XRorp3XrfN3eQoWMSRlpXev9Cz5bOZLS2hHQlwaJ5?=
 =?us-ascii?Q?gzV7RM39LKkacLiwstzaPZ3mL523TxlHcg8mrZeygpIAKeONX4T08VbTlbYI?=
 =?us-ascii?Q?PWW/3fFUsoRQfqdKRuR53wnsvAcD+JRJwwgjxLkMO4B3mp4I+bza4h9FHo3Q?=
 =?us-ascii?Q?D7CbxlccUiCDngwvgz5tH1LTac+wALH3sjNPsOtP18JiNv8hVC7i0cqGx/fl?=
 =?us-ascii?Q?RqYozjfE+7E/G0Mp7XGdPAfAURnJQNA05W/SKBU4gzIffywr9cdgaDTUYHSJ?=
 =?us-ascii?Q?qoxFFugNIGx9h/6NCKuEg3m3+ZbKRjXLCj6rcF4bLpGbAWIHpKACttb5C7ZS?=
 =?us-ascii?Q?E4MudJv4VyTpuKPose9R2EU2B8aLEgvI1pqnaI2qlJ7EZIWvIBxYe34GDnV5?=
 =?us-ascii?Q?xturdyD0txCnwtVjnH0Q3NQwrubNUlscXRLhSuf1w+HDiK6G9sRo4OCniyGD?=
 =?us-ascii?Q?HNL5Qi7H9Ng3vUQPTN8PlvJUhfAtzEpMmnEyI7eOcxzFSTPpZa/0/9FduW/X?=
 =?us-ascii?Q?xvkOlFcCxLzTOOemofwBcHNeQ9YE/FbGiRIxcxZm6BlGf65g3P2L2NCZ15VS?=
 =?us-ascii?Q?XPk4B5UAJDjrDS/4fjB//oSpcMPVEOv7tHgRIH3OaKohy/dBFQ4DbKH1uxjk?=
 =?us-ascii?Q?RpvYhmIiFhZOJyuHdcvHJ78GKR486cHYWgmNLqj4+puqlessUN6Sn5uJRv/b?=
 =?us-ascii?Q?9KFGKElt7TIBm8QbHfB7G0PSUq3oICZ9+/6PYFed2ugbWmZEIckKfU+0YayW?=
 =?us-ascii?Q?OC8HIpixxwekWY3VWgap5RkKOSv5B4KC9Ukh3402jYnBqIe/ay3rSt2Vc6Jb?=
 =?us-ascii?Q?4H2/qz4OlbQNiO46XpawCWtP1uqYKKiHkhW00oJaGD/VeCdlXknXylTaF1HJ?=
 =?us-ascii?Q?1X1GqTKKTKvmCiiXoyQqjWPNZnEapwqm6s568ibL0r6T1Om9BFQQCQgT2u0i?=
 =?us-ascii?Q?4UfNPQUa2T+pS/EVC7lnwqMRgauZXtw6cSBhWiTx9Y/zRw0R43TXYa9BNvEB?=
 =?us-ascii?Q?TJPa4in7xQJubLuZJnZQtnFVGNo+maBq0FBHzd/Nz6JOqhHFsInxpqsqWb2l?=
 =?us-ascii?Q?uNqH4UXqs+62qRdQy7QHd3V6tNoFrIUJtFxW3kENlRb/aZVFG873uVbKJkxj?=
 =?us-ascii?Q?hi/fdCh8mkVhMv42uK/sIFBwE3FLSQv4nDwvooOuskNauRV6P/KPQXapMR63?=
 =?us-ascii?Q?F1yr0vfYDrVaQrdBPF6GU5U9zLyVodyYv2bwzjGD7WwiG844T3LTOx5HLolW?=
 =?us-ascii?Q?n89PX9SbLuF0URWMw4LOzULSoPZ/n5Zc+ZVVlKRDDq6hVyQg6ch4F7w1weFv?=
 =?us-ascii?Q?kpKTP3SLW+kEkgkV1JtDc3nGZOSk4lr5gTxAXzOTy3pt1tR1uguxP56Q71f6?=
 =?us-ascii?Q?bFJ3r+RXh80fzYPCxlsooMnrcKGEJETz/IaQmf4tKsx8Ouh0PvtKBi+b1G2n?=
 =?us-ascii?Q?+BwQTME+xuQi3RFLSKe+eCZ9w34Gjp4ic+muWhFBE5P7z8T4VV51N8sK3hPv?=
 =?us-ascii?Q?jQ=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f45f554-3178-46c2-2082-08dba358469a
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:34.1443 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Otuo1at1kNvfh6gWQH4lxWLTY81KIFeL6r0Rg0DyL5XQA6nofuCvGLJhJQU5MJJ523j32gsKp3J5SIO6ENgKVowludJh253B/G8vOUJH7VI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526
Received-SPF: pass client-ip=40.107.249.126;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR02-DB5-obe.outbound.protection.outlook.com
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

QWRkIHR3byBmdW5jdGlvbnMgdG8gY2FsY3VsYXRlIFVURi0xNiBzdHJpbmcgbGVuZ3RoLiBUaGUg
YWRkcmVzcyB0bwpVVEYtMTYgc3RyaW5nIGNvdWxkIGJlIHVuYWxpZ25lZCwgc28gdXNlIGdydWJf
Z2V0X3VuYWxpZ25lZDE2KCkgdG8KaXRlcmF0ZSBvdmVyIGNoYXJhY3RlcnMuCgpTaWduZWQtb2Zm
LWJ5OiBWaXRhbHkgS3V6bWljaGV2IDx2aXRhbHkua3V6bWljaGV2QHJ0c29mdC5kZT4KLS0tCiBp
bmNsdWRlL2dydWIvY2hhcnNldC5oIHwgMjYgKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2NoYXJzZXQuaCBiL2luY2x1ZGUvZ3J1Yi9jaGFyc2V0LmgKaW5kZXggNjM1ZDZkZjllLi4wOTlm
MjNmYmUgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9jaGFyc2V0LmgKKysrIGIvaW5jbHVkZS9n
cnViL2NoYXJzZXQuaApAQCAtMjc4LDYgKzI3OCwzMiBAQCBncnViX3V0ZjE2X3RvX3V0ZjggKGdy
dWJfdWludDhfdCAqZGVzdCwgY29uc3QgZ3J1Yl91aW50MTZfdCAqc3JjLAogICByZXR1cm4gZGVz
dDsKIH0KIAorLyogUmV0dXJucyB0aGUgbGVuZ3RoIG9mIHRoZSBVVEYxNiBzdHJpbmcsIGV4Y2x1
ZGluZyBcMC4gICovCitzdGF0aWMgaW5saW5lIGdydWJfc2l6ZV90CitncnViX3V0ZjE2X3N0cmxl
biAoY29uc3Qgdm9pZCAqcykKK3sKKyAgY29uc3QgZ3J1Yl91aW50OF90ICpwID0gczsKKyAgZ3J1
Yl9zaXplX3QgbGVuID0gMDsKKworICB3aGlsZSAoZ3J1Yl9nZXRfdW5hbGlnbmVkMTYgKHAgKyAy
ICogbGVuKSkKKyAgICBsZW4rKzsKKworICByZXR1cm4gbGVuOworfQorCisvKiBSZXR1cm5zIHRo
ZSBsZW5ndGggb2YgdGhlIFVURjE2IHN0cmluZyBvZiB0aGUgZml4ZWQgc2l6ZSwgZXhjbHVkaW5n
IFwwLiAgKi8KK3N0YXRpYyBpbmxpbmUgZ3J1Yl9zaXplX3QKK2dydWJfdXRmMTZfc3RybmxlbiAo
Y29uc3Qgdm9pZCAqcywgZ3J1Yl9zaXplX3QgbWF4bGVuKQoreworICBjb25zdCBncnViX3VpbnQ4
X3QgKnAgPSBzOworICBncnViX3NpemVfdCBsZW4gPSAwOworCisgIHdoaWxlIChncnViX2dldF91
bmFsaWduZWQxNiAocCArIDIgKiBsZW4pICYmIGxlbiA8IG1heGxlbikKKyAgICBsZW4rKzsKKwor
ICByZXR1cm4gbGVuOworfQorCiAjZGVmaW5lIEdSVUJfTUFYX1VURjhfUEVSX0xBVElOMSAyCiAK
IC8qIENvbnZlcnQgTGF0aW4xIHRvIFVURi04LiAgKi8KLS0gCjIuMzQuMQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
