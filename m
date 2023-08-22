Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3394BEE49AF
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6J-0006K9-8q; Tue, 22 Aug 2023 17:39:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6H-0006Jc-TT
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:45 -0400
Received: from mail-db5eur02on2126.outbound.protection.outlook.com
 ([40.107.249.126] helo=EUR02-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6E-0001Gq-2R
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:45 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EDdAM/7RGPk9fEhftKRnZvEE/k3vp5Pi1sHjEx581vkfP1ns3opJlva6lVxvpPJ37faROSnxFiuFtKzMpMAMZ7Wc8lbtue3CdTaCvReVNKvJKA2H2MufedgPnTikk6fmFFLr5tIlE5nd6BSvkrfamphCupO+EQmohkUXTsbaEBc9EJpGs0HGbokVvA9nQdKd/gPSSpwRXw+lkSravbfUy6Qbg0/ey5+2V0uzw5ooJTyLimBVnX4XqqW7M64jvf9nUqGxeg/cIMObrnI0XCRribDnNQ6eHQK1gMsp6gWkffcspK1KgHYX7UVKUNMDu8kObvBIvcgGMmg/nOqSpmGoVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TIpUfNL7EP5Mj4zm4Ajfxho+XYOrT0wJ2/VPuWpiY0c=;
 b=JvcQD6K1LobS5FiweDqVogYcKPeni7VnOPAL7BwHm/XNfJMf9dFoHos+aB8pTjQ5scxVttHC/q/467THKzkzb/PiY8ByjWPUK9pb0GvwwBK3WdBXeEMoBQJyVaXfWkCIxoJT5YKoGKDGAS7HB+mo1RCFTXA6CGW0OdebC0wVX+DiDJuayoYlwvXiwUveV8Ec2cQ9vW7qyRRq4xy9BgP63U5yMvqLxblDL9Xpb5+CfTrPay/8Of4BrOvVDRyXF6w177hvzLF+hb0Mwe66zrTjy6oJ+xPnOMW4JRAF3RX8CjERgD6xCZNZAsO0pHdnABOA6NMobBFUHaalXHDTFPN/0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TIpUfNL7EP5Mj4zm4Ajfxho+XYOrT0wJ2/VPuWpiY0c=;
 b=lneq+ssHiiI9OB9TG85iAWvUS3HjKwHXh2nm84jxH8s/1J++KtlkokBh24m0KMSnu9/vAW4XwEjpCD9GFUGXrlENeUSEdLVs+ySOCG8uzHvxfe2eG4tVxfCDC2ubaAEwDD69MDny5FTxc52PdtgGtpkE7nU1GuBL6GUmiKbfwqg=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:33 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:33 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 05/16] commands/search: Add support to search by partition
 PARTUUID
