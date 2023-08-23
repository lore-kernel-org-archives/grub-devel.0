Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F0DEEE49A0
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 12:33:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYn3T-0005Ds-6C; Wed, 23 Aug 2023 08:33:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYn3R-0005DU-FA
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:33:45 -0400
Received: from mail-db5eur01on2130.outbound.protection.outlook.com
 ([40.107.15.130] helo=EUR01-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYn3P-0003DM-El
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:33:45 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QuXD3Bw/IOIdPrW0j7m6O+ZijS6f1ziXPAgwFPg4uSqEzP5mJCROSWERTLQDAOt5v90ldrci+HUoQ7x3yn4ZCB1mdP8KptLtWmn+UHPCwbRYlpBG5dZyTN9Qj1jHuKBgJ2bEA8YIqVagm4jXvXXgEzpupMel2tkZkfRmI7aVF4P5W8+fLM5CyCkK3ESWxXDqSPTbZ6JfSrifqsi43rf0Yx60rry/sVbJc4mZb3CtKchHduXpoxz1rn3z+52KB/qerBrwEgr0EsPonex9yen6fxXSCacYlaE1AUBRovmLZLhCZKyW+O1gb9197QtTLCMatdOh3nijucRADshtV7xRsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9CbbHoXWWeszA1CTNYwZdXk9Ql+atdajZ/el9JF060A=;
 b=ZEt0pyzbjFmeeSf3kusMzznbvjymY56csINZE19BNHT9NwVG1aZexvsUOO1IbkaXr8HD6oRtZCk4Ay0u07Pi2NtzbG4rq3s+rp2UbhdUoRjFeg0+bi5FTBQdURpT5edJJWM++j/ucuVcORaBv0QPtQyyPojZ7auplSyedmqwr0F6J1ceXTklCPcPoFWSF7GmoNgBHy0aXouR+Rizhh+FPCGfF254MTfNhnwDHw0jv8HE1GFtketMAVP9X7Ac1T5JeP9U0yvG+KwUeCEcz3ADBRHkHh27Mr+2KMZ/C/beqJ6mdy1T1uUATAj7xOoBOVXgcsmvnD2RrsL5v5ozemuhBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9CbbHoXWWeszA1CTNYwZdXk9Ql+atdajZ/el9JF060A=;
 b=q4kol+N3bTp8K+F1bSf3kZs6tL4aljTWSQagX/0xsYDsKDm6LjLy9VZpJAte2u0DzfbvSBJ9ySmB7/o45Z0OePXyU63y+49zX3fb4+hhGwlwOi7hBniHvNVs/J6rcF3uCuU7hFJ7Wy24iqhtsNwSD1v9vOyREPF/AdzpDpEtPNk=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by VI1PR10MB8231.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1d1::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Wed, 23 Aug
 2023 12:33:37 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Wed, 23 Aug 2023
 12:33:37 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH v5 15/16] fs/iso9660: Simplify to use
 grub_utf16_to_utf8_alloc()
Thread-Topic: [PATCH v5 15/16] fs/iso9660: Simplify to use
 grub_utf16_to_utf8_alloc()
