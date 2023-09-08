Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 122DFEE14C3
	for <grub-devel@archiver.kernel.org>; Fri,  8 Sep 2023 03:29:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qeSBS-0004ev-O5; Thu, 07 Sep 2023 23:29:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qeSBQ-0004eT-1V
 for grub-devel@gnu.org; Thu, 07 Sep 2023 23:29:24 -0400
Received: from mail-mw2nam12on20712.outbound.protection.outlook.com
 ([2a01:111:f400:fe5a::712]
 helo=NAM12-MW2-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qeSBN-0004RE-BK
 for grub-devel@gnu.org; Thu, 07 Sep 2023 23:29:23 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CmF5d4gfeWBBNtSy5npihy34IdTkP8cPFhYLzMRsCy0wpn6ugxs6p4/F+Rj0y4UAlYpsML15C7hNYbuscK/Gx0thWXRfbtc2MYlgI0yXTjlf0bvvtctGUzb0A+dk8SEZTbnZzGIzfE3r8X69ETCb4OJonD3hazjlhlJCOAYqXTRYtOrIeYvN7QZH7+6JgaF52LDK2pnyec78pwLssmXwmJO8TAiLPY+bzXpkOSD/711IBy2eNfSUcllvCG4gPUtyaAjL5CYwP9aJHBQFgUlA4N56czAZXRXtY5t+C/BpAc0PzGU3ZvM2bVtU1aYu6NcoZgJcs5DIwjYljhQBm7ePiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GjvoOfObpQObAbFjgpdAUa/vPxYeE+uRTQxE0GkkBP0=;
 b=OpXYnz1C3rqLAbDzkJ8P/XIjVzJTWfSkoY11bt/bmCXbCfakd5Rj3uA86yT39YJeVsoHXMKOpPwB79l81LCI02SkfhfUkTCcjHxAY42GNmEAfyjSYqtyNGhv2ovAjgFlxojoyQi9AX6ZqVrGd62gNtZhbyQ+MR+H5/XDx6pA480ENeugqNOVmEKfv7QmwkuLw1lwjPr+qmLe7THcs/D5GHVcBlR5dUSspOi+tRzZXWidEiG/6XFpbI6LhXl8xF8t3I9JKY2dP3nWiHBs12cJmOYUCpgPcitQqq1JscZ9pMiE+Mk41SLxlaIYCEvRl8xCCyW83jRYLRVxphFutmi4LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GjvoOfObpQObAbFjgpdAUa/vPxYeE+uRTQxE0GkkBP0=;
 b=EKDyBxuDpVf57D0KJySLWuQGBcNZWUqGZ6khfjHnI5UXn0dnbSH+dCq2V2GXLoUUO1PHx5Bu8O+TtEilMKo3MecwKmzXZIcv1Pif3/lCvmxwDFB8o5uJHNDb30LPctu+BnBYHPNQ2Xq0YHan0bkjOUmNnF50DvSUntNFqN7/4tE=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by DM4PR13MB5931.namprd13.prod.outlook.com (2603:10b6:8:51::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6745.34; Fri, 8 Sep
 2023 03:24:15 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c%4]) with mapi id 15.20.6745.035; Fri, 8 Sep 2023
 03:24:14 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Oliver Steffen
 <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>, Vladimir 'phcoder'
 Serbinenko <phcoder@gmail.com>, Ard Biesheuvel <ardb@kernel.org>, Frank
 Scheiner <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Thread-Topic: [PATCH v9 02/11] Unify GUID types
