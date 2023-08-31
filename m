Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 74AADC83F10
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 09:59:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbeS8-0004iX-Lg; Thu, 31 Aug 2023 05:59:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qbeS5-0004iL-UH
 for grub-devel@gnu.org; Thu, 31 Aug 2023 05:59:01 -0400
Received: from mail-db8eur05on2071e.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::71e]
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qbeS3-0002GA-5p
 for grub-devel@gnu.org; Thu, 31 Aug 2023 05:59:01 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QtTrqFau4oj7aUUxO9Wv4xgkaskXe7qArAZu8eDZ/S7eOpbGoYMJ5iCL5Wv02qrrhQrxZ0ThLCwvRomVXghglkUYFoSDDC8Iu3tT3tcpOsqe8SMIE4HIQEQ+1hucoi0smSP37QVnc17jRK3Kt3jACt1NqASGJSLmnNC0ZPx8lpKCR6hT2jGZVcxJl7uLCsR/xY4Zo1HstXzR/xCj3UOAKWkt6oF+8RMhNGSFar27ZS/rrZJ34bFvELADwxavN8olN7G18027OD0bDqvhQInTmFvXt128o3MX703E21Q0sbmczRMinEik0Fh9XU2TLsm0IraiQ2iJW4CmMDatJE9wIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uWLJ79kEX9ldhQbludkwaV+bYMuDsRu2ZBAhkNmMfEQ=;
 b=C8QF6VFHYC6GpROL19uD5RjVAJ3Q4u4tWEAqbmcQUjQKHpaYN+0v2eykSMWnzF1rxn8iUXHnVXo/NaoS2MCa5QdfZYjAA0wHhMHpjb++Qh3KJSiB/5hlxK2dFf6IkV9jFR/mvik29dypg/4gk+iv9/wa2tR7iYqF/bdMeicgtrTt2JGZssF0ZEBJqTOru0iGv1iwXmsXG0zugjOaFMd75YN/oYKQHhgAabckLDS8wZmbhYrV2GB8h4ESLp0FdN5aXFFGGhjP37GqYymwF1Pr5AA0+9GivAt5H65/XxWVjcVX+TgpXbKA0Oe6NnpIRimc4mBXepDoU42/8/2x+r8tdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uWLJ79kEX9ldhQbludkwaV+bYMuDsRu2ZBAhkNmMfEQ=;
 b=GRQdVV0IosFI21QUY4zTO6skdtXlQuGAcbFKuW29jJ5W6yp828lvKAbYv1HiiQtl7MRGbxU/oo6ApuUl4dnL6b6sGMMieKi6TFla4zG6PAGejRqZwPxGWLCOvCOyM7RR5kUah0riMNyx722CbTeQPmV/KA4JZMybSzbuCeOvTPU=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by AS4PR10MB6331.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:51f::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6745.20; Thu, 31 Aug
 2023 09:53:54 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.027; Thu, 31 Aug 2023
 09:53:54 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "dkiper@net-space.pl"
 <dkiper@net-space.pl>
CC: "daan.j.demeyer@gmail.com" <daan.j.demeyer@gmail.com>,
 "development@efficientek.com" <development@efficientek.com>
