Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D16AEE49A0
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 11:54:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYmRG-0003Wo-C3; Wed, 23 Aug 2023 07:54:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYmRE-0003W5-FO
 for grub-devel@gnu.org; Wed, 23 Aug 2023 07:54:16 -0400
Received: from mail-ve1eur01on0711.outbound.protection.outlook.com
 ([2a01:111:f400:fe1f::711]
 helo=EUR01-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYmRC-0002ly-5J
 for grub-devel@gnu.org; Wed, 23 Aug 2023 07:54:16 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mu7rz1GG1WJl1rrwJJfeSkW/kMDDRiCag1FK9dqXDaIAlRi2NpTmwELyjaieA/NBafNF5dZ7zoJ8C+4VhAZdJmEItoNNhjxROHtbAZpNQemtQpxB59DLUHc+GIPGcSuMoMehd2ss8AnsddcIH3eQfv58zu0uyFxxDwQ0MNvD3CKUofrW949DA2gFhiZ5w3aJxTYv3o6ucnupDdRUuSn4vYUwTRKBrLEz2g2oKLbbjGUXWifFGgZlb0dXUMhORwxOtDs1FkMNKSGYKLQOeK5CY44E7TZaqa800Fq/Q46N9zSq8loa3xNRI5iAB6ZJu2HNHiOJ8kHQOG11Jmf7UvhSRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rue9E4dIeb6DLlWaDIf+Uomzo4Fe0PMcbBLiI1gelmU=;
 b=edzF0BuC9ldmnBPVLh3CqbSjVLae9nj3Kk/6OUZmJr4sRbMGOLjvft0I5+j35dxES7t52ZEimv+NRH42zrRupDbM3h+S/zCDO8OfkDCNrbQJsVulrglJd2oBy3iyePMK5xVpIQlucTHbv5QXYoU03bKamhp9iNAnr7FigxMl70X1yiOhFKpKAn0BSD3/blKSJxScA8dLgZkArdtJjeHOfYtplMN7lQSqUP/xn+idiDSRZlWVpP2RdbkbDJKo4umRVNde2Eh/ItOAJ5iE2I6FWy2uS++rLv0nTb4wF8uf30kB7CBaMN8PGPEpUrqAxwmWNpuZsVNqqACEhK+n07uAaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rue9E4dIeb6DLlWaDIf+Uomzo4Fe0PMcbBLiI1gelmU=;
 b=RfNE+Pzu6sd2M8SjPWG0srlbGjvb/33bQAG2xp2IY3jW1+NhwgZzLUATWXMGN7Irq/xfR0I2pBKwV8BJ86gQach8XYXzgFZD0jZyGIE65iK9mpJwcXGzM2IcSuBJA9Z1+IF6c1Ub+1MSVhI4KYmYnf8/L0ILNAbPja8opJJMVOc=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DU0PR10MB5169.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:341::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.25; Wed, 23 Aug
 2023 11:49:07 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Wed, 23 Aug 2023
 11:49:05 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH v5 01/16] partmap/gpt: Add grub_gpt_partition_get_uuid()
