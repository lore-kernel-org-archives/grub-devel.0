Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lT4tJ-0004Mu-8r
	for mharc-grub-devel@gnu.org; Sun, 04 Apr 2021 11:42:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58426)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=7215cb30b=Atish.Patra@wdc.com>)
 id 1lT4tG-0004MX-Kz
 for grub-devel@gnu.org; Sun, 04 Apr 2021 11:42:19 -0400
Received: from esa1.hgst.iphmx.com ([68.232.141.245]:42734)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=7215cb30b=Atish.Patra@wdc.com>)
 id 1lT4tE-0002Uf-1J
 for grub-devel@gnu.org; Sun, 04 Apr 2021 11:42:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1617550935; x=1649086935;
 h=from:to:cc:subject:date:message-id:content-id:
 content-transfer-encoding:mime-version;
 bh=VKe2x5bw8cdtIz7bN3Sg0awWGb0R1HjO5ZVUMxBSvOQ=;
 b=F6b79k3sFv0C+EIjDE3nDWKNMfpN6cin2TaisnKwu6oEk8jugXZigRfR
 Ck89T0dE5vq/tSbihPRQmOyxXNqSz+opmD139KVwPAr2F2CGuR5EX4hNv
 WUO9NYLbyTeeXEJNwARGt1m13jkC9jgvuNZkASBR8i6TmEFsoswpdQEId
 4hTUIInjPeUvosQtH/2LzQn3/netGk4+MX7tscr0qNWCiFr2FEglktr/v
 HxS670Y6yrivyK1eJfthTXlU3vNnXwJbt6wPG8wKgTs7mnpT2/ZDn9w5n
 4KTcOjkSayNRI+o+U2z4ojFZTyVGKQ1iVmgqccaHoZ/hu5RWskhJGnmCn Q==;
IronPort-SDR: EjWkSFDeUpku8bnNuxbzUKczSTWqEN2m1ho2vQ7khZiBoPhhO7KhoX6NkAme5BlIgpMbatDrjk
 mR48EVY/VoIihxQ68dqnuWAz9CQqx1vFSNXNvmfUrEFiFIGfNuhLf3nnRNbywwsbGaFKKr/mtr
 Yzt91bqgpKAvDKRmcor51TlHBC22ITfR/XW4IB9/0otYFYmb9hXhAa2TU/AYrPW4VHxtbW7Idc
 P5z4HVnf0pvlDliJvvu0AyXgDT5X6yShboPHH4dbBTt69Zd8IW1ypH0zDnru7uritRTDWtaB6m
 N/o=
X-IronPort-AV: E=Sophos;i="5.81,304,1610380800"; d="scan'208";a="274622133"
Received: from mail-bn3nam04lp2057.outbound.protection.outlook.com (HELO
 NAM04-BN3-obe.outbound.protection.outlook.com) ([104.47.46.57])
 by ob1.hgst.iphmx.com with ESMTP; 04 Apr 2021 23:42:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GIimYQ9Sa3nsaoS6cKIwqTcJecyuy0vwl7a8aKt+VX4bvfhPf/jrK3GO3tlaUQLDXkkavw0FOCy5B4RMKab+hL1CwdLPkv+0EUdB6ShGjzY02EGWUjz1vl3m0X+aSh3pEufywMxy7lXhcXq+1eArkhZ87T6INdJ/azO3ne7LUz1OqgMiGdipZAeM6+YTp9LY/uH2GUJYCQCWJV6jUPbdNoxLQ8F0hw9w+e0IdVzngwAlXXNk5Dy/j2hBO4Kd41fbhvaWrhE3lhh8DL/Fw9z9q/MasarjNxcMFeldtwBZyBcZ/70Qm3ICx6Wz5MNX83Bf8aIBYIsYKStVWu/1b9K+6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VKe2x5bw8cdtIz7bN3Sg0awWGb0R1HjO5ZVUMxBSvOQ=;
 b=ZYAgcWcWD4bwKZDlElpwmddKNSnA8sod1aRFrwIfPsEvxHARlDQqIVxeIN7Tq6xaKys8658IGBXV1QT143qyYnUh8j1RJloPLj0pGlzTF911OhMva2hGLIyfp2t2jGw9ILfMa/S/mNMGjKIkFN8vgPKEqlipZTSxIM5jJbcg12Vqal8XN01ra8BjeO10lz0O/vXwtGLnbmadBOO+IZ/VCyIo39RF6LenmX936t7YZUcGZ6DH45DzIL06YOK/Cks6DbRODD6JWuuWPZzAzxl5CaSE/QK49oqvbY14hi2sFmZ3i0Uwo9+p7zbKl6PasygXhZCpktQLobzf03WrqQHo2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VKe2x5bw8cdtIz7bN3Sg0awWGb0R1HjO5ZVUMxBSvOQ=;
 b=zu/Oq/vuWcwSnGDkkpj0gVAgq65ihVbbtPaI/uZRFYyUTohA936g4x3Hc3KQrmfxLT+1Mj9t7T6tYPREkIBp68y2DcfKeYt44k9L45lSKL58mGa0jwzWOgfS6YC8zxL9Lwr2XQ1LzoHyY4oXqmieOgZIINMCZpeDAts2ScnsjjU=
