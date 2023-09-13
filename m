Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6B93CA0ED1
	for <grub-devel@archiver.kernel.org>; Wed, 13 Sep 2023 04:15:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgHHY-0003iX-4j; Wed, 13 Sep 2023 00:15:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qgHHW-0003h6-1B
 for grub-devel@gnu.org; Wed, 13 Sep 2023 00:15:14 -0400
Received: from mail-bn7nam10on20700.outbound.protection.outlook.com
 ([2a01:111:f400:7e8a::700]
 helo=NAM10-BN7-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qgHHT-0000z4-B7
 for grub-devel@gnu.org; Wed, 13 Sep 2023 00:15:13 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JlYlsVr97/AoKheiFsvzX+O0wrf0PuNywfXqATn9zYMxTjzi7vGjoNZios5bRt/HjTLTORQ+LoATxFA2uLr00e3nKh8JhmLvvv0K76VBnMsmy8Bx1DuI3784aexhpwDE4354+Eb0kSolwdflpFgorKovfoUkZPFY75lnqdzBOh8XXQiEodgl3b1x1q2f2keycUxJiESCSBeLRMV0xA1IyeIvsNj9zZxtfAcEqbnCSFbR9yJw+aWSEXcfW6ray/vxJKcb0c47xDj8PClbinFWuD30POD/sC8Uw2aP50kc+UmuL1WNfBnNH1AcSSGJyunOq4wJlcTx70cwBsrI/mIDqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=333Vuj7jEe4/7xxjnEt75xiAx2kXxhQI8uRIIJdJAQk=;
 b=dTCA8mASvW/nHInZ/C3euLA3lkqNdX7Och+hwng/37/NI70nRKbw+4kOhtx0zGvZ2GuFYDgLY54vvQGTDLCuouIKon3JKOHaEe2KbYqH/GGMZJIeJknuevDyx2jYP24qcXf75JWuEOuzP1VH3eJ1U7x0zCRk+XZsn9k2vKS4se+mPpa9XkpDU7jwsT6GFDCW8Hl9GNxKEcmrl8urFzt0t8V2zZyW73IsX7gN9Ed8wYYmH3fJp/wqUQ8ygQfZ5B7mTfF3mQIozrYBhJ9RTX8aymu1KBG0HWa4c0aH78TJa8o3dSjANTCgkOjgshxbVfIIeKKjRcKHRgYczy8joSiNtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=333Vuj7jEe4/7xxjnEt75xiAx2kXxhQI8uRIIJdJAQk=;
 b=oIKMAogLk70sakdo61+stksye8UFR/3jtIDDTLduCV/9cWD4YizxMvjKcacjXuMLzyn0tAd/trksnpoakjUmnQs7yxZTZwcQ+cUYK5LnvPuymbgd4hTLBQJ3B927quUKTZGv7w/wyMK7WSX4+Wsu8frDygqOZljkXMY+5qBO5+E=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by BY3PR13MB5012.namprd13.prod.outlook.com (2603:10b6:a03:364::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6792.19; Wed, 13 Sep
 2023 04:10:05 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::7e80:9555:e9cb:7eed]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::7e80:9555:e9cb:7eed%4]) with mapi id 15.20.6792.019; Wed, 13 Sep 2023
 04:10:05 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: Oliver Steffen <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, Ard Biesheuvel
 <ardb@kernel.org>, Frank Scheiner <frank.scheiner@web.de>, Gerd Hoffmann
 <kraxel@redhat.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Thread-Topic: [PATCH v9 02/11] Unify GUID types
Thread-Index: AQHZzC5ikNOV4ngCbk++vpqWn2aG36/k8HAAgABI+oCAAbz7AIAAUcwAgABLoACAAEhvgIACXzKAgAAKtYCAAHaUgIAATOMAgAA+EgCAAEcAgIAPfokAgAfzm4CAACKCgIAAbesAgAxi+4CAAHs8gIAAQGMAgAeoFYA=
Date: Wed, 13 Sep 2023 04:10:05 +0000
Message-ID: <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
References: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
 <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
 <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
 <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
 <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
