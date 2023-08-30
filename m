Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA855C6FA8F
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 22:59:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbU9K-0006uE-0X; Wed, 30 Aug 2023 18:58:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qbU9I-0006u6-TT
 for grub-devel@gnu.org; Wed, 30 Aug 2023 18:58:56 -0400
Received: from mail-bn8nam04on2070a.outbound.protection.outlook.com
 ([2a01:111:f400:7e8d::70a]
 helo=NAM04-BN8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qbU9G-0003PQ-ER
 for grub-devel@gnu.org; Wed, 30 Aug 2023 18:58:56 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lXoXPePKa4FQVMz9S021urHT9eptkoQZW9pd761Hu0+bNbn3CZjqIQ9L5BnplRFZxM4Cl2E9L4vsK3BxAP6nMelx/xz0DqQx4N6voCunmWLOJRmeZYMInEDHLmOBxM5eOcsBLncFS5YW6PtQHKO84cVKh0JMXG+6rBNMObTwcPfc/0fM2+oRMjo1mJWVe8PZtMPVSTKw5TZnWaV4a3EixhCPGlJfpbe8d3XKM/6E9vFWtXsjcPxA9uYan7ywvzysGFo5T5iws0a3o8qVZAYBqR6sshwrvCpbEl6x0fK3dztJYrPUpzZfxgzzt12lKKgZtuUKCXnqy3rWnGbAt8QpKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HbOgbEIf040uK8XfpYFuakHO16UopJf3gNQy1L4K+gg=;
 b=bTOZFrOvbfUEYHnHJER7lpI0XCM76C1TCS2FvhvBPQla9QuakogPIFM3yMAZPgYt4pkeb0kKhaIG7bSCTz0NdyHlEevJLRazMeWD++eXoEr4tEsaF10z5ZngXDBYYc5ejpMhJdavQhZZ4DWlrLyDdDONmbdrOouVNkmubMa62hL3NSUbIqhgUN+ftoVrupG56gWzp5fNH2jpAqVXSK7XcNhtcCU+0ExSQ6FNeXLQ5A+Kd2NGUv5qSSw1s81Pl72KgoHRtgkV+0Zs9utR9Ko3O35FFbV/eGlH2AHNb4ODc9eLqFdsEMGQ7/zULq9BN8eAGUKnHNTN2HAm9vzZhuS52g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HbOgbEIf040uK8XfpYFuakHO16UopJf3gNQy1L4K+gg=;
 b=gpbGXUd6qEygzMklC2btLWCL5mrlzgQ9IF5kX2HxAU3dzHD17wehV+xVCKMV9hELl23B6mX2yjnB955W193ydV8Qi5a9bjEkxcoZRTv5O7a9priGWAD8Pq1erYgT5kNyNmeVJ3Vg+t+o6PW9IRpv5CCu96LLb7tnLgozxLQj3tc=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by CH0PR13MB5170.namprd13.prod.outlook.com (2603:10b6:610:eb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6745.21; Wed, 30 Aug
 2023 22:53:47 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c%4]) with mapi id 15.20.6745.020; Wed, 30 Aug 2023
 22:53:47 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>, Oliver Steffen
 <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>, Vladimir 'phcoder'
 Serbinenko <phcoder@gmail.com>, Ard Biesheuvel <ardb@kernel.org>, Frank
 Scheiner <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Thread-Topic: [PATCH v9 02/11] Unify GUID types