Date: Tue, 22 Aug 2023 23:39:13 +0200
Message-Id: <20230822213924.183321-6-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: fc1d3809-5c1c-49aa-c9c3-08dba358461b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: uBw8TCj3sbc+bl7FDJmAGGmRFIOfUKadqcXl2dP50B4oMcPkA9VmPOjLbSXHwZ8/VWCGqPS/IAJ3mEKWKMgxojjrCmgFfVFDPTv05gtm2U2+EMmVvtHgQ1bTWhWLie2jK7bOBTYfHpVA5NAYyyQ2PWyTEqn/CX7muUJqYU8GH8tVJ5oK/mnJwcJTWsfiGo53jTEU1CedTE/QeedF332br+bmUfIA+0bS2+ht4Gnz/nACe9v9HOhcOWGGiZmWlY3bgVE2aBAnn+zIn+XVfIXCPQYZ7NhvcTkNFhwRCD6C9MqVxHJClpxMUghqSFKTaPdILX/bqXEnqjV+FKyoar8+44uZcFTnN3nz0a9DOmVrxWiJmRGM8gKzpNtheHcu8Neh4FG5xujFm/Grp0Q+zhalG7751vow0Ezqhc0WSK1Z5P/HTbiwqw8dNIsvbKDS9BA7okPMTvFIpHBJI56Bk71K/uPSsqtdbxSgTKVrZGAqcp6lzrKPxwAr6fX08nGLx8Le3gbf4uop4k6uHTMFkK6VfKXKB0IF+JD+XgmFe2PqWCcdHEPzhMxD9WSrdMhwN4nI7nHNQsBXrYhBHV9/zxlmtlW2xTmxZHFd4mh4fxbNX7FPtN8AszYJUkDiZjB1DLNz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(83380400001)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mrzw/hdk7xpSrppFM/DX40rPZZOmMGqGgQZ+AOSbJwAKA8Z/Q0xyeYkYAJkp?=
 =?us-ascii?Q?bERqjXjTy3fZcZzjbhKDKpfvQhxAeRlvdd8W8y4BX6SztsFuLyZQ/PF/K7sp?=
 =?us-ascii?Q?Kvzr0Stq91w4Hn+WWkXrZz033qIwjTo64nPX0YwCZn2/kjgXuv6HKgM/PBlz?=
 =?us-ascii?Q?QNpCIb8ffPhkZfMSYwkLtgvAql4OB8cRcUac7BBM4VXcLZf5WRygI5bPr26o?=
 =?us-ascii?Q?uqhV/AtGiZCKOvpjx59lC98u0ssT/GhtIZTz8VtcEwyi38bHFdDFHsFpMDW8?=
 =?us-ascii?Q?Urd18AUKgSevdtZD+4WvRhLo9TgKrqXb1GwR+N+6kz8+y81iqBwhq8U6nas4?=
 =?us-ascii?Q?pAldzjHdLwTOGKXmuBdoyQU5aGFMS1H06s7+iO6+REDrp3G1grpgIu65lZyx?=
 =?us-ascii?Q?Ptmws49tkm1MAPi53RgpwAFhROxCfDpFGR+wGrUX3/zAi/h+5ouWd7e8kMIY?=
 =?us-ascii?Q?2+/jBRl43fFWpbruA0tQmYWboI/8yw1yYoxD0BjdIgO4xHhq4XxyPDySFPq0?=
 =?us-ascii?Q?wPzUmNctZeRGH+n4XDpY/W/SPK+ucdP4NRayrXKFh+uMIZxJZM9B1pkFsdkZ?=
 =?us-ascii?Q?92jOOr1nxoBe1XzsTx39IrawVphK3RQYoWwEfkv0fbli2aVNrb1EB/6ouXJa?=
 =?us-ascii?Q?/EZBe6x/TdEWgN8bLT9EBzlo2ItnUVqEpWEiEvqNLxvkPYoj6EA1R+4qCyOJ?=
 =?us-ascii?Q?YLBAOWPZaU15j2mva6GbsZXNv8QR4GsNfftoTU1gdQShXx/oX6ORm5r1z5vE?=
 =?us-ascii?Q?ZaN5YFxchF0eDHoWjQ7gyU5hk19Ci49ChanT8g4zGuR5yW4YnbBZDPZA73Fk?=
 =?us-ascii?Q?Ne71FrOmGz1VMosAyJ2Y8g58yigL1wxNLR/dEYbOc1MMAg4Kl7RaE4KYP6Pn?=
 =?us-ascii?Q?9D7vrV6j6eE4g2/j3XM8ZvoCg69J9ZCH/B5QobIwQ+T7gui+PZExcOoo2geG?=
 =?us-ascii?Q?iEkt3uB130zK0anqcVo9flo9b3PF00frjZL8BEt52LzAo4b3fFsZ+n7FVXUx?=
 =?us-ascii?Q?Wr75TdkvgqcBoOz3Xfcg3Lmr7Sao879yrDBZck7xHS2RxUFqcE6w8EGFYLH7?=
 =?us-ascii?Q?eUZRMGEXO0NjQEPCmRS2qQ07oeK63QDi1Yp5aSkroBmDyMYNxXD9e3KsOxnI?=
 =?us-ascii?Q?ssacSqCwfZOgysRvtD+b3QKKIRLjSlvtFPkVwK3eEOtwU5ki33BIAb91og2C?=
 =?us-ascii?Q?yjm6409IyW973O74Ufv2dsvNVzkyJiRJKQZMwebOwP9cQL6ew0jY4DRTIl8e?=
 =?us-ascii?Q?jXAaFGaW6P6ZO3cq3Xp7/FlPmYIQ6S21G/g5I7d0TdZyrc5UYV8WSzlr1cOw?=
 =?us-ascii?Q?0xhLnTrnxzTCQM/bjSE9a6WYONve4PgenHI8RVwE3g4KWoK0si/eDCYu4am0?=
 =?us-ascii?Q?6oqfKG8WydmiVIxZkcKXEHt4k32irJzFI63p/JmJ4Apd44YolXdE9WxkvOgg?=
 =?us-ascii?Q?gQEySFgJB+Crtvj4gW31LbmaoYZanGR/6Gdv/tPQQEyjguEgko6871d4uUvU?=
 =?us-ascii?Q?chjK79Cv4e9QVF5BkqLsEM6NiJv1nz6A2fgfmv+4vYGeUEdTaci7lvhow4nO?=
 =?us-ascii?Q?d8BYnDktDQpQrqFbC4l8IVla86qsZ5cWxtnpuhRLyxKWZUJ0uzqB52yw5A/H?=
 =?us-ascii?Q?mg=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: fc1d3809-5c1c-49aa-c9c3-08dba358461b
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:33.2593 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RByOYZUWBxX+O1hRaWTolwefckNyviziqmBHqPmAZCHYYt4zzH+qAZgVuFpYtNjZd18og6isPm/RQK0NDS2wG55y0lonuaKN23MpqOUIKdI=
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