Received: from BY5PR04MB6724.namprd04.prod.outlook.com (10.141.249.79) by
 SJ0PR04MB7661.namprd04.prod.outlook.com (20.183.101.134) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3999.29; Sun, 4 Apr 2021 15:42:11 +0000
Received: from BY5PR04MB6724.namprd04.prod.outlook.com
 ([fe80::d52b:1ba3:ac8:8c72]) by BY5PR04MB6724.namprd04.prod.outlook.com
 ([fe80::d52b:1ba3:ac8:8c72%5]) with mapi id 15.20.3999.032; Sun, 4 Apr 2021
 15:42:10 +0000
From: Atish Patra <Atish.Patra@wdc.com>
To: Nikita Ermakov <arei@altlinux.org>
CC: Heinrich Schuchardt <xypron.glpk@gmx.de>, GRUB development mailing list
 <grub-devel@gnu.org>
Subject: Re: GRUB loader support for RISC-V Linux
Thread-Topic: GRUB loader support for RISC-V Linux
Thread-Index: AQHXKWkT1a8Xfzt0CUyPnGjhmRQ+CQ==
Date: Sun, 4 Apr 2021 15:42:10 +0000
Message-ID: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: gmx.de; dkim=none (message not signed)
 header.d=none;gmx.de; dmarc=none action=none header.from=wdc.com;
