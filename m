Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99A0FC0015E
	for <grub-devel@archiver.kernel.org>; Sat, 12 Aug 2023 23:02:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUxcb-0007Te-Gi; Sat, 12 Aug 2023 19:02:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qUxcZ-0007TD-Gz
 for grub-devel@gnu.org; Sat, 12 Aug 2023 19:02:11 -0400
Received: from mail-sn1nam02on20707.outbound.protection.outlook.com
 ([2a01:111:f400:7ea9::707]
 helo=NAM02-SN1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qUxcX-0005kF-7s
 for grub-devel@gnu.org; Sat, 12 Aug 2023 19:02:11 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cushVmjIUDOcyc0A6IttbpyyLow02oan/gE2ojF1j1CM6R3TXRhJoi5DopxLgY3SkSlsE10Kq+yz+wWdqjYjchdNW8h9uPnkG2M00+93pqddQZFXQNEvgiRhoFuB9syhel+PrzbgYsVwbD3E6PeuFdA+xzfxknjPANhL7RZ+eynaVNAVO9RIc/Z3F51O3RJid0JCU/6Tfnn3uL48AElUF1AB6mgTAXME5RSnEJZNljPijJKOzo0FCobinXk5pRopPVzGZIOa+INhBDrNKmcAd/aPowCK8WTyiZoetQpYJj5y3hCVyk5qX9EMkPqzHmgmXmUaDJeY2h+UA+yypB/pUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yGfGFY/8CGKh0aIcc3+eK1PGUs/My5ChZcIB11ZmC+8=;
 b=Wy1alxaTFyhWV22g3BP4Yu3DktZUWyXMe5q69v3sTCJs5U/LeLhxyx2qylGToikxULoD8ZxpMNhR4/h0l9gsOMit7sFZElibeG9Kcehv9J9trYtNglsziHLfsn+bMPlse/hu9IcBfyy2H2XvxXISPgZSrSyWrCdAq34gDtqr+pTVE3b2ayKlAqcwPgtgkhwsbqIOw/lYJTYxOEXVzgSayO5CBHcURS5EIy1ESorNHICDQVej6AZ6801UisfOeEU62W70UIqPopwaS2dVYUxJoSGRg/VeshwPKETV3z9FJn5vlaM5GdjLGLXdz4+e3lpyFzh+O4UBZqwfRvMjoDcIMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yGfGFY/8CGKh0aIcc3+eK1PGUs/My5ChZcIB11ZmC+8=;
 b=fqJYYrX68Iv31LFH7mnI4/HKqxW+5Y/M8xS1A71XjFlhIxJcqsB++b1tq7ODqXKjZs2/5FWg83hgJSPWr/06xBp7PV1QhT6ZuScT6Lrc+SkXAJrtS2z7HfVNJgCFfDLt9xNkc4qZERopELvaguqcYC/v4np7LvlwdPcqp2T8+9Q=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by SA1PR13MB6077.namprd13.prod.outlook.com (2603:10b6:806:326::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.22; Sat, 12 Aug
 2023 22:57:02 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c%4]) with mapi id 15.20.6678.022; Sat, 12 Aug 2023
 22:57:01 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>, Oliver Steffen
 <osteffen@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, Frank Scheiner
 <frank.scheiner@web.de>, "phcoder@gmail.com" <phcoder@gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Thread-Topic: [PATCH v9 02/11] Unify GUID types
