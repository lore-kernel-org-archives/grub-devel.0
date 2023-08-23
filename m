Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DF0B3EE49A0
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 12:40:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYn9j-000109-Mj; Wed, 23 Aug 2023 08:40:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYn9N-0000st-O4
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:39:54 -0400
Received: from mail-db8eur05on2132.outbound.protection.outlook.com
 ([40.107.20.132] helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYn9L-0004Jp-9A
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:39:52 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ikT9p6Fk6Q3vWVZVUPFbQJb7yIldxkazyQ4BMVqgjMGyRr53+5BXbeYIF5wYHK74y8fJ8HhTUTLmo86jqbLWXuNMWLxTJAi8bivM6o7NHDLhX7VWkMcs0FYTLXbhVOjBm0TibU2ehpOWvKAIiy/At7r5xJzO6MMAXV5zZdK9lZvTrtUF5s/H86/CcB1/6Wpk08xn+1bHDiaWi4WqaT62QVLShmlvrJIDMtvRve4iZBS7gvMEMN/J21VsLunupT6M9V74+3Lg4BCoO/f0l9NBJejY6+HSwOgQ00cunv4remORwhPZSedkxNlBSPjXDQoHR2+VroUecxcTc5/7xVxa4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mXDhIO6+vLCqBPQMMdPvQdnhb17gOEczMlQiYwkDVIo=;
 b=LCRXP7fAy7wQOiAMbs2CteyVDnWFImRCO5PFS2KauSt58rCZWMJxQdl+2BT4f8KzuNeaoM6HVEYZaUWhFVAJ/bIgrRREJ7vdnJ/F7B35n7OFmMWCKQHjQr9d5lvkxIQMZcZZNYIuZi1S1eCJEM7c3qUyPggxVI/KOESeRXPpNqX9RyZSFilQs0Za5Ko0NZcxLwTzJ7sukPvSnCIBF0mId667XmkvZSCQ8oR/V52AZkrN+2hq3Z6lVsRc1rzdphOiJCTFStFAjikCHBUsJzLM1PM4DTZHxig+Vg+WQYM+GUt6zr7h6HzCLVcspzeePsGv7b7r9Uq45pE+v7RoO6qHMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mXDhIO6+vLCqBPQMMdPvQdnhb17gOEczMlQiYwkDVIo=;
 b=cGHc1Cqp1qRvdLP/Pyg9WvGKe/oJwhxmpvC9WOmwvigct2KW1RwpI49SjJXVUDToqruVM5M8wdTRfNEDPdo3pvtGHrKcrokMC4Ixb686WcE5irPfFObqaxNn85ELzwrEBIgUheWKt4h9RyBMup/xEaN8ZzaQE4iaxx6uZ8+eV8E=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB8PR10MB3531.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:13f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Wed, 23 Aug
 2023 12:39:48 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Wed, 23 Aug 2023
 12:39:48 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH v5 13/16] fs/f2fs: Simplify to use
 grub_utf16_to_utf8_alloc()
Thread-Topic: [PATCH v5 13/16] fs/f2fs: Simplify to use
 grub_utf16_to_utf8_alloc()