x-originating-ip: [99.13.229.45]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: 27568a4e-429f-4f97-7165-08d8f7803627
x-ms-traffictypediagnostic: SJ0PR04MB7661:
x-microsoft-antispam-prvs: <SJ0PR04MB76617F255A7D900A4787EB3BFA789@SJ0PR04MB7661.namprd04.prod.outlook.com>
wdcipoutbound: EOP-TRUE
x-ms-oob-tlc-oobclassifiers: OLM:4303;
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: pQkzfUkanIz8mQ6pC0Myvf/TPshZbqMBd21gMp+IY/vY8pg37cxFdq9miCky6emxiH+J83VJ/cjws58hmGy3wj/F0IUY+jEWMfRVU8KaouBejbAiypO3ip1csi6c6IFAXQzswc16kbvG192nQOq+BlfoZnsBa+gLYyvBt1kiYJXuxvDnEHrzLLelnxtAU8g3uNZKFArblmKJ+cHEvtVo6p/ox5OjqKhIczCL/EpSlNFfHFvEM3e0ndn8JNMe8GoJX58VWbYKYJ3C6l1Nfap6g7wiV4T8OohwXcMJL2cgWlE8aI37FYGlJx1lp3ttcl0lkQyZnkR6Fg9VwOVJ8d/Tu9F7ZtyxhrM0afVQe4zTjTo6XpPlV3VBgWamfQI584Jflq62VwVfIOguND44r2FVdpEtYet2YnzgeDGtaehptag8YX82M03l3bnKIkDkw2plThXVWvtFeEBcFu8vIf43L/zZr2L1+bdWM7EEQ/xGa7nMLpqkVyiVHVor/+2lO2fY5RZKxsw+KTleRwbFbdPLwi/AfJ+ui70K0P5uG/4KKc9dYaHguz0jRqqFi1wtGuCWkx0OH7hK/mCExDpJeE4/UwSY1Ob4CC9bKKNtmrEnvZZOHa6n+0DfvM/0NiID+EDjae2Rq8txEr3lhiefqsHWRgBhNjIjMjPFJBqAgzjHIKfq4AVu4CkSwzQc+noqPF7i
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR04MB6724.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(39860400002)(366004)(376002)(346002)(396003)(136003)(316002)(6506007)(4326008)(36756003)(86362001)(2616005)(66476007)(66556008)(6512007)(76116006)(53546011)(6486002)(478600001)(6916009)(2906002)(5660300002)(8676002)(71200400001)(4744005)(26005)(186003)(38100700001)(54906003)(66946007)(64756008)(66446008)(33656002)(8936002)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata: =?utf-8?B?MW9qWnFHRTlvd0NkMHhKM3NWNDN0NElkNlFYL29nbURWSi9oRmxOckJOdWwx?=
 =?utf-8?B?Z1lCNTJsZmpPVzViOTBTQ1F5VEd1THI5MjlmOEc3TVFvWDF0b0lHMVR3NjFF?=
 =?utf-8?B?dnIxQ0RWdXZ3eDJlWjE5QVlidVhXNmdReEFmMW0zTmswZzdtRTU5bG9qNUJM?=
 =?utf-8?B?RWdWUlJ6dzFhRnZyaTVxVnlpZXl2cjh1VDAxRktBSk9jNE83TVNaMkhBZUhn?=
 =?utf-8?B?VVJuZkdxeFRkM0tHUzBncHZUaWJZU24rU1JLL3BxTnEyeTJKZWIzLzN5aE5K?=
 =?utf-8?B?b0xRSjhicld6TitlVXo3cHVWMmZvaE02M0JCaUg3Q000YXRUT1VNQXJoZGZQ?=
 =?utf-8?B?bGNRdXJTUklZOEdlQjJVQS9DbzRydW5KMXpGYjF5d0NvaWlGOUlwRFl0cDdJ?=
 =?utf-8?B?QTlHbVNHTDdFWitQNTRNSGtEeThvd1FWWWVVckt1a3VGWTNlTnd2OEk3UG1q?=
 =?utf-8?B?WUxjNmgyN1lDVWk3MzhyVTQydHR4MFh3Mml0SUNQd3FkY1pWT0ZFRE55U202?=
 =?utf-8?B?NlNEcTFKZFczaFNacmVoUjFFMy9pQnpoWlVyQnQ3L01RaGR0ellRcnQyYjh4?=
 =?utf-8?B?amVQdE1VcDNHVXdIRkZMTmFNdVhqK3I0SC9heUZwekdnNUtleDBkYmNFUldW?=
 =?utf-8?B?NDhjdEZ5ZGkvcmVKdFpNTE1uVlNVSzFoRXZYWGppUDZsdzRGc2lsVngxRlpN?=
 =?utf-8?B?Tlc0aVp3M2hLMnNlRTh0THZ5MTVBd3RXd3Y2Z0lEVTUySHcrVGZFZk1SVHo1?=
 =?utf-8?B?SUp0TUdVNVhkb2R2a25RbGdJQWNFUzB1aTkyYTNNZXl4M3ZySStabXNpSWNF?=
 =?utf-8?B?b0JoZWJxZi9jYmI2Y3JrUEhZemd3cWpwQ2pTTlVUNlFOdTBiaDhvaTROWFFU?=
 =?utf-8?B?dkZuUUtpTUlsQjBLWkhhMG9CWmNZZXR5RVFnSy9qVHJlNTJiL29CcmdCL3dQ?=
 =?utf-8?B?WHp5Tkw4cUlpQUIvWkdvR2xIdGVFZzY1R21Bdzg1YllqRUVJWG4vL1dFYlRV?=
 =?utf-8?B?V3AvSFFla0Fhczlha29pQ3dLZllrMjBFeUlyUVdyTjl1azErSXU3d3lLOGV0?=
 =?utf-8?B?eEVYcG1PbFlwMWphUkJSdmJvNmFmRkVtZGovaHVLaWFZelZJK01GQmF2MjM1?=
 =?utf-8?B?SzdhZjdGUS9pbHRBbzRxVEtndE9pdjN1cHB5WmZoZVdSV3VxZTA0RmxVc0ZY?=
 =?utf-8?B?MGx0M3N0SDZNS2pQK2M3QkZWZXBmeHFUOXlsMW5GTmtNc3NYOTVLanhEdXpo?=
 =?utf-8?B?a0lldTVmc3IwZnBXWFdJZElod0JQbkxRS1ZPa1Q4c0JmUkY1T0hjc2ZWbWp3?=
 =?utf-8?B?aGVQVzcrQm4yR2ZxZG9jMXgyNzVvSnNpWm9jTjFEeTk1ZDdEbW1VUlFPS1VM?=
 =?utf-8?B?QTJWL3AzVFV0YWM0YmJTLzBLcVBDTmFmR3pFYmtKODcrcE9aU0IvSVhUc2ZF?=
 =?utf-8?B?QlNLUE1Xbk9XWUF4S1NPTHRENk1JWkhLVXluamQxQ3FRVmJ6VndITjBHdWNB?=
 =?utf-8?B?TDhqM1RzaUVYQnFlYUJxMUhCdm9xSGRmNVRIRmtBc0pTRFY5dlNiOC9WYWF3?=
 =?utf-8?B?bkFuaXdWU2EyL1pEZ21QdVo4QlZOK1RKNFp5WHVyZEExRVZHOW1YTmRNME12?=
 =?utf-8?B?dTB5ZEorYnQ2MjB3TE5XKzQ3aUxVUldnQklsY1liYmVhUHMxMjV6bkdoZmx4?=
 =?utf-8?B?UzdEbDZUSENCRmhsSFhRUTNYSjVQODY0VGQyUTkzcU5Xb01na3JUYlRpc2tq?=
 =?utf-8?Q?tRoiyxBpaobHjSSu9SWBN349wmvJjF4zFnkjC9Q?=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="utf-8"