Thread-Index: AQHZzC5ikNOV4ngCbk++vpqWn2aG36/k8HAAgABI+oCAAbz7AIAAUcwA
Date: Sat, 12 Aug 2023 22:57:00 +0000
Message-ID: <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
In-Reply-To: <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.700.6)
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|SA1PR13MB6077:EE_
x-ms-office365-filtering-correlation-id: 2fca9c76-46d1-4de4-d516-08db9b877050
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: MfXbwieXWzoeAh3NscMh8CbZm41sPLT5bmmVw8LxCV0t4GxK052ED8rN7oMkkchAhXN4XANYOmW7t67U8y9CxNPCCFozdYM6lEXOGyFCtGdNeSStE1SRM9FNJ+lrWxOEH1ajtvtZUsmBSQ0Mn/HkopDH62NNwnTR7OBuCGGFonlUEc0Edws3zJj9yoKTfW/6iQCJlVApC0xX+cFDyIzD+v0mEGdzypoyKkamolOhyhiZprxA5NEgcghqNR90RxD73+VLTNmhWTb1MKvab1/XrbXxACSBKALuCpPJzWfts4aJ8DiRUfVnTOjtQ1mi/0o6tuQ+FDJMtlphsSjfsG+gjy5DUhZi2sUZK1KqsCtkpmI+an9QPKc3OuZ3Pwt1of9kuSElCIyq1dRZ6AnD0+e4Y56jfyfd1/xgYC6f6zMQ/EjNIGVapZHEVj0N16Smg99Ogul+k/CQ8rchGsoM3O7xQ2Y5PmoqETyvP1XWO2vV4OSHiuJ5FEP2gGhUAI+ZsYspAfOGrNmd82zv1gsZhukIc15nb/0bAyA/8AVWwsnyAaVt3pGcO7aF79aDYYRIPEYlxfjHx8lXjQxq7DTWvQVrViszVOgTrNHzz85ZuYOhZ0zscrDXQ3oc2MEKccdd3e/piSsKKKqlziFqQMFsADtWAWooJsxj4XSYLYIUXQjG1qG6mb/aLia86uj0G7g7HvJh/jQMfixbFtrVR25hS4NH7g==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39830400003)(396003)(136003)(366004)(346002)(376002)(186006)(1800799006)(451199021)(66946007)(66446008)(66476007)(66556008)(41300700001)(53546011)(316002)(54906003)(76116006)(6916009)(6486002)(6506007)(64756008)(478600001)(5660300002)(2616005)(4326008)(8676002)(8936002)(2906002)(6512007)(83380400001)(91956017)(71200400001)(38070700005)(38100700002)(66899021)(122000001)(33656002)(86362001)(36756003)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RnQ0c09CV0hqZnZTZHU1REUzbFJoOC92NWdwbUhnVmJTZElwWkhIUVlRcGFN?=
 =?utf-8?B?NlpLSFBGWlQ2Tks2a1FNMk1iNU9DWjcrNzM0S2tINlE0aGRaZXFBSHZiNUFp?=
 =?utf-8?B?MnVDckkzUkFNam16VjE5WTQvNmxGa3kvZ0wzemRvaWRLK3FaVTl6TjJvcTBp?=
 =?utf-8?B?UWRFeC96eVJPWlR3bkMwZDFhaGR4RG5GWkpuaUhvSzJWK1MwWjBnMHExclpL?=
 =?utf-8?B?d0V2Nnp4bGphZkM4YXYxVndZcDZqVXlEYTQ1NGdmT1YwdVJFWFBiNVA5bkNN?=
 =?utf-8?B?ek53eFIrNy96L3F3VE5RZENJcm5JN2J6ZWthc0w4YzAxcURDMzRnRURNMG9H?=
 =?utf-8?B?cFVDcHg1aHQ5ZHBHTitkdkRaMjJWWDZqWGRZTnZxS0VNR1NkSHVzNm5WMGc4?=
 =?utf-8?B?M2lXbDNYMjhwajdpV1FmSkttZVM0OHIveVhXNFF2R2xYTE9MVUhJQURTRVpU?=
 =?utf-8?B?azA1SE1vczNoSWd4WDZKd00yWFFnMEZGUmRqdjliSFozTFBRVVFZZitMbGhy?=
 =?utf-8?B?Tm54MTR5VGViVDA3OWlSbGkvTElEVisrVmxoQ1QrRWswNStOTmZOZHkrNGo5?=
 =?utf-8?B?MEhSeDBUR0UrVEt0alIwTjFrQTg3em11VVk2UWhXTkxKY011c2ZnalZ0RzVr?=
 =?utf-8?B?ejhtOThRdzBWckJKVHlmc0tBekN5TzQwRDM2TWtJVk9kbi9lZ2pyMU1NczJz?=
 =?utf-8?B?Vk9laXRLcVlKUGpyb0pESStJcU00V2VSVnBGU0ZHQUpCeWJBV2NwU2dNblBs?=
 =?utf-8?B?VTZoTHVwQXhBb1FYdEhIdVR3MnFBbm9FL3RBak8zS2JjdXM4emRtK1VYRHVp?=
 =?utf-8?B?L1JUZ0UxYy9uZ2lHdFFxQy8rdHZqVktCRHJ1WkdQZEd3K2V4b3hveFZDUnQx?=
 =?utf-8?B?dkJiTjY3WUFqTTlhZkxneWxiTkM3b0Z0M3hPWVFpNVhWMFJZTlhUdUlEWXdq?=
 =?utf-8?B?T2xUYS9NUUg0aGJBRWNVVFhscGdITHUyYjhoYXdZYStPUXBseHAvSU40UVQ4?=
 =?utf-8?B?bS9lQzVvL2lUd3VsVkw5WFVTRS9jbCtZaE9wTVJlNWVWVEh1TVdzK1BPQUph?=
 =?utf-8?B?Y1RLdGcvcEcyYTlDSmlZUHNwa0ZkNEZFU3NVRjlua2owK1pNSVpmOFVjSlF6?=
 =?utf-8?B?ajhlZXNSQzlCc2RsNkVSN2hvODdFRnBqTHhEY08zSytkTnhpWGJOcCtCUk9u?=
 =?utf-8?B?ZlVmc3RZSmV5UlF3MjBvSWlXbHZRU1l6bWhUWksra2NybWc1NmF2eERwN1Ns?=
 =?utf-8?B?N21Yemw4UVlkVjVSLzdGUyszZmtWY2NlVEx5VUNsZUxONGpxK0R3cHk2R1k1?=
 =?utf-8?B?VWhSdkVxbjBJcnVlNExJZjV2ZjRJN2Y4RXhoTjdXRFExK3dOZStCNjF6TDBM?=
 =?utf-8?B?RG54czdYMnZOaGl1dzYyZHhPcjRRQ0VsSDJNS0FJWWJTc0N5SFZQeWlkRXJl?=
 =?utf-8?B?QUVNeWhpVWRZeXpFVkZRSmwyZm9Ja1lmM2V1VnU1MHVDSDN3TVdXZk93ckNI?=
 =?utf-8?B?a0k2Wmc0aFJaQ1RJUW9rekJWNWRxMFNCektRa1FIdjZuVDJ4dUhsUnFRWHh1?=
 =?utf-8?B?VzI3aFYzQ1ZWZmFRMDdTenl0TENFK1czSDMvZFpWQnovS1lyR3k1dDFLdkVR?=
 =?utf-8?B?eHYrNXRIVnEyVlVQNklhUzFlQWZQRVhsc3VmRjNwbzFGK2lYeVphQVRpTVd4?=
 =?utf-8?B?T1NJRm9TQTlycTNpYVN6ZGhDdkQ5d09kM1k0WDZXUno1MEZ6SVZ3dUZCL1M5?=
 =?utf-8?B?andjYXlBL1QwMU9xSGJNcXBpNFlpMHVZY2NXQjg2bWhOb0RlQWhic2FxL3I4?=
 =?utf-8?B?b2VLa1B2UjBwdTZLRytXUGlQRUIzb01NWUxlTE9BanNIS1JWQi8rbzhXNTYx?=
 =?utf-8?B?UmlPWjhTUkZkMGdNVE9uNnExZXFQZUg2ZTljTWxkdVVCM25RN0UvTlZEd1BX?=
 =?utf-8?B?c2N3ZUNaelRnWEtxdWVwY05kc29xUVRpL216UTloQnhOZWR2dFhmK2FZRktL?=
 =?utf-8?B?dSt6MTJ5SFNtelFNWktCWS9IRHUvQ0dFd3RicDFkMlhuYkhmRHRnQmJWaGpX?=
 =?utf-8?B?UXRIQWZraStvQW5HZmhqdWVFRU1wWmdSWmdNVVR0N2N2eGhUcXNRREtrUDNS?=
 =?utf-8?B?MmtFZ0phbXRaeEo4eHZIZVV6UGNzc2dLb1NkU1piVUlMMVo5UTBOSHIzclQ1?=
 =?utf-8?Q?jZy5k5ofAgSFyIfEmBiIsYwc14YtElgLH/M4biG9gxk2?=
