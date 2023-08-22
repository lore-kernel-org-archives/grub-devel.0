Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A209AEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6K-0006LU-ON; Tue, 22 Aug 2023 17:39:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6J-0006KA-GU
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:47 -0400
Received: from mail-db3eur04on2114.outbound.protection.outlook.com
 ([40.107.6.114] helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6F-0001HJ-SF
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:47 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hrKDCAnSbJKtJ1b8GjU+rZBIMsHOvsxkWkKxYfoOJwTTix2cXVMpqDl6GUFJ1deqTQFXA+QSrQTzMvBBGfvxBX+ZGc62W0MPHSKH4O5SmozsUg633IqQPg6sl0eN+ogvSlmKhCbJdB5cJ62fNs0dGZ/LzpZS0T1jmYDztmcyQI/B+7NqL/fzzrW2+5dqJVC1c11SbG3+dxuTS0zyfE+FwcRbch2gQAY7wlA5+11BJD5IOXHqDdOjCca+4T2u6F6ouI0/P1H+IEb6U5PITbPwCjxbCUniNHuKuJeWf6OFMilv4T4eTp16OSucmACDRUA+idAcocVfm388zfmT0JvHmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ql2wDj/pVi/xZiKQJLBTvAXwVVZmPLR6Yz13f/Gr4Rs=;
 b=aWGtgPhDCyuZfY+q+7VsNSXbfyTH5TNzEQ2B8v/4jTprARgG8eiVS4ySU6Qlmpo4jEduCogHEh4QoK5cXD3dzafEiQ5zvkjOUyVPf8l9nakl5QJq2VFt7OcuHMWVf6ck0AO9hFSuSw5rxTUVVMs230kN74zWER4jaa+VIJdVah/UNVl8MUDeXLm3GeDcpvKws7voBaww9kaqIr79mEDS35j66388vUuiIyuFjHSBLTVoRSyMsi5wYrR6i15V/RyfwdWt6UTjEysZoYtufVLRfDGruXbmOGxSGnuoO1PBOqyHq3dlWVvk58U8npV0TAQdISXytWD3Rh9pF3WAVuEczg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ql2wDj/pVi/xZiKQJLBTvAXwVVZmPLR6Yz13f/Gr4Rs=;
 b=LfiLUVCsERNWMVnsSHrlRv9CHb6y3myI5Y8Cd/RyQFurCZwOHE4GpsGHEjUYpS6NEjeMLVs7KIbPUmEtJPPISYVUkkeAvDYVDdnr7d2NLCpCUK7qljGBoKF3qLF9bt2TyTGBhomXaxZz6opvrjaqpv5YXu4Kuq5kRnoo0QtaXKo=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by PAXPR10MB5184.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:287::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Tue, 22 Aug
 2023 21:39:35 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:35 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 10/16] commands/search: Add support to search by partition
 PARTLABEL