SW1wcm92ZSAnc2VhcmNoJyBncnViLXNoZWxsIGNvbW1hbmQgd2l0aCBmdW5jdGlvbmFsaXR5IHRv
IHNlYXJjaCBmb3IKYSBwYXJ0aXRpb24gYnkgUEFSVFVVSUQgc3RyaW5nLiBUaGlzIGlzIHVzZWZ1
bCBmb3IgZW1iZWRkZWQgc3lzdGVtcwp3aGVyZSBGU1VVSUQgaXMgbm90IGd1YXJhbnRlZWQgdG8g
YmUgY29uc3RhbnQsIGUuZy4gaXQgaXMgbm90IHByZXNlcnZlZApiZXR3ZWVuIHN5c3RlbSB1cGRh
dGVzLCBhbmQgbW9kaWZ5aW5nIGdydWIuY2ZnIGlzIHVuZGVzaXJlZC4KClNpZ25lZC1vZmYtYnk6
IFZpdGFseSBLdXptaWNoZXYgPHZpdGFseS5rdXptaWNoZXZAcnRzb2Z0LmRlPgotLS0KIGdydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICB8ICA1ICsrKysrCiBncnViLWNvcmUvY29t
bWFuZHMvc2VhcmNoLmMgICAgICAgICAgfCAzMSArKysrKysrKysrKysrKysrKysrKysrKysrKy0t
CiBncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoX3BhcnR1dWlkLmMgfCAgNSArKysrKwogZ3J1Yi1j
b3JlL2NvbW1hbmRzL3NlYXJjaF93cmFwLmMgICAgIHwgMTAgKysrKysrKy0tCiBpbmNsdWRlL2dy
dWIvc2VhcmNoLmggICAgICAgICAgICAgICAgfCAgMyArKysKIDUgZmlsZXMgY2hhbmdlZCwgNTAg
aW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNv
cmUvY29tbWFuZHMvc2VhcmNoX3BhcnR1dWlkLmMKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFr
ZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggZDJjZjI5
NTg0Li41ODM0ZTg1NzAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgor
KysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKQEAgLTEwOTcsNiArMTA5NywxMSBAQCBt
b2R1bGUgPSB7CiAgIGNvbW1vbiA9IGNvbW1hbmRzL3NlYXJjaF91dWlkLmM7CiB9OwogCittb2R1
bGUgPSB7CisgIG5hbWUgPSBzZWFyY2hfcGFydF91dWlkOworICBjb21tb24gPSBjb21tYW5kcy9z
ZWFyY2hfcGFydHV1aWQuYzsKK307CisKIG1vZHVsZSA9IHsKICAgbmFtZSA9IHNlYXJjaF9sYWJl
bDsKICAgY29tbW9uID0gY29tbWFuZHMvc2VhcmNoX2xhYmVsLmM7CmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvY29tbWFuZHMvc2VhcmNoLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoLmMKaW5k
ZXggMjYzZjE1MDFjLi45NmIzMmJhZWMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9z
ZWFyY2guYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoLmMKQEAgLTMwLDYgKzMwLDgg
QEAKICNpbmNsdWRlIDxncnViL2kxOG4uaD4KICNpbmNsdWRlIDxncnViL2Rpc2suaD4KICNpbmNs
dWRlIDxncnViL3BhcnRpdGlvbi5oPgorI2luY2x1ZGUgPGdydWIvZ3B0X3BhcnRpdGlvbi5oPgor
I2luY2x1ZGUgPGdydWIvbXNkb3NfcGFydGl0aW9uLmg+CiAKIEdSVUJfTU9EX0xJQ0VOU0UgKCJH
UEx2MysiKTsKIApAQCAtODYsMTMgKzg4LDM0IEBAIGl0ZXJhdGVfZGV2aWNlIChjb25zdCBjaGFy
ICpuYW1lLCB2b2lkICpkYXRhKQogICAgICAgZ3J1Yl9kZXZpY2VfY2xvc2UgKGRldik7CiAgICAg
fQogCi0jaWZkZWYgRE9fU0VBUkNIX0ZTX1VVSUQKKyNpZiBkZWZpbmVkIChET19TRUFSQ0hfUEFS
VF9VVUlEKQorI2RlZmluZSBjb21wYXJlX2ZuKGEsIGIpIGdydWJfdXVpZGNhc2VjbXAgKGEsIGIs
IHNpemVvZiAoZ3J1Yl9ndWlkX3QpICogMikKKyNlbGlmIGRlZmluZWQgKERPX1NFQVJDSF9GU19V
VUlEKQogI2RlZmluZSBjb21wYXJlX2ZuIGdydWJfc3RyY2FzZWNtcAogI2Vsc2UKICNkZWZpbmUg
Y29tcGFyZV9mbiBncnViX3N0cmNtcAogI2VuZGlmCiAKLSNpZmRlZiBET19TRUFSQ0hfRklMRQor
I2lmIGRlZmluZWQgKERPX1NFQVJDSF9QQVJUX1VVSUQpCisgICAgeworICAgICAgZ3J1Yl9kZXZp
Y2VfdCBkZXY7CisgICAgICBjaGFyICpwYXJ0X3V1aWQ7CisKKyAgICAgIGRldiA9IGdydWJfZGV2
aWNlX29wZW4gKG5hbWUpOworICAgICAgcGFydF91dWlkID0gZ3J1Yl9ncHRfcGFydGl0aW9uX2dl
dF91dWlkIChkZXYpOworICAgICAgaWYgKHBhcnRfdXVpZCAmJiBjb21wYXJlX2ZuIChwYXJ0X3V1
aWQsIGN0eC0+a2V5KSA9PSAwKQorCWZvdW5kID0gMTsKKyAgICAgIGVsc2UKKwl7CisJICBncnVi
X2ZyZWUgKHBhcnRfdXVpZCk7CisJICBwYXJ0X3V1aWQgPSBncnViX21icl9wYXJ0aXRpb25fZ2V0
X3V1aWQgKGRldik7CisJICBpZiAocGFydF91dWlkICYmIGNvbXBhcmVfZm4gKHBhcnRfdXVpZCwg
Y3R4LT5rZXkpID09IDApCisJICAgIGZvdW5kID0gMTsKKwl9CisgICAgICBncnViX2ZyZWUgKHBh
cnRfdXVpZCk7CisgICAgICBncnViX2RldmljZV9jbG9zZSAoZGV2KTsKKyAgICB9CisjZWxpZiBk
ZWZpbmVkIChET19TRUFSQ0hfRklMRSkKICAgICB7CiAgICAgICBjaGFyICpidWY7CiAgICAgICBn
cnViX2ZpbGVfdCBmaWxlOwpAQCAtMzMzLDYgKzM1Niw4IEBAIHN0YXRpYyBncnViX2NvbW1hbmRf
dCBjbWQ7CiAKICNpZmRlZiBET19TRUFSQ0hfRklMRQogR1JVQl9NT0RfSU5JVChzZWFyY2hfZnNf
ZmlsZSkKKyNlbGlmIGRlZmluZWQgKERPX1NFQVJDSF9QQVJUX1VVSUQpCitHUlVCX01PRF9JTklU
KHNlYXJjaF9wYXJ0X3V1aWQpCiAjZWxpZiBkZWZpbmVkIChET19TRUFSQ0hfRlNfVVVJRCkKIEdS
VUJfTU9EX0lOSVQoc2VhcmNoX2ZzX3V1aWQpCiAjZWxzZQpAQCAtMzQ3LDYgKzM3Miw4IEBAIEdS
VUJfTU9EX0lOSVQoc2VhcmNoX2xhYmVsKQogCiAjaWZkZWYgRE9fU0VBUkNIX0ZJTEUKIEdSVUJf
TU9EX0ZJTkkoc2VhcmNoX2ZzX2ZpbGUpCisjZWxpZiBkZWZpbmVkIChET19TRUFSQ0hfUEFSVF9V
VUlEKQorR1JVQl9NT0RfRklOSShzZWFyY2hfcGFydF91dWlkKQogI2VsaWYgZGVmaW5lZCAoRE9f
U0VBUkNIX0ZTX1VVSUQpCiBHUlVCX01PRF9GSU5JKHNlYXJjaF9mc191dWlkKQogI2Vsc2UKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2hfcGFydHV1aWQuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9zZWFyY2hfcGFydHV1aWQuYwpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAw
MDAwMDAwMDAuLjJkMWQzZDBkNwotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9jb21tYW5k
cy9zZWFyY2hfcGFydHV1aWQuYwpAQCAtMCwwICsxLDUgQEAKKyNkZWZpbmUgRE9fU0VBUkNIX1BB
UlRfVVVJRCAxCisjZGVmaW5lIEZVTkNfTkFNRSBncnViX3NlYXJjaF9wYXJ0X3V1aWQKKyNkZWZp
bmUgQ09NTUFORF9OQU1FICJzZWFyY2gucGFydF91dWlkIgorI2RlZmluZSBIRUxQX01FU1NBR0Ug
Tl8oIlNlYXJjaCBkZXZpY2VzIGJ5IHBhcnRpdGlvbiBVVUlELiBJZiBWQVJJQUJMRSBpcyBzcGVj
aWZpZWQsIHRoZSBmaXJzdCBkZXZpY2UgZm91bmQgaXMgc2V0IHRvIGEgdmFyaWFibGUuIikKKyNp
bmNsdWRlICJzZWFyY2guYyIKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2hf
d3JhcC5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF93cmFwLmMKaW5kZXggMzE4NTgxZjNi
Li44YjlhMWYwMTggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2hfd3JhcC5j
CisrKyBiL2dydWItY29yZS9jb21tYW5kcy9zZWFyY2hfd3JhcC5jCkBAIC0zNiw2ICszNiw4IEBA
IHN0YXRpYyBjb25zdCBzdHJ1Y3QgZ3J1Yl9hcmdfb3B0aW9uIG9wdGlvbnNbXSA9CiAgICAgIDAs
IDB9LAogICAgIHsiZnMtdXVpZCIsCQkndScsIDAsIE5fKCJTZWFyY2ggZGV2aWNlcyBieSBhIGZp
bGVzeXN0ZW0gVVVJRC4iKSwKICAgICAgMCwgMH0sCisgICAgeyJwYXJ0LXV1aWQiLAkncCcsIDAs
IE5fKCJTZWFyY2ggZGV2aWNlcyBieSBhIHBhcnRpdGlvbiBVVUlELiIpLAorICAgICAwLCAwfSwK
ICAgICB7InNldCIsCQkncycsIEdSVUJfQVJHX09QVElPTl9PUFRJT05BTCwKICAgICAgTl8oIlNl
dCBhIHZhcmlhYmxlIHRvIHRoZSBmaXJzdCBkZXZpY2UgZm91bmQuIiksIE5fKCJWQVJOQU1FIiks
CiAgICAgIEFSR19UWVBFX1NUUklOR30sCkBAIC03Miw2ICs3NCw3IEBAIGVudW0gb3B0aW9ucwog
ICAgIFNFQVJDSF9GSUxFLAogICAgIFNFQVJDSF9MQUJFTCwKICAgICBTRUFSQ0hfRlNfVVVJRCwK
KyAgICBTRUFSQ0hfUEFSVF9VVUlELAogICAgIFNFQVJDSF9TRVQsCiAgICAgU0VBUkNIX05PX0ZM
T1BQWSwKICAgICBTRUFSQ0hfRUZJRElTS19PTkxZLApAQCAtMTkzLDYgKzE5Niw4IEBAIGdydWJf
Y21kX3NlYXJjaCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoq
YXJncykKICAgICBncnViX3NlYXJjaF9sYWJlbCAoaWQsIHZhciwgZmxhZ3MsIGhpbnRzLCBuaGlu
dHMpOwogICBlbHNlIGlmIChzdGF0ZVtTRUFSQ0hfRlNfVVVJRF0uc2V0KQogICAgIGdydWJfc2Vh
cmNoX2ZzX3V1aWQgKGlkLCB2YXIsIGZsYWdzLCBoaW50cywgbmhpbnRzKTsKKyAgZWxzZSBpZiAo
c3RhdGVbU0VBUkNIX1BBUlRfVVVJRF0uc2V0KQorICAgIGdydWJfc2VhcmNoX3BhcnRfdXVpZCAo
aWQsIHZhciwgZmxhZ3MsIGhpbnRzLCBuaGludHMpOwogICBlbHNlIGlmIChzdGF0ZVtTRUFSQ0hf
RklMRV0uc2V0KQogICAgIGdydWJfc2VhcmNoX2ZzX2ZpbGUgKGlkLCB2YXIsIGZsYWdzLCBoaW50
cywgbmhpbnRzKTsKICAgZWxzZQpAQCAtMjEyLDggKzIxNyw5IEBAIEdSVUJfTU9EX0lOSVQoc2Vh
cmNoKQogCQkJICBHUlVCX0NPTU1BTkRfRkxBR19FWFRSQUNUT1IgfCBHUlVCX0NPTU1BTkRfQUND
RVBUX0RBU0gsCiAJCQkgIE5fKCJbLWZ8LWx8LXV8LXN8LW5dIFstLWhpbnQgSElOVCBbLS1oaW50
IEhJTlRdIC4uLl0iCiAJCQkgICAgICIgTkFNRSIpLAotCQkJICBOXygiU2VhcmNoIGRldmljZXMg
YnkgZmlsZSwgZmlsZXN5c3RlbSBsYWJlbCIKLQkJCSAgICAgIiBvciBmaWxlc3lzdGVtIFVVSUQu
IgorCQkJICBOXygiU2VhcmNoIGRldmljZXMgYnkgZmlsZSwgZmlsZXN5c3RlbSBsYWJlbCwiCisJ
CQkgICAgICIgZmlsZXN5c3RlbSBVVUlELCBHUFQgcGFydGl0aW9uIFVVSUQiCisJCQkgICAgICIg
b3IgTUJSIHBhcnRpdGlvbiBzaWduYXR1cmUuIgogCQkJICAgICAiIElmIC0tc2V0IGlzIHNwZWNp
ZmllZCwgdGhlIGZpcnN0IGRldmljZSBmb3VuZCBpcyIKIAkJCSAgICAgIiBzZXQgdG8gYSB2YXJp
YWJsZS4gSWYgbm8gdmFyaWFibGUgbmFtZSBpcyIKIAkJCSAgICAgIiBzcGVjaWZpZWQsIGByb290
JyBpcyB1c2VkLiIpLApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3NlYXJjaC5oIGIvaW5jbHVk
ZS9ncnViL3NlYXJjaC5oCmluZGV4IGZmZDI0MTFjYS4uNDM4MTAzNzlmIDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvc2VhcmNoLmgKKysrIGIvaW5jbHVkZS9ncnViL3NlYXJjaC5oCkBAIC0zNSw1
ICszNSw4IEBAIHZvaWQgZ3J1Yl9zZWFyY2hfZnNfdXVpZCAoY29uc3QgY2hhciAqa2V5LCBjb25z
dCBjaGFyICp2YXIsCiB2b2lkIGdydWJfc2VhcmNoX2xhYmVsIChjb25zdCBjaGFyICprZXksIGNv
bnN0IGNoYXIgKnZhciwKIAkJCWVudW0gc2VhcmNoX2ZsYWdzIGZsYWdzLAogCQkJY2hhciAqKmhp
bnRzLCB1bnNpZ25lZCBuaGludHMpOwordm9pZCBncnViX3NlYXJjaF9wYXJ0X3V1aWQgKGNvbnN0
IGNoYXIgKmtleSwgY29uc3QgY2hhciAqdmFyLAorCQkJICAgIGVudW0gc2VhcmNoX2ZsYWdzIGZs
YWdzLAorCQkJICAgIGNoYXIgKipoaW50cywgdW5zaWduZWQgbmhpbnRzKTsKIAogI2VuZGlmCi0t
IAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
