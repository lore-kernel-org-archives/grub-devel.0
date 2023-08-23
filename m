Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD4D9EE49B5
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 12:10:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYmh1-0005zH-Go; Wed, 23 Aug 2023 08:10:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYmgt-0005wj-UO
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:10:28 -0400
Received: from mail-db8eur05on2127.outbound.protection.outlook.com
 ([40.107.20.127] helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYmgr-0006MQ-8X
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:10:27 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=O6+6be2fHrGA5UPUPw5X7VJh3p+kgAGXeX7pt8KRPeYaE0+ZbQawSXr1b5v0Q3IVBg66465rI9vWXMku/fOwpAbe+3rZhEFoIm/OOmi3ggUZBMWYjzuFmVI/jy01l45QFKEI3ueo2N+m2sFnAX9pPgDAqGsSoqvgSysUwb2OMXc3Qoufqn3+Tqrb7AD+EcDXzVh+QjJjk3x+ZVH/Q64+ud14FWNHPMhP8H9BYO86qoyoFB57vGzcNjLlb3TRND4r7gv5ZwipKSpsSqdIbOw5cz1/AnliNJAECKQwXx0cvjQsbjmveyvMP4C7HNfgvwSyFuN//fflMJGoW+y/S2FEEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v6lDsKwCdYU5M1lGI7EgeRsPa9jslchWQVxTUfSHcbE=;
 b=oXpwlHZqaYCXipKEVVGl3BPlkZPGnbLxmyLVqnpkfrhjqunIKgKzhgXax8+IBKQ1JAOB7qIP92epDl6DTcAZWMYuhA0UQVB8QVlonXR81YKD8Ib/i7vxJ38Fnh40xoz8YJgnQXvl28w8Ug/WBY/gCYTOFvqNswy6T8gdx8vBU4rPRHjICql3kp2+EHTFXokCk9E55vUnjx9/qo4qbA69s3di93GelfY57HUNQF5Z7J/RoCAtbeBS3VWtKSVxdJk/u3xg17JxlQYRaviG6UqY+9qHMRi5XJcTiOgb0meIB0fgcOkEZpVIrbgyZHFrG0qgK2cdItZ2K0zAYcYRKLSZDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v6lDsKwCdYU5M1lGI7EgeRsPa9jslchWQVxTUfSHcbE=;
 b=vvHS+FM8ZBH/SljBwpW3PXApm3LirgsTwQqVinqbpH3DwJj5DI3//4Vj+VjCS+HWWdbj4VSqMQCFHOxkdBBGtGRu+psAOZELspcPw+5joiJtuaxeeb9dihOkRT3JuZZ8GHizVNL6g/Piu7FEkGEUSlF5tDy52m/4zvkDg7Yal48=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by AM9PR10MB4103.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1cd::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.26; Wed, 23 Aug
 2023 12:10:19 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Wed, 23 Aug 2023
 12:10:19 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: "development@efficientek.com" <development@efficientek.com>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: Re: [PATCH v5 06/16] include/grub/charset.h: Enhance
 grub_utf16_to_utf8()
Thread-Topic: [PATCH v5 06/16] include/grub/charset.h: Enhance
 grub_utf16_to_utf8()
Thread-Index: AQHZ1UEjqQaALtv9/Uq7+ext7oP9KK/23B0AgADu8YA=
Date: Wed, 23 Aug 2023 12:10:19 +0000
Message-ID: <8bc00b4ee0846afa7859a789c6e1c21088ff9218.camel@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-7-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JNGhFrcdifkNy86GQ4gh-6bWhjP0dTHWLW40VhZ2kmTmw@mail.gmail.com>
In-Reply-To: <CAEaD8JNGhFrcdifkNy86GQ4gh-6bWhjP0dTHWLW40VhZ2kmTmw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|AM9PR10MB4103:EE_
x-ms-office365-filtering-correlation-id: 8b05f249-b654-42d1-2e67-08dba3d1eb6e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: RPnd2qOfQXOsGw4FBbwrYosfsKF4MabdEHjAArLRWBUicJYClOHhzBZJ8lHpoQwAe5yk0O6e/5yUxZfKS44Qqr/S1/p5CH9yEvFtcqpyKv4oYIFaJQvBcMlMMhe3JmKL4Tt/Xk7xpuu+wQ3GA96ryCJYvFg/Z93J+o2549LHMZHzGYVBnKNvF95Yrvx42gV7A5OvsYakDS5AlgiGtPJ3xNNmhB2mLXgKvQ98exMnrMRPkF34+gPUxcBkt7niqv1lAGHoLUydBbDrU27v30C51ERkPhE/xH8qmjiez3Byj39jzzXcUl+NHV1giDNAwrNU+aEYNO0ItZKa9eDjrSBDoeZDZIvKBISsFJ/Kb6yafhspszposQUvjO1GsxJw0gGC6kamu/P928lTNOLkG3t9lOaPb5LTKPxXoLFmLEcyRAQeICuS3XVVbYe+ks+ViOUmifnGm9pHMKo5N4SaaXbcLY095s4l9GykyApPTFYPmLf+L5MkMNTNs2KQEytgZwypOHQZ7VsBHAWn2fJ6IQkI6yqUjFxgZzlF7Mxo9jipnlp97rrY4wLTSF0pG783+aJA/7A0a1haYoLY2iopS0Eb0K+ma8aEh/n5DMg0U8ReXgo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(396003)(366004)(346002)(136003)(39830400003)(376002)(451199024)(186009)(1800799009)(36756003)(478600001)(966005)(86362001)(44832011)(66946007)(6486002)(66446008)(6506007)(66476007)(66556008)(316002)(71200400001)(64756008)(6916009)(54906003)(76116006)(91956017)(41300700001)(6512007)(38100700002)(8676002)(38070700005)(4326008)(8936002)(122000001)(5660300002)(26005)(2616005)(83380400001)(2906002);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cnJubkc5Y1FjakQ2WlhoaFBmL2dIWlNKRzJZTThOd2lMVDRwM2VGRURzY1c2?=
 =?utf-8?B?UllaWlFTM3B6U3IyWjl3bHNPcHl3c29WR21CVHVVc1F0ZkQ4QVlhZFMzTjM4?=
 =?utf-8?B?WEcrS09nSVQ4YVhjNmhkM1ZtcitvcG11bVoreDEvWG5OS3hBY1J6QXZtMDBY?=
 =?utf-8?B?bGNzSUlMVTFYYytObVZkSXBCNUtRWU9Fa0RhRHZhRndKL0V0dnFnZlJycE1S?=
 =?utf-8?B?STM0VDE3K0FibGRzZjNCZlJwRWJDNWdYeVV1ZTAvWUw3Mm52bXJzbDEyVzQr?=
 =?utf-8?B?NjE1U3VtLzZqam1zbFF0b3JkZHhDQkRnOE5UWDV1cmJGSExZOUxvM2N2YTFP?=
 =?utf-8?B?eG9IOHZjSFdsazJJQk4yRWpFWit0bHd1bFdXcStzNVhCK0lhT0pzclFBMXp6?=
 =?utf-8?B?NW82RkJ3RThVWUxDVm9ZR1J6YTJjRXREVC8rT3hUdExHdkl4Y1ZkRFo4K21F?=
 =?utf-8?B?T09WTkU1dGJleG1scnJ0aExUaDRIWGwrcjN6K1hQbE14OSs1SVh1U2c5bTRQ?=
 =?utf-8?B?UllPNkNQQ3VxM0tRcHhSUUIrUFhWZHNZaEp5YldIa0llajc5aEZIcTk5WTZM?=
 =?utf-8?B?ZUNBUjNrSXAySFFDM1U0M3hzSVBlbVovWERySDBUM0RrZjZlR2x4U0NTMHVI?=
 =?utf-8?B?RDdXZVAxbzBkR2NJMTJtUTdXVEFTaDFDK0NzTDBvWnE5L1NtRDFSQVNUUGhU?=
 =?utf-8?B?cFErbVVxa095U0hnMlpSUkFiMkdTL2JEVktoR2V5L3htanlKcEh1WXhIWVZB?=
 =?utf-8?B?c1hCcFVTSS90S0g4aHZPekwrU0VBTVlWSm5KU2tmd2lVcFVXc0d4T3ZtdDlZ?=
 =?utf-8?B?T0JNVlprTTVyZmFBMEF4SkxtT2MrSk1qMlVGNC9CbWFsV3c5V1d6bG1QZUMw?=
 =?utf-8?B?dXNmM0ZLV0x3MGhyV0RkelY5TUE5bW9GUnBoV1NIVERVdFJHSU1EQWZ2ZHM0?=
 =?utf-8?B?SzdtcXR4T3ArUzNla0dhWXNwT3UvWktReXZ3aEJMQkZLaTJQa3VVeStpdGUv?=
 =?utf-8?B?bzV3ekRYdGhxOEdFb1dZTDJNNUZLM3VORXBSNEltRmRpeTJKV0IxQ1pFTFQ5?=
 =?utf-8?B?dUR5R21mMnpQZTNuVnRPQnV5c3pEcy9YS05wbUlSSHdnZHljOWU4emN2Tjhl?=
 =?utf-8?B?c21IcVh6S2thRnM1VHhJbktXVmZVU3dsRWlhV3lFZTh1b05Mb29TUnZteVFl?=
 =?utf-8?B?bkpuT3UwcWJhdWNxV09YVFdVZVRaajEvdkliejV1RFRuYlhoaVF6TVA4ZTNq?=
 =?utf-8?B?NGZsM29zcUo1UmNFZ2pSMXBGclhFL01yMXgxMTdaRVdFdFdBRWM1VGxpY1g3?=
 =?utf-8?B?TjJLalpwSW1RK1RTeTZhMFRBdEhJQS8wZ1lScXZTOVN4b3E4WUs0anZ6QnJ2?=
 =?utf-8?B?dU03QU03em9reXYyMjBTNFZsUlhHY05jbTN5RmJFazZ3WWczaGdSV0hvd1VR?=
 =?utf-8?B?WVNPbDhJMVVJZjNRL3BQTDFIWWZObXdqSk53TEVlSkV3Qmd1UGhmVnVTalZJ?=
 =?utf-8?B?WElXRW5FamFSaFU5bUZ1ZlVVVkJkK0lFZFlHVFRzZ2lPdWlxS1VqVFoyeUhM?=
 =?utf-8?B?WFlCWkNEZzFiMTFiTjQrRm1nTkJ3MVl1YStDVXFKbUJiRW1OOE8zS1BzcWx6?=
 =?utf-8?B?WDNKb1FuRVR2VE4zd0NiKzlBL3V6c0JUTmpybGtiL2IyU2tqTzVmTkRrUzZk?=
 =?utf-8?B?SUJjeVc1SG96VWFmSy9kajBxbUs5VXQzbFZSS1lHTXk3MVJudXBhcXQ2OUVG?=
 =?utf-8?B?RmVxZ0pWak5aRjM1TGZEMXdHSjlYV25MdFVJV2FUaXlVNG5FQm5jRnB0Zmhj?=
 =?utf-8?B?UGQ5V1B6OXM3TXNhOXFRaFp1SmtUcm1SVExzT3NFd1oyTy95amlhWG1nbUZt?=
 =?utf-8?B?cmNuYVF0Zlcwam9IblNzR3BBbGI4MDhmNnZCMXQ0eDJPSWFCN0UycUlQQ3RP?=
 =?utf-8?B?VjBoN1NkbWpEazVzeG5ObkFPSVNMQ0U3QzlNelpyOEhYblhCTEJrWERTQ01X?=
 =?utf-8?B?OHJBTVdoNGtUNjIxWmYzZFJoSlhJODZHeEpQUzV5RVJpamhvRGorVXRRUVlO?=
 =?utf-8?B?OU9uR0JYYklyeDN3RG5lRnlScHE2UjFKTm9YMzYwRHlvc0JQbnMxQnoyK1Zw?=
 =?utf-8?B?LzduZldIZ0N0ZUJOWTJhNDFPOWluTFR5L0VjbTJXbC9JbktiOGd5eXFKejVO?=
 =?utf-8?Q?WgTx3+3hvseXKXjyuha8HQw=3D?=
Content-ID: <B17B2DF1C0940744BC38CB76F870AAA1@EURPRD10.PROD.OUTLOOK.COM>
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b05f249-b654-42d1-2e67-08dba3d1eb6e
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Aug 2023 12:10:19.5836 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8JLrR18uaWfQFawZL6bjvCqfoSF+Ay7Csgbx+702Oit1wMsX43qHvUrZ5eukb3V6ZsYsr6FP4/sUCHEI5Bpt6qw3nAYQw151p8TWk2JyZps=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR10MB4103
Received-SPF: pass client-ip=40.107.20.127;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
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

SGkgVmxhZGltaXIsDQoNCk9uIFR1ZSwgMjAyMy0wOC0yMiBhdCAyMzo1NSArMDIwMCwgVmxhZGlt
aXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6DQo+IA0KPiA+IA0KPiA+IA0KPiA+IGRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvY2hhcnNldC5oIGIvaW5jbHVkZS9ncnViL2NoYXJzZXQuaA0K
PiA+IGluZGV4IDMxYTNiNTJkZC4uNjM1ZDZkZjllIDEwMDY0NA0KPiA+IC0tLSBhL2luY2x1ZGUv
Z3J1Yi9jaGFyc2V0LmgNCj4gPiArKysgYi9pbmNsdWRlL2dydWIvY2hhcnNldC5oDQo+ID4gQEAg
LTQ5LDYgKzQ5LDEzIEBADQo+ID4gwqAjZGVmaW5lIEdSVUJfVVRGMTZfTE9XRVJfU1VSUk9HQVRF
KGNvZGUpIFwNCj4gPiDCoCDCoCgweERDMDAgfCAoKChjb2RlKSAtIEdSVUJfVUNTMl9MSU1JVCkg
JiAweDNmZikpDQo+ID4gDQo+ID4gK3R5cGVkZWYgZW51bSBncnViX3V0ZjE2X3R5cGUNCj4gPiAr
wqAgew0KPiA+ICvCoCDCoCBVVEYxNl9DUFXCoCDCoCDCoCDCoCDCoCA9IDAsDQo+ID4gK8KgIMKg
IFVURjE2X0xFwqAgwqAgwqAgwqAgwqAgwqA9IDEsDQo+ID4gK8KgIMKgIFVURjE2X0JFwqAgwqAg
wqAgwqAgwqAgwqA9IDIsDQo+ID4gK8KgIH0gZ3J1Yl91dGYxNl90eXBlX3Q7DQo+ID4gKw0KPiAN
Cj4gQXMgYW4gYWx0ZXJuYXRpdmUgVVRGMTZfQ1BVIGNhbiBiZSBhbiBhbGlhcyB0byBjdXJyZW50
IFVURjE2XypFLiBBbHNvDQo+IHRoaXMgbmVlZHMgR1JVQl8gcHJlZml4Lg0KDQpUaGlzIHdvdWxk
IGJlIG1hY2hpbmUgc3BlY2lmaWMgYWxpYXMgYW5kIHdvdWxkIHNpZ25pZmljYW50bHkgY29tcGxp
Y2F0ZQ0KdGhlIGNvZGUgd2l0aCAjaWYtcy4gQ3VycmVudCBzb2x1dGlvbiBpcyBzaW1wbGUgYW5k
IGVhc3kgdG8gcmVhZCwgc28NCmV2ZXJ5b25lIHVuZGVyc3RhbmRzIHRoYXQgVVRGMTZfQ1BVIG1l
YW5zIHRvIHJlYWQgMTYtYml0IGNoYXJhY3RlciBhcw0KaXQgaXMgd2l0aG91dCBjb252ZXJzaW9u
LiBZb3VyIHN1Z2dlc3Rpb24gd291bGQganVzdCBhZGQgc29tZSBtb3JlDQpsaW5lcyBvZiBjb2Rl
IGluIHRoaXMgcGFydGljdWxhciBwbGFjZSB3aXRoIG5vIGJlbmVmaXQgaW4gb3RoZXIgcGxhY2Vz
Lg0KDQpHUlVCXyBwcmVmaXggaXMgbmVlZGVkIGluZGVlZCwgdGhhbmsgeW91Lg0KDQoNCj4gPiDC
oC8qIFByb2Nlc3Mgb25lIGNoYXJhY3RlciBmcm9tIFVURjggc2VxdWVuY2UuDQo+ID4gwqAgwqAg
QXQgYmVnaW5uaW5nIHNldCAqY29kZSA9IDAsICpjb3VudCA9IDAuIFJldHVybnMgMCBvbiBmYWls
dXJlDQo+ID4gYW5kDQo+ID4gwqAgwqAgMSBvbiBzdWNjZXNzLiAqY291bnQgaG9sZHMgdGhlIG51
bWJlciBvZiB0cmFpbGluZyBieXRlcy7CoCAqLw0KPiA+IEBAIC0xOTgsMTMgKzIwNSwxOCBAQCBn
cnViX2dldGVuZCAoY29uc3QgY2hhciAqYmVnLCBjb25zdCBjaGFyDQo+ID4gKmVuZCkNCj4gPiDC
oC8qIENvbnZlcnQgVVRGLTE2IHRvIFVURi04LsKgICovDQo+ID4gwqBzdGF0aWMgaW5saW5lIGdy
dWJfdWludDhfdCAqDQo+ID4gwqBncnViX3V0ZjE2X3RvX3V0ZjggKGdydWJfdWludDhfdCAqZGVz
dCwgY29uc3QgZ3J1Yl91aW50MTZfdCAqc3JjLA0KPiA+IC3CoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoGdydWJfc2l6ZV90IHNpemUpDQo+ID4gK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgZ3J1Yl9zaXplX3Qgc2l6ZSwgZ3J1Yl91dGYxNl90eXBlX3QgdHlwZSkNCj4gPiDCoHsNCj4g
PiDCoCDCoGdydWJfdWludDMyX3QgY29kZV9oaWdoID0gMDsNCj4gPiANCj4gPiDCoCDCoHdoaWxl
IChzaXplLS0pDQo+ID4gwqAgwqAgwqB7DQo+ID4gLcKgIMKgIMKgIGdydWJfdWludDMyX3QgY29k
ZSA9ICpzcmMrKzsNCj4gPiArwqAgwqAgwqAgZ3J1Yl91aW50MzJfdCBjb2RlID0gZ3J1Yl9nZXRf
dW5hbGlnbmVkMTYgKHNyYyk7DQo+ID4gK8KgIMKgIMKgIHNyYysrOw0KPiA+ICvCoCDCoCDCoCBp
ZiAodHlwZSA9PSBVVEYxNl9MRSkNCj4gPiArwqAgwqAgwqAgwqBjb2RlID0gZ3J1Yl9sZV90b19j
cHUxNiAoY29kZSk7DQo+ID4gK8KgIMKgIMKgIGVsc2UgaWYgKHR5cGUgPT0gVVRGMTZfQkUpDQo+
ID4gK8KgIMKgIMKgIMKgY29kZSA9IGdydWJfYmVfdG9fY3B1MTYgKGNvZGUpOw0KPiA+IA0KPiA+
IMKgIMKgIMKgIMKgaWYgKGNvZGVfaGlnaCkNCj4gPiDCoCDCoCDCoCDCoCB7DQo+ID4gX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCj4gPiBHcnViLWRldmVs
IG1haWxpbmcgbGlzdA0KPiA+IEdydWItZGV2ZWxAZ251Lm9yZw0KPiA+IGh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwNCg0KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