Thread-Index: AQHZzC5ikNOV4ngCbk++vpqWn2aG36/k8HAAgABI+oCAAbz7AIAAUcwAgABLoACAAEhvgIACXzKAgAAKtYCAAHaUgIAATOMAgAA+EgCAAEcAgIAPfokAgAfzm4CAACKCgIAAbesAgAxi+4CAAHs8gA==
Date: Fri, 8 Sep 2023 03:24:14 +0000
Message-ID: <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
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
In-Reply-To: <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.700.6)
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|DM4PR13MB5931:EE_
x-ms-office365-filtering-correlation-id: 0bd453ce-99c7-43a1-95aa-08dbb01b13db
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: 5dGOD6Vjtf1urtcnhKnJr0t5xgOgboUFm+vdXhQ6k5bXR0Eza0FGPo4hz1EjqBzFr/aq93JBxorlrLIB8UogBdIV20GXpf8Qrx0Y3poq+MXYTyJzjIn3zlL7k05XGNiQ1aAXHzuhD6tB6R43ELii9enwMVF9rj9EWjlI/riZMsMpjJ/vShDQ24YrcCTsZut9u/7tRy12cUCJ9sZfc4usJQtjZ2Aaqm+AdadS4YWl2jALmQwTtixX6F/++yppNgkrDNqZU1vJ8vGW/7gFRCv+MlYC30XARRCGLn8rgmnsRWRKqsKnIO0y2E1V5QnybxhnGVCM5ycaRah0+F6xo6khtZK9u19GbfQaTYbQ/T36vmlKUDWauTuVwKVpB5sUaII73bOZ87urlhCsrtjF8gSwhiY+xln5p6jBzIHX0f1CanaqNVb+g6db0fX5Xz98zH1EeMD2ycFvN745birMKSMfUQ9vdbiBSCn4r+dzXyxHoDrvuWrmhRoC5Vn6tgYwAtz0mhexvq7D0O4EIsNrZjgTD9flxofNmMLmMTrDyueouuLviHylmw/BU+cGPf+MGzq8d10tjSHsi89lpav3/tkYv/o17YIPrRScudm9Kmwt7h5brF5OmH3erjPFKnpOETpLWXKqrRAK19zvJkn9NDPk6xHVgOG02zlg0+tofe4WSv1Oa2oodHct4BP3wwCg8uzu
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(39830400003)(346002)(136003)(396003)(376002)(451199024)(186009)(1800799009)(71200400001)(316002)(26005)(66556008)(54906003)(66476007)(76116006)(2616005)(66446008)(64756008)(6916009)(66946007)(6506007)(5660300002)(8676002)(8936002)(41300700001)(2906002)(966005)(91956017)(53546011)(4744005)(4326008)(478600001)(6512007)(36756003)(86362001)(33656002)(38070700005)(38100700002)(122000001)(6486002)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Vm75B3hqgl/4vM7qbIcST2zi/MNHnu9TvBrmYY1s+lpdiIuK3uUa9OiwI4DU?=
 =?us-ascii?Q?kOprIrdzwLdDtJZmu1KHtZ+MxSHy6sQQJ2Vkk/cU6RZ2ATGQ18/jfq8yuUQT?=
 =?us-ascii?Q?qe0Eh1oZbifrSdqn9Arw1NFWxhpFEdrvxmZ4+4Xt0hAFCnQ2RpKmEGlOkFAT?=
 =?us-ascii?Q?6Wkd2SYBZ8YNKGxx0VaG0r226fkmoCtRhcw/WN4jw8i77UZGSVomjK40qCtb?=
 =?us-ascii?Q?q96FL6l1gZmFRf5Xhglq6oR9dUDumJrfpxapBeuY40tz8qJzTqwI+hr0G+UY?=
 =?us-ascii?Q?bfVAMcAMBVdJWM4qsotR7JpRdEdJXghNcr82ybZ7W0Zz3sL5/PNSjDqbBqcM?=
 =?us-ascii?Q?MkdSJ9MGbb1joQRmGSAyFigzfK2kCJJ+lP8ww0QfpYQE4c4qYie3x+q7li3W?=
 =?us-ascii?Q?6LDvh41LMWXCii/bQlxUJ+XOHompWeZZZQzYEASAQXT/fbHBwb5UIUPbGi2F?=
 =?us-ascii?Q?RIO5A1UaR6glrJk6wLfAzZfBzstmLnah0BcqW488OHWYlZFq5U4HYdDOEpVM?=
 =?us-ascii?Q?Hqd+pBVAw7xl4IwLFryugK3Io7dNqPJTZL6ivRnbN8p/A+1so4I/6X1Wy8qd?=
 =?us-ascii?Q?IpKwECtGI3pljHdH2uLO0K15ycavIpulvw/prp43NVNy8YUwe6OLtecfwp1Q?=
 =?us-ascii?Q?EBxo5l1mc3ZryQxc1+YKMRkxDQgwDzMzi0gMDe723fUZIJYYyg/tJ3Gh6oTF?=
 =?us-ascii?Q?fFzDmRKdUy1HzfsUwGyIQBU1ah1fYTJbMqMR+7ds3ovSU9wZvetEWFWSoatt?=
 =?us-ascii?Q?KIxsSsKQESM7yeG4Mc7a088X9SendVMGIFhCTi/h272/aTPWN4d+hyX4nqhW?=
 =?us-ascii?Q?DIo54/aBx8CJnvgau0v9dpxBljzPQ7Oh4+lUTZYNn5w3bmZAGBWXS5sjlCTk?=
 =?us-ascii?Q?/U3dkrMoOEHKsuxjFpmGSS3pjHSt0H0C0nU5ld5zMX559LGSV8ppGDyCM3cp?=
 =?us-ascii?Q?Yne8YHzmvNc9Jxs3OPrGpMW0CrTI+HoXv4UGnBmytF4zbuybykZgMfXRZs/z?=
 =?us-ascii?Q?LPvO0APbIlcGhky+3AJmscqac0VKI3DN/O7OGVzmBd1y8kxnxYtjV7UQcm6P?=
 =?us-ascii?Q?p8cj1+NmVwEOkFuJ6xha1oWWPdi09UBwEAqY7vZaBtKyzXSUeDTZ3ea1oQlw?=
 =?us-ascii?Q?vOHvTUbsoN7LBWBaBOtWXtQhcwnb/KCWZKfnDLgI9lXTHhS5Hzf9ahbENdGl?=
 =?us-ascii?Q?gvktlESu3IawbZ4yEk12+Nq8zUyjIvfFFVCZTcBh2aIKthG7E4I6TJCLAwsI?=
 =?us-ascii?Q?YYUr6U3/YFnRdYhi70QMk5ibgiEzH3DO+8ocv79nGpb6qi4z/zst0mia/jX8?=
 =?us-ascii?Q?216jVTlrtwa1U5uRYTzqbgQWQ/pYd/xJuYr4+YLOiF8f5NaZzfXIuiUVHq9O?=
 =?us-ascii?Q?bFHqZT4c1D0m35wdsOWUnrUeLjFpMmwNDt1cQ+R9pU4nRoOTXHe390UX3CnO?=
 =?us-ascii?Q?YJ70rkoYWqPzQhz1V8Ij8AQRQLD1g7ZE3iAkXaitnHKBs+DMOVT3Pr1DSPbe?=
 =?us-ascii?Q?and4KqRnDotWk+ARpedcIvdwgPBY9jp3xlz+8pBKQr91I2g2r4ismyE/fr1x?=
 =?us-ascii?Q?Akn+P5X1qi/gGZpBsVUyuwcQZCMhzAyWFybqAbEb?=