Subject: Re: [PATCH v5 00/16] Support searching by PARTUUID and PARTLABEL
Thread-Topic: [PATCH v5 00/16] Support searching by PARTUUID and PARTLABEL
Thread-Index: AQHZ1UEi6khT0Y02AUmz8nOgSJz4IrAC8W6AgAFGKYA=
Date: Thu, 31 Aug 2023 09:53:54 +0000
Message-ID: <7cd7e4bff91d926af64163fc2dc1eb72f1972480.camel@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230830142631.ccwslopiwcl4gjmb@tomti.i.net-space.pl>
In-Reply-To: <20230830142631.ccwslopiwcl4gjmb@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|AS4PR10MB6331:EE_
x-ms-office365-filtering-correlation-id: b5b3727f-dd83-4179-dbc2-08dbaa082fd3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: aLO/rEK8KMVKLXD7YyY1EoY48GptY7xERl101RFYKI2m5+LvFKtrKzuhriRFDYxVOksn1nqWNfKvX5AaAwEhrNtV7GN/DfL+wN8CcxrB7gf0xQDtbBkdpdnO04MPfSg8tcbgDh8HTy0TLlJZhyY2sHf+5b1DFfALcYt3Ox3fhgTjnoPYbrIjeVO+ZcVtns8oz2ZEgFitDmbJzw3J4MbRtRHL8hNU43jrIJAUpaNjsmtJonbynDriSjK1GOOFeCTWKVjWHsyDN0hhpsX1Pfazt7iFFNGwQkpheNUopd8j/S7okbQDMI9lWrP5A707+4ALDfFtVuxdPpVEr5L/nXJoC3EitFE0aSUZOeF2bkAGk3wK76C7mxDOgk+mGbWt4MhgxxfwI74HdAFjoPsiH1LCrxevSSDwcO7q0JU3FyuWhqHQRRj3KtWEJ1kKHNIxlrUV1Y158H4KKPx0DDGSslqLGlg12MdeadSWf4t68c+vUDtK6/bj58l0YgCS6CWb+adFOcx8dANojc/+2jsK4Ohh8oNNcEtU0w2d6Bix31sf3E3yhYfo/NIii0RVYPzBLDT360kTQqel14v8SEuyoC8vh0xTImaiFI532FTt0AU/33/cpybmjwJ0Xo5bgl4JjXKatUxXqKaW0iUnBk18cwLWMg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(136003)(366004)(39830400003)(346002)(396003)(1800799009)(186009)(451199024)(66899024)(66946007)(54906003)(316002)(76116006)(66446008)(64756008)(66476007)(66556008)(38100700002)(122000001)(91956017)(110136005)(966005)(478600001)(38070700005)(2906002)(41300700001)(5660300002)(86362001)(8936002)(8676002)(4326008)(83380400001)(44832011)(6512007)(26005)(6486002)(6506007)(71200400001)(36756003)(2616005);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZVVRZmVHZ0k0aEc3UHJMSEQwdUtCNW9HWmQ5WDFHbCtQQ3poYnNlODkwWlBi?=
 =?utf-8?B?eFc0ZnJOTzhSYUhIdmF6cmxoc3BsUGFid2h4bUFMdDJvS25qLzhKY3pvNVE4?=
 =?utf-8?B?NldQemxRSlV1QWFVTHJ4aHkyQU1WT2hpdTRrNXIwcjJJRG85OUtiRzdwd2JV?=
 =?utf-8?B?WG8rdDFabGpGdjNtU3VEMVRKL2ZNVDJEMXpzSTBRWDEvbGhtdVRwUEZFM29v?=
 =?utf-8?B?T05EZmFDVzg0dFJJajFEQ2ZpVCtwMjZENzYyLythU01WRmJZSHB3OC8zWEtS?=
 =?utf-8?B?d2JCZWdrMVFIY0hsYVZOcGlyTWJxRTViTFovR2p3MDMwelNodGtNdjBxa2ZF?=
 =?utf-8?B?VFQ1Y3U2RGlQSFVBK0wzazhTaVV1NTF4Q2hhV1FldHNnOGJHREp5S1Z6UllQ?=
 =?utf-8?B?Q3Q3VzhaTk1FWXdSajNCY2xZYmY0K05hZldkTG5MZUI0TFNKSnlBd0tCMzA2?=
 =?utf-8?B?YlVzdzU4a2NhakxlVWdUK292YjFOSjZVOW9pdGpvQndHd1VJN0F6Yi9tRkVF?=
 =?utf-8?B?NG1zdGJpcVN3aFhoSktjKy85dDNHNlpzaHFHRjlCM3ZXOVJJbWpPRmtMVnR3?=
 =?utf-8?B?QUo2MDBvYWRiNDlxSWExdnBFSFhnY29Ma1hEVkJ1bkw2TmNOVjFxeXg5ZGdk?=
 =?utf-8?B?ZStZaUM1dHlkU2R6ZE1jWGIwK1pCZmlMeDJEb0VyclJISUl0bS9qNDhnOVNa?=
 =?utf-8?B?UXJsNVRnYWRFYzY1WlJ4ek5xcXlBZDhscVFEbW1SZlRkVDlVREJUT3d1a3l2?=
 =?utf-8?B?VDlWQnAxaEZ5RUlzaEc0eU80WWlnRnB4WnBFN3FOMm5mMXMxQkZWNGxxTUtZ?=
 =?utf-8?B?dzVFenJrdnQra0tLdDRQekRndm1mMlNEWmVtR0orWWUvd2NkKzQxNzBiY25T?=
 =?utf-8?B?cVppeS9MVWVvTHd2WXNsQVZQWlhReFdHdnRCSTJwbFVXZXFWTnRKM2xUT2tG?=
 =?utf-8?B?dktaaUcxRGFyK0hkVC9Ybjh5bVRTQnNaRFJWbzRLNzZqdzlucDl6eGZPdUlF?=
 =?utf-8?B?bTZBcFByVVEzK2owM2VuZVdBMDI0ck1DNXc5OGRXN2xjaGQ5aXJrSXlHUnQw?=
 =?utf-8?B?dzZsdHVQZHFuTy9INEtiNWw2TzI0RjYwRlVSbFRpRjE0TkFhWk8xN0p1dE5G?=
 =?utf-8?B?SGg2N1BONG9qTElsRmRpTHJKMERDRDdWRTVjdWpUOVZMaVljNzA3enN5Q2hH?=
 =?utf-8?B?SDhUaWJVeU1QTDM3QlBETTFPVVZ1OE9kV2hXQlV0WXMzQmNVK3VqVnh4Nnl0?=
 =?utf-8?B?UnVlZzlUYWplaG1uZ2R6elFCdWxWRjZlbkNVOVV0U2x2OTEvMUx1ZS8zQ2tF?=
 =?utf-8?B?UGJjZUxQRldXZVRWMXZiMUFrSjZhbmFCUE5Nb05kL21ab1ZTUnFSVHNrckh2?=
 =?utf-8?B?UDQ5QVk5K0U3S29PRVZzK00yQUhPb2dMaTE1NGgxV3d1bTlZNEhuS0ZlbnZN?=
 =?utf-8?B?QmduMGhmUDY5ZzMvZnhmMk4zdHUyb05kRnpNY3p3OXJJWkR4T0ZXcjI0K3dI?=
 =?utf-8?B?L2JEMXRVY3A3ZVphNm5tRUdhcGxuZytESERNQmx2WnBPdWlwVFlvaG1ScDZu?=
 =?utf-8?B?K2Fjdk1zS0ZEOUg0c1VUeldSSGJjQjA1Ym5JdTR6bnNjNkJZWElYOVlYUEti?=
 =?utf-8?B?UEFrUWZQQlFEYmY0WklqTWJ6RFgyTTF4SHpGYXV5QlNVT0QzSUl0d3BCYU5r?=
 =?utf-8?B?RjBFRC9aVmZpejNXWGUyVWs2YW5LT0JmVEthcnpiRHlUNDVFcWQ0c21BRk5B?=
 =?utf-8?B?QWFVR1BPNmcxZVBEYk5zNHQ5dXh5UG9tcnlyMUhkb0RLdysyVnZaZjRZNS92?=
 =?utf-8?B?T0k0UGRPeTI3eGxMMGpRNlpwL2N5WmF3YU85TUNVNEdxL3d2Vlo3cTVnSkl2?=
 =?utf-8?B?dVYrKzRpdEh1S25vS1N4VDkrcHNoeFJvbkRkc3k3ME0rSVBNVnNUMTNFeVA5?=
 =?utf-8?B?SG43dDZlV0NDQlBaYnZPZGVTRlBCYmJ5b1ZtblE2Yjlldkt1SVRtUjFVNVZ6?=
 =?utf-8?B?djJOQldoUTdqalZFTXN0RDc4cDV6YXh6V3JpaVI2VTJHR3dxU0dJdys3R2oz?=
 =?utf-8?B?TThFejNNS016NjlUL1d1QTJJQmtiMUZmZTkzZG5kOXNHTXUrcTlIOUxwVUlR?=
 =?utf-8?B?ZnZYNFNxV2c2ZExrdTVNbjVtUHkyS2MvdHRuUmZjMEJSd1g2VmI1Q3hNUWVB?=
 =?utf-8?B?a3c9PQ==?=