Thread-Index: AQHZzC5ikNOV4ngCbk++vpqWn2aG36/k8HAAgABI+oCAAbz7AIAAUcwAgABLoACAAEhvgIACXzKAgAAKtYCAAHaUgIAATOMAgAA+EgCAAEcAgIAPfokAgAfzm4CAACKCgIAAbesA
Date: Wed, 30 Aug 2023 22:53:47 +0000
Message-ID: <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
References: <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
In-Reply-To: <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.700.6)
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|CH0PR13MB5170:EE_
x-ms-office365-filtering-correlation-id: 1abd98fa-d90a-4fc7-29c2-08dba9abf841
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: BB33C/YI2XxK+XAFkmEs6ZMI/+8JiP6JLfVFe2EAJazVAiUqD2XZict1FrsREJE1xaRhTXevpVkHwnLtBxgoKPbCBcYl2DZS/YsA6tRzGwOX39HFrP6MOPmEDKa9wzcaLJG3GxB/+G5vm//bY7SNysNfhaywRLofoKk4HSY03AD9bTQyOIb5gXB0a2NWHXSrv+hChkUktGS93fV0xEfmdGHF2tsOGxPab3ZREwBsM8w+5AqibWPbv0r9Anp7OoKmKlOJzrUTMevYzQ8/WCUIvU/jXyiskJROcQEnm/z+sLhbYmddra8vTyg04NPamOxlmaWIjYYkvzDp1yRrWIWaQ14RMkw5cMcAEaQzlGQIHkC8Zi3xPMLqGVTOOJZKLhXcUNpBqCByEmlZ/zRlWjIzhIRijJiB38MMOKMcJDB/FQJzXZ/tDQsBXLoRnuNN4lzZyUFUEqurkBOVgBDX2PLXzXg3GhjwsRviWShtrIEoEQMrp7q2HsNoFfFngYW1EDuGzbX0nuKRf3QBybhSfc+ZceQhADMwdKUncnLNJ8Ims/imBqE8TBaDNKquq7GW/jdaE036n2iQAW0Xpa2E+j9FiHBwHq3Pz0GXvHGcBUeBJh6FF5iE/mUd8x1Y7ta5q2NYGAuniOZAFQAbBCLa6EKQ+RaoXHS0mUgCY3qfHmu4XY0vdHEEnmw8OI8Htgd5wcA568HcO9XF6BSbDrwkGvCUNA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(136003)(346002)(366004)(376002)(396003)(1800799009)(451199024)(186009)(6506007)(71200400001)(6512007)(6486002)(36756003)(33656002)(122000001)(38070700005)(38100700002)(86362001)(2616005)(4744005)(2906002)(53546011)(478600001)(91956017)(76116006)(66946007)(8676002)(4326008)(8936002)(5660300002)(41300700001)(6916009)(316002)(66556008)(66476007)(64756008)(66446008)(54906003)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K2tuYTF6WGU5T1EwREJLYlZtODJWY09YMXlFaFhTK20yVUpDQXBOaWZRajlP?=
 =?utf-8?B?dmdwZkpyOUh1OUUxQkFKRXFTVmFIMCtaMmN1NmJHUkNNdHBmZzgvYUtVejhB?=
 =?utf-8?B?TXVvN2VQYWNSNnJlUWRRK2FKOG1RQmdRVXh4Um1oazVDeDZwM3UzQ1V6VEhZ?=
 =?utf-8?B?NEVIZmZveG5FanVrYXNpbWJrK2VTd0xCR0JnL3c3UDlscmJsYlJ0bUxncFNi?=
 =?utf-8?B?bGl3MDlLUFB1cTUrbzMwYUJCTzJNa0IrMzRQRXJvY1NFYXg2SHN5WjkwcU1Z?=
 =?utf-8?B?cVA1cmpYM1IwYWZna2ljb2tqV1N5SUkrVG1EckhNS2FtdFMwRThjQ2t1M0Y4?=
 =?utf-8?B?N3B1NFpVU0VlVWpjdXJkOWlNMHJGSWZxVXZsd21rYURPZVdZeVRTc3ZsdFFk?=
 =?utf-8?B?V0licWZaZnZzblE2ZXZTb2hmUXlwZVkzaXlKcitDL0VVbWgvVndpTWZoSTAz?=
 =?utf-8?B?UmE0Z25NSVFXa3AzR0d3ODRzdmNjMDl5N2IvTU9IbU5yckRvcGM0NThQeXNs?=
 =?utf-8?B?QmJzdkpKdXBnM2QvcTZuWVQ1SmdJRk9NUFlseWMwVGw5VitYd0xQdWxDQ3h6?=
 =?utf-8?B?T3JrYUxudFhoczl3M1c0cGdXTnlGcmUvQlBYYVFodW5abTYrRTl1bXZQd242?=
 =?utf-8?B?TGErcGJCeEMvOXlqaG1oY1UrZ0V4bDFhbXZtOWxkZ0RXc3J3SzltaTN3a1FM?=
 =?utf-8?B?UkJydXEvc0tvOUh6UFdPZkFRQVZSYmZlYlZBZmgyeVBGMm0rMFRUc08zTzQ2?=
 =?utf-8?B?TkJHYUFvZmZVd2ZTbWNhYTU2V3B3OGdrb1J1OE5GWG1CZFlQcnpFNTh5Wmh3?=
 =?utf-8?B?N01IVy8rNFZIRGxSVGhwYjEvQmlVNzlWejNGYUFjTnNRQXBGNmtnSzEwKzk0?=
 =?utf-8?B?WVVPTk1XaEEwMm9YQ3pralFHdlBZVzJOWjdCS3NScTJYMHVQTmRxV0Yxa0NX?=
 =?utf-8?B?L3Q0bENCcXBxWlB3b0FESmM3bmhSVzJwTWkrcTExcWk1SXpOUDVvVXlYTTFR?=
 =?utf-8?B?T0xueTRBUll0WDRjcnVERlVSQ1FKSVg1ZldlQVJKS2kxVEVyVURlWlVBZVho?=
 =?utf-8?B?R3I4RlYwZDlRRUw4d1UxdDE5THZoMWRKNU5SdEg4N2M2c2kvU2ZEV2VqYUUz?=
 =?utf-8?B?cUZEaDk2dmltQnlXOW1KNVhRNFk5ck1sWkdlM3FlYVM3YVZYV3BONDFvckMx?=
 =?utf-8?B?VmNqUjl1S1U1ZmVsaS9PdVNlL1BQQ3pMNEMyRUVGVHNwRldnYURqaURlR28r?=
 =?utf-8?B?VDFuYy85RG9pVnpZVzlOdGpBaTNDb0hmZGYvWHBFU0Q0SFZsOHIydGN5alFY?=
 =?utf-8?B?cUFRSEVQMmovbXBHOFlvMVlRQ3ovUEF4aVdCNWJHZ0lHTGNqV0I0Y1JqSFVB?=
 =?utf-8?B?SnZ1V01ueGRIUlJzYVg0dW9pb01qZW5wRk1mT2s2Sm1pOEpxbWt2aHloT0Ru?=
 =?utf-8?B?TDNDRXdBTUhMUm52eTBXVWFzV3lrQlV6SkJrVUtqSjk5eHczVldXUnpyYUhL?=
 =?utf-8?B?d0pIb1VpWkdVc0VGUTMxMXVrS3BmWGo2aE4zNkFmY1lBa0xRRFZoeGg3TjFk?=
 =?utf-8?B?bUNWMlk1VG1hODFhZHJVVEdSblZBd0Z5YXBCUDBZaXV3ZjkzaGpFOVBXYVpK?=
 =?utf-8?B?d09HTm1TMm5ZaTI0VzhyajN3akNtbUFEYllHOTZxNm1mTmxPc0V0NzRqcDFm?=
 =?utf-8?B?SkhveHJhcFc1cjNFS0FNZWYrVkVseVlQUEc3cXlRZFZBZ012YmlJc2hBaDRQ?=
 =?utf-8?B?emZva2IrSm9NOXpKVU9nU0tNbjBrczdwTVpqdlJkclQ3SUtmS1VIT2FQYis2?=
 =?utf-8?B?Z2JRN2t4c1c5eDNnYUlscEJiekhtdmtSUkwxZGdXd0hncGFiOVlsUTd4RGFn?=
 =?utf-8?B?Ym55dkdORWtrNFRYKzYvYmhZa3N2TmVqYlFjaEpOZ25OTTNPTE4zSkk4am1O?=
 =?utf-8?B?cGx5TFdJSHVtaGpBNkIxckhzZWh1Q0Z1NVNGaGlOYkpuNklvVlAwTXM2TUNX?=
 =?utf-8?B?TkVNUklja09ZTzQ5QjhvQzRBRU03Ry9Ia2tHVzN2NkdFTFFsRHArMHhqQ2l6?=
 =?utf-8?B?cFNxaXVoNS9SaHZDVjJoZnpRWDN4emFyY1VXUE1MZFRuVGtqemxNU25VK1Bx?=
 =?utf-8?B?OVZvck9RUzRrTG1ZZytFV1R0cXNMU3M5RFFTZ2ppN1hxRU1VM3dGUWJtd0R4?=
 =?utf-8?Q?JDKqEf040qO7rUhdPr60IuEp5USFgbiSnE86FOj4e5b2?=