Thread-Index: AQHZ1UElRK2Tnuhfsk2bmb1QimJcgq/23H2AgAD2zYA=
Date: Wed, 23 Aug 2023 12:39:48 +0000
Message-ID: <8f18d65219df02564deeb13f309998fc055adc6b.camel@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-14-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JPHFukAkHfpy97nEXo_a7FxpLPxtH1of9fJ9UBWd3jMyw@mail.gmail.com>
In-Reply-To: <CAEaD8JPHFukAkHfpy97nEXo_a7FxpLPxtH1of9fJ9UBWd3jMyw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|DB8PR10MB3531:EE_
x-ms-office365-filtering-correlation-id: 58a20fd9-c137-445a-89af-08dba3d609a2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: nhOzQb5yJi/z3exUnnbUM0lAQgPzBEcA5Rh6k8Q6HP8EV04Jf8UEyBsO/xVq5/7idd1k4WpdeM1QrNAtjuP0T997ObCfH9aJodq0rAYozzQHH0ZWdagGV72qAT4e4XX70iakT0/18KErhUsgpF2sH0MNDNeKlVOwHvn45cFkJ9VCdiSYmBO1exrfwaUX9I6Us45VQL503yu5AcUe0HcDv5vC4H+XwyBWpr4x6g5jDHFJge39i4WhQD9zv/FOGRy4jZXDfUZbRyH6r/Wh5pa2ilDDbI8+1VD2Wf4TVaVs6kpa5L2VhBqvUgVTOWrIebFvLEpqoS6vItkN0LYkQvGG7vMuZqwxskIJUsyixxkuNR4NLJfuLAF55tDKrCJqtiCrn8J1WkJVv48EZebIK2I+/xFrinxsW5Rf/kbFwVbJjxjRMGZQZrjkfWr2cBL/AlQf8YsJAqqStVxA66vlPe/wDkPMDi3ySYJ+NgZsSymdCcnh5aRgXInB56EgOxPq7V99MHJY+3GWJasAUjMvGwIt9IPeel90Y101gpnK49+wql8PrY1vkJJuGacdmaV+xP6c7DLRrah4xyCsxWlWC88HXrJlktZ9YM0i7rYi9PKBS0Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(39830400003)(366004)(346002)(136003)(396003)(451199024)(1800799009)(186009)(2906002)(83380400001)(66574015)(6486002)(6506007)(38100700002)(5660300002)(44832011)(26005)(86362001)(38070700005)(8676002)(8936002)(2616005)(66946007)(6916009)(6512007)(66556008)(66446008)(76116006)(66476007)(64756008)(91956017)(316002)(478600001)(966005)(122000001)(71200400001)(36756003)(41300700001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Sm0wSnBtaGR3SVRCQmRpcTNMNDF1NVAyYmNSSVNqTUs0b3F4SUlRTHkzOXNz?=
 =?utf-8?B?bWduVWo4UzF4UG9zQnJScitoYnNKYzFrc3YwMXg4N1lyczlPdDR2VWhQSkdH?=
 =?utf-8?B?Q3RBQUJQN3pHTDhFczhiMFJ0REo1QXc5RFZnTGVVVzR4TUNSSlNxSXZ1MmQv?=
 =?utf-8?B?S293dVFnMnEyOExuRUkyeXZWQWY2bjY4VGx4TlNHT1lndnNMaGUrQ0tnTXFp?=
 =?utf-8?B?S1lCT2NzbWczakVYTmxNbm5wd2dsbXRxQWw2K1oxM0lUWS9QS1o4T3ZCM3Vi?=
 =?utf-8?B?d2FJUUJFZnRHeWRzZk5rU2NpUDdzbmcvTkswL0czaTBabkhMb2hEK2ZMTjNl?=
 =?utf-8?B?SFhJY1NJR3ptcXhrUXEyK0k2YWNROW9nZHhxV1k2S2ErWHU1LzU5dWpSSkZp?=
 =?utf-8?B?K09vc3lWL0JJNW96MDVYVlFObGczS2RzZlhoT0o4Zjg3VnFJNmUrSHBpaWov?=
 =?utf-8?B?QVlzUVBtWXFvdndWR25KL1RSMVNIRzJxdndkay9hVEhqdlptUHNTcXJiVm5t?=
 =?utf-8?B?dGE4NVpkTVBzUUVaYVpDSXMxRXNpTnhPdllXQTI2Vkc5YkpFaGQ5cG9iVGd0?=
 =?utf-8?B?bXpBKy9jREh6bnA4c082U1VTamtVdnI4cUhWVEJJVURMKzMxRFFoK1VKYXc0?=
 =?utf-8?B?dHdwUWVORmcxbFpBVDg5SmZ3d3A0b1pwNFFSR3RJQTdwSG5PemJIQVpmaHIy?=
 =?utf-8?B?d01zZ2ZyZ3RHdGduM2lPbGxXb05oaTdyOGFlL0h1eDFzamlBOEN6SGJJd2Nh?=
 =?utf-8?B?T1NIVW00ZUF0eUxRVXlZRUtkcHFhcVdVZWRYSGNZaFdkV1pGUnZ2a0J6amR5?=
 =?utf-8?B?aG0ybHpJTUZ4VS9UdHpudWZUMm9mSW55MW1TUmpoVndxL1lCNHl6L21qL0My?=
 =?utf-8?B?M01pa0sxOXorQ1ZLUHJyVDR6NmR1d0FvSU14QVpMMkduNDFSbU9SRGc4aTBz?=
 =?utf-8?B?RXd4azFTekVTTWFmZTJ6OVZGOGM1MVZvWFVxRG5TU0dVWk54cFZVY3h5RFZv?=
 =?utf-8?B?MUhYWGFIMHYrbHpZckhGdENvVVVjZ0hhMjdyQWR1ejduMWVmNGdac2VQYThR?=
 =?utf-8?B?cEF5cFZJYzVKY2NBRExWU1JLWUgyOTZCSXYvZXVIVWZNOHUzYUNNS3hWc05L?=
 =?utf-8?B?QkVMMHRNRFdsM3RBcTVJc09TdzRKM21uQkVxQWpzNUVxeHErdUFOWDhLa3ZM?=
 =?utf-8?B?aHFrM05ERXVEajFDTkdBc2s4US83UVBsNU8xODVyU2tNRWUxekE0NFo2NWlT?=
 =?utf-8?B?Tmg4M3Z6TVlmaEJRNjhpTlBhS0IwRWRqbE41cVJrZlBxamVxZFNIakdQbk54?=
 =?utf-8?B?RXdjZXZNL1NIYjJDTG1MT1g0VUdIYURwd3lFaE9yMzRmZU94MFFjYzBwdkVI?=
 =?utf-8?B?R1lGVVlXcFNNVUthWjFtZFpjeEdRRk9neDdiQk9wcU9KSm9mL2ZxSnJURXRS?=
 =?utf-8?B?SXlPZkhpUXJBNEF2Z3JmV2M3SDgySERsYnpDVmw5V0t1MHZqR3NMUGR2cFNh?=
 =?utf-8?B?dmZYa1QzMk1oWFE4eEU0MVFjOHM1cWVyb2hFSHVJYUFGblhTNSs1YWxkQ0Zk?=
 =?utf-8?B?K2lmWTkzZHhyaGxPYk5jem5jMmRmUURtbTdnR1I4eEJSZ3ZXbVBZMkVYMWhC?=
 =?utf-8?B?U0l4U29BaTEyVWVmeXZPNTR6RDk3NHEzdUxZMHNMY0lrSHF1bFBNOTlFT0Ez?=
 =?utf-8?B?dVNza1haR1RGQ3hCZmF0MjlZTEdIaEZNMXV0RXZuUmlZcmtDOWRoSERjajFD?=
 =?utf-8?B?K1l1cEJCUE9NWGRqb3I0VmsxZk9zZkNxZitBUWxxUnZ1WkJnZGthc2t5bkxP?=
 =?utf-8?B?WTdhOU1VWUtJaVAvL0c1Q2JsSWhLeDM4Ym0xOGZiQWxka1MraUR1Rm1Wdzdr?=
 =?utf-8?B?QWwrY3I3WjZwSUZEMEh0S0t5K3NnT0M0dkJ2djdOS3pnT0dDSUNxbDZwSGpq?=
 =?utf-8?B?Umx2WXRvYTdCOFE4azFHN2kwMHJHcENmNXZyNndEL2RMZFlXTFY1eG5ZeE53?=
 =?utf-8?B?SElKNTUxVUNXYkRoeXdrR1pHS0RMNmwyNnN2Zk1TcTdtVk1xTXVmckdtVHNo?=
 =?utf-8?B?QTRnUHpVMXhhYmpOcmlnM3NBQlRzeWdSN1djcUk1S2hoSmljb3pjOUFMNHlD?=
 =?utf-8?B?YzVlQk5QVzZaaGt4QXphQlJyMkRwK2M4NnpyUzVseXRFTUlyd0RoVDVWQ2VJ?=
 =?utf-8?Q?60HQIvo/7aRSQ9PTvtGqFag=3D?=
Content-ID: <4F12BFFDCD7BCA498BEA870AD79A52F2@EURPRD10.PROD.OUTLOOK.COM>
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 58a20fd9-c137-445a-89af-08dba3d609a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Aug 2023 12:39:48.2762 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1SAGlooBbiYfk1AnKX5OxXMo/LS++Vlkv+GIXhn4vRMwOXivQy+G5Ncoo1LycEE+SPuz1RUOdI+WDD1YjlfR747t2+E3P0lfUOv3q/1Fkck=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3531
Received-SPF: pass client-ip=40.107.20.132;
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

SGkgVmxhZGltaXIsDQoNCk9uIFR1ZSwgMjAyMy0wOC0yMiBhdCAyMzo1NiArMDIwMCwgVmxhZGlt
aXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6DQo+IFNhbWUgYXMgb3RoZXIgc2ltaWxhciBw
YXRjaGVzOiBtYXliZSBjaGFuZ2UgY2FsbCBzaXRlcyBhbmQgcmVtb3ZlDQo+IGZ1bmN0aW9uIGFs
dG9nZXRoZXI/DQoNClllcywgZm9yIGYyZnMgbW9kdWxlIHdlIGNhbiBkbyB0aGlzLiBUaGVyZSBp
cyBvbmx5IG9uZSB1c2FnZSBvZiB0aGUNCmZ1bmN0aW9uIGdydWJfZjJmc191dGYxNl90b191dGY4
LCBzbyBubyBjb2RlIGR1cGxpY2F0aW9uIG9mIGlubGluZQ0KZnVuY3Rpb25zLg0KDQoNCkJlc3Qg
UmVnYXJkcywNClZpdGFseS4NCg0KPiANCj4gTGUgbWFyLiAyMiBhb8O7dCAyMDIzLCAyMzo0MSwg
Vml0YWx5IEt1em1pY2hldg0KPiA8dml0YWx5Lmt1em1pY2hldkBydHNvZnQuZGU+IGEgw6ljcml0
wqA6DQo+ID4gVHJhbnNmb3JtIGdydWJfZjJmc191dGYxNl90b191dGY4KCkgZnVuY3Rpb24gdG8g
dXNlDQo+ID4gZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jKCkgaGVscGVyIGZ1bmN0aW9uIHRvIGNv
bnZlcnQgdm9sdW1lIGxhYmVsDQo+ID4gZnJvbSBVVEYtMTYgdG8gVVRGLTguDQo+ID4gDQo+ID4g
U2lnbmVkLW9mZi1ieTogVml0YWx5IEt1em1pY2hldiA8dml0YWx5Lmt1em1pY2hldkBydHNvZnQu
ZGU+DQo+ID4gLS0tDQo+ID4gwqBncnViLWNvcmUvZnMvZjJmcy5jIHwgMjQgKysrKystLS0tLS0t
LS0tLS0tLS0tLS0tDQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxOSBk
ZWxldGlvbnMoLSkNCj4gPiANCj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2YyZnMuYyBi
L2dydWItY29yZS9mcy9mMmZzLmMNCj4gPiBpbmRleCA0MjlhM2RiODMuLjgyN2E4YzE5NiAxMDA2
NDQNCj4gPiAtLS0gYS9ncnViLWNvcmUvZnMvZjJmcy5jDQo+ID4gKysrIGIvZ3J1Yi1jb3JlL2Zz
L2YyZnMuYw0KPiA+IEBAIC0xMjUxLDI1ICsxMjUxLDEwIEBAIGdydWJfZjJmc19jbG9zZSAoZ3J1
Yl9maWxlX3QgZmlsZSkNCj4gPiDCoCDCoHJldHVybiBHUlVCX0VSUl9OT05FOw0KPiA+IMKgfQ0K
PiA+IA0KPiA+IC1zdGF0aWMgZ3J1Yl91aW50OF90ICoNCj4gPiAtZ3J1Yl9mMmZzX3V0ZjE2X3Rv
X3V0ZjggKGdydWJfdWludDE2X3QgKmluX2J1Zl9sZSkNCj4gPiArc3RhdGljIGNoYXIgKg0KPiA+
ICtncnViX2YyZnNfdXRmMTZfdG9fdXRmOCAoZ3J1Yl91aW50MTZfdCAqaW5fYnVmX2xlLCBncnVi
X3NpemVfdA0KPiA+IGxlbikNCj4gPiDCoHsNCj4gPiAtwqAgZ3J1Yl91aW50MTZfdCBpbl9idWZb
TUFYX1ZPTFVNRV9OQU1FXTsNCj4gPiAtwqAgZ3J1Yl91aW50OF90ICpvdXRfYnVmOw0KPiA+IC3C
oCBpbnQgbGVuID0gMDsNCj4gPiAtDQo+ID4gLcKgIG91dF9idWYgPSBncnViX21hbGxvYyAoTUFY
X1ZPTFVNRV9OQU1FICogR1JVQl9NQVhfVVRGOF9QRVJfVVRGMTYNCj4gPiArIDEpOw0KPiA+IC3C
oCBpZiAoIW91dF9idWYpDQo+ID4gLcKgIMKgIHJldHVybiBOVUxMOw0KPiA+IC0NCj4gPiAtwqAg
d2hpbGUgKCppbl9idWZfbGUgIT0gMCAmJiBsZW4gPCBNQVhfVk9MVU1FX05BTUUpIHsNCj4gPiAt
wqAgwqAgaW5fYnVmW2xlbl0gPSBncnViX2xlX3RvX2NwdTE2IChpbl9idWZfbGVbbGVuXSk7DQo+
ID4gLcKgIMKgIGxlbisrOw0KPiA+IC3CoCB9DQo+ID4gLQ0KPiA+IC3CoCAqZ3J1Yl91dGYxNl90
b191dGY4IChvdXRfYnVmLCBpbl9idWYsIGxlbiwgVVRGMTZfQ1BVKSA9ICdcMCc7DQo+ID4gLQ0K
PiA+IC3CoCByZXR1cm4gb3V0X2J1ZjsNCj4gPiArwqAgcmV0dXJuIChjaGFyICopIGdydWJfdXRm
MTZfdG9fdXRmOF9hbGxvYyAoaW5fYnVmX2xlLCBsZW4sDQo+ID4gVVRGMTZfTEUpOw0KPiA+IMKg
fQ0KPiA+IA0KPiA+IMKgI2lmIF9fR05VQ19fID49IDkNCj4gPiBAQCAtMTI4Nyw3ICsxMjcyLDgg
QEAgZ3J1Yl9mMmZzX2xhYmVsIChncnViX2RldmljZV90IGRldmljZSwgY2hhcg0KPiA+ICoqbGFi
ZWwpDQo+ID4gDQo+ID4gwqAgwqBkYXRhID0gZ3J1Yl9mMmZzX21vdW50IChkaXNrKTsNCj4gPiDC
oCDCoGlmIChkYXRhKQ0KPiA+IC3CoCDCoCAqbGFiZWwgPSAoY2hhciAqKSBncnViX2YyZnNfdXRm
MTZfdG9fdXRmOCAoZGF0YS0NCj4gPiA+c2Jsb2NrLnZvbHVtZV9uYW1lKTsNCj4gPiArwqAgwqAg
KmxhYmVsID0gZ3J1Yl9mMmZzX3V0ZjE2X3RvX3V0ZjggKGRhdGEtPnNibG9jay52b2x1bWVfbmFt
ZSwNCj4gPiArwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqBNQVhfVk9MVU1FX05BTUUpOw0KPiA+IMKgIMKgZWxzZQ0KPiA+IMKgIMKgIMKgKmxh
YmVsID0gTlVMTDsNCj4gPiANCj4gPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXw0KPiA+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0DQo+ID4gR3J1Yi1kZXZl
bEBnbnUub3JnDQo+ID4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbA0KDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
