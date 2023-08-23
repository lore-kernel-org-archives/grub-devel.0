Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13F53EE4993
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 12:20:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYmqP-0007xo-6w; Wed, 23 Aug 2023 08:20:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYmqM-0007xP-Qv
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:20:14 -0400
Received: from mail-am0eur02on2091.outbound.protection.outlook.com
 ([40.107.247.91] helo=EUR02-AM0-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYmqK-0000Iy-Oh
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:20:14 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=U8oazEvrkYfBjbqpJQf8EFYkrJ9EteiRJJm3k4e1fxbAqxaizRAUNBToT29uRfWCZp2FII0t71CyQq/3uLYLD3P5wyVkJPpaqE3HLdsrm1k3BCIIte9dSuONZZAy9Ns/GLZpMUd36/ijU5fOL1nDtq/cFCWXkF4E/ku/+wP4mgWudWJBNH4NEpaSCO/VPepLmMbXAB1M6WoZlKO0fao60fiswjYKgVpCohE7DBkvdOak2hrbOd30XHUooLv1UadOMZk/roODOP5BPRKwka/0yw1Gfk4VQHkykZATUwuiiPHSEyrzBmFnMnzmNqc7Op+QAS3a9dKdmI39/6gYyg0Q4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T0fuWmfLnW5Rz+AfDtd3W5q0B+UghpEwwtjFo7jocmY=;
 b=E2KfHSyVXzpJUnQH9WHUY5lNpBUlR5rzZvgG7YNTsAvFjkemhz2BsRaUglMTqzSX5i4z+icylqlPqczRNjC7Vdwn0sIOOdcY4J+F6lKbvwwpqsi2qZkUvK1JGjidrvKefylW0HoyVzoUujdpLAdpV8sZz8NvVWQkzTKLCp3lPoJmIKZAk070+2Ci2JlLyL18BGKOk8PET7fesYJAQ/+7jQRA5hwcfWXIPA90dGtLuD7GdkahK+kdvL5ZxTw1nEG9oyOGw90Fh/hHaUmow+9GZak9+bQnGG+jRgYkxRl6po5r6BnW+DawqaQDmSM8pM7jU4NEeyUW4NNfiHPhuLg6lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T0fuWmfLnW5Rz+AfDtd3W5q0B+UghpEwwtjFo7jocmY=;
 b=pAs/8FqbLpUXIrHdxIkn9KvXsqTKf9KQ3fwhZqWqD7HHLVAu9CKUTOtqu3P+7CwiqP07kwPmo05f2+ABCX7EpNygIDtmHdlUfgCvVPqCyOsywjv5Ja/gcrVriTQ3stGp/8eCV67y2W18Jgdrc2sSgbo66NAexIxxByLMiFHJFsw=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by AS4PR10MB5199.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b2::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Wed, 23 Aug
 2023 12:20:09 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Wed, 23 Aug 2023
 12:20:09 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: "development@efficientek.com" <development@efficientek.com>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: Re: [PATCH v5 16/16] fs/ntfs: Simplify to use
 grub_utf16_to_utf8_alloc()
Thread-Topic: [PATCH v5 16/16] fs/ntfs: Simplify to use
 grub_utf16_to_utf8_alloc()
Thread-Index: AQHZ1UEmWY2YqW2uQEuwXkyWtFS2RK/22ioAgADzoYA=
Date: Wed, 23 Aug 2023 12:20:09 +0000
Message-ID: <3e284aa88595084de3c0d9b80025f2aba3011dd8.camel@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-17-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JO+DgyjvCv_LWv-6VN=GoE3my=OtM6SW47hUsMFUhL-Sw@mail.gmail.com>
In-Reply-To: <CAEaD8JO+DgyjvCv_LWv-6VN=GoE3my=OtM6SW47hUsMFUhL-Sw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|AS4PR10MB5199:EE_
x-ms-office365-filtering-correlation-id: 3f928b86-2a46-4f6e-f444-08dba3d34ad8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: FsJ8czrXS+24yYxOpqfNf80Hb3CI9AlAPu0VvQBKW6JXNN6kvaQdMTM3dOo08gi104zwGwGxZRXhamg8DjbWPVAApGNPyEI+tfpY0c/xkvmyT/1XT8StS4SvDQEF0Vp3jE7q0oYvUETMv2MYEBtIfcj8AF1j6ydt97XewfLHCqhM7Q9R2qq0wLmj2hLEfXqP9QlOppPiNuwRp4HilPQNhpjshuKA5cqgAmU2k9SV6W+YwYc/9fxKzF+Kohww0AmfHMe69F016IL+ZpsESaRzMFEUO+c1/i+UYc716DtCijNF+Nt+mh4tOBvmavqRyLyt0tKh2zShxnTKVWLAt86xEzAy/budIxhhyOFzBA6SmbdJbnxBqivXUD4bZVIgv0uHU5CIMinklp6WGhZ01JBS+DZavuGW++UO+tn7NSHedgfvM+lGgFDdRpc/5sZr1Y0DqaWIEQcmGPJ1sRDoU15l6kt9z4dsRVpiYJqDChCKrYdGdge3fuh+fuH/Ls18TjnZPq5SUq0d3AGatAXVx2p52a7gWXdYkwzh04DIDe1qtS8RzMJkVCRfGZZFL+FcMIpKUYoB3W/wRGDQNek/3boTfDwhI98uhnGWHkBuMBMiQ0o=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(396003)(366004)(39830400003)(376002)(346002)(1800799009)(186009)(451199024)(54906003)(76116006)(6916009)(66476007)(66446008)(64756008)(66946007)(6512007)(316002)(66556008)(91956017)(8676002)(8936002)(2616005)(966005)(4326008)(36756003)(41300700001)(478600001)(122000001)(71200400001)(38100700002)(6506007)(38070700005)(6486002)(83380400001)(66574015)(2906002)(86362001)(44832011)(5660300002)(26005);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RU9NTS9oUURaV2RHaU9KdHdVdHhBSWp5NTVSRFUvdXdQVmNuMndJanVXeDBU?=
 =?utf-8?B?MXlqRTZqRHZVV1FEZ09KcU5HWjMySy9QWkZpWWc1SVZEbUhneTFJbTNMcGNt?=
 =?utf-8?B?SnFmQ2czV1pKNXVyTU9zYks1SThyWDh6U0liTTlsMmFtODRSbVc0NDZ2bzFB?=
 =?utf-8?B?RFFqSDE4NHZDbmdCT0s4dWxkcVoydWNTeUxSSVRlb0tDOWRIanYzdTZJS0Jn?=
 =?utf-8?B?U3o2M0xydmRvRTFwVEpOVnNlNS94TkwvS0s2OVZ4WkJNRllTYmlya3g5UkFI?=
 =?utf-8?B?dkdXVktDY2tYQTJqdy9samROTmFDOUp6NXFTK2wrc2RFNHo3RjdNM1FqSXZN?=
 =?utf-8?B?V1h3RGZuTDV2UC9GL1h1N01yZ1BLQURVdWI4QVlZRGlTc0xQV2FYV2ZscE4y?=
 =?utf-8?B?bm1qalZMSkRicmR1QlQxbnZkcUxKVlpOemhvQ0g0ZVRTbEtkNHJBRG1aWGFF?=
 =?utf-8?B?UmZvMk5SaytGcDMwYnhTZEExcWFwN2tqWVRyNDFNZllzOUl6akxqRUVvcDFm?=
 =?utf-8?B?QzYyUWJld0xHSVA1Q3VQK01pTmNtbmd3Y1pKdjRlTnFubjl3MTM2MDBPKzRE?=
 =?utf-8?B?SDJnb3ZEWUVSZ0tiWVRRdHkrL0pzTURnKy96MzFseFdYa2pDU2hlKzgrcnRL?=
 =?utf-8?B?eDBPWFoxN1ZKVVlwcFQ0V0dTNXYvcG92U21TdC82azhwVTBqNENhcTh5dWNL?=
 =?utf-8?B?OFgvTTh0MUZ2OEswam85QUhLaXF6RnB5NXo4M0Z5ZWgwb1hGRkU1WjhONkIr?=
 =?utf-8?B?cDNCZ1ExUTFZc0hhTVRFMkhWbWJNbkEwTHNVYzROUHMzcmJqM1BsSllUMW8y?=
 =?utf-8?B?amw5MCtzWnNLSzVtZkk5NmZFVkUzVXBqTXpEV0lpZHl4cU9QdjJ0cmJjVXJv?=
 =?utf-8?B?bHczOW50bFV3cGY4eXMrdmp4TDlBbG5FNDZzQmwyY2ZERDdxSXgyRWdwS20y?=
 =?utf-8?B?Tjgxdy9rc0tWM0Fnbk9peXpKN3FrSWVoOFZlb0ZOMHREVzQwWGFoajVsNUFF?=
 =?utf-8?B?cUtmRFNRVWlOa1RLRlM3TU1oV0Z5bktaVlAxT2haMmVEMFVBUEdyelZkbG16?=
 =?utf-8?B?QXl5Ri9LRWJVdXppcmhJeGdiTHd1OEs5ZEp4QWJrNkJBZmJ5TU1VbGxwckpZ?=
 =?utf-8?B?b0MydFUrZmF6ZnVYWGN4QXhoWHFzaTNiNExmT216Z2g0WTdBNXNUay9zOFhr?=
 =?utf-8?B?TnNuQkxBczFzQkV6dERUT1ZrTDNWVHNqVVptSVVWRm9lY1gzNlIrMmNQWXFX?=
 =?utf-8?B?TmV2VnEzMC9CdEJORjRuU3piUWd1aVhtckxkSkhsaFdmbFRDQjhDNVVidmZU?=
 =?utf-8?B?anAyMlh6UHhZeWtiWEROS2hTcThlaGUxdXVYa3dIWm5kakZlRXUrRUE5VU1o?=
 =?utf-8?B?V3FMYkxkemJ6SW1zYmdtU0hOcDBkYUR2Y3VMWUhmWnpZeFFEbDZER3kvNGdp?=
 =?utf-8?B?bDNranBEMjZzdUI5UzZTWE04bFVqUkM5MUJjUUhpa3pYU1JsNGF0OHQ2TmVM?=
 =?utf-8?B?cDZTWG9QRUd3RlVsRDlad2NiWDhZcjBiY1pzN2cxUWZUeU12RmxmbkFYOUhD?=
 =?utf-8?B?TWdmQVoyMEQwbTlFTVFhdnE4ZmZ5Z0VuWklkZGhRWmJOd3V1eDJpT1ZTMlRn?=
 =?utf-8?B?Z0RpeFNwcGtaZUs5R0M1TjFHbzNnNC8rZXMyeGJYYmg1ektkeXdiam5Hdkxa?=
 =?utf-8?B?YjFNYUZ0MUlGZk9yazd4TEVCb2FQMUJKZDVSS2lQNkpSdVNVa3RXRERPcDRZ?=
 =?utf-8?B?amRiK2o4TFo0SmhSa25NenZNY0E0dTJCYVBiaVc2bk5oUlR2MlI0Z3QrSk0w?=
 =?utf-8?B?TWdiS0dJOGpvaUU5T0QzdDhNcWZndFQ0VlM5UExOTjRFb2pBcWNIOTQ5NTRk?=
 =?utf-8?B?dWRiWHhTWXR4TkljNTc5SWdiN1h4RUJkSTNDNHNxbGxHZmF2bEhxSUlRRys4?=
 =?utf-8?B?SkMxUVhSTjBUV3E2OTdZRktsd2RHSzB0RGIrN1REU2l4WUVVbzZNTmFWMkdx?=
 =?utf-8?B?ZEhrTDJMY0FFV0xQR2dUR0RZRzgzcW5jVFVma2FaMHI2L0swM1Y1ajg1bzkr?=
 =?utf-8?B?eW5sVzFLc1AxQ3NjODJxZDFyclNQL0ErOTVwSXhMQVN6aDk2YllWR294bTdu?=
 =?utf-8?B?TEFhM3ZIaVZya2VGaXVqL3RVbzZsbTh4RURLa2cwTHQ4VnYxWXRVVUNsZDh5?=
 =?utf-8?Q?QD2CA98rPsnMavcl4HqPszA=3D?=
Content-ID: <378A28E085E72D488F8A4187F458C160@EURPRD10.PROD.OUTLOOK.COM>
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f928b86-2a46-4f6e-f444-08dba3d34ad8
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Aug 2023 12:20:09.1802 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2DTBfkRyfCidRD1U7IwKFjHmJVi03nuyp/N9BQHz5xhSqg7qN04FCPjHyG9SX1ppNiqs7XKxSdBEL1bHF5bf/AkOCV+e8t7biMrIxDItNO8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5199
Received-SPF: pass client-ip=40.107.247.91;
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

SGkgVmxhZGltaXIsDQoNCk9uIFR1ZSwgMjAyMy0wOC0yMiBhdCAyMzo0OCArMDIwMCwgVmxhZGlt
aXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6DQo+IFdvdWxkIGl0IGJlIGVhc2llciB0byBj
aGFuZ2UgYWxsIGNhbGwgc2l0ZXMgdG8gdXNlDQo+IHV0ZjE2X3RvX3V0ZjhfYWxsb2M/DQoNClBs
ZWFzZSBub3RlIHRoYXQgZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jIGFuZCBncnViX3V0ZjE2X3Rv
X3V0ZjggYXJlDQpib3RoIGlubGluZS4gVGhlcmUgYXJlIDMgaW52b2NhdGlvbnMgb2YgZ2V0X3V0
ZjggZnVuY3Rpb24gaW4gbnRmcw0KbW9kdWxlLiBBbGwgMyBwbGFjZXMgd291bGQgZXhwYW5kIHdp
dGggZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jIGFuZA0KZ3J1Yl91dGYxNl90b191dGY4IGNvZGUs
IGNhdXNpbmcgaW5jcmVhc2Ugb2YgLm1vZCBmaWxlIHNpemUuDQoNCg0KV2l0aCBCZXN0IFJlZ2Fy
ZHMsDQpWaXRhbHkuDQoNCj4gDQo+IExlIG1hci4gMjIgYW/Du3QgMjAyMywgMjM6NDAsIFZpdGFs
eSBLdXptaWNoZXYNCj4gPHZpdGFseS5rdXptaWNoZXZAcnRzb2Z0LmRlPiBhIMOpY3JpdMKgOg0K
PiA+IFRyYW5zZm9ybSBnZXRfdXRmOCgpIGZ1bmN0aW9uIHRvIHVzZSBncnViX3V0ZjE2X3RvX3V0
ZjhfYWxsb2MoKQ0KPiA+IGhlbHBlciBmdW5jdGlvbiB0byBjb252ZXJ0IHN0cmluZ3MgZnJvbSBV
VEYtMTYgdG8gVVRGLTguDQo+ID4gDQo+ID4gU2lnbmVkLW9mZi1ieTogVml0YWx5IEt1em1pY2hl
diA8dml0YWx5Lmt1em1pY2hldkBydHNvZnQuZGU+DQo+ID4gLS0tDQo+ID4gwqBncnViLWNvcmUv
ZnMvbnRmcy5jIHwgMTggKy0tLS0tLS0tLS0tLS0tLS0tDQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDE3IGRlbGV0aW9ucygtKQ0KPiA+IA0KPiA+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZnMvbnRmcy5jIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYw0KPiA+IGluZGV4IDFiZWUz
NWU4Ny4uOTI1OGVhODM1IDEwMDY0NA0KPiA+IC0tLSBhL2dydWItY29yZS9mcy9udGZzLmMNCj4g
PiArKysgYi9ncnViLWNvcmUvZnMvbnRmcy5jDQo+ID4gQEAgLTU1MiwyMyArNTUyLDcgQEAgZnJl
ZV9maWxlIChzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKm1mdCkNCj4gPiDCoHN0YXRpYyBjaGFyICoN
Cj4gPiDCoGdldF91dGY4IChncnViX3VpbnQ4X3QgKmluLCBncnViX3NpemVfdCBsZW4pDQo+ID4g
wqB7DQo+ID4gLcKgIGdydWJfdWludDhfdCAqYnVmOw0KPiA+IC3CoCBncnViX3VpbnQxNl90ICp0
bXA7DQo+ID4gLcKgIGdydWJfc2l6ZV90IGk7DQo+ID4gLQ0KPiA+IC3CoCBidWYgPSBncnViX2Nh
bGxvYyAobGVuLCBHUlVCX01BWF9VVEY4X1BFUl9VVEYxNiArIDEpOw0KPiA+IC3CoCB0bXAgPSBn
cnViX2NhbGxvYyAobGVuLCBzaXplb2YgKHRtcFswXSkpOw0KPiA+IC3CoCBpZiAoIWJ1ZiB8fCAh
dG1wKQ0KPiA+IC3CoCDCoCB7DQo+ID4gLcKgIMKgIMKgIGdydWJfZnJlZSAoYnVmKTsNCj4gPiAt
wqAgwqAgwqAgZ3J1Yl9mcmVlICh0bXApOw0KPiA+IC3CoCDCoCDCoCByZXR1cm4gTlVMTDsNCj4g
PiAtwqAgwqAgfQ0KPiA+IC3CoCBmb3IgKGkgPSAwOyBpIDwgbGVuOyBpKyspDQo+ID4gLcKgIMKg
IHRtcFtpXSA9IGdydWJfbGVfdG9fY3B1MTYgKGdydWJfZ2V0X3VuYWxpZ25lZDE2IChpbiArIDIg
KiBpKSk7DQo+ID4gLcKgICpncnViX3V0ZjE2X3RvX3V0ZjggKGJ1ZiwgdG1wLCBsZW4sIFVURjE2
X0NQVSkgPSAnXDAnOw0KPiA+IC3CoCBncnViX2ZyZWUgKHRtcCk7DQo+ID4gLcKgIHJldHVybiAo
Y2hhciAqKSBidWY7DQo+ID4gK8KgIHJldHVybiAoY2hhciAqKSBncnViX3V0ZjE2X3RvX3V0Zjhf
YWxsb2MgKGluLCBsZW4sIFVURjE2X0xFKTsNCj4gPiDCoH0NCj4gPiANCj4gPiDCoHN0YXRpYyBp
bnQNCj4gPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0K
PiA+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0DQo+ID4gR3J1Yi1kZXZlbEBnbnUub3JnDQo+ID4g
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbA0KDQpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