Content-ID: <AC0A6CB7D1491344A2A4126A0AE77D15@namprd13.prod.outlook.com>
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1abd98fa-d90a-4fc7-29c2-08dba9abf841
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Aug 2023 22:53:47.1956 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uedVjCIcmZa+clfOgijqxa3SkkxSXYWTXeKrTiFh5TypGwmm2B4bI1KlMYzGzqdkAkeBLHtJ+6Zec7MPKjm9aA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR13MB5170
Received-SPF: pass client-ip=2a01:111:f400:7e8d::70a;
 envelope-from=pmsjt@texair.net;
 helo=NAM04-BN8-obe.outbound.protection.outlook.com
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

DQoNCj4gT24gQXVnIDMwLCAyMDIzLCBhdCAwOToyMCwgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0
eiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4gd3JvdGU6DQo+IA0KPiBPbiBXZWQsIDIw
MjMtMDgtMzAgYXQgMTY6MTYgKzAyMDAsIERhbmllbCBLaXBlciB3cm90ZToNCj4+IE9uIEZyaSwg
QXVnIDI1LCAyMDIzIGF0IDA1OjUwOjU4QU0gLTA3MDAsIE9saXZlciBTdGVmZmVuIHdyb3RlOg0K
Pj4gDQo+PiBZZXMsIHRoYXQgd291bGQgYmUgcGVyZmVjdC4gSWYgSXRhbml1bSB3b3JrcyB0aGVu
IEkgc3VnZ2VzdCB0byBhbGlnbg0KPj4gR1VJRHMgdG8gNCBieXRlcy4gVGhpcyBhbGlnbm1lbnQg
aXMgdXNlZCBpbiB0aGUga2VybmVsIGZvciBtb3JlIHRoYW4NCj4+IDQgeWVhcnMgYW5kIGl0IGxv
b2tzIG5vYm9keSBjb21wbGFpbnMuLi4NCj4+IA0KPj4gUGVkcm8sIEFkcmlhbiwgY291bGQgeW91
IGNoYW5nZSBHVUlEcyBhbGlnbm1lbnQgaW4gVmxhZGltaXIncyBwYXRjaGVzIHRvDQo+PiA0IGFu
ZCB0ZXN0IHRoZW0gb24gSXRhbml1bT8NCj4gDQo+IElmIEkgZmluZCB0aGUgdGltZSB0b21vcnJv
dywgSSB3aWxsIHRlc3QgdGhhdCBjaGFuZ2UuDQo+IA0KPiBBZHJpYW4NCj4gDQoNCklmIEFkcmlh
biBjYW7igJl0IG1ha2UgaXQgdGhpcyB3ZWVrLiBJIG1vc3QgY2VydGFpbmx5IGNhbiBuZXh0IHdl
ZWsuDQoNCg0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