Thread-Index: AQHZ1UEmbCKU4IQZK0O+QX/jcUGQxa/22m0AgAD3IwA=
Date: Wed, 23 Aug 2023 12:33:37 +0000
Message-ID: <9e347446c549a9eab2751dae54f93cc8525ce146.camel@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-16-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JNc+ijcXPhqrUFMjpm971yXZRwCP-Ygvgh7H8EjkBxZkQ@mail.gmail.com>
In-Reply-To: <CAEaD8JNc+ijcXPhqrUFMjpm971yXZRwCP-Ygvgh7H8EjkBxZkQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|VI1PR10MB8231:EE_
x-ms-office365-filtering-correlation-id: c9b52666-903a-4b27-139d-08dba3d52c5b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: Y0kkpA/jXZznq2SsrKW8CFxyH391Z0WbSX2MQP4nTCPEDggzDoU1S9ubWLdMDv7Hbmc1N/a0V9GO2cB9cIeImKgyV+Fpf+s8yB7KB2/v+ZfG3ps4lrTVuIGMa2n65BvOiWBZRuq3qIoeu4gY3GGR3LTgW6tnLT3TvAGL3uqQChUL5VTRxpCm5fDFUod07/ugYKzYDfTD8wq3l+bG1Ygmq5OlyY/N5Q7ONmEtzaHwubjNm+owhBzre5ZOIHLfYMfdYM5eU/Vg/82HAHgc5XgzU4d7uYoqxbjEvxgbZNEz7MFKtrY0WGKCZ00C+2eMn7MKMb9XakaRBu797R00kJxFS1QWcUQiGtSvRjAT3ex/CoNjkDScbx0l2SPNQpQR6u0IcXLR+DmY5EvM69pX9NliEHY8z4EkZVOsULDhdf0jdNnXhiUIKfitFDR2qZt/oQFleuTY25Ei2nBm6np9B+wlvsA3666hwa0ZfOjMPBaobD5h7f4A5P63ukoeBWK9pOAFOu/60Cj2oopG0YcaImpFi45aGKsGjZtNrih/o0CVzZLNDyvewFS8qtDi4YNkPygDwCtu2gE48mJwJUrlV9HKGQueetY+ppqrd/BlXJpPdao=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(346002)(366004)(136003)(396003)(39830400003)(186009)(1800799009)(451199024)(8676002)(8936002)(44832011)(5660300002)(2616005)(966005)(38100700002)(86362001)(38070700005)(122000001)(6512007)(26005)(71200400001)(6506007)(41300700001)(478600001)(83380400001)(6486002)(64756008)(66556008)(66476007)(66946007)(91956017)(76116006)(316002)(2906002)(6916009)(66446008)(36756003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZW5BR1crbVhGaFh6NDZxbytDQUpHdHNkK1BxMC9PbVY4Zkg0SDAzUTlmclpH?=
 =?utf-8?B?SmlIUk1zZlZ4eHdVR1BLNU5ueEhzM2xnNG9BVE5YamJCOE9vY01lOGdzQ0pM?=
 =?utf-8?B?WTdnODRndFkwOWpmU21EQjVGd2RyRi96b21vV20rcnQxTVozTWdWTEtwbktX?=
 =?utf-8?B?Tlk5aUVPN3FKbTAwRXU0blZXT2hITXhSN3dGM0hIVDhtd3VaV2ZGekdjYW44?=
 =?utf-8?B?ZHFFSndBSGRkUWorb24vV0N6eHN5ZDdGSGpyVytZMmVEcmkrOGdIa0huWGxk?=
 =?utf-8?B?WUJoeSsycG1QWkg3dWEzQnVUaDJIUkVNb1JlZENYR1hXRDZiRWNBcGZBdyti?=
 =?utf-8?B?M3AvNW42SnY1TkZMVkpxNDBPL1R3MWZ1SVVtcjNoVVQzcGNMSmExZzlEMDNC?=
 =?utf-8?B?b2QwcEF1N3ZJMittaFVkUlVaY0dlQVlFQzZuNjEyWDJzUjVGM3Z1MHhUNGxX?=
 =?utf-8?B?eWNaZis3cHljallsV0RPMUdtaHkvUCtaa2R6djhtYTh0QVZxWlBoK1hteE96?=
 =?utf-8?B?SFJkRVNSUjJyNC8xQlF2R1JGWXdVbjdSUXFNTFRLdXNUUjVIK2dYcTYxSFFC?=
 =?utf-8?B?SHR0UmJoRytDbGV1UnhtdGVLVTZGNGNyd3JMRjcwODZiaXc2TU8xOU40eGN1?=
 =?utf-8?B?eitNTnpJMVMraTRmNzVRMmxnOG9neGJ2WnI1elFyWkJGK3cwQ2pMSVkvUC9V?=
 =?utf-8?B?Q1Q2RUM0N0E3bUFseXpDWTZ1OHZuSWpiNjNRMWhxT2g2OCs2ejRzVDEvNnI4?=
 =?utf-8?B?NHpQUldWQURZd0xxZmxRaGtBcHkzVHk4NTRvZDlBRkxXN1l4K2ZLUzA1dmlM?=
 =?utf-8?B?UXVKTm5RaVc2ODlSSjVnd3haMFRTbWM5Ull6TTZuTC9Razhmc2lNcWp5MUV3?=
 =?utf-8?B?QUdqNnRGVElXRFZpWkJTTTNIQ2hselN0NTZUY1JxODF0SGljelQvM2xnbXVX?=
 =?utf-8?B?ZXJ5Slo5UjNES2l3RVkrb3Q1SVA4a0l3ZnJlaXphQUdHK05yeHZUOGZTcVhy?=
 =?utf-8?B?aDROTnZzczVBSDcvYzcvOEdVRVpET29SaWM3RlF1SzFZZk1VbS9ydWtHZjFO?=
 =?utf-8?B?WjJ2RzlDUDNvVCtYNG4xZ0RVVlZrc25TMHVIMWsxMUNsUklmZk96VEJzTzhO?=
 =?utf-8?B?TjdFZXVKS2Jxc21yYTExWFVBN2xYaFRCMkJrZjF2dk0yU2lRUWFMdlI4WWZS?=
 =?utf-8?B?L0VZRWpSY1F4TDdkbXNydmJiZmtaOWxUR3FtdVlTT083b3d1Q3lWVWNsSEZr?=
 =?utf-8?B?cVFSS1JMTERkeUpRcGxHZjF5M01mKzVBdWMrdDR0anZRaWtCUkNQQmw4emVw?=
 =?utf-8?B?U25Zb25mMmM2VFRzMzNLRHR1SngzK1F1RGJFQTY0S2pXOVRpa05CVzdmNVZv?=
 =?utf-8?B?Rm9ydVBrQVA2VzhQM0ptb29teXM1eS85eDRtZHFTS0FYNWloMHU4N2dvUnlq?=
 =?utf-8?B?YVhMNG1kbTNsS041RFU0THhnOElyYzM2bmtuMi92aGk1bklZbVREOVI1Vkhh?=
 =?utf-8?B?YU91QWVERTdRM1p2aVdGU0VsQWVZNldMb1QzUFdITVFXK3FicXMwdGJLSXF5?=
 =?utf-8?B?YzBXY1B3UlVFRmJsT0Y5L0F0R2Q4WktzV21GR2J0Sjh1cmVkeXI5VHVYZFFu?=
 =?utf-8?B?bjhJTjBqQVdldnNDQUZVV3hJKzkyZWdqVUxEcU9naDNJeEZBSk1GVytMQmx5?=
 =?utf-8?B?Y1dWL1FUSGFqUGFKcTZCZzllRUtPS050Wk5scXdmZjh6Q2FMTkQ4a0R4WVdp?=
 =?utf-8?B?YU02dW9BZFQ0akNROHgxSmluMnBuTVcveGVEQ1E2SStLcnU0aWxQRHQzYzln?=
 =?utf-8?B?ZzZCTWh3QktISUw2aXNVTUxac3FiZHlRNTRFOUhYaG5VOCtrclNkdWhLTTls?=
 =?utf-8?B?K20vMHIzMDhkakJDZlZDV2lMaDNvY3hxR2FIRGZjSkdNU1NoYnZKMGJDc2l5?=
 =?utf-8?B?VUl5R3RnaFhJR3VHUjFhNjNJekJaRzZOWC9mdTEyL2lZNW53VHY0M1pIc2JE?=
 =?utf-8?B?dTFDV2Z6MTR5Q3JVWEVXRXUwMVJCWjViVUNUQVdteTVjSUpQNFk5MFE1czZN?=
 =?utf-8?B?cFdveXMrOUNObVpTcUhJUjJJZWJkM0JhbEZKUVJZRTZKOGFISGE0ZUZIcXJn?=
 =?utf-8?B?eFkwcEJLaGd3c2dRczFQczUwK3JobmxvaE1RbEJCZ0xqcEFyb2h6c1Voemo3?=
 =?utf-8?Q?dAowc/L2sVfgqh6YmVL1zFI=3D?=
Content-ID: <5E846613B0814F46B04B0574E3953621@EURPRD10.PROD.OUTLOOK.COM>
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c9b52666-903a-4b27-139d-08dba3d52c5b
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Aug 2023 12:33:37.0148 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: s7D+hXlnr0ssHkc53+I2wPEKRew79iuUnF8COCGow5gLB8EHWG0r0wG1dVlWLxgALUXt9lxiUDkNew+gTrcj3QV9BYIRuqXbDmzgNFADs9o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB8231
Received-SPF: pass client-ip=40.107.15.130;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR01-DB5-obe.outbound.protection.outlook.com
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

SGkgVmxhZGltaXIsDQoNCk9uIFR1ZSwgMjAyMy0wOC0yMiBhdCAyMzo0OSArMDIwMCwgVmxhZGlt
aXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6DQo+IE1heWJlIGNoYW5nZSBhbGwgY2FsbCBz
aXRlcyBhbmQgZWxpbWluYXRlIHRoaXMgZnVuY3Rpb24gYWx0b2dldGhlcj8NCg0KDQpTYW1lIHBy
b2JsZW0gaGVyZSBhcyBpbiBudGZzIG1vZHVsZS4gV2UgaGF2ZSAyIGludm9jYXRpb25zIG9mDQpn
cnViX2lzbzk2NjBfY29udmVydF9zdHJpbmcgaW4gdGhlIG1vZHVsZSwgc28gdGhpcyB3b3VsZCBp
bmNyZWFzZQ0KbW9kdWxlIHNpemUgYnkgZG91YmxlIHRoZSBzaXplIG9mIGdydWJfdXRmMTZfdG9f
dXRmOF9hbGxvYyBhbmQNCmdydWJfdXRmMTZfdG9fdXRmOCBmdW5jdGlvbnMuDQoNCj4gDQo+IExl
IG1hci4gMjIgYW/Du3QgMjAyMywgMjM6NDEsIFZpdGFseSBLdXptaWNoZXYNCj4gPHZpdGFseS5r
dXptaWNoZXZAcnRzb2Z0LmRlPiBhIMOpY3JpdMKgOg0KPiA+IFRyYW5zZm9ybSBncnViX2lzbzk2
NjBfY29udmVydF9zdHJpbmcoKSBmdW5jdGlvbiB0byB1c2UNCj4gPiBncnViX3V0ZjE2X3RvX3V0
ZjhfYWxsb2MoKSBoZWxwZXIgZnVuY3Rpb24gdG8gY29udmVydCBmaWxlIG5hbWVzDQo+ID4gYW5k
DQo+ID4gdm9sdW1lIG5hbWUgZnJvbSBVVEYtMTYgdG8gVVRGLTguDQo+ID4gDQo+ID4gU2lnbmVk
LW9mZi1ieTogVml0YWx5IEt1em1pY2hldiA8dml0YWx5Lmt1em1pY2hldkBydHNvZnQuZGU+DQo+
ID4gLS0tDQo+ID4gwqBncnViLWNvcmUvZnMvaXNvOTY2MC5jIHwgMTUgKy0tLS0tLS0tLS0tLS0t
DQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDE0IGRlbGV0aW9ucygtKQ0K
PiA+IA0KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvaXNvOTY2MC5jIGIvZ3J1Yi1jb3Jl
L2ZzL2lzbzk2NjAuYw0KPiA+IGluZGV4IDVlYjZjMWEwYS4uZDJlYTM5N2VlIDEwMDY0NA0KPiA+
IC0tLSBhL2dydWItY29yZS9mcy9pc285NjYwLmMNCj4gPiArKysgYi9ncnViLWNvcmUvZnMvaXNv
OTY2MC5jDQo+ID4gQEAgLTM3NiwyMCArMzc2LDcgQEAgZ3J1Yl9pc285NjYwX3N1c3BfaXRlcmF0
ZSAoZ3J1Yl9mc2hlbHBfbm9kZV90DQo+ID4gbm9kZSwgZ3J1Yl9vZmZfdCBvZmYsDQo+ID4gwqBz
dGF0aWMgY2hhciAqDQo+ID4gwqBncnViX2lzbzk2NjBfY29udmVydF9zdHJpbmcgKGdydWJfdWlu
dDhfdCAqdXMsIGludCBsZW4pDQo+ID4gwqB7DQo+ID4gLcKgIGNoYXIgKnA7DQo+ID4gLcKgIGlu
dCBpOw0KPiA+IC3CoCBncnViX3VpbnQxNl90IHRbTUFYX05BTUVMRU4gLyAyICsgMV07DQo+ID4g
LQ0KPiA+IC3CoCBwID0gZ3J1Yl9jYWxsb2MgKGxlbiwgR1JVQl9NQVhfVVRGOF9QRVJfVVRGMTYg
KyAxKTsNCj4gPiAtwqAgaWYgKCEgcCkNCj4gPiAtwqAgwqAgcmV0dXJuIE5VTEw7DQo+ID4gLQ0K
PiA+IC3CoCBmb3IgKGk9MDsgaTxsZW47IGkrKykNCj4gPiAtwqAgwqAgdFtpXSA9IGdydWJfYmVf
dG9fY3B1MTYgKGdydWJfZ2V0X3VuYWxpZ25lZDE2ICh1cyArIDIgKiBpKSk7DQo+ID4gLQ0KPiA+
IC3CoCAqZ3J1Yl91dGYxNl90b191dGY4ICgoZ3J1Yl91aW50OF90ICopIHAsIHQsIGxlbiwgVVRG
MTZfQ1BVKSA9DQo+ID4gJ1wwJzsNCj4gPiAtDQo+ID4gLcKgIHJldHVybiBwOw0KPiA+ICvCoCBy
ZXR1cm4gKGNoYXIgKikgZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jICh1cywgbGVuLCBVVEYxNl9C
RSk7DQo+ID4gwqB9DQo+ID4gDQo+ID4gwqBzdGF0aWMgZ3J1Yl9lcnJfdA0KPiA+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQo+ID4gR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QNCj4gPiBHcnViLWRldmVsQGdudS5vcmcNCj4gPiBodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsDQoNCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