Thread-Topic: [PATCH v5 01/16] partmap/gpt: Add grub_gpt_partition_get_uuid()
Thread-Index: AQHZ1UEivEPidW09KUKGoENCLQJV26/23icAgADm9IA=
Date: Wed, 23 Aug 2023 11:49:05 +0000
Message-ID: <01c7731fc1bb956484dcbacce96043859bf82c09.camel@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-2-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JM0o=dc1nCUskY48gU4MibRO=JQAcA1BKQEvFkiQZrD-g@mail.gmail.com>
In-Reply-To: <CAEaD8JM0o=dc1nCUskY48gU4MibRO=JQAcA1BKQEvFkiQZrD-g@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|DU0PR10MB5169:EE_
x-ms-office365-filtering-correlation-id: 018111c7-bd9c-409f-777f-08dba3cef3c9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: zKt1gD7j+x5aTnIo8I+pJssc7hLmeyaVfHTG2Tsu9TOa5AbycosjPAim4qFsM75Z3lPoT7bcIEhutVxbUrh0TCvKMJNg40W6eB/4kvszNe0DdY+q8a56hSv+00agNOlfIfxARKcGRjbZfevlWqIlm817J9BnYtrkM3462gQsaRy2pHqNOGTlK0AOVAnlxUFbbKs5j86QxtkRnCs23FcYucLsZMP8AqvENLpYyqk7v69mtyDI1caxbIWMyevf2TZGehYkw0tu4/B4YogsebLa9tDLtW78j9udL+dq1mQB5V+OchUeeCSPLKrT7jvTdq4Y4KF5th+ZqT5JNnhSSWvJynrRoAEqpjOuGSIv0AXJuhw5JCs7Tl6W0losv0E+n1cc6Mhu6o5d62LzuG8GwY5YMBp8delLvfN0IDQg294Ohur1zx9YVTHwZqo146k9nl/8WArHB944MzIzDzaDCEIPsCMKRFpseVn27NCNkROu2yGUt57NeE42lbXU37wa+XsnavIPPtPKhATnBFCt/qE6N714mWwv4RmtwVMw3igghg3NR8xhOcArTD4Tnob+pejfP5swKsGVTarcBUbylF4E/aQhRmSnNe4onMcFINsTn7Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(136003)(366004)(396003)(376002)(39830400003)(451199024)(186009)(1800799009)(36756003)(478600001)(966005)(86362001)(44832011)(66946007)(316002)(6486002)(66446008)(66556008)(6506007)(66476007)(71200400001)(64756008)(6916009)(76116006)(91956017)(41300700001)(6512007)(38100700002)(38070700005)(8936002)(122000001)(5660300002)(26005)(8676002)(2616005)(83380400001)(2906002);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NElUSC9iSGpWMDkycFVmUGNmZXhQQXQ5UFREQlNXSGNVMlR5RHBPZG1mSm9X?=
 =?utf-8?B?b2pKVTNOckFabG5WejZ4TGU2Sm9kdXFPNVlTK0NPVWpoRE9WQ0pqbTBjU0VD?=
 =?utf-8?B?aXI3WVhnbXQvQUtNKzRxK0Y3NlZzRit5NFhtcnlZNU1uTVlVZzA5VjlHNEN4?=
 =?utf-8?B?QktHUlgvK3VhQm5CTW4xUXFmQnhKODNJMEtQb0lxdXhDNGN1dFczMjNvWHp5?=
 =?utf-8?B?b0hJZUkvb3ZBUmN2WVZjcGtmd0tiOXhucUlwVWxFUVk2REVacGw0bEgxdWZi?=
 =?utf-8?B?UlpQZVArQ3lLc2VXNUFxOEM3UzNGUFc3K0tPUWVTOHJPcTVidEU2Y3p0cEtm?=
 =?utf-8?B?cTNRMkVVQlQ5UmlaRWlhUGl5bFlMWkZva3NMSDJDRUQrV2VRd0twVUNSN2hB?=
 =?utf-8?B?VnVSYzF1SUdBWUJhR3VsQW9TbmVZcmFwOEo4UzNXQUZ4WDE5ZERCbFhob0pv?=
 =?utf-8?B?T3h6VjBoRGgrbmVWV2FDYkN5U3pMbzNab01ZWFQzbHdNSFRNRDdVMHJhNjlT?=
 =?utf-8?B?cWw0Y0RwOG9GNW9nb0JpZXFEZUhiaVBvRnVnWWV6bFhBWmVndk5oRGdzODRP?=
 =?utf-8?B?SHpUYWNvaFVhM2tIQm02Q2QyMEd5NjN2ckF1N1M3MnM3NTUrV3NJNEg5ZkFn?=
 =?utf-8?B?cTN4TEM0ek5Fak5iZE5oRGRNOStML25wN2VhTUZFSzhGNjNzVGdIdStXQndk?=
 =?utf-8?B?YmNXNjAySFlTSnV5YjI3WUpWU0pEbk5YOEpHT1I2cUtpYnR5cU0xT0o2Uzls?=
 =?utf-8?B?aExtS3NhMkNjTm5KYW5WSXRIYWZYNU1kSlR1K21MSjZWaTN3MWxubHZFbm1E?=
 =?utf-8?B?SjJtRHB0NTM5NXIycDY2QkpRQ05rTitMTXBiVTF3a0ZmdjRXTVZiUXRZbjd6?=
 =?utf-8?B?dStESmxRb2twZlVpcXNyZWRYVWZxSWErdDZuamFvVklqb2x0Y2t0cEIyQUZU?=
 =?utf-8?B?QnVJMGZFcGNZZG0yTVcyS1Z1RE1MQ3c5c3QwWS9QUzRWM0N3ZkdReFZCYjJ2?=
 =?utf-8?B?R0hTWnBtTU5ZOVg3Y1l6SE54TnNSK09CM3dHOWRXMTZ6VCtnTDMzdEZFUWZK?=
 =?utf-8?B?V2FTWUI2b1ZGQXRNeTJyU1M0T0U3WmV2Z2tqcnhYYy91Sko1QUI4Vkcvc2Z3?=
 =?utf-8?B?eTcwdFlVT1JKdVNVdEsrb1c2NXA1WjVVYXVjZE5mUFJNalIrMGU0QUhhNnR1?=
 =?utf-8?B?cExQN29XVWdvekdxdFJqQVJFMkxOeXVxMFhTSmZtZWFkaUVpcmJXSWxTQUxy?=
 =?utf-8?B?c05EQlN6UzFyK1RndVk0cjRWZGVvazFEQjdBRnhhTkVleVU2VWpzTnYvVUZV?=
 =?utf-8?B?dnU4cmVVa2srR2JSTitpZ1R6U2s0Z3BFOVhEYlJhbkRaTDV2NWcySmFPUnhm?=
 =?utf-8?B?cjY2bjAxYzBmQ0xHekNSWDM3azZiTng0WnZaVFMzczFiTmRGcVkzWW9XVHlI?=
 =?utf-8?B?N3htMGhKRThnTWlMWFpURWJMNHNWY3FPdDNUVzJhWDZUSU9aaVRrWXhmelhJ?=
 =?utf-8?B?SElYb2tab2Z4TzY0U3FtTFBVT2ZkcXNJRFY2OE5aeC9qQkIvUkNCUEtvanpY?=
 =?utf-8?B?ZEluVWlwQWZSVUxaT3d3b3pTayswWDFOcGhOY240MkIzTzlOSmtHMldKYks0?=
 =?utf-8?B?OXBvanNDVExISVVRbXgyaWZzZTJtbzNxUzhSTlp0a0J6cXdLQXdqV1FlZnNW?=
 =?utf-8?B?d0owNlloUURob0FIbEFIdzB0WHpHcFZBUlZVZTVxWlBTNm1tNEw3TVB6Rm5H?=
 =?utf-8?B?SzFGbVZCZlA2OFVJdzl3bHl6YjBwMVJLQlVKVGtJM2VNdGxmWVo1NlpyNWpY?=
 =?utf-8?B?aGQ2RFcrcnNncUdoaHVFSDJsUkNGRVFBd0J0YzRyQXY2U3lpYlNWalhzSWdK?=
 =?utf-8?B?ZGlxeDhCOU12WUF1WXRkOUl3NDczOTgzTXVsY0ZxWGg4OWxKdjFVeVZSa25t?=
 =?utf-8?B?dDV0NW9yVzVBVXNMR0prbUVvci9PQnh2RjdDVlJNeFpGVFJkRHhlU3VRbWtr?=
 =?utf-8?B?V2U3U21RQkhKMHZqUE16b2pGbmNWckpZaDk3aTY2Vkk3aHFkQjVJZDErb21W?=
 =?utf-8?B?NVpJSUhnRVNQR2cvTWJhb1RwdGZpak00bVZ6Z0s2ZU1FNnFWdDgrbjdXTUVZ?=
 =?utf-8?B?N2JnalJRLzlHZGZ2YmhtR3JUUnc0Z1dKVTFtSUZTQ3hiRlpHNUJtWTNWWFdw?=
 =?utf-8?Q?xVOQAQ+5UCny+Sg3gt3gnq4=3D?=
