Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97B45C83F35
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 17:32:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qblWu-0004Wy-1e; Thu, 31 Aug 2023 13:32:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qblWo-0004WV-31
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:32:24 -0400
Received: from mail-am0eur02on2111.outbound.protection.outlook.com
 ([40.107.247.111] helo=EUR02-AM0-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qblWk-0003l5-GX
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:32:20 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dx2rCGT9aGFMZH5tJfSWPVdlCOy8merqUp9zqNWRjX6+EBRVIIu9jlitfKbBS81P8rvPgIc6qlBUwO7nYDd+5WuKOz42l1U7eDYF6qX6xauc1u1AUvGhRyPP+G/QFaOWLam6n+eESAGxkldxI3VLpMgl9vjUDn3PNnBL1rQ3/g0+ibsQApKeiE1O7am0OB9WZOVDvgPsLrmTbk0nrq1LTsc3qzNT0ZfFWET4vXVWV5n5LrEHke6PO2ppxCEbAlHkVbfDWMR3cv5aea7bCGWe+b01RqvGR4MwAFNQOqGyJ9smHDbgNBSv1h4XyMsH+zB6tbmdJT5VVOpsU9FUKUixrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dtQDlffsDptfsFim/cblcWEtefjehK9p1t6akr6qHOw=;
 b=PzKfdyQbSHttBXavHInRzdzrLucI6mO3uKUCP2qYBmvI0dsaqcmf+IZ38QQBcvqY7FC+YTJ4sNKXymMG4dST8XFZcMGtWGk/dDy6TRz45/hNbDcV+H9zz7r5GGeWJJWlEV4U7nFRLGc3UJKo6g+h6gWQhh0ERFN3ZCmFwezDTNAKqRcloRJ+F9ytK3pN+6fVNDNwh+qQJwfQ5FJKwHcg7hNnRFLhL9SdlQGhJ3jVsS2YPrU+DgqjZUuNQdrO9jAZm3lfFYisf2WOf5NZcfHBlvyo4N8KuMT/xBjIf14R5eVuZkx68isVeBOzI2MK/dAwd3DGw0i7YB74dTiRX4FwTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dtQDlffsDptfsFim/cblcWEtefjehK9p1t6akr6qHOw=;
 b=k9MOVprrlHjufpe4iHLonRazwgnTwHIjfqI9cEkj9TAdOIWvOi4CeGqAoD4cHxjVCXG/ptRUHtdwLWFna0+r/4aar3nKjAyz8hv76mxt7F0xjcjltHTiPHhHeEWMRPdOP9ZHh0XYufVvty9HBpfg8Lrr0mP/1DEcAROYdAD6R0k=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by AS8PR10MB6892.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b2::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6745.20; Thu, 31 Aug
 2023 17:32:14 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.027; Thu, 31 Aug 2023
 17:32:14 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "dkiper@net-space.pl"
 <dkiper@net-space.pl>
CC: "development@efficientek.com" <development@efficientek.com>
Subject: Re: [PATCH v5 04/16] include/grub/misc.h: Fix edge case in
 grub_uuidcasecmp()
Thread-Topic: [PATCH v5 04/16] include/grub/misc.h: Fix edge case in
 grub_uuidcasecmp()
Thread-Index: AQHZ1UEjc5ougbmYYU+7ZTBpTQaZvrAEsUmAgAAGXIA=
Date: Thu, 31 Aug 2023 17:32:14 +0000
Message-ID: <523d3d31cc476529b5dea35bc9ca30202b6273c0.camel@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-5-vitaly.kuzmichev@rtsoft.de>
 <20230831170927.y4ov5v472kpjpo2q@tomti.i.net-space.pl>
In-Reply-To: <20230831170927.y4ov5v472kpjpo2q@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|AS8PR10MB6892:EE_
x-ms-office365-filtering-correlation-id: 92458339-541f-463b-688a-08dbaa48374b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: VoQfgXhC+YChL4T5EbUyHICO/hEsQfKnSqP3GdvkQDMAp3gm5fvymv7923tZlIkaeIbuBtmQk6HD9o910zxqd2JkE5xvJGwbyDwCCRMEn+v0mEQQ28xbf+XTatuqkKbDieU/hmSTwQ52uvu6GziwGsFKEM06DeIcpHK2eoQkfs3+DdPNvdnVXAtU8ZdPxi3VzIDOODbvO9Tlb6RT7Xs4oIPQLYGoHdd7vomNpwJgkXtJO6oVk9lyKtO4Nq+nLzOuVIdi2q7E7RER90p/10JjtZ2txCr2Q8JT/ZEn4dJWUElLOWdsfD6P5fGnD6hCj4/MShxRC8PXDLggckAkBPtcYvkHbU3QFX6+a2vcEHf7oFG0RfY6F/TUDg5p2fRYS0uq/aYcu7nRkcCRRdlikDeDCJLO4e7Ej0eH+62q5qdydPkIx1PiSMd7TmxxO/UWPegwLczdd1B9yNjQ0aSnf4XuZ+zhszbWkh22Zm86RvsPepkys1mrjuivdWl8oxVqGtP99kkCqMVbJH8gPnKEI1xKiMMJch+XbuSM3ZeXTZoBSxOmubjgJBYU6asd03ngj7MA46HI1DHEYBLpm4HjmuwmGWOFV/ozB5nmUeatGEJ/0RI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(376002)(136003)(396003)(346002)(1800799009)(451199024)(186009)(66556008)(6486002)(71200400001)(6512007)(6506007)(8936002)(76116006)(66946007)(36756003)(86362001)(38070700005)(38100700002)(122000001)(2616005)(26005)(966005)(83380400001)(478600001)(110136005)(4326008)(5660300002)(8676002)(44832011)(2906002)(66476007)(66446008)(41300700001)(316002)(64756008)(91956017);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?amt4UFhVL3RpeVVFcWUwbHA1Lys1OWhlNU8zQ2MyQXBmbENwZXdRZXNQTTQ1?=
 =?utf-8?B?dTNPVjQ3bXQ2dHVFMk5zZk9jUzI1YW1LYjQ4WUZTbHhHTWRYbXo5VU11Vmhz?=
 =?utf-8?B?cXBHQ2JpTlRpaWIybDNNM0E1TUh2RklhTXhzUzNaK0syWkc0dUkzM29YUGN0?=
 =?utf-8?B?TFd5MTBwNTZDVGZGNmswckx1ZklxT2puaEJ1cDVNUFc5MjUxOGV1clFHZ2ZI?=
 =?utf-8?B?SE4yWmdYNHo3WWNkZW12b0tZcTU4OGNTRlFwQ3BtWXhOR0l0M0YrYStlaGVZ?=
 =?utf-8?B?RFJDMXlTYUpXMmpZL056dzc1SXdJcHRGaXJSNEdpSGxtTmtYSkVBemFmY21E?=
 =?utf-8?B?dXpiaFVCZFp5MFVYbU41WjlzOHcyKzlVTG9OZGozODltSXNKVm5RYnp3aFdp?=
 =?utf-8?B?K0VvL1drUDR1eng3NzBwbDZxZjJnbm9zdnVQaE9JS1dpaGh6MG85R2pJbWZj?=
 =?utf-8?B?Znc4NFFjRVc0RzI3Vmg3SmpTeEQwTXh0b3FpWmU5VDQ4Vng3YnpMZFVPRTU3?=
 =?utf-8?B?Q2ViSjRJbDJwQUdzVDZCSC9ZS2FSSGpxVmtYZzBtemdsLzB6blU3Vm5TSWh2?=
 =?utf-8?B?SXVPQ0JMMFVwc2lPK0RnU3MzWFN2Y2ZpMy9EcEZwTkVzMXprZThjNm0yS2tC?=
 =?utf-8?B?K1BZTGN6Ykl6ZHlLZ0FJdXJvMWtLL0w5NGlJeDJ6cUp4YmE4ZUxTVWNGejFS?=
 =?utf-8?B?VjIxVGpHaXdDSFNLUGNWNk9vVVE3d3JFYzU3elNyZzVUZWhNQm9jRFVaYTZh?=
 =?utf-8?B?cVN5UXQ3a1ZkeUxxSXBFQ0VkbG50QVk4SW5MVnpIOGlYNGJZam9RMVJCUzA5?=
 =?utf-8?B?VFIrTTE0ekZSTHJEclBLNENxbHZMaUszN044OUJQWkdTNE0rM2U3RTQrVTlz?=
 =?utf-8?B?ODZ3OVMrY1N5TWVtWWxFUkFJaHY1QTFFNXhqc3F2Y3dPY3BxOVJ5eVpxL3RN?=
 =?utf-8?B?Q0VhSC9OMXh2c3VTV1JzeHF4cXd2UzQybTFQMllNc0RobXBnNU83RWVJQm0w?=
 =?utf-8?B?aGdyVGY5Zk14eHlXb1lodTVpQ2xoaEw5ZWVNQjg5Mmt4dXJ6bS9HcFB0alAw?=
 =?utf-8?B?dDhjMFhEYTJlQXhuMXZWQnBCOGdXbExNRiswc1BrZFpTaXdmUjZaKzd4cUtT?=
 =?utf-8?B?NVZaNDVlTWw1M3pKcjl0bTJ5Q0prZFJUeSs1Mnl2Q3lxRXpHTit5UlBmQ1N3?=
 =?utf-8?B?NzZqKzZWMC9ISTY4RVMrK28xbVozTUpTN2N5UlpzSXJDN296dkI3RnhjaVMy?=
 =?utf-8?B?RDlMS1NFM2c4Q3Vpd09JUGY0KzdtQXNkeHRoYmxoTFNLZ0lpbUNtRmM1Y2RZ?=
 =?utf-8?B?U3RKZExTUWN0OHNyNGZOVUREbXlDK283dng2NHNYMzIvQkZBV2NIY3ZSeVFI?=
 =?utf-8?B?Yi9Ob0JIZENSbzZMY1M0dEJVWXBkVWJwVU5EaUloY0Q3a3BXZW84S0ZJTngv?=
 =?utf-8?B?ZTJCYlpOeUFDNVFpS2YyU3dWNWtZQ09DUGlTME9Xc3plVmlOQ3RtdmtucVFT?=
 =?utf-8?B?ZWszSE5ZVXRjbk43YkVEQnFIZXd3YzlNOWlTYk02ZE1sNFdHUGc5OHg1c0tG?=
 =?utf-8?B?OUx3ZFBEdlIrWVpBUVQwMWc0Qjc3eThubkVaQmdXY0o5aXNjenBIcWE2OVQ1?=
 =?utf-8?B?OVBlVFBMbkJOYk9EaE5QNmpqNWNLWndwN0pHMjFEbFhsN2pQWFArQUVlREJD?=
 =?utf-8?B?K005TVJFeVU3S0x1Y04yV21ZV0hVQTRaUmNMejBPbmt1c2lsTmFQa2F3Y3d6?=
 =?utf-8?B?SjlZeit3NHdFRXR5dG44dGZtSE42UFBPclBJbTBiSUoyWGhWMDc2bXhLRjhh?=
 =?utf-8?B?ZWhVTWdVZ28rYjY3SWp6QytQRitDeWJybGp5WkpIYzNWOWtNK0x5M280eHBW?=
 =?utf-8?B?anRMMUc0dkUxbmZUdlQwU2pNRVJESlR4aGVrMHNIa0xjR3Q0RU5LckFGV2p0?=
 =?utf-8?B?NU1KaGlNRmhoUTd6dzN2c1FXL00xMDlJRUNVSkNBb1Y2dWk5dHI3djBvS2hN?=
 =?utf-8?B?WDZvNXBuQ1BLTktWRC85bkFXbFhET2E5c2NEamN6cU9taDh0YzFNUnVSOCtB?=
 =?utf-8?B?MmYyMkVhTHNhZ1V2ZHBGbWFKVWlMNlNDTGUwMHlqUGl0cWZPQThjcWUyV3R1?=
 =?utf-8?B?SG5RMmw3UzVUM2xoOWdyRVFLYnBvZjdYdi9uUlBIRVJPakozNUFFZkpDcm9y?=
 =?utf-8?B?Y1E9PQ==?=
Content-ID: <B45231315F37BE478B3B43FCB7720CB2@EURPRD10.PROD.OUTLOOK.COM>
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 92458339-541f-463b-688a-08dbaa48374b
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Aug 2023 17:32:14.5065 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F7Jynk2jI+KRoO9D+cMXlUZBUuG5C2m5NcHSmpHOrW/m2/oOoGUsFm4Oz4mG+4m565DsOW/sSxduDq3vSsxB+aXZXKxfOXbzEeOJyQ11C6k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6892
Received-SPF: pass client-ip=40.107.247.111;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR02-AM0-obe.outbound.protection.outlook.com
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

SGkgRGFuaWVsLA0KDQpPbiBUaHUsIDIwMjMtMDgtMzEgYXQgMTk6MDkgKzAyMDAsIERhbmllbCBL
aXBlciB3cm90ZToNCj4gT24gVHVlLCBBdWcgMjIsIDIwMjMgYXQgMTE6Mzk6MTJQTSArMDIwMCwg
Vml0YWx5IEt1em1pY2hldiB3cm90ZToNCj4gPiBGaXggY29tcGFyaXNvbiBvZiB0d28gaWRlbnRp
Y2FsIFVVSUQgc3RyaW5ncyBlbmRpbmcgd2l0aCBkYXNoICctJy4NCj4gPiANCj4gPiBJbiB0aGlz
IGNhc2UgZ3J1Yl91dWlkY2FzZWNtcCgpIHBhc3NlcyB0aHJvdWdoIHRoZSBudWxsIHRlcm1pbmF0
b3JzDQo+ID4gYW5kIGFjdHVhbCByZXN1bHQgZGVwZW5kcyBvbiB3aGF0ZXZlciBnYXJiYWdlIGZv
bGxvd3MgdGhlbS4NCj4gPiANCj4gPiBTbyBicmVhayBpbW1lZGlhdGVseSB3aGVuIGl0IHJlYWNo
ZXMgdGhlIGVuZCBpbiBhbnkgb2YgdGhlIHN0cmluZ3MNCj4gPiBhZnRlciBhIGRhc2ggY2hhcmFj
dGVyICctJy4NCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBWaXRhbHkgS3V6bWljaGV2IDx2aXRh
bHkua3V6bWljaGV2QHJ0c29mdC5kZT4NCj4gPiAtLS0NCj4gPiDCoGluY2x1ZGUvZ3J1Yi9taXNj
LmggfCAzICsrLQ0KPiA+IMKgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQ0KPiA+IA0KPiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbWlzYy5oIGIvaW5j
bHVkZS9ncnViL21pc2MuaA0KPiA+IGluZGV4IDFiMzVhMTY3Zi4uMTJmYWRlNWRlIDEwMDY0NA0K
PiA+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9taXNjLmgNCj4gPiArKysgYi9pbmNsdWRlL2dydWIvbWlz
Yy5oDQo+ID4gQEAgLTI2NCw3ICsyNjQsOCBAQCBncnViX3V1aWRjYXNlY21wIChjb25zdCBjaGFy
ICp1dWlkMSwgY29uc3QgY2hhcg0KPiA+ICp1dWlkMiwgZ3J1Yl9zaXplX3QgbikNCj4gPiDCoMKg
wqDCoMKgwqAgd2hpbGUgKCctJyA9PSAqdXVpZDIpDQo+ID4gwqDCoMKgwqDCoMKgwqDCoCArK3V1
aWQyOw0KPiA+IA0KPiA+IC3CoMKgwqDCoMKgIGlmIChncnViX3RvbG93ZXIgKChncnViX3VpbnQ4
X3QpICp1dWlkMSkgIT0gZ3J1Yl90b2xvd2VyDQo+ID4gKChncnViX3VpbnQ4X3QpICp1dWlkMikp
DQo+ID4gK8KgwqDCoMKgwqAgaWYgKCEqdXVpZDEgfHwgISp1dWlkMiB8fA0KPiANCj4gSSBwcmVm
ZXINCj4gDQo+IMKgIGlmICgqdXVpZDEgIT0gJ1wwJyB8fCAqdXVpZDIgIT0gJ1wwJyB8fCAuLi4N
Cj4gDQo+IC4uLiBpZiBpdCBpcyB3aGF0IHlvdSBtZWFudC4uLg0KDQpUaGFuayB5b3UgZm9yIHJl
dmlldy4NCg0KQWN0dWFsbHksIEkgbWVhbnQgZXF1YWxpdHkgdG8gbnVsbCB0ZXJtaW5hdG9yOg0K
ICBpZiAoKnV1aWQxID09ICdcMCcgfHwgKnV1aWQyID09ICdcMCcgfHwgLi4uDQoNCkl0IHNob3Vs
ZCBleGl0IHRoZSBsb29wIHdoZW4gaXQgZmluZHMgb25lLg0KDQpJbiB0aGUgc2FtZSBmdW5jdGlv
biB3ZSBoYXZlIGFsc28gYSBsb29wIHdpdGggc2ltaWxhciBjb25kaXRpb24gd2l0aG91dA0KY29t
cGFyaXNvbiBvcGVyYXRvciBhcyB3ZWxsOg0KDQogIHdoaWxlICgqdXVpZDEgJiYgKnV1aWQyICYm
IC0tbikNCg0KQW5kIGFsc286DQogIHdoaWxlICgnLScgPT0gKnV1aWQyKQ0KDQpJZiBJIGNoYW5n
ZSBteSAnaWYnIHRvIHRoZSB2YXJpYW50IHRoYXQgeW91IHN1Z2dlc3QsIHRoaXMgd291bGQgYmUg
YQ0KbWl4IG9mIHRocmVlIGRpZmZlcmVudCBjb2Rpbmcgc3R5bGVzIGluIHRoZSBzYW1lIGZ1bmN0
aW9uLg0KDQpTaG91bGQgSSBmaXggdGhlbSBhbGwgdG8gbWF0Y2ggeW91ciB0YXN0ZT8NCg0KDQpX
aXRoIEJlc3QgUmVnYXJkcywNClZpdGFseS4NCg0KDQoNCj4gDQo+IElmIHlvdSBhcmUgT0sgd2l0
aCB0aGF0IGNoYW5nZSB5b3UgZ2V0IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXINCj4gPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPi4uLg0KPiANCj4gPiArwqDCoMKgwqDCoMKgwqDCoCBncnViX3Rv
bG93ZXIgKChncnViX3VpbnQ4X3QpICp1dWlkMSkgIT0gZ3J1Yl90b2xvd2VyDQo+ID4gKChncnVi
X3VpbnQ4X3QpICp1dWlkMikpDQo+ID4gwqDCoMKgwqDCoMKgwqDCoGJyZWFrOw0KPiANCj4gRGFu
aWVsDQo+IA0KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Xw0KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdA0KPiBHcnViLWRldmVsQGdudS5vcmcNCj4gaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbA0KDQpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