In-Reply-To: <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.700.6)
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|BY3PR13MB5012:EE_
x-ms-office365-filtering-correlation-id: f118b581-8890-47b2-ebfe-08dbb40f4fa6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: nF5zl9CqqfTj+d+LqpScUaCs7jyA2ywq7mUb4n61hQL7ln5oA0sbdnd3J+k6C26q2qLV7TSPUsr4nVomKF43c4MditGJTqq1xIFUPH26sGbMZD0MEMYjcuJfMRpy7VG8RRGkwqCsHumKX5cPxQYqoUmyz4Tr0T4Q/dtO2JXq7VP2d5uJg1JNeJW/UdM6L0FP6rnNxe/jPqd+TfW8KqlDPIkxN0HxnfnF26+5Ye1Q+F3OhidtGG6ueQOvrtlPfugvLhChg5vMQ8GL/7s9TarLQJsTfFKL940Y2NsFmxrAL5/ia/LQAFLUV/Ub+0JR8EdbwP8p07VWhBcqdsBfRCkXMGtVDPs7rUriV+Wmy8hZh5vg+wNV5jFjQjkkJtr5srKFAZHDJBezbVUcYSmFUCxIfF+1hS3eRRO/iyHAzy6r9dePi5TFBn/s/plGA1411xSSdRWSKh1ZIZdfzmT1E6b+Y3CFRqtF2NyOwtvUYBOcHnB5sJnT9BjDur1Suw3oi7cb/05MqWjjCQibB1DtRjgmUKvrQXOXmJn+F1y9yaURKf1l5kE3FeA6xDSpWzApqCWUjqp0o6j6OYBownJNz0jCr1LKjtH46/ab88M1Vj8IrJPWeXwbOu8Ip8Cdo5lFDtW0Zws0IqL9Wa9FtNeQT1N0A1mqiLrhh+hlkXd9ybygjLkQRXUjUWmdBiOC6QhNRLsO
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(396003)(346002)(136003)(376002)(451199024)(1800799009)(186009)(6506007)(71200400001)(6486002)(53546011)(478600001)(966005)(122000001)(38100700002)(38070700005)(2906002)(91956017)(83380400001)(6512007)(2616005)(26005)(36756003)(86362001)(33656002)(66446008)(66946007)(76116006)(66556008)(54906003)(6916009)(64756008)(316002)(66476007)(41300700001)(8676002)(4326008)(8936002)(5660300002)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3TW0C+Zn6uXhAlRjsAcueH4NTwoUQJmBd9dlsd/qvX6duEBfHOYzbisAVQQb?=
 =?us-ascii?Q?y39kXckpKX0cus5OdHqLfu5CDW3RyKa9Fuym0JFOB54tioTIUAqbf2Kwe7bn?=
 =?us-ascii?Q?h52bsHQ5G3iYVG8KiY/aahtOIx95FsG+oYd24pxlyZLweaBkDH87cxQgcycM?=
 =?us-ascii?Q?2pb9iIulZQFnIHz2LrlupBvlAoZPKSIRLCww//fBzQ6hjriEYMrJwo9YhbA0?=
 =?us-ascii?Q?U2W8uK33PkDJvlSkBvLX5f0xjoC5+b2EvhouKsffBZCheQu2m8LX62IV3l3j?=
 =?us-ascii?Q?kCio4R0phW9QgQ7JH83DG4V+a2nBAjbzBqDroZLbrX46V028ATvWwuxEGUZY?=
 =?us-ascii?Q?EJIGIe8u7R85HZ6SGFBFyJV44PqPwyCfUshASj1v6vJKTyAehGNdXWZsktRe?=
 =?us-ascii?Q?QHooeDURVlKZ9GuJNNBRyJlYBfbykFEES9LQ7U0ub/OjsyVAxzbgKG/zcvTS?=
 =?us-ascii?Q?tdTj9HwDP1n2LUjwBFdhLm6PPqGtpuvrF+4z32I7phRwVV6RM/I2mi5yVKXp?=
 =?us-ascii?Q?J3WiG2/jEmhgehBaoRts2Ow7riclFuCBjSwNdml/LcgyvmEh8EG7wcZIfB6s?=
 =?us-ascii?Q?83IwIaD90asMB3J5pjVJ5puB187XWPOY2IMBBwJ3dAeWfwPeNlmPdCOJUqrx?=
 =?us-ascii?Q?Pii5Tu13mCiIGL24WBhZJ2SDUelkLOPkhhEsiwTipYV0dPHbN6Ww+fMCvapE?=
 =?us-ascii?Q?LhnMlUVWfx92fz47H+xUHo4HgtoPHCVi40jqLZeqpLj91jpSGMIKZdKF0jcG?=
 =?us-ascii?Q?sGGdt6xc1NOEzVF6e8gzMHd/iOB/eQoPMO+RcdaAZ1f2Wh3/XpOz6uzXNjvX?=
 =?us-ascii?Q?MZ297kYDB4yQDVqF9oF/dhSBVJp0LNVgtG5B0VhPysCMc+LPyDzTGJs3XKTf?=
 =?us-ascii?Q?geVDidYP4ok1W6YMpD2PYjZOk90MUBkaCZW3e8PZukhtjsiOxdhL7gnwfPOE?=
 =?us-ascii?Q?BpmuH420WxUmAJExBb3pPhqEG0IIuFvKPYVViwccIO2q32MJoVXwTNUpnqIu?=
 =?us-ascii?Q?tbxwnEQVKuuO1yGpepUYNql6g+YElxohipJtR5Q9ZjxufPL/03hwEmoaggTy?=
 =?us-ascii?Q?f4lk3pptHk2tXBYPis867R6j66XyHSg8w9ptmkwsTrO7kYwEMiJSXvR9keWU?=
 =?us-ascii?Q?+HyX5PZaMDoUkNjvkZVUQXFKfu3PHXX/fUsgz+hPdOVTN4jQE9jcU8ioqJQi?=
 =?us-ascii?Q?vSloNtoq1YrmyZozGiTTnbyTv5qdlwUKu61DREuHsVbHzZB6hhWyh55qqKxD?=
 =?us-ascii?Q?Fca+B9plk/PgIP2JhGoQj/lY9n/+FIOB2GCRfy6qwrzFNawo9Vkb9HNYhNyY?=
 =?us-ascii?Q?NvkH9QU/MH65QM4lCqFpabTlhKdGbcnnJCKmg/8/Q71qUCz2wn3huN/8Zk/l?=
 =?us-ascii?Q?ScDyfLWhZU42VIs3myZj4WTvNOeydb+bXCaB/ELK9tHhYdA8hHJekD46N8Iw?=
 =?us-ascii?Q?8Y7dUuklSGvLtOqjDILvIb9mJQ4+YLUuDxpn3g+OpbygQysawo0Vvscxv0EO?=
 =?us-ascii?Q?t9Y3aRq5VMOSGVos5bxhTFO7IKgW+9kJxuB5WSd1V9WwdZN2z4VshFkpQOyx?=
 =?us-ascii?Q?7apJfbPkscXIWQdeA81ZSaSANo75tKXElWMPUzbB?=