Content-ID: <29DEE026F46E26489DFB4B616694E265@sharedspace.onmicrosoft.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY5PR04MB6724.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27568a4e-429f-4f97-7165-08d8f7803627
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Apr 2021 15:42:10.7084 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R2U8Qnw6APHRrOE2DtqGG1YwoiWWW8RXoKEj2ngY32fsZj3Bj2X7fvJYzMJ+js1UT0QD0GPgcNLlrGz9pGNQtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB7661
Received-SPF: pass client-ip=68.232.141.245;
 envelope-from=prvs=7215cb30b=Atish.Patra@wdc.com; helo=esa1.hgst.iphmx.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_05=-0.5, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 04 Apr 2021 15:42:19 -0000

SGkgTmlraXRhLA0KWWVzLiBJdCB3YXMgZGlzY3Vzc2VkIGVhcmxpZXIgdGhhdCB3ZSBzaG91bGQg
Y29uc29saWRhdGUgcmlzY3YgJiBBUk02NCBpbXBsZW1lbnRhdGlvbiBhcyB0aGUgQVJNNjQgaGFz
IGEgdmVyeSBnZW5lcmljIGltcGxlbWVudGF0aW9uLiBSSVNDLVYgc2hvdWxkIGFsc28gdXNlIExP
QURfRklMRTIgYWx3YXlzLg0KDQpIb3dldmVyLCBJIGNvdWxkbuKAmXQgZ2V0IHRpbWUgdG8gcmV2
aXNlIHRoZSBwYXRjaGVzLiBJIGFtIG9uIGxlYXZlIHVudGlsIE1heS4gSXMgaXQgcG9zc2libGUg
dG8gcmV2aXNlIHlvdXIgcGF0Y2ggc2VyaWVzIGJhc2VkIG9uIGFib3ZlIHN1Z2dlc3Rpb25zID8g
WW91IGNhbiB0YWtlb3ZlciBteSBwYXRjaGVzIGlmIHlvdSB3YW50IG9yIGp1c3Qgc3RhcnQgZnJv
bSB0aGUgc2NyYXRjaC4NCg0KU2VudCBmcm9tIG15IGlQaG9uZQ0KDQo+IE9uIEFwciA0LCAyMDIx
LCBhdCAyOjA5IEFNLCBOaWtpdGEgRXJtYWtvdiA8YXJlaUBhbHRsaW51eC5vcmc+IHdyb3RlOg0K
PiANCg==

