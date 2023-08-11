Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D38DC001B0
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 10:32:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUPQf-0006lb-1y; Fri, 11 Aug 2023 06:31:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qUPQd-0006lD-13
 for grub-devel@gnu.org; Fri, 11 Aug 2023 06:31:35 -0400
Received: from mail-sn1nam02on2109.outbound.protection.outlook.com
 ([40.107.96.109] helo=NAM02-SN1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qUPQb-00089P-3C
 for grub-devel@gnu.org; Fri, 11 Aug 2023 06:31:34 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XCngQI8yFVl8yfAJTfbroeMjymeHnwjcQR/qLizjJNDL7BhqgkR3jB4wURa6wZiV7min8CvSPF7WTthf0eEWKZD0GhrKVW2vQ382T0E7mq02vqirCXFuqu4LAzbDGZNC5elwqvCGEZloI0CMCKK8qumOEwL38S4uCm0rptrjO7uEO7MCye0WSGzzbS4R53GoH9diyYo78uD+F9fwdb0CqYaYHJ/M9iU4nhJSqj4yqaerkCEAjiPRdKObcLddpDsMvnNkQM+vtPFnDoiRl5I7+Wwkf9EgkQNpoPs2YA0GBFYtToDfz34m1q6eps9P8bn9nxeouPiRP3P75iMI8uCUvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wojGYT8hSiqv+00pXH8CfKe8sc8bvrT/2tkSQkDqMNQ=;
 b=P6mDFcEZUQ+yM5T3acX0B7IKf63yTvdUKtJ2nVWa6N08u2NDRMd3T/KN1jIrMSEcHkdX6z4Yv8l8A/jKRBZCXtQXqedcNW8IgU7j1DujJ02i+1aAfq6FX5WRxGPwcC4wwZ6lSJysGETpfEWiE+IZV/4mJCklG8fanP8fbmG+VBlo/cFyx6CG8+DArX4oljYYlTRdUR6MFG8lk+vE1Tj1X+LPKwHa7teOewVRdAbD3nuOveoGB6FBN66zdck8MaJEv2RRjUf/ZTHK6VrqZ65OkhwrLrq91sZACdml+E+WjGHdJubpC5Gg0OCmrkUEnPL1yMe7/H2XcVUr0oCMTN+RUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wojGYT8hSiqv+00pXH8CfKe8sc8bvrT/2tkSQkDqMNQ=;
 b=dSgtjt5DAXlXHE45oTtHsabqD4dTl0NZUj+ziSkEmezm9cgc85ie5tfTjCcV5b9RDtAfgw8UczElxQOyyefkU1HzlYnuxfJbA9qBCI7IWLBKqG1I1PgOLKw9lpYxDQVDBPcVjLfJCwbTqmE+LoDI0l6gZUpbvJMzIadQS2Q6Mz0=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by PH7PR13MB6170.namprd13.prod.outlook.com (2603:10b6:510:241::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6609.28; Fri, 11 Aug
 2023 10:31:28 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c%4]) with mapi id 15.20.6652.029; Fri, 11 Aug 2023
 10:31:28 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>, debian-ia64
 <debian-ia64@lists.debian.org>, Frank Scheiner <frank.scheiner@web.de>,
 Oliver Steffen <osteffen@redhat.com>
Subject: Re: GRUB unexpected trap in Itanium
Thread-Topic: GRUB unexpected trap in Itanium
Thread-Index: AQHZy+hrRuLCaUrOz0igGwyEnUCNHK/kw2yAgAAiu3k=
Date: Fri, 11 Aug 2023 10:31:27 +0000
Message-ID: <14CC7515-F45E-464D-A390-C53FF96B4AC4@texair.net>
References: <EF2F8A39-3376-4E14-BBEF-08ACBD437659@texair.net>
 <30bffa07ee72f2d054c4d951131d2405f7dd246a.camel@physik.fu-berlin.de>