Content-ID: <4647F7BD51470A48B78A699C6659C6F2@namprd13.prod.outlook.com>
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f118b581-8890-47b2-ebfe-08dbb40f4fa6
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Sep 2023 04:10:05.6814 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FkDkNKWBnC6uNCdUivf7pM5yYUr7jPzPUqhO+/xDZUpi9Q/OmwYX/R5N0rkZEB5ZhUFKuakY8S9h6rYvTZqBzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY3PR13MB5012
Received-SPF: pass client-ip=2a01:111:f400:7e8a::700;
 envelope-from=pmsjt@texair.net;
 helo=NAM10-BN7-obe.outbound.protection.outlook.com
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

CkkgY2FuIGNvbmZpcm0gdGhhdCwgdGFraW5nIFsxXVsyXSBhbmQgbWFraW5nIFszXSBvbiB0b3Ag
b2YgaXQsIG15IE1vbnR2YWxlLWJhc2VkIHJ4MjY2MCBtYWNoaW5lIHN0aWxsIGJvb3RzIGZpbmUu
CgpbMV0gLSBodHRwczovL2dpdGh1Yi5jb20vcGhjb2Rlci9HUlVCLmdpdApbMl0gLSBjZmEyMWI5
NGUKWzNdIDoKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oIGIvaW5j
bHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaAppbmRleCAzYzcwYjE0OGQuLmJkZGY4MzJmYSAxMDA2
NDQKLS0tIGEvaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaAorKysgYi9pbmNsdWRlL2dydWIv
Z3B0X3BhcnRpdGlvbi5oCkBAIC03NCw3ICs3NCw3IEBAIHN0cnVjdCBncnViX2dwdF9wYXJ0ZW50
cnkKICAgZ3J1Yl91aW50NjRfdCBlbmQ7CiAgIGdydWJfdWludDY0X3QgYXR0cmliOwogICBjaGFy
IG5hbWVbNzJdOwotfSBfX2F0dHJpYnV0ZV9fKChhbGlnbmVkKDgpKSk7Cit9IF9fYXR0cmlidXRl
X18oKGFsaWduZWQoNCkpKTsKICBncnViX2Vycl90CiBncnViX2dwdF9wYXJ0aXRpb25fbWFwX2l0
ZXJhdGUgKGdydWJfZGlza190IGRpc2ssCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdHlwZXMu
aCBiL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCmluZGV4IGMzMWM3MDdlMy4uN2QxNjFlNTlmIDEwMDY0
NAotLS0gYS9pbmNsdWRlL2dydWIvdHlwZXMuaAorKysgYi9pbmNsdWRlL2dydWIvdHlwZXMuaApA
QCAtMzc2LDcgKzM3Niw3IEBAIHN0cnVjdCBncnViX2d1aWQKICAgZ3J1Yl91aW50MTZfdCBkYXRh
MjsKICAgZ3J1Yl91aW50MTZfdCBkYXRhMzsKICAgZ3J1Yl91aW50OF90IGRhdGE0WzhdOwotfSBf
X2F0dHJpYnV0ZV9fICgoYWxpZ25lZCg4KSkpOworfSBfX2F0dHJpYnV0ZV9fICgoYWxpZ25lZCg0
KSkpOwogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9ndWlkIGdydWJfZ3VpZF90OwogIHN0cnVjdCBncnVi
X3BhY2tlZF9ndWlkCgoKCgo+IE9uIFNlcCA4LCAyMDIzLCBhdCAwMDoxNCwgSm9obiBQYXVsIEFk
cmlhbiBHbGF1Yml0eiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4gd3JvdGU6Cj4gCj4g
SGkgUGVkcm8hCj4gCj4gT24gRnJpLCAyMDIzLTA5LTA4IGF0IDAzOjI0ICswMDAwLCBQZWRybyBN
aWd1ZWwgSnVzdG8gd3JvdGU6Cj4+IAo+Pj4gT24gU2VwIDcsIDIwMjMsIGF0IDEzOjAyLCBEYW5p
ZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+Pj4gCj4+PiBQZWRybywgQWRy
aWFuLCBwaW5nPwo+PiAKPj4gSnVzdCB0byBiZSBvdmVyemVhbG91cyBhbmQgaW5jcmVkaWJseSBk
ZW5zZSwgaGVyZSBpcyBteSBmdWxsIHVuZGVyc3RhbmRpbmcgb2Ygd2hhdCBpcyBiZWluZyBhc2tl
ZCB0byB0ZXN0Ogo+PiAKPj4gMSkgVGFrZSB0aGUgcGF5bG9hZCB0aGF0IHdhcyB0ZXN0ZWQgYmVm
b3JlIGluIFsxXVsyXQo+PiAyKSBSZXBsYWNlIHRoZSAyIGBfX2F0dHJpYnV0ZV9fICgoYWxpZ25l
ZCg4KSkpYCB0aGF0IHdlcmUgYWRkZWQgY29tbWl0cyBbM10gYW5kIFs0XSB3aXRoIGBfX2F0dHJp
YnV0ZV9fICgoYWxpZ25lZCg0KSkpYAo+PiAzKSBTZWUgaWYgaXQgc3RpbGwgd29ya3MKPj4gCj4+
IENvcnJlY3Q/Cj4gCj4gSSB3b3VsZCB2ZXJ5IG11Y2ggYXBwcmVjaWF0ZSBpZiB5b3UgY291bGQg
dGVzdCB0aGlzIHBhcnRpY3VsYXIgY2hhbmdlIHNvIHRoYXQKPiBJIGRvbid0IGhhdmUgdG8gaG9v
ayB1cCBteSBSWDI2MDAgd2hpY2ggaXMgY3VycmVudGx5IHN0b3JlZCB1bmRlciBteSBzb2ZhIDst
KS4KPiAKPiBBZHJpYW4KPiAKPiAtLSAKPiAuJydgLiAgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0
ego+IDogOicgOiAgRGViaWFuIERldmVsb3Blcgo+IGAuIGAnICAgUGh5c2ljaXN0Cj4gIGAtICAg
IEdQRzogNjJGRiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAwMDA2IDc0MjYgM0IzNyBGNUI1IEY5MTMK
PiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