Content-ID: <C313E023357D1144A42551312207E5E8@EURPRD10.PROD.OUTLOOK.COM>
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 018111c7-bd9c-409f-777f-08dba3cef3c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Aug 2023 11:49:05.1359 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2DwI7994Rvmyok8vjpnVKZkkQeTXledZmAnYOFuf3H3xyraI/LUCkcZLbjc/dUhW/9KEBbacsKSITpWfuvoJK3oGXNIslRRiC1TZ57w+rJs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5169
Received-SPF: pass client-ip=2a01:111:f400:fe1f::711;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR01-VE1-obe.outbound.protection.outlook.com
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

SGkgVmxhZGltaXIsDQoNCk9uIFdlZCwgMjAyMy0wOC0yMyBhdCAwMDowMiArMDIwMCwgVmxhZGlt
aXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6DQo+IA0KPiA+IA0KPiA+ICvCoCDCoCDCoCDC
oHsNCj4gPiArwqAgwqAgwqAgwqAgwqBkaXNrID0gZ3J1Yl9kaXNrX29wZW4gKGRldi0+ZGlzay0+
bmFtZSk7DQo+ID4gK8KgIMKgIMKgIMKgIMKgaWYgKGRpc2sgJiYgZ3J1Yl9kaXNrX3JlYWQgKGRp
c2ssIHB0LT5vZmZzZXQsIHB0LT5pbmRleCwNCj4gPiArwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBzaXplb2YgKGdwdGRhdGEpLCAmZ3B0ZGF0
YSkNCj4gPiA9PSAwKQ0KPiBEaWQgeW91IHRlc3QgdGhpcz8gSXQgbG9va3MgbGlrZSB5b3UncmUg
bWlzc2luZyBhIGxpbmUNCj4gZGlzay0+cGFydGl0aW9uID0gZGlzay0+cGFydGl0aW9uLT5wYXJl
bnQ7DQo+IEFuZCB0aGUgcmVzdG9yZSBkaXNrLT5wYXJ0aXRpb27CoA0KDQpZZXMsIEkgdGVzdGVk
IHRoaXMgY29kZSBtdWx0aXBsZSB0aW1lcyBhbmQgaXQgd29ya3MgYXMgaXQgaXMuDQpJIGRpZCBu
b3QgZmluZCBhbnkgcGxhY2UgaW4gR3J1YiB0aGF0IHdvdWxkIHVzZSB0aGUgY29kZSB5b3Ugc3Vn
Z2VzdGVkLg0KSSBkbyBub3QgdGhpbmsgaXQgaXMgbmVlZGVkLg0KV2hhdCBpcyB0aGUgcHVycG9z
ZSBvZiB0aGlzIGNvZGU/DQoNCg0KPiA+ICvCoCDCoCDCoCDCoCDCoCDCoHsNCj4gPiArwqAgwqAg
wqAgwqAgwqAgwqAgwqBndWlkID0gJmdwdGRhdGEuZ3VpZDsNCj4gPiArwqAgwqAgwqAgwqAgwqAg
wqAgwqBndWlkLT5kYXRhMSA9IGdydWJfbGVfdG9fY3B1MzIgKGd1aWQtPmRhdGExKTsNCj4gPiAr
wqAgwqAgwqAgwqAgwqAgwqAgwqBndWlkLT5kYXRhMiA9IGdydWJfbGVfdG9fY3B1MTYgKGd1aWQt
PmRhdGEyKTsNCj4gPiArwqAgwqAgwqAgwqAgwqAgwqAgwqBndWlkLT5kYXRhMyA9IGdydWJfbGVf
dG9fY3B1MTYgKGd1aWQtPmRhdGEzKTsNCj4gPiArwqAgwqAgwqAgwqAgwqAgwqAgwqBwYXJ0X3V1
aWQgPSBncnViX3hhc3ByaW50ZiAoIiVwRyIsIGd1aWQpOw0KPiA+ICvCoCDCoCDCoCDCoCDCoCDC
oH0NCj4gPiArwqAgwqAgwqAgwqAgwqBpZiAoIXBhcnRfdXVpZCkNCj4gPiArwqAgwqAgwqAgwqAg
wqAgwqBncnViX2Vycm9yX3B1c2ggKCk7DQo+ID4gK8KgIMKgIMKgIMKgIMKgZ3J1Yl9kaXNrX2Ns
b3NlIChkaXNrKTsNCj4gPiArwqAgwqAgwqAgwqAgwqBpZiAoIXBhcnRfdXVpZCkNCj4gPiArwqAg
wqAgwqAgwqAgwqAgwqBncnViX2Vycm9yX3BvcCAoKTsNCj4gPiArwqAgwqAgwqAgwqB9DQo+ID4g
K8KgIMKgIH0NCj4gPiArDQo+ID4gK8KgIHJldHVybiBwYXJ0X3V1aWQ7DQo+ID4gK30NCj4gPiAr
DQo+ID4gwqBncnViX2Vycl90DQo+ID4gwqBncnViX2dwdF9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUg
KGdydWJfZGlza190IGRpc2ssDQo+ID4gwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgZ3J1Yl9wYXJ0aXRpb25faXRlcmF0ZV9ob29rX3QgaG9vaywNCj4gPiBk
aWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaA0KPiA+IGIvaW5jbHVkZS9n
cnViL2dwdF9wYXJ0aXRpb24uaA0KPiA+IGluZGV4IDAyMGU3MTkyMC4uZTUyODM0YWMyIDEwMDY0
NA0KPiA+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmgNCj4gPiArKysgYi9pbmNs
dWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oDQo+ID4gQEAgLTc0LDUgKzc0LDcgQEAgZ3J1Yl9ncHRf
cGFydGl0aW9uX21hcF9pdGVyYXRlIChncnViX2Rpc2tfdCBkaXNrLA0KPiA+IMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIGdydWJfcGFydGl0aW9uX2l0ZXJh
dGVfaG9va190IGhvb2ssDQo+ID4gwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgdm9pZCAqaG9va19kYXRhKTsNCj4gPiANCj4gPiArY2hhciAqDQo+ID4gK2dy
dWJfZ3B0X3BhcnRpdGlvbl9nZXRfdXVpZCAoZ3J1Yl9kZXZpY2VfdCBkZXYpOw0KPiA+IA0KPiA+
IMKgI2VuZGlmIC8qICEgR1JVQl9HUFRfUEFSVElUSU9OX0hFQURFUiAqLw0KPiA+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQo+ID4gR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QNCj4gPiBHcnViLWRldmVsQGdudS5vcmcNCj4gPiBodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsDQoNCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
