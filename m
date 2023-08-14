Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5FA36C001B0
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 22:21:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVfv7-0003Fm-Lr; Mon, 14 Aug 2023 18:20:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qVfua-0003AQ-9Z
 for grub-devel@gnu.org; Mon, 14 Aug 2023 18:19:44 -0400
Received: from mail-co1nam11on2132.outbound.protection.outlook.com
 ([40.107.220.132] helo=NAM11-CO1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qVfuY-0005il-F3
 for grub-devel@gnu.org; Mon, 14 Aug 2023 18:19:44 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=E3DIjR+oTr2W2IUZDEqnsNeHhCiI1reG6A2glHjlJiRQpSU0uAh/hQVpheDXE6Ya37JuJVc1D5NBS/fP7856FT8SAxGVX49F+prYUX79Pgjd5SwGkQreX5ijWNfdVE+vYl3nFtsaXOYLFFznLE/2/z0VXkCMb9CjwDFVAUC0W2JFUzoLJdLVrM9RtpDNmb9tWMHGs1xhfk97+N0a3mmaHuX9Xy7lvCnl/Bfwm1TwAwG8E30HyCslcWOh6hlYOSvkqV72IF1UM0SYS8khkudAeseZ2tAIEYBTseqg8yH11ycB/4NKq9ODu8M3z52x/jXyy4a8wFG44tlm3BkBK1ZEDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0reUah4LQL1KnD3HV1TLkUwnaTg8/mad18hWpmfkwOY=;
 b=kPNTKHXX9lm94/2cYJeJBO1wT26NjM5oN7ePLeHhj3Db/opg64/RRsbpP0YO3VW/YCVookK30zL1iWhQsGvh1LrOK+U77TbXuta0StihJ9xo1HRm3/oBW3nqsZreWC3Mc20PS2LIlh46mBPw8L0pSizV47zLr3NByhkKH1KhZRwdYrN9H/QmwgoRJegIXsr7vhcmju6jKtlJpz7e//6r6PnVZyoxkIpcLEgYRVr448YlHcyBm8w4mJXsY7t6+bLYfXqC2htfAP8F689IrAfRGdgxrU4H2ThQMhQIvG4RKDIC3B6s+F8KCRP6rFYdwTqCmRDjoNRokaZ+rnuEQWXpQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0reUah4LQL1KnD3HV1TLkUwnaTg8/mad18hWpmfkwOY=;
 b=Wq1PwBVI3LVSvuLXlL5c1vsKIZlx6qyjiMbB4alSb6Bk+NfVuso8ezaZgvQ+MITk+J5jQmiraZvSnvsHB44Ck4UY6lytM/PMfungrlCFcJjaYsQQhHwkY9uAZ5rYiMSGAqHJ9jySk30+LYy3FpNxrEEwGp9DKiogtaEkTTFInVA=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by SN4PR13MB5373.namprd13.prod.outlook.com (2603:10b6:806:20c::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6652.30; Mon, 14 Aug
 2023 22:19:36 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c%4]) with mapi id 15.20.6678.025; Mon, 14 Aug 2023
 22:19:35 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: Frank Scheiner <frank.scheiner@web.de>
CC: Oliver Steffen <osteffen@redhat.com>, Ard Biesheuvel <ardb@kernel.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, The development of
 GNU GRUB <grub-devel@gnu.org>, Gerd Hoffmann <kraxel@redhat.com>, Laszlo
 Ersek <lersek@redhat.com>, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Thread-Topic: [PATCH v9 02/11] Unify GUID types