Date: Tue, 22 Aug 2023 23:39:18 +0200
Message-Id: <20230822213924.183321-11-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|PAXPR10MB5184:EE_
X-MS-Office365-Filtering-Correlation-Id: 239360ab-59c8-40e1-35df-08dba358475b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: izezzm4KlHekbHihy9I7LCj5Mg/u3f1FXZqo/jcnLm9vXdEh/woX1+kg0z4uHCPMdoiho3KctXe/YKuAjJCzFK2MRCwXqKcvwDVv9MRZBiIAmSjxZ63hwjU1cXPgXUBX1vfmISZkNYTmORzmydIzq90vuPtJHJdg1+PJxPUPDKIEHVHjP2DxoCGBeebO01NdRGhIfmIIkS0frI1ZtauLYmIOSSRF5CeUxdC8hb+8KMp2ttlWDNdMAR/2Kwia7Lx/o52lAA636n94ElzHS1pNMlxMEZYfth0fEsDZFhwJW8WIc+2qrkqP7bnlgqznU1I82oo7KzuOH7eNvK7Akcaug1f0fVryeuZtzxa5e8v1kG2CnczmFPpq98MOyCRO+eWUJxt9dHWBwz0cbfyndHKZ2+3sly2RG5Mer9FkaXWhrtPe2epxxS9h0ovRZym2/x+WhPqqGecH8HBE0bHuZ5N9kTVLmXlZ4AHO1nlbpDA3jasfKCfxYpLudB7WmmnE238o8p4NOplbRqnyiHzvEWlah4KD38x7PPLQOEl//oaYHUBNUWU9ipEXqjqflGJFRpGDkn/gtC83GQawBIE5MVpZxOzIrncDkOCyt1ULvwG2VZfX4tqQ/TiuwqWOw/yqLbYt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(39830400003)(366004)(376002)(396003)(1800799009)(186009)(451199024)(6666004)(38350700002)(6486002)(6506007)(38100700002)(6512007)(52116002)(83380400001)(1076003)(36756003)(26005)(2616005)(66556008)(66946007)(2906002)(6916009)(316002)(66476007)(5660300002)(41300700001)(86362001)(44832011)(478600001)(8676002)(4326008)(8936002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OtFYzPgQ/ZbSjdbTTZQVjNiq05aaxTcnUC+KHTNIHCthqaTL14g/f1tA4Qwg?=
 =?us-ascii?Q?Hi2sIUWM525RQ/eOMHcMGpxu3ekrkWoLaA+UzELXOncTff1lB10W76YLwsZn?=
 =?us-ascii?Q?rB1NuYR3caEcqHae4Wf48LPgbvfu3Wc3adAjnz6Mg1atxi05RbZDSEpQLucb?=
 =?us-ascii?Q?fS49VCfZfxrsCli4aaecNut2/gvUIn6ByZpWA6GLxsux4AFTL5WMQiSPiYLb?=
 =?us-ascii?Q?fYrroPQkDNv+INddydHWdHEqkUGoc/uoc1W8jibc1VPDXnPGJXhMy8wTDti5?=
 =?us-ascii?Q?Cq2CCDDc5Sr0cL0YeXfrqrsF4xfK5s9EGaaZdFQ8lCYtt1I17h0gyaE1hOLo?=
 =?us-ascii?Q?TPt2IKE+K73Q+DTA5RpdBPY0jHPU6YczH6MNKG9tKDz7V+BPRGrFBM7zQ17V?=
 =?us-ascii?Q?+lpgnPPStqFut2Ehx6J9yz5dTazbIIARaWrpEKP/IJxyfZpfIvamBoQ0sBlt?=
 =?us-ascii?Q?fYWoEke6wqL1uZC1RCp1Xl2mjTkNm2SmNiN7zS8MQpJ3lS8G/hAw3SZ5EizB?=
 =?us-ascii?Q?lDZr3G5hZ450tgybWK/6cphgCprtbG/pLWXX5wETVIM0sz7FoXhHa6D+ZcvG?=
 =?us-ascii?Q?RNrCHrfCjCzoJKLL/Ttzo43XFi0rNpKbANffSlrFnK0iBuZYVLffmye0YG+e?=
 =?us-ascii?Q?fvhmCfDRliH8rgbjjuvgMulHyntsug173nxohcbFxQzTxpARCMWejyY/s7gB?=
 =?us-ascii?Q?U9RupOPcKHeFfm73mIxnqVw5ZB8gP7KJj6FaEnpC/zbF0MBpBmvbA0O5sgam?=
 =?us-ascii?Q?jP2/En+Lij1F4Hjc1atLjOBRNQY0wh+oubMOkQpOov1CdiGMmZJG5Ta0wbKn?=
 =?us-ascii?Q?r0bSkVWufi7NFBBsc4qxPvFwOyxIRNmGxReyEFRdgkmV71IiLUZzWsBbe11g?=
 =?us-ascii?Q?8wzasvt505rnxjC/yBJVKKimSIZXd3JsA/VTy3pOGMdKL/KQ7zgzaXDX9k+w?=
 =?us-ascii?Q?eVZ2rXLi71lSW7qcM/cskjUpidBWQgRG0pZSaUPDBIkUMnO0Hspe+0p0qiy3?=
 =?us-ascii?Q?f5ebxA9Ie9g31+LFds3EleR2XfqhGc5Y1RVsy6F7G5VZ9/NCMfhDjf1xg13+?=
 =?us-ascii?Q?vCU4mFctGP/i58+SRjnwdfGOJ1unsEuJdupKsXF860ETsMQw9AOrm8eFvLOY?=
 =?us-ascii?Q?MNbyoH56t9gNOCzyaY/h0SBiSyDTOo5Vi38jzjYQ+ZVFuaBAnh++wIjzvcPi?=
 =?us-ascii?Q?14+9STxHwX9pc2t5Zy1R/ANob8O6CtC5FAmZSD1MS4nzWIecFhNxGFjjLS0q?=
 =?us-ascii?Q?53qheBDOo/g5xKXydWO2lLArFwsNYDN+/LcBVZbatDXmPIG7BbtbST0JoCod?=
 =?us-ascii?Q?jqKtb/v/YqzaIKcpeOBV5opn7C5JvpSUgvIlW0Wbcjt2RDMMT6wM+DKCcZuc?=
 =?us-ascii?Q?gCSfwVZTVZkCKt+ilmCK2XdMCY0MhInX49r87awBLZECvxQLMBa4ZeJqpLCT?=
 =?us-ascii?Q?d7ZCGkyWoYOYhYSNY7CarQQeL7wmySrE4780t7OQj9BZpjC2tRl47PqSDEZH?=
 =?us-ascii?Q?UtkLYrqLd8P7MHhXuUvu5+QT6kPmNUWyDvTUreY1Yfxcm/ZzEqLwFyLiNXXb?=
 =?us-ascii?Q?K9H2gIos+Y965FwDIUhJJDko2ae7DlkPJ1v8ZGGuD6DD6VPnnkM2V806Ls9O?=
 =?us-ascii?Q?lA=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 239360ab-59c8-40e1-35df-08dba358475b
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:35.3391 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PiRBwhPn68jqcDXySUYa67XxWvUZF+h8H7iOaSK6+QpqDoRWSN2MTqD3NwC1t2S0wqWz0YBXgbYSDZLlC9LME+7kpIhDjUwlqnz6bq7zibI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5184
Received-SPF: pass client-ip=40.107.6.114;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR04-DB3-obe.outbound.protection.outlook.com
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