Content-ID: <CDA82A76D7E694409D0EDB5D818DFC75@EURPRD10.PROD.OUTLOOK.COM>
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b5b3727f-dd83-4179-dbc2-08dbaa082fd3
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Aug 2023 09:53:54.1547 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gcoufmmWbJQ2UqnK2uEbRam2s0gq7Us8bO/hqdUbw/OxLpZXrV+QQ+iFiBdmgpFsbi1y8VK46eJsWNeik4KVXgs6C4DyBZgL/02tt0G5ZLI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6331
Received-SPF: pass client-ip=2a01:111:f400:7e1a::71e;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgRGFuaWVsLA0KDQpPbiBXZWQsIDIwMjMtMDgtMzAgYXQgMTY6MjYgKzAyMDAsIERhbmllbCBL
aXBlciB3cm90ZToNCj4gQWRkaW5nIERhYW4gd2hvIHNlbnQgc2ltaWxhciBwYXRjaCBhIGRheSBl
YXJsaWVyLi4uDQo+IA0KPiBPbiBUdWUsIEF1ZyAyMiwgMjAyMyBhdCAxMTozOTowOFBNICswMjAw
LCBWaXRhbHkgS3V6bWljaGV2IHdyb3RlOg0KPiA+IEltcHJvdmUgJ3NlYXJjaCcgZ3J1Yi1zaGVs
bCBjb21tYW5kIHdpdGggZnVuY3Rpb25hbGl0eSB0byBzZWFyY2gNCj4gPiBmb3INCj4gPiBhIHBh
cnRpdGlvbiBieSBQQVJUVVVJRCBhbmQgUEFSVExBQkVMIHN0cmluZ3MuIFRoaXMgaXMgdXNlZnVs
IGZvcg0KPiA+IGVtYmVkZGVkIHN5c3RlbXMgd2hlcmUgRlNVVUlEIGlzIG5vdCBndWFyYW50ZWVk
IHRvIGJlIGNvbnN0YW50LA0KPiA+IGUuZy4NCj4gPiBpdCBpcyBub3QgcHJlc2VydmVkIGJldHdl
ZW4gc3lzdGVtIHVwZGF0ZXMsIGFuZCBtb2RpZnlpbmcgZ3J1Yi5jZmcNCj4gPiBpcyB1bmRlc2ly
ZWQuDQo+ID4gDQo+ID4gU2lnbmVkLW9mZi1ieTogVml0YWx5IEt1em1pY2hldiA8dml0YWx5Lmt1
em1pY2hldkBydHNvZnQuZGU+DQo+IA0KPiBWaXRhbHksIERhYW4sIHNvcnJ5LCB0aGlzIHBhdGNo
IHNldCBpcyB0b28gaW50cnVzaXZlIHRvIGdldCBpdCBpbg0KPiB0aGlzDQo+IHN0YWdlIG9mIEdS
VUIgZGV2ZWxvcG1lbnQuIFJpZ2h0IG5vdyB3ZSBhcmUgZm9jdXNpbmcgb24gZml4aW5nDQo+IHZh
cmlvdXMNCj4gaXNzdWVzIGJlZm9yZSB0aGUgcmVsZWFzZS4gV2Ugc3RvcHBlZCB0YWtpbmcgbmV3
IGZlYXR1cmVzIGJlZm9yZQ0KPiAyLjEyfnJjMQ0KPiBjdXQuIFRob3VnaCBJIHdvdWxkIGJlIG1v
cmUgdGhhbiBoYXBweSB0byByZXZpZXcgYW5kIHRha2UgdGhlIHBhdGNoDQo+IHNldA0KPiBhZnRl
ciB0aGUgcmVsZWFzZS4NCg0KDQpPay4NClBsZWFzZSBjb25zaWRlciB0byBpbmNsdWRlICJbUEFU
Q0ggdjUgMDQvMTZdIGluY2x1ZGUvZ3J1Yi9taXNjLmg6IEZpeA0KZWRnZSBjYXNlIGluIGdydWJf
dXVpZGNhc2VjbXAoKSIgWzFdLCB3aGljaCBpcyBhIGJ1Z2ZpeCBmb3IgZXhpc3RpbmcNCmNvZGUu
DQpTaG91bGQgSSBzZW5kIGl0IHNlcGFyYXRlbHk/DQoNCkkgdGhpbmsgaXQgbWFrZXMgc2Vuc2XC
oHRvIGZvbGQgc29tZSBwYXRjaGVzIHRvZ2V0aGVyLCBzbyB0aGF0IGlmIGFueSBvZg0KZGlzdHJv
IG1haW50YWluZXJzIHdvdWxkIGxpa2UgdG8gaW5jbHVkZSB0aGlzIGZ1bmN0aW9uYWxpdHksIHRo
ZXkgd291bGQNCm5vdCBuZWVkIHRvIGRlYWwgd2l0aCBzbyBtYW55IHBhdGNoZXMuDQoNClsxXSBo
dHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0wOC9tc2cw
MDE1Ny5odG1sDQoNCg0KPiANCj4gRGFuaWVsDQo+IA0KPiBfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXw0KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdA0KPiBH
cnViLWRldmVsQGdudS5vcmcNCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbA0KDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