Thread-Index: AQHZzC5ikNOV4ngCbk++vpqWn2aG36/k8HAAgABI+oCAAbz7AIAAUcwAgABLoACAAEhvgIACXzKAgAAKtYCAABxMOA==
Date: Mon, 14 Aug 2023 22:19:35 +0000
Message-ID: <D33683D4-8B4B-4072-BB01-E6E2F12F6D3B@texair.net>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
In-Reply-To: <696c8040-44d8-725f-3f02-7d0293054478@web.de>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|SN4PR13MB5373:EE_
x-ms-office365-filtering-correlation-id: ef25f557-2035-420f-53be-08db9d148a9a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: Z57yZZkLgq9OVAwxoxcPgizOi5umhVyKgosuihHyVRH2PxwNpeKoLCeZvIv3eDaKckd4pbrBNdVuQjF75cCX60ymY1xM2JkDYBeWRFj/gLRfPfaYM9fXfL5YxhVkxkLAyl38okiSGiIS3gIrqKBw6oWS15JpAqpq1D0sZUIJ9gTt/hjp9pz7JM25F7GsoauEUq0gP2Tz0PGvg6IYtZ0uVBaQoKXU09quFsQwOKx15DiRyF/mI5KGFxMdhBcQC2GNA8+LfAi5atbtLKUpI55GMINMSBlMtHP8I40zIruvgeg1m/33287yrzX6hk9vRL8+ymrZvi5En0O/2uqF95qd+v//vLyjNHxN2PC0aa1Lt93Y3r8Fc+XedQjxlFYVlhxcbXfRYg1tuhKY4X1QuNN/HPlsdai4tFyg6JwCM/odBXC24ttpwBcI0+8xUkrezOWoAt7tg+IN+3l1bINeVbxG/Uvx7QZuQgCM7X3Fw22mnHijDgSLRCCvkgUVtuuhrQ0Mxmt7Rx7Hc3UqQ+g4Ky/d2+osDHLRemnIlg4juyXoqGlIs7F67h/QGZSBq4m0J3pxICkxBQ4bl2pChTwgDzi4Ftxz3cTFjDrzM5kY6Nju8YyjXqUDXGmappssbneLndLE3QvH0Kvw5iazDyc9W5OSR+tayaijd8AOa9gzy5V9DKptgpJJm1AM/3GjrrwNM0TSgHvPteMqj97n4Ez2rSLRFA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39830400003)(396003)(136003)(366004)(376002)(346002)(1800799006)(451199021)(186006)(478600001)(71200400001)(86362001)(966005)(6486002)(54906003)(6506007)(6512007)(2616005)(2906002)(8936002)(53546011)(8676002)(6916009)(316002)(66556008)(66476007)(4326008)(66446008)(5660300002)(66946007)(41300700001)(76116006)(38100700002)(122000001)(38070700005)(64756008)(36756003)(33656002)(12101799016)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QlkzZmZtWk9ZbjNiY1hScjJLYzgzOG9pU1VNNG1TYVVLVFVxakthVmZYUnUx?=
 =?utf-8?B?TDk5QTBjTHdlRm85MCtOb0U3YnZoSG1YVzdCUzk1a2FYNGtmUVFQQzZjdnZ3?=
 =?utf-8?B?K0dodnVubERiOXB3L0V6eGlLblBxSHJxZjB5S1lHV0pKemZncWh3SzBsOWM5?=
 =?utf-8?B?VWhxMEE1WWttNTUzZjB6VmFZRFNWb2RmdThkQXpsZ1JVL3B0SmJwYUc2a1p2?=
 =?utf-8?B?TGdnQzZtM0dXL0RpSTRSUjdjc2Q2NmduRk11MW1EaHFhSmlUdGpzbkRpMnJ1?=
 =?utf-8?B?MmhSQXFLc1lJTHNHOWhRclNZb2xJYk9RUnBIVFlnTktaMVg0K2wyS05xTU1z?=
 =?utf-8?B?M0R3WXlZQlErQ2hoV1F0SWFFbkNUVjljSkk5YWxpRFdUQU5oNUFabm8weDZu?=
 =?utf-8?B?NDJnYWd0UUJHN1VlUElpU3VCTTJwcE1Tbnd3czA1U0xYN1UyS3pobWxHT3Jp?=
 =?utf-8?B?K1lwSW10UnRPLzkvbzYwNkcxdVJLWUl0RGNJVXozRk9SZWZWb3k5ZHhZMTMy?=
 =?utf-8?B?MUtkTzBWNHQzMTJkQndqTW9McDVmNzNxQlFsb3JGaW9aZWwyTkVqMmc4WFdl?=
 =?utf-8?B?ZE1NTDZnNUpGMDFvdUhZdklSMlFYcVJuN3AzYlJMZFlqdE9FTWRDWmp6RFlp?=
 =?utf-8?B?K0wrRWxVdTRvbHZ1VEFUMldFMkptdGY0UkhjUXcwOCtVbzRFaThoSmF6Uk9D?=
 =?utf-8?B?Qk95Nnp4ejV4a1ZyOXVOY0lXVCtuSVZhWXBxWEx5Nmpjd3BtaGlDTGpNbDcy?=
 =?utf-8?B?NkVHZnE3WnY5ZUZJa0pNTDhDL1JQTVBYU1hRRitLWUc4Y1B1TzdtaU9aanFx?=
 =?utf-8?B?SEhhdFNNdVJZUk9UaFNzOGtUbU5lekFzZVZXc1dRb2kwRXJWYXlySk5SU3Ji?=
 =?utf-8?B?d3cydWhLaDB0YmI0b1hsL3lmUHhxZnVTVFFmOERXa1JpaVFwNDcwRTcyeHdj?=
 =?utf-8?B?VE51VGdQczR2VEtEV3I3TUVGQ1NURVNadWtJMXlIbE5UVDJWdTEwN3V6K3Q4?=
 =?utf-8?B?REx3aVEyY0lFOGM0TzNMREM2MTlma3pER0lEVjdRWGora2pGbmVyYjdraFRQ?=
 =?utf-8?B?d1gydlZOcGNhRVVSYjFuaEZpWEYrUWl1WVMwaWdGWUpycWFUWWlHcDgrUjF0?=
 =?utf-8?B?MXNCdVFScXVzUmczdzVrbTVEZXpqTnpHN0hLRjl5ZXRVZENVM0RKZWhyU0Ur?=
 =?utf-8?B?MnNDYllvQVlLM1JoY1A2MFhQdXl5YSs0bk80UUNEcXZTbFlLWmFGVm5XWVA4?=
 =?utf-8?B?VDdiekhVNkR5L2N0dkpuM2FsdUwyc0RML0FSOEFSZ2F0cEdIZWQ2NmRFREN1?=
 =?utf-8?B?cS9HWFQwaTExQTYxU3krQUJxclN2SVY5WXNuSHdCL3YxZDZVc1pXTkQ5dmc0?=
 =?utf-8?B?eGRlSTB0bzV3Yi9tek1sbWJHODBXWnZnUDB2UTJucVdjeEtUUmFHVVo5MytL?=
 =?utf-8?B?UEZ0QS9wU1orZDU4WHEzQnlTUXNnOFNFUlFmc1Z5c3VuZmttNjhWOGNnc0dw?=
 =?utf-8?B?VzBrdGU1cExDU2hwaGZQYmxUSDdpVEw2U0wxdThLNGtIRWVIOGc4SWRCSmZS?=
 =?utf-8?B?cDI4SWMyckdtc0cyckFGYzZCVmM1SXFrUFVxUFNuRVU2d1BnTHlTZjZxdkdi?=
 =?utf-8?B?dndxZWYvQUdrWTUrUUp1bUhWN2p4WExRT3ZhS0JkTk5ubG9PQTF3di9iK0hF?=
 =?utf-8?B?V3RPN3Iya2xlak5XZHI4SThGaTY4ZUJCWThEK3hNMmdnZk5jOHNtbE5sYTZa?=
 =?utf-8?B?cTJab0ZHMXo2S1BvU1NlZ2htL2MrU1NMb0NWL0YxTHVkMi9OZExRaDYyVXlU?=
 =?utf-8?B?K2VDQ0FSN29Uem9VVDJXcXVZaXNXUDlPZlB2OFNhTTZJVVk4dnhHcWpLZnpm?=
 =?utf-8?B?c2NnRnZGUFNtbS8xL3UwZ1RYa1JuWUEwcVNQSDQ4enNhM2JnTU5GZzdLNmFL?=
 =?utf-8?B?L29LQzdNczdvN0Q2eFh2d2NHWHA0dWErNzM1M0FYUEVXYmxNNEQyUjlKVTk3?=
 =?utf-8?B?T3YrY3BBNndrZnhvSnZLNGo5Wk5Ja3l2UjRyWXdOWTB2dzVSMjF5T1piQTZs?=
 =?utf-8?B?Y2dDRzFUekg0VmRhYVhNOWdVaDdaL21DVGdnSVVTVWtvR1B0bnIvMU1OaGRO?=
 =?utf-8?B?aG1wU29nSUNLZmozcS82YzJaUHlsSHVXbGVEcHlkeDRISHlqcXRmbGoxOHBK?=
 =?utf-8?Q?KPiy1QlKN7hyLlXCuA+Tz+2bmeJpfporRnGFQhcSSkuJ?=
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef25f557-2035-420f-53be-08db9d148a9a
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Aug 2023 22:19:35.2740 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7p/mfpS0zxj1y8wWi+t/bW3i+MnvZK5UAvaJyuI3V+HyH+3xHAQ+sEBItD8RmkRQ+ePAkUJmYzRnMB7yDf3ysw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR13MB5373
Received-SPF: pass client-ip=40.107.220.132; envelope-from=pmsjt@texair.net;
 helo=NAM11-CO1-obe.outbound.protection.outlook.com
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