SW1wcm92ZSAnc2VhcmNoJyBncnViLXNoZWxsIGNvbW1hbmQgd2l0aCBmdW5jdGlvbmFsaXR5IHRv
IHNlYXJjaCBmb3IKYSBwYXJ0aXRpb24gYnkgUEFSVExBQkVMIHN0cmluZywgd2hpY2ggaXMga25v
d24gYXMgR1BUIHBhcnRpdGlvbiBuYW1lCm9uIEdQVCBmb3JtYXR0ZWQgZGlza3MuCgpTaWduZWQt
b2ZmLWJ5OiBWaXRhbHkgS3V6bWljaGV2IDx2aXRhbHkua3V6bWljaGV2QHJ0c29mdC5kZT4KLS0t
CiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgICAgICAgIHwgIDUgKysrKysKIGdydWIt
Y29yZS9jb21tYW5kcy9zZWFyY2guYyAgICAgICAgICAgfCAxNiArKysrKysrKysrKysrKysrCiBn
cnViLWNvcmUvY29tbWFuZHMvc2VhcmNoX3BhcnRsYWJlbC5jIHwgIDUgKysrKysKIGdydWItY29y
ZS9jb21tYW5kcy9zZWFyY2hfd3JhcC5jICAgICAgfCAgOCArKysrKysrLQogaW5jbHVkZS9ncnVi
L3NlYXJjaC5oICAgICAgICAgICAgICAgICB8ICAzICsrKwogNSBmaWxlcyBjaGFuZ2VkLCAzNiBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3NlYXJjaF9wYXJ0bGFiZWwuYwoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCA1ODM0ZTg1
NzAuLjdmYmI0NzZjOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisr
KyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMTEwNyw2ICsxMTA3LDExIEBAIG1v
ZHVsZSA9IHsKICAgY29tbW9uID0gY29tbWFuZHMvc2VhcmNoX2xhYmVsLmM7CiB9OwogCittb2R1
bGUgPSB7CisgIG5hbWUgPSBzZWFyY2hfcGFydF9sYWJlbDsKKyAgY29tbW9uID0gY29tbWFuZHMv
c2VhcmNoX3BhcnRsYWJlbC5jOworfTsKKwogbW9kdWxlID0gewogICBuYW1lID0gc2V0cGNpOwog
ICBjb21tb24gPSBjb21tYW5kcy9zZXRwY2kuYzsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9zZWFyY2guYyBiL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2guYwppbmRleCA5NmIzMmJh
ZWMuLjdkZTNhYTk3YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaC5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2guYwpAQCAtMTE1LDYgKzExNSwxOCBAQCBpdGVy
YXRlX2RldmljZSAoY29uc3QgY2hhciAqbmFtZSwgdm9pZCAqZGF0YSkKICAgICAgIGdydWJfZnJl
ZSAocGFydF91dWlkKTsKICAgICAgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXYpOwogICAgIH0KKyNl
bGlmIGRlZmluZWQgKERPX1NFQVJDSF9QQVJUX0xBQkVMKQorICAgIHsKKyAgICAgIGdydWJfZGV2
aWNlX3QgZGV2OworICAgICAgY2hhciAqcGFydF9sYWJlbDsKKworICAgICAgZGV2ID0gZ3J1Yl9k
ZXZpY2Vfb3BlbiAobmFtZSk7CisgICAgICBwYXJ0X2xhYmVsID0gZ3J1Yl9ncHRfcGFydGl0aW9u
X2dldF9sYWJlbCAoZGV2KTsKKyAgICAgIGlmIChwYXJ0X2xhYmVsICYmIGNvbXBhcmVfZm4gKHBh
cnRfbGFiZWwsIGN0eC0+a2V5KSA9PSAwKQorCWZvdW5kID0gMTsKKyAgICAgIGdydWJfZnJlZSAo
cGFydF9sYWJlbCk7CisgICAgICBncnViX2RldmljZV9jbG9zZSAoZGV2KTsKKyAgICB9CiAjZWxp
ZiBkZWZpbmVkIChET19TRUFSQ0hfRklMRSkKICAgICB7CiAgICAgICBjaGFyICpidWY7CkBAIC0z
NTgsNiArMzcwLDggQEAgc3RhdGljIGdydWJfY29tbWFuZF90IGNtZDsKIEdSVUJfTU9EX0lOSVQo
c2VhcmNoX2ZzX2ZpbGUpCiAjZWxpZiBkZWZpbmVkIChET19TRUFSQ0hfUEFSVF9VVUlEKQogR1JV
Ql9NT0RfSU5JVChzZWFyY2hfcGFydF91dWlkKQorI2VsaWYgZGVmaW5lZCAoRE9fU0VBUkNIX1BB
UlRfTEFCRUwpCitHUlVCX01PRF9JTklUKHNlYXJjaF9wYXJ0X2xhYmVsKQogI2VsaWYgZGVmaW5l
ZCAoRE9fU0VBUkNIX0ZTX1VVSUQpCiBHUlVCX01PRF9JTklUKHNlYXJjaF9mc191dWlkKQogI2Vs
c2UKQEAgLTM3NCw2ICszODgsOCBAQCBHUlVCX01PRF9JTklUKHNlYXJjaF9sYWJlbCkKIEdSVUJf
TU9EX0ZJTkkoc2VhcmNoX2ZzX2ZpbGUpCiAjZWxpZiBkZWZpbmVkIChET19TRUFSQ0hfUEFSVF9V
VUlEKQogR1JVQl9NT0RfRklOSShzZWFyY2hfcGFydF91dWlkKQorI2VsaWYgZGVmaW5lZCAoRE9f
U0VBUkNIX1BBUlRfTEFCRUwpCitHUlVCX01PRF9GSU5JKHNlYXJjaF9wYXJ0X2xhYmVsKQogI2Vs
aWYgZGVmaW5lZCAoRE9fU0VBUkNIX0ZTX1VVSUQpCiBHUlVCX01PRF9GSU5JKHNlYXJjaF9mc191
dWlkKQogI2Vsc2UKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2hfcGFydGxh
YmVsLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoX3BhcnRsYWJlbC5jCm5ldyBmaWxlIG1v
ZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uYmM0ZjkzODQwCi0tLSAvZGV2L251bGwKKysrIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF9wYXJ0bGFiZWwuYwpAQCAtMCwwICsxLDUgQEAKKyNk
ZWZpbmUgRE9fU0VBUkNIX1BBUlRfTEFCRUwgMQorI2RlZmluZSBGVU5DX05BTUUgZ3J1Yl9zZWFy
Y2hfcGFydF9sYWJlbAorI2RlZmluZSBDT01NQU5EX05BTUUgInNlYXJjaC5wYXJ0X2xhYmVsIgor
I2RlZmluZSBIRUxQX01FU1NBR0UgTl8oIlNlYXJjaCBkZXZpY2VzIGJ5IEdQVCBwYXJ0aXRpb24g
bGFiZWwgKHVwIHRvIDM2IGNoYXJhY3RlcnMpLiBJZiBWQVJJQUJMRSBpcyBzcGVjaWZpZWQsIHRo
ZSBmaXJzdCBkZXZpY2UgZm91bmQgaXMgc2V0IHRvIGEgdmFyaWFibGUuIikKKyNpbmNsdWRlICJz
ZWFyY2guYyIKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2hfd3JhcC5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF93cmFwLmMKaW5kZXggOGI5YTFmMDE4Li44NDc4Y2Qz
NjMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2hfd3JhcC5jCisrKyBiL2dy
dWItY29yZS9jb21tYW5kcy9zZWFyY2hfd3JhcC5jCkBAIC0zNCw2ICszNCw4IEBAIHN0YXRpYyBj
b25zdCBzdHJ1Y3QgZ3J1Yl9hcmdfb3B0aW9uIG9wdGlvbnNbXSA9CiAgICAgeyJmaWxlIiwJCSdm
JywgMCwgTl8oIlNlYXJjaCBkZXZpY2VzIGJ5IGEgZmlsZS4iKSwgMCwgMH0sCiAgICAgeyJsYWJl
bCIsCQknbCcsIDAsIE5fKCJTZWFyY2ggZGV2aWNlcyBieSBhIGZpbGVzeXN0ZW0gbGFiZWwuIiks
CiAgICAgIDAsIDB9LAorICAgIHsicGFydC1sYWJlbCIsCTAsICAgMCwgTl8oIlNlYXJjaCBkZXZp
Y2VzIGJ5IGEgcGFydGl0aW9uIGxhYmVsLiIpLAorICAgICAwLCAwfSwKICAgICB7ImZzLXV1aWQi
LAkJJ3UnLCAwLCBOXygiU2VhcmNoIGRldmljZXMgYnkgYSBmaWxlc3lzdGVtIFVVSUQuIiksCiAg
ICAgIDAsIDB9LAogICAgIHsicGFydC11dWlkIiwJJ3AnLCAwLCBOXygiU2VhcmNoIGRldmljZXMg
YnkgYSBwYXJ0aXRpb24gVVVJRC4iKSwKQEAgLTczLDYgKzc1LDcgQEAgZW51bSBvcHRpb25zCiAg
IHsKICAgICBTRUFSQ0hfRklMRSwKICAgICBTRUFSQ0hfTEFCRUwsCisgICAgU0VBUkNIX1BBUlRf
TEFCRUwsCiAgICAgU0VBUkNIX0ZTX1VVSUQsCiAgICAgU0VBUkNIX1BBUlRfVVVJRCwKICAgICBT
RUFSQ0hfU0VULApAQCAtMTk0LDYgKzE5Nyw4IEBAIGdydWJfY21kX3NlYXJjaCAoZ3J1Yl9leHRj
bWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJncykKIAogICBpZiAoc3RhdGVb
U0VBUkNIX0xBQkVMXS5zZXQpCiAgICAgZ3J1Yl9zZWFyY2hfbGFiZWwgKGlkLCB2YXIsIGZsYWdz
LCBoaW50cywgbmhpbnRzKTsKKyAgZWxzZSBpZiAoc3RhdGVbU0VBUkNIX1BBUlRfTEFCRUxdLnNl
dCkKKyAgICBncnViX3NlYXJjaF9wYXJ0X2xhYmVsIChpZCwgdmFyLCBmbGFncywgaGludHMsIG5o
aW50cyk7CiAgIGVsc2UgaWYgKHN0YXRlW1NFQVJDSF9GU19VVUlEXS5zZXQpCiAgICAgZ3J1Yl9z
ZWFyY2hfZnNfdXVpZCAoaWQsIHZhciwgZmxhZ3MsIGhpbnRzLCBuaGludHMpOwogICBlbHNlIGlm
IChzdGF0ZVtTRUFSQ0hfUEFSVF9VVUlEXS5zZXQpCkBAIC0yMTgsNyArMjIzLDggQEAgR1JVQl9N
T0RfSU5JVChzZWFyY2gpCiAJCQkgIE5fKCJbLWZ8LWx8LXV8LXN8LW5dIFstLWhpbnQgSElOVCBb
LS1oaW50IEhJTlRdIC4uLl0iCiAJCQkgICAgICIgTkFNRSIpLAogCQkJICBOXygiU2VhcmNoIGRl
dmljZXMgYnkgZmlsZSwgZmlsZXN5c3RlbSBsYWJlbCwiCi0JCQkgICAgICIgZmlsZXN5c3RlbSBV
VUlELCBHUFQgcGFydGl0aW9uIFVVSUQiCisJCQkgICAgICIgZmlsZXN5c3RlbSBVVUlELCBHUFQg
cGFydGl0aW9uIGxhYmVsIgorCQkJICAgICAiICh1cCB0byAzNiBjaGFyYWN0ZXJzIGxvbmcpLCBH
UFQgcGFydGl0aW9uIFVVSUQiCiAJCQkgICAgICIgb3IgTUJSIHBhcnRpdGlvbiBzaWduYXR1cmUu
IgogCQkJICAgICAiIElmIC0tc2V0IGlzIHNwZWNpZmllZCwgdGhlIGZpcnN0IGRldmljZSBmb3Vu
ZCBpcyIKIAkJCSAgICAgIiBzZXQgdG8gYSB2YXJpYWJsZS4gSWYgbm8gdmFyaWFibGUgbmFtZSBp
cyIKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9zZWFyY2guaCBiL2luY2x1ZGUvZ3J1Yi9zZWFy
Y2guaAppbmRleCA0MzgxMDM3OWYuLmRlZjEwYjgwZiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnVi
L3NlYXJjaC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9zZWFyY2guaApAQCAtMzgsNSArMzgsOCBAQCB2
b2lkIGdydWJfc2VhcmNoX2xhYmVsIChjb25zdCBjaGFyICprZXksIGNvbnN0IGNoYXIgKnZhciwK
IHZvaWQgZ3J1Yl9zZWFyY2hfcGFydF91dWlkIChjb25zdCBjaGFyICprZXksIGNvbnN0IGNoYXIg
KnZhciwKIAkJCSAgICBlbnVtIHNlYXJjaF9mbGFncyBmbGFncywKIAkJCSAgICBjaGFyICoqaGlu
dHMsIHVuc2lnbmVkIG5oaW50cyk7Cit2b2lkIGdydWJfc2VhcmNoX3BhcnRfbGFiZWwgKGNvbnN0
IGNoYXIgKmtleSwgY29uc3QgY2hhciAqdmFyLAorCQkJICAgICBlbnVtIHNlYXJjaF9mbGFncyBm
bGFncywKKwkJCSAgICAgY2hhciAqKmhpbnRzLCB1bnNpZ25lZCBuaGludHMpOwogCiAjZW5kaWYK
LS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