Content-ID: <18CD57A72F0AA04DB750916B111CB118@namprd13.prod.outlook.com>
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bd453ce-99c7-43a1-95aa-08dbb01b13db
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Sep 2023 03:24:14.6273 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sCNhhjAl9vobURoG58s9YQtZm96mnNbbWrUGsZf6oT8Ai4rgVMjf30qqj+j1v+myRnmM+3YT0K7bbTqvHIDGqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR13MB5931
Received-SPF: pass client-ip=2a01:111:f400:fe5a::712;
 envelope-from=pmsjt@texair.net;
 helo=NAM12-MW2-obe.outbound.protection.outlook.com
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

Cgo+IE9uIFNlcCA3LCAyMDIzLCBhdCAxMzowMiwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNw
YWNlLnBsPiB3cm90ZToKPiAKPiBQZWRybywgQWRyaWFuLCBwaW5nPwoKSnVzdCB0byBiZSBvdmVy
emVhbG91cyBhbmQgaW5jcmVkaWJseSBkZW5zZSwgaGVyZSBpcyBteSBmdWxsIHVuZGVyc3RhbmRp
bmcgb2Ygd2hhdCBpcyBiZWluZyBhc2tlZCB0byB0ZXN0OgoKMSkgVGFrZSB0aGUgcGF5bG9hZCB0
aGF0IHdhcyB0ZXN0ZWQgYmVmb3JlIGluIFsxXVsyXQoyKSBSZXBsYWNlIHRoZSAyIGBfX2F0dHJp
YnV0ZV9fICgoYWxpZ25lZCg4KSkpYCB0aGF0IHdlcmUgYWRkZWQgY29tbWl0cyBbM10gYW5kIFs0
XSB3aXRoIGBfX2F0dHJpYnV0ZV9fICgoYWxpZ25lZCg0KSkpYAozKSBTZWUgaWYgaXQgc3RpbGwg
d29ya3MKCkNvcnJlY3Q/CgpbMV0gLSBodHRwczovL2dpdGh1Yi5jb20vcGhjb2Rlci9HUlVCLmdp
dApbMl0gLSBjZmEyMWI5NGUKWzNdIC0gMjQ2NGI2ODU4Cls0XSAtIDU4MDQ2M2MwMQpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