In-Reply-To: <30bffa07ee72f2d054c4d951131d2405f7dd246a.camel@physik.fu-berlin.de>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|PH7PR13MB6170:EE_
x-ms-office365-filtering-correlation-id: 9b0eaf1d-6731-40bc-9521-08db9a561eae
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: d3TkRYvoH5A6BxfYiQyYkVXgK584/tIeope9uYca/bGTAxtYWF/XURrAgvZPSm5rOL+dh4k+0UJ7RLaj2u70YOnXgItzLz57vk3gD9WNSxtzb1dotC9BSNK6wrSUmyCf6d9lS/plYog3xw82SH1xA/Xo0QaKAFyREmzCOkrmuuEbLn5Wllf2wOnuXTGW3oteL05LowhNEn9YtGSIp2fPbJ4L5/PKFppTP2eJICku1/pYM4s1QZMCGpXNNx1xI833DUtaf3YyzN6VpezEL5fNYEk6NADnNVv9niQVMd5QhIlj57TdvJ1PMoCO80Rj3CS8Km2cXRfo6drFoAAvxYE3s7yHxGzDMtkoIDtDUFkh9mGRABFgojE9VLS90seOsau29uP+EFtRAg9S4nn/JdakD2YRBkBgtwiDxLyM543Nk1Dgbnpgy5A2BPkQeb4kmjrFrWp9ycC5OWQ95Pj2n/LqQt6WXjikhbY4Csbd7ME0GiygYRjlzYv5MLtDdS3jF1T+sV1W29QITnicoIkOdlBrC/xWPUywsWbZf1oY6p4VpcD2/Wxg8StKpsPEGLfmPXUfZ30bPeF38XCBPqbtELeeNNtMcYCESuwZUw/5EvKHxNDINsWHQDGBDB2TzLiBMEKafYC+MaVwBKltG6/mXCB6pkLkZPlRqAUeoXWp0SXv2fsaNqbvVmgMqqOnr36ErlfT
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39830400003)(346002)(376002)(396003)(366004)(136003)(186006)(451199021)(1800799006)(2906002)(4744005)(5660300002)(316002)(8936002)(8676002)(41300700001)(76116006)(33656002)(66556008)(64756008)(66476007)(66446008)(6916009)(54906003)(66946007)(6506007)(53546011)(6512007)(4326008)(71200400001)(478600001)(36756003)(122000001)(38100700002)(2616005)(6486002)(86362001)(26005)(38070700005)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YWV5K3NXZFJYZENvT1E4VUpLM3JnbVJwMitMaXFmMXZlMklWZmFXaTd0RUJP?=
 =?utf-8?B?YWxPdzN2dXBaOWR1aWYwalRCRzg2RTl3QTZVMlZhTUdLOWFzemc3VllPMnQ5?=
 =?utf-8?B?eld0bUYrR1ByRDhMMWVPQktFaEE4aENmWGhOYnlHVXFIdDNPaFJDN3BJczZw?=
 =?utf-8?B?T0d3WDhmNkM1ZWd4ZGU2K04vZS82cDgxR0xnbWpnY01NU1NFVU91Q3hBcSsr?=
 =?utf-8?B?V1UrTWczVXQ2OXZyczJHc2phRUx0b1lJZFpPdWkrTG5KMXU3bmdUM2x2cENh?=
 =?utf-8?B?cHFJRlRnT0RERHFsc3cvZHZoSGFoSE5pNXFRc2dJTEJQcExQZXNYdGtYdWdU?=
 =?utf-8?B?aFYwSkFrWUo5R3NLOHFYaUVVeDRRM2IwbFZDb29lMHpYSVVOM3orcW9RUzk4?=
 =?utf-8?B?U3BORTdRb25UMUJLa3dlcFBGUFFHTHFrdW5DZ2I1cHR6YjVpOU1pYXFZT0xG?=
 =?utf-8?B?Z2o2VGtxL1ZvK0QwWTFyRlFGZzluMTNZMXJRT09FdkRMN3FJeGhrN2l3Qm5N?=
 =?utf-8?B?VWl0ZDFHVS85MUU2b1BmZ1hrQnBnc1FoTWtJcmdERWRRMGIvd2tVWUR1RGFn?=
 =?utf-8?B?ZDJCdFltNy9HczdRdkNaQUJDbzBNY3Q4R3JmbWVESXNYTlJDMnkxdUJScmJx?=
 =?utf-8?B?OUdOQytKTkhIWndDZExUclpZNlVrK1NUb09rUmhGMVJnR05QMC9HenFIcWV6?=
 =?utf-8?B?N2Y1SU9ZYUF0ak1aTlErTCs5YU9SWlhDZnVEajJKaFg0aHZxWHRhUElMZ3VP?=
 =?utf-8?B?U2NjSGdUZWZ5RkJ3M2ZqWU5oZHhnWEZLdzF5ejNzbVFRMTlCN2FBNkhyQ0lo?=
 =?utf-8?B?WlVxa3liTHFmOHdCV2g0Uk9ZYTVMakxXSlBmT0xXcEFHamc5UTFjcTN4Z1Ju?=
 =?utf-8?B?VFR5VTI3L2hLdnNudy9YekE3dTFlcmRGSXRhYy9qb3Q5L2ZLdHJFVjkyT2F0?=
 =?utf-8?B?ZVVyRHFWZWhyblFvQk10NCt4RlVKMjIrUklvWFVnWjlBN0RYYUc2UGZKUWo2?=
 =?utf-8?B?TXZ4RUwxL0p0bThDR1pONGNSYmtIclk0SVBGeitFdHBIODlYWVAzaUtSZTIz?=
 =?utf-8?B?WVE1cEFZTnN1bWVJYjhWRDJxOCtPVDlTYTdRKzNpbS9IVExVUnZjemwvNmRB?=
 =?utf-8?B?eC94ZEtPa2FtMzlYSDBad3F0T3JRZ0o5N2hkSForK1RLS21zNC8vRTR2M1ZF?=
 =?utf-8?B?Z1RWOE9QRGF1eC9DT0ZvRjExR1Z6SFJiWnZzZ1N1eU8zMmM0aGVyeVFPVzRW?=
 =?utf-8?B?NmhhbTNjd2lYOFFLN3A2SnZObE1xWGtyR2ZWYWJsN0o5V3hXbHFSdStGQnEx?=
 =?utf-8?B?d0Jka0JSbE1kaFRTY3pBb2RwMlphUmNycmY3TUxweVRZd1lxdzFBcmhJNFNY?=
 =?utf-8?B?eisxcDdzOUx5eEpHQ2hlc1AxMzFjQUlGbTdQTm5lQW9OL0xzYmR4cys2aVUx?=
 =?utf-8?B?TzlaSnFuWTFZQi9JdlRqVDYrVW5wM29MK3pTME0vTkhwTEpMbEIwWG4rby9h?=
 =?utf-8?B?RmJmRkN1UksvVDlwQm9BQmxEc0E5aGVXc0dmNUxYVFYyalZoZW02QUozTHNW?=
 =?utf-8?B?T3l4czljRUI0aEpMeGJIUVFuZzB6bnFXWmU2SzA0Q3liQU5RV25YdkM1cGFT?=
 =?utf-8?B?bkNJSEVxUzdXNmtMMGV0SzBVZVY4dHBURVBXbXJTTGxBL29YU1BweFI1MVQ3?=
 =?utf-8?B?eGcwUE9YamkvUnhEOXV1NDM0bWJRb0tLYVM4Ynl2Y09YSDlhK3RDeCt0bUFj?=
 =?utf-8?B?THV6NnlsbDN5eGdsemVzbk1Yb3BpcnNZb2hySFc3MzBBWDFLdWtoZkViQWRk?=
 =?utf-8?B?UUxnNTM3K0tiRS9BUDUvZGZGS1FDOEJlR09hWFBwZ1ViS2U5M1czcENxWFpX?=
 =?utf-8?B?OVJvald5MTR2MFNXc3VoRVVxUk4rRnZUQ0ZXdVRWVFhiUjRIclk2NCtXK1h3?=
 =?utf-8?B?eEU2eThhbFhzSkFuNld1eldHR0Q2QjZjRHVUVjk2Mk1TOVFyVmtMb2RVVHps?=
 =?utf-8?B?dTNoWTdJUXdvSjM1S3lMYmZLUVE4OXBYV0VLWW5sWTFqME5ZQmdhUW9iUWNo?=
 =?utf-8?B?RTVUdzdHMHIvQmc2NEpGcHVGYmtZNjk3NmhRdytVNjkzbzJQbENTUURpWWp1?=
 =?utf-8?Q?lCh63hfL7HqMCvGmLScN6K/3u?=
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b0eaf1d-6731-40bc-9521-08db9a561eae
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Aug 2023 10:31:27.5346 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AWYF5tudElo6ZVfCIO74GukkH7l5cK6xS6aX5UCS1bc44aYLQDLzyxPyjhVg3uhYrh8vPcTFuvAJNRq9JttJhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR13MB6170
Received-SPF: pass client-ip=40.107.96.109; envelope-from=pmsjt@texair.net;
 helo=NAM02-SN1-obe.outbound.protection.outlook.com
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