Content-ID: <C37BD80F6AC3AD4F96B343A23885F3EF@namprd13.prod.outlook.com>
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fca9c76-46d1-4de4-d516-08db9b877050
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Aug 2023 22:57:00.9733 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +ONSZeoDl/unofKKR+/pkvDJN4550ndMAO5dfYTSHUrCeXd1XC2FWo9f/QPaE6Wic87aaQ5x7rr20T1mJj7qYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR13MB6077
Received-SPF: pass client-ip=2a01:111:f400:7ea9::707;
 envelope-from=pmsjt@texair.net;
 helo=NAM02-SN1-obe.outbound.protection.outlook.com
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

DQoNCj4gT24gQXVnIDEyLCAyMDIzLCBhdCAxMTowNCwgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0
eiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4gd3JvdGU6DQo+IA0KPiBIaSBEYW5pZWwh
DQo+IA0KPiBPbiBGcmksIDIwMjMtMDgtMTEgYXQgMTc6MzEgKzAyMDAsIERhbmllbCBLaXBlciB3
cm90ZToNCj4+IE9uIEZyaSwgQXVnIDExLCAyMDIzIGF0IDA0OjEwOjE0QU0gLTA3MDAsIE9saXZl
ciBTdGVmZmVuIHdyb3RlOg0KPj4+IFF1b3RpbmcgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiAo
MjAyMy0wOC0xMSAxMDozMjoxNykNCj4+Pj4gSGkgT2xpdmVyIQ0KPj4+PiANCj4+Pj4gT24gRnJp
LCAyMDIzLTA1LTI2IGF0IDEzOjM1ICswMjAwLCBPbGl2ZXIgU3RlZmZlbiB3cm90ZToNCj4+Pj4+
IFRoZXJlIGFyZSAzIGltcGxlbWVudGF0aW9ucyBvZiBhIEdVSUQgaW4gR3J1Yi4gUmVwbGFjZSB0
aGVtIHdpdGggYQ0KPj4+Pj4gY29tbW9uIG9uZSwgcGxhY2VkIGluIHR5cGVzLmguDQo+Pj4+PiAN
Cj4+Pj4+IEl0IHVzZXMgdGhlICJwYWNrZWQiIGZsYXZvciBvZiB0aGUgR1VJRCBzdHJ1Y3RzLCB0
aGUgYWxpZ25tZW50IGF0dHJpYnV0ZQ0KPj4+Pj4gaXMgZHJvcHBlZCwgc2luY2UgaXQgaXMgbm90
IHJlcXVpcmVkLg0KPj4+Pj4gDQo+Pj4+PiBTaWduZWQtb2ZmLWJ5OiBPbGl2ZXIgU3RlZmZlbiA8
b3N0ZWZmZW5AcmVkaGF0LmNvbT4NCj4+Pj4+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPg0KPj4gDQo+PiBbLi4uXQ0KPj4gDQo+Pj4+IEFjY29yZGlu
ZyB0byBbMV0sIHRoaXMgY2hhbmdlIGJyb2tlIEdSVUIgb24gaWE2NDoNCj4+Pj4gDQo+Pj4+IFdl
bGNvbWUgdG8gR1JVQiENCj4+Pj4gDQo+Pj4+IDcgMCAweDAwMDA2QiAweDAwMDAwMDAwMDAwMDAw
MUUgdW5leHBlY3RlZCB0cmFwDQo+Pj4+IDcgMCAweDAwMDA2NiAweDAwMDAwMDAwMDAwMDAwMUUg
dHJhcCB0YWtlbiwgbnVtYmVyIGluIGV4dCBQRQ0KPj4+PiA3IDAgMHgwMDAwM0MgMHgwMDAwMDAw
MDAwMDA1QTAwIHRyYXAgdGFrZW4sIG9mZnNldCBpbiBleHQgUEUNCj4+Pj4gDQo+Pj4+IEkgYXNz
dW1lIHRoaXMgaXMgYmVjYXVzZSBvZiB0aGUgc3RyaWN0IGFsaWdubWVudCByZXF1aXJlbWVudHMg
b24gaWE2NC4NCj4+Pj4gDQo+Pj4+IENvdWxkIHlvdSBoYXZlIGEgbG9vaz8NCj4+PiANCj4+PiBJ
IGFtIHZlcnkgc29ycnkgZm9yIHRoaXMgbWlzdGFrZS4NCj4+PiBNeSBnb2FsIHdhcyB0byB1bmlm
eSB0aGUgdHdvIEdVSUQgdHlwZXMgd2UgaGFkIGluIGdydWIgYnV0IEkgbWlzc2VkIHRoZQ0KPj4+
IGZhY3QgdGhhdCBpbiBteSAic29sdXRpb24iIHRoZSBhbGlnbm1lbnRzIGFyZSBub3QgY29ycmVj
dCBpbiBhbGwgY2FzZXMuDQo+Pj4gDQo+Pj4gVGhlIHF1aWNrZXN0IHdheSBvdXQgY291bGQgYmUg
dG8gcmV2ZXJ0IHRoZSBHVUlEIHVuaWZpY2F0aW9uIGFuZCBwcmludGYNCj4+PiBmb3JtYXQgc3Bl
Y2lmaWVyIGNvbW1pdHM6DQo+Pj4gDQo+Pj4gNmFkMTE2ZTVmIGd1aWQ6IE1ha2UgdXNlIG9mIEdV
SUQgcHJpbnRmIGZvcm1hdCBzcGVjaWZpZXINCj4+PiBmODJkYmYyYmQga2Vybi9taXNjOiBBZGQg
YSBmb3JtYXQgc3BlY2lmaWVyIEdVSURzDQo+Pj4gMDZlZGQ0MGRiIGd1aWQ6IFVuaWZ5IEdVSUQg
dHlwZXMNCj4+PiANCj4+PiBBbmQgdXNlIHRoZSBleHBsaWNpdCwgbG9uZy13aW5kZWQgZm9ybWF0
IHN0cmluZyBmb3IgcHJpbnRpbmcgdGhlIEdVSUQNCj4+PiBpbiB0aGUgYmxpIG1vZHVsZSBpbnN0
ZWFkIChhZGRlZCBpbiB0aGUgY29tbWl0cyBmb2xsb3dpbmcgdGhvc2UpLg0KPj4+IA0KPj4+IEkg
YW0gb3BlbiB0byBzdWdnZXN0aW9ucyAvIGNvbW1lbnRzLg0KPj4gDQo+PiBBZHJpYW4sIGNvdWxk
IHlvdSBjaGVjayB3aGF0IHdpbGwgaGFwcGVuIHdoZW4geW91IGFkZCBhbGlnbm1lbnQgdG8gdGhl
DQo+PiBncnViX2d1aWRfdCBhcyBpdCB3YXMgc3VnZ2VzdGVkIGJ5IEZyYW5rIGhlcmUgWzJdPw0K
Pj4gDQo+PiBQZXJzb25hbGx5IEkgd291bGQgYXZvaWQgYWRkaW5nIGFub3RoZXIgR1VJRCB0eXBl
IHdpdGgganVzdCBhbGlnbm1lbnQNCj4+IHJlcXVpcmVtZW50IGFzIHRoZSBkaWZmZXJlbmNlLiBN
YWtpbmcgb25lIEdVSUQgdHlwZSB3aXRoIGFsd2F5cyBlbmZvcmNlZA0KPj4gYWxpZ25tZW50IHNo
b3VsZCBub3QgY29zdCB1cyBhIGxvdC4gT3Igd2UgY2FuIGVuZm9yY2UgYWxpZ25tZW50IG9uIEVG
SQ0KPj4gcGxhdGZvcm1zIG9ubHkuDQo+IA0KPiBNeSBJdGFuaXVtIGhhcmR3YXJlIGlzIG5vdCBh
dmFpbGFibGUgZm9yIGJvb3Rsb2FkZXIgdGVzdHMgYXQgdGhlIG1vbWVudCwgc28gSSB3b3VsZA0K
PiBsaWtlIHRvIGFzayBQZWRybyBNaWd1ZWwgSnVzdG8gb3IgRnJhbmsgU2NoZWluZXIgdG8gdGVz
dCB0aGUgcHJvcG9zZWQgZml4Lg0KDQoNClRoZSByZWFzb24gdGhhdCBiZWZvcmUgdGhpcyB1bmlm
aWNhdGlvbiB0aGVyZSB3ZXJlIGEgcGFja2VkIGFuZCBhbGlnbmVkIHR5cGVzIHN1Z2dlc3QgdGhh
dCB0aGUgcGFja2VkIHR5cGUgd2FzIG5lY2Vzc2FyeSBpbiBzb21lIGNhc2VzLiBGcmFuayBoYWQg
c2hhcmVkIHRoZSBjb25jZXJuIGFnYWluc3QgaGlzIG93biBzdWdnZXN0aW9uIHRoYXQgY2hhbmdp
bmcgdGhlIHVuaWZpZWQgdHlwZSB0byBiZSBhbGlnbmVkIChhcyBvcHBvc2l0ZSB0byBwYWNrZWQp
IHdvdWxkIGxpa2VseSByZWdyZXNzIHRoZSBjYXNlcyB3aGVyZSB0aGUgcGFja2VkIG1pZ2h0IGJl
IG5lZWRlZC9leHBlY3RlZC4NCg0KSnVzdCBmb3Iga2lja3MsIEkgZ2F2ZSBpdCBhIHRyeToNCg0K
YGBgDQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3R5cGVzLmggYi9pbmNsdWRlL2dydWIvdHlw
ZXMuaA0KaW5kZXggMGQ5NjAwNmZlLi5mZjQxNWM5NzAgMTAwNjQ0DQotLS0gYS9pbmNsdWRlL2dy
dWIvdHlwZXMuaA0KKysrIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgNCkBAIC0zNzYsNyArMzc2LDcg
QEAgc3RydWN0IGdydWJfZ3VpZA0KICAgZ3J1Yl91aW50MTZfdCBkYXRhMjsNCiAgIGdydWJfdWlu
dDE2X3QgZGF0YTM7DQogICBncnViX3VpbnQ4X3QgZGF0YTRbOF07DQotfSBHUlVCX1BBQ0tFRDsN
Cit9IF9fYXR0cmlidXRlX18gKChhbGlnbmVkKDgpKSk7DQogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9n
dWlkIGdydWJfZ3VpZF90Ow0KIA0KICNlbmRpZiAvKiAhIEdSVUJfVFlQRVNfSEVBREVSICovDQpg
YGANCg0KQXMgaHlwb3RoZXNpemVkLCB0aGVyZSBhcmUgcGxhY2VzIHdoZXJlIHRoZXNlIHN0cnVj
dHMgKG5vdyB1bmlmaWVkKSBhcmUgZXhwZWN0ZWQgdG8gYmUgcGFja2VkLCBtZWFuaW5nIHRvIGhh
dmUgYW4gYWxpZ25tZW50IG9mIDEgKGV2ZW4gc21hbGxlciB0aGFuIHRoZSBuYXR1cmFsIGFsaWdu
bWVudCBvZiBpdHMgbGFyZ2VyIG1lbWJlcikuDQoNCk9uZSBvZiB0aGUgY2FzZXMgd2hlcmUgdGhl
IGRlcGVuZGVuY3kgaXMgcHJlc2VudCBpcyBpbiB0aGUgZ3J1Yl9ncHRfcGFydGVudHJ5IHN0cnVj
dHVyZS4gVGhpcyBzdHJ1Y3R1cmUgaXMgcGFja2VkIGFuZCBpbmNsdWRlcyBhIEdVSUQgZmllbGQu
IE9uZSBzdHJ1Y3Qgb2YgYW4gZW5mb3JjZWQgYWxpZ25tZW50IOKAmW7igJkgY2Fubm90IGhvc3Qg
YSBtZW1iZXIgd2l0aCBlbmZvcmNlZCBhbGlnbm1lbnQg4oCYbeKAmSB3aGVyZSBtID4gbi4gVGh1
cywgYW4gOCBieXRlIGFsaWduZWQgZ3J1Yl9ndWlkIGNhbm5vdCBiZSBob3N0ZWQgaW5zaWRlIGEg
MSBieXRlIGFsaWduZWQgZ3J1Yl9ncHRfcGFydGVudHJ5Og0KDQpgYGANCkluIGZpbGUgaW5jbHVk
ZWQgZnJvbSBncnViLWNvcmUvZGlzay9sZG0uYzoyNjoNCi4vaW5jbHVkZS9ncnViL2dwdF9wYXJ0
aXRpb24uaDo3MDoxOiBlcnJvcjogYWxpZ25tZW50IDEgb2Yg4oCYc3RydWN0IGdydWJfZ3B0X3Bh
cnRlbnRyeeKAmSBpcyBsZXNzIHRoYW4gOCBbLVdlcnJvcj1wYWNrZWQtbm90LWFsaWduZWRdDQog
ICA3MCB8IH0gR1JVQl9QQUNLRUQ7DQogICAgICB8IF4NCi4vaW5jbHVkZS9ncnViL2dwdF9wYXJ0
aXRpb24uaDo3MDoxOiBlcnJvcjogYWxpZ25tZW50IDEgb2Yg4oCYc3RydWN0IGdydWJfZ3B0X3Bh
cnRlbnRyeeKAmSBpcyBsZXNzIHRoYW4gOCBbLVdlcnJvcj1wYWNrZWQtbm90LWFsaWduZWRdDQpg
YGANCg0KTm93LCB3ZSBjb3VsZCBnbyB0aGlzIHJhYmJpdCBob2xlIG9uIGFuZCB0cnkgdG8gaGFj
ayBncnViX2dwdF9wYXJ0ZW50cnksIG9yIHNwZWNpYWwtY2FzZSB0aGUgR1VJRCBpbnNpZGUgZ3J1
Yl9ncHRfcGFydGVudHJ5IHRvIGJlIHBhY2tlZOKApiBidXQgYXQgd2hpY2ggcG9pbnQgd2lsbCBJ
IGp1c3QgZW5kIHVwIHdpdGggdGhlIHRoaW5nIHdlIHdlcmUgdHJ5aW5nIHRvIGF2b2lkOiBtb3Jl
IHRoYW4gb25lIGRlZmluaXRpb24gb2YgR1VJRD8NCg0KPiANCj4gVGhhbmtzLA0KPiBBZHJpYW4N
Cj4gDQo+IC0tIA0KPiAuJydgLiAgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eg0KPiA6IDonIDog
IERlYmlhbiBEZXZlbG9wZXINCj4gYC4gYCcgICBQaHlzaWNpc3QNCj4gIGAtICAgIEdQRzogNjJG
RiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAwMDA2IDc0MjYgM0IzNyBGNUI1IEY5MTMNCg0KX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