DQoNCj4gT24gQXVnIDE0LCAyMDIzLCBhdCAyMTozOCwgRnJhbmsgU2NoZWluZXIgPGZyYW5rLnNj
aGVpbmVyQHdlYi5kZT4gd3JvdGU6DQo+IA0KPiDvu79IaSBTdGVmZmVuLCBBcmQsDQo+IA0KPj4g
T24gMTQuMDguMjMgMjE6NTksIE9saXZlciBTdGVmZmVuIHdyb3RlOg0KPj4gUXVvdGluZyBWbGFk
aW1pciAncGhjb2RlcicgU2VyYmluZW5rbyAoMjAyMy0wOC0xMyAwOTo0Njo0NSkNCj4+PiBGdWxs
IGFuYWx5c2lzOiBncHRfcGFydGVudHJ5IGNhbiBiZSBtYXJrZWQgYXMgYWxpZ25lZDguIEJ1dCBm
b2xsb3dpbmcgYXJlDQo+Pj4gcHJvYmxlbToNCj4+PiAqIHByb3RvY29sc19wZXJfaGFuZGxlIG1h
eSByZXR1cm4gdW5hbGlnbmVkIGd1aWRzDQo+Pj4gKiBjb25maWd1cmF0aW9uX3RhYmxlcyBhcnJh
eSBtYXkgYmUgdW5hbGlnbmVkLiBPbiBlZmkzMiBldmVyeSBlbnRyeSBpcyAyMA0KPj4+IGJ5dGVz
LCBzbyBndWlkcyBjYW4ndCBiZSA4LWJ5dGUgYWxpZ25lZA0KPj4+ICogVGhlIHdvcnN0IG9mZmVu
ZGVyIGlzIGRldmljZSBwYXRoIGFzIGl0J3MgcGFja2VkLCB1bnByZWRpY3RhYmxlIGFuZCBjb250
YWlucw0KPj4+IHV1aWRzLg0KPj4+ICogRWZpZW11IGdldHMgZ3VpZCBhcyBhcmd1bWVudCBhbmQg
cHJvYmFibHkgc2hvdWxkIGJlIGFibGUgdG8gaGFuZGxlIHVuYWxpZ25lZA0KPj4+IGNhc2UuIFNv
IGZhciBpdCdzIHg4NiBvbmx5IGFuZCB3ZSBoYXZlIG5vIG1teCBhbmQgY28gc28gaXQncyBub3Qg
YSBwcm9ibGVtDQo+Pj4gcmlnaHQgbm93IHVubGVzcyB3ZSBlbmFibGUgdWJzYW4uDQo+Pj4gQWxs
IGluIGFsbCB3ZSBkbyBuZWVkIHBhY2tlZCBndWlkIHR5cGUgdW5sZXNzIHRob3NlIGFyZSByZXNv
bHZlZC4gSSBhdHRhY2gNCj4+PiBwYXRjaGVzIGZvciB0ZXN0aW5nLiBJZiB0aGV5IHdvcmssIEkn
bGwgcmVhcnJhbmdlIHRoZW0gYSBiaXQNCj4+IA0KPj4gTG9va2luZyBhdCBodHRwczovL3VlZmku
b3JnL3NwZWNzL1VFRkkvMi4xMC8wMl9PdmVydmlldy5odG1sI2RhdGEtdHlwZXMsDQo+PiB0aGUg
cHJvYmxlbSBpcyB0aGUgYWxpZ25tZW50LCBub3QgdGhlIHBhY2tpbmcuDQo+PiANCj4+IEFzIGZh
ciBhcyBFRkkgaXMgY29uY2VybmVkLCBHVUlEcyBhcmUgYWx3YXlzIDEyOGJpdCBpbiBzaXplLiBU
aGlzIG1lYW5zDQo+PiB0aGVyZSBzaGFsbCBiZSBubyBwYWRkaW5nIGJldHdlZW4gdGhlIHN0cnVj
dCBtZW1iZXJzLiBUbyBiZSBvbiB0aGUgc2FmZQ0KPj4gc2lkZSBvbmUgY291bGQgYWRkIHRoZSAi
cGFja2VkIiBhdHRyaWJ1dGUgdG8gdGhlIHN0cnVjdCwgYnV0IHRoZQ0KPj4gb3JpZ2luYWwgZ3J1
Yl9lZmlfZ3VpZCBzdHJ1Y3Qgd2FzIG5vdCBtYXJrZWQgbGlrZSB0aGF0IGFuZCBpdCB3b3JrZWQu
DQo+PiBXaGVuZXZlciB3ZSBoYWQgb3ZlciBHVUlEcyB0byBFRkksIHRoZXkgaGF2ZSB0byBiZSBh
bGlnbmVkIHRvIDY0Yml0Lg0KPiANCj4gQXJkIHRoaW5rcyB0aGF0IGEgNjQgYml0IGFsaWdubWVu
dCBmb3IgRUZJIEdVSURzIGlzIGEgbWlzdGFrZSAtIHNlZSBbMV0NCj4gYW5kIFsyXS4gSGVuY2Ug
TGludXggdXNlcyBgX19hbGlnbmVkKF9fYWxpZ25vZl9fKHUzMikpYCBmb3IgImVmaV9ndWlkX3Qi
DQo+IHNpbmNlIDIwMTkuDQo+IA0KPiBbMV06DQo+IGh0dHBzOi8vZ2l0aHViLmNvbS90b3J2YWxk
cy9saW51eC9ibG9iL21hc3Rlci9pbmNsdWRlL2xpbnV4L2VmaS5oI0w2MC1MNzgNCj4gDQo+IFsy
XToNCj4gaHR0cHM6Ly9naXRodWIuY29tL3RvcnZhbGRzL2xpbnV4L2NvbW1pdC80OTRjNzA0Zjlh
ZjBhMGNkZGY1OTNiMzgxZWE0NDMyMDg4ODczM2U2DQo+IA0KPiBJIGtub3cgSSBtZW50aW9uZWQg
WzFdIGVhcmxpZXIsIGJ1dCBpdCBzb3VuZHMgbGlrZSBpdCBtaWdodCBoYXZlIHNsaXBwZWQNCj4g
dGhyb3VnaCBhbmQgaXQgbWlnaHQgYmUgYSBnb29kIGlkZWEgdG8gaGF2ZSBib3RoIEdSVUIgYW5k
IExpbnV4IGluIHN5bmMNCj4gaW4gdGhpcyByZWdhcmQuDQo+IA0KDQpTbyB3aGF0IGlzIEdSVUIn
cyBjdXJyZW50IGFsbG9jYXRpb24gZ3JhbnVsZSwgaWYgaXQgaXMgbm90IHRoZSBzYW1lIGFzIExp
bnV4Pw0KDQo+IENoZWVycywNCj4gRnJhbmsNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