DQoNCj4gT24gQXVnIDExLCAyMDIzLCBhdCAwOToyNywgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0
eiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4gd3JvdGU6DQo+IA0KPiDvu79IZWxsbyBQ
ZWRybyENCj4gDQo+IFRoYW5rcyBmb3IgYmlzZWN0aW5nIHRoaXMuIFBsZWFzZSBhbHdheXMgbWFr
ZSBzdXJlIHRvIENDIHRoZSBvcmlnaW5hbCBhdXRob3Igb2YNCj4gdGhlIHBhdGNoIHNvIGhlIGJl
Y29tZXMgYXdhcmUgb2YgdGhlIGJyZWFrYWdlIHRoYXQgd2FzIGludHJvZHVjZWQgYnkgaGlzIHBh
dGNoLg0KPiANCg0KSGkgQWRyaWFuLiBUaGF0IHdhcyBteSBvdmVyc2lnaHQuIFRoYXQncyB3aGF0
IGNvbWVzIG91dCB3aGVuIHRyeWluZyB0byB3cmFwIGl0IGluIGEgaHVycnkgYXQgMmFtLiANCg0K
U29ycnkgZm9yIGFueSBjb25mdXNpb24gaXQgbWlnaHQgaGF2ZSBjYXVzZWQuCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
