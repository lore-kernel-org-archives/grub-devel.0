Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSQRG-0008HM-DL
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 13:53:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60728)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=6213d6be38=terrelln@fb.com>) id 1iSQRD-0008HG-Ql
 for grub-devel@gnu.org; Wed, 06 Nov 2019 13:53:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <prvs=6213d6be38=terrelln@fb.com>) id 1iSQRC-00047r-Gs
 for grub-devel@gnu.org; Wed, 06 Nov 2019 13:53:51 -0500
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:53892
 helo=mx0a-00082601.pphosted.com)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <prvs=6213d6be38=terrelln@fb.com>)
 id 1iSQRC-00046y-82
 for grub-devel@gnu.org; Wed, 06 Nov 2019 13:53:50 -0500
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
 by m0001303.ppops.net (8.16.0.42/8.16.0.42) with SMTP id xA6IqE0s019133
 for <grub-devel@gnu.org>; Wed, 6 Nov 2019 10:53:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fb.com;
 h=from : to : subject :
 date : message-id : references : in-reply-to : content-type : content-id :
 content-transfer-encoding : mime-version; s=facebook;
 bh=jMTkXaVc1AYSPM7eeVnpwSNcc/AnJTpgBfyBsIHvEng=;
 b=O4q7gHfX9iaYQPpQnCpheGzeUiaJLmBAHiv4DCpyjqxTpU2YG63ppLlVZT92cdknk/qP
 VaT5lVgcf5zJwUJIBGjSV+pVnS9Enguc9/HP86D2Fz3OGgunEJUquE0WCUQTInt1UAi/
 nYeOzfxSfbjp5L4+P8xlTerLzDVAmWQfH4A= 
Received: from mail.thefacebook.com (mailout.thefacebook.com [199.201.64.23])
 by m0001303.ppops.net with ESMTP id 2w41vc8pcy-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 06 Nov 2019 10:53:47 -0800
Received: from prn-hub04.TheFacebook.com (2620:10d:c081:35::128) by
 prn-hub05.TheFacebook.com (2620:10d:c081:35::129) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id
 15.1.1713.5; Wed, 6 Nov 2019 10:53:46 -0800
Received: from NAM04-CO1-obe.outbound.protection.outlook.com (192.168.54.28)
 by o365-in.thefacebook.com (192.168.16.28) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.1.1713.5
 via Frontend Transport; Wed, 6 Nov 2019 10:53:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fZpVICZO+mo5xbuSi2nn7cPJjn/j0c3L8IZ3Q7fgYEEQ+yojnqIWH0bjSRWxB2XyneCSPuavDSdxVhZrOMoEi2ReunaUxrJ22QaKyA+37YS5zVgKW+BY8yX24Aos4UoKCi9oYIPeLfHTgW4RP/Ms8cQ6rao9c9M/q+WhPnv5RAf1/ppCYAG59QNFjRMi65ESygq9dOT1qaL6CnuOFS6WQBG+yI8X2H2l4eyXAf7cHxDn7SsM2Kap/y/rlAGBVwFmMM1UzSAWU6SVbl6mC0B0Nc1dgiFj9uorBhjxfUpowsYQZQwAdr6zVFjrxpj5CJRfp4K4Zc9cpFH8cBHJOLL+OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jMTkXaVc1AYSPM7eeVnpwSNcc/AnJTpgBfyBsIHvEng=;
 b=PxM8xvGL5kDwuhFl2c36xgDo38cHdje4Lsk1D038Ye6z5OQSpTOu0ClJjUfRLxm74bPiN5sh+pG/XSCTiMBXv+lL/sPBIIkea7NO1tQuxI7ZkgM0VYMBE5pKpNOIcUJFYpxn80gtj1eotZ8ewo/Dio4Vjvkcq7fsWeGmsQUSbPyMDnYi7M/hdRbd87EWPakSvpNTU4zcxCnFD4Ueot99ekXFBZioNvbpXbx7L1EfB8bwtZPTAo5//i+SHVnx3n3upY8uTUHF1Q1kvqe2tTBl5h4tnH65sASEFMm5KYh4YZbWTbsRr1N1Ex9lA6JRd7hgUdIENbYa5dzzc2H8MtOHNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=fb.com; dmarc=pass action=none header.from=fb.com; dkim=pass
 header.d=fb.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fb.onmicrosoft.com;
 s=selector2-fb-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jMTkXaVc1AYSPM7eeVnpwSNcc/AnJTpgBfyBsIHvEng=;
 b=KVwNI61P7q+AT+bO+TKsPg5IUkZMRJXWH0SdH1mPNL6DZRps4QBOMIc9Njtq6lr2M/2L5KTahjUyn3wCE8effSpqIWA4bTYlK3kTAxnK1pOTT7yRJqDZB3tZ4E5Qq+HesM1m73ZsPhVszt/3CQqL/4/36MhG4Ets5eU2fyq4Rn0=
Received: from MW2PR1501MB1993.namprd15.prod.outlook.com (52.132.151.13) by
 MW2PR1501MB2185.namprd15.prod.outlook.com (52.132.153.32) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2408.24; Wed, 6 Nov 2019 18:53:45 +0000
Received: from MW2PR1501MB1993.namprd15.prod.outlook.com
 ([fe80::e449:d649:5e66:d638]) by MW2PR1501MB1993.namprd15.prod.outlook.com
 ([fe80::e449:d649:5e66:d638%7]) with mapi id 15.20.2408.024; Wed, 6 Nov 2019
 18:53:45 +0000
From: Nick Terrell <terrelln@fb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
Thread-Topic: [PATCH] btrfs: disable zstd support for i386-pc
Thread-Index: AQHVk7oyIbCUx3tbMUWvt7qXiTPxAKd+F0oAgABoSYA=
Date: Wed, 6 Nov 2019 18:53:45 +0000
Message-ID: <BD3843EA-9670-462A-8D0C-95084D7CD1D7@fb.com>
References: <20191105091949.29559-1-mchang@suse.com>
 <20191106124030.GB9344@twin.jikos.cz>
In-Reply-To: <20191106124030.GB9344@twin.jikos.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [2620:10d:c090:200::1:5a9e]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: bd2acb09-4056-4e47-27a7-08d762eaa6e9
x-ms-traffictypediagnostic: MW2PR1501MB2185:
x-microsoft-antispam-prvs: <MW2PR1501MB2185343C58E645D42186843AAB790@MW2PR1501MB2185.namprd15.prod.outlook.com>
x-ms-oob-tlc-oobclassifiers: OLM:8882;
x-forefront-prvs: 02135EB356
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(39860400002)(376002)(136003)(346002)(396003)(366004)(189003)(199004)(6436002)(86362001)(25786009)(256004)(6512007)(6116002)(14444005)(81156014)(7736002)(486006)(305945005)(8936002)(64756008)(33656002)(66476007)(76116006)(476003)(66556008)(99286004)(186003)(66446008)(66946007)(46003)(2616005)(446003)(36756003)(11346002)(316002)(478600001)(53546011)(6506007)(6246003)(2906002)(6486002)(8676002)(5660300002)(81166006)(6916009)(229853002)(71190400001)(14454004)(71200400001)(102836004)(76176011);
 DIR:OUT; SFP:1102; SCL:1; SRVR:MW2PR1501MB2185;
 H:MW2PR1501MB1993.namprd15.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: fb.com does not designate
 permitted sender hosts)
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: K+24Mch7L7VCOkmi2vbW+gA29f1rrAS/j5k/d2pnKC3VkzG1UbqiGf9pvHs0jf9e3XdbFLwIq8mJGrreMjUB11u3Gz5o8WrsXN//4RiFLds+NeDh2zTU5vr7Ax8w1rieThM1vKCc++X/P4/9NomE2AZzMF7dgzclMHkta9R9nt4JgXgTJeKL+9CcfDB8WhdrpMoR8rBei8PyNV94H0qh6cArkqmf5MG2Q26bTPGA/OOGP40Vq1kRrqL/ko9ZTUlCOet2e36K4SWCKZtbzx81MCPhXEcA2PccayfGLXgvnovlh4cPOzZX+nav1OnCWwJOQH+clpyR5kP1IlBkDe9ANFswKGRdcFAvPWMyVN8N50grtsmwQRT46SOR+KlRdjf64bh2GiJCINjFTVpNdmREu49DW0vhRdemjymH0JFhfojXnb7ta4NCwuBKRyuwsdmi
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="utf-8"
Content-ID: <FB944301D1406F4AAFFBAA77C45FE26F@namprd15.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: bd2acb09-4056-4e47-27a7-08d762eaa6e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Nov 2019 18:53:45.7082 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8ae927fe-1255-47a7-a2af-5f3a069daaa2
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4npXIE+Rl+pX2OyJ9XDNxMwh/Z/RgkZnjIOa9DwXbhoP+LFP2sJTSxV8OmPggG9w
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW2PR1501MB2185
X-OriginatorOrg: fb.com
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.95,18.0.572
 definitions=2019-11-06_06:2019-11-06,2019-11-06 signatures=0
X-Proofpoint-Spam-Details: rule=fb_default_notspam policy=fb_default score=0
 bulkscore=0
 mlxlogscore=910 impostorscore=0 adultscore=0 priorityscore=1501
 suspectscore=0 lowpriorityscore=0 spamscore=0 mlxscore=0 phishscore=0
 malwarescore=0 clxscore=1011 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-1910280000 definitions=main-1911060184
X-FB-Internal: deliver
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 67.231.153.30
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
X-List-Received-Date: Wed, 06 Nov 2019 18:53:53 -0000

DQo+IE9uIE5vdiA2LCAyMDE5LCBhdCA0OjQwIEFNLCBEYXZpZCBTdGVyYmEgPGRhdmVAamlrb3Mu
Y3o+IHdyb3RlOg0KPiANCj4gT24gVHVlLCBOb3YgMDUsIDIwMTkgYXQgMDk6MTk6NTlBTSArMDAw
MCwgTWljaGFlbCBDaGFuZyB3cm90ZToNCj4+IFRoZSB6c3RkIHN1cHBvcnQgaW4gYnRyZnMgaGFz
IGRlcGVuZGVuY2l5IHRvIHpzdGQgbW9kdWxlIGFuZCBjb3JlLmltZw0KPj4gZ3Jvd3MgaXRzIHNp
emUgc2lnbmlmaWNhbnRseSB0byA3NUtCIG9uIG15IHN5c3RlbS4gVGhlIHJlc3VsdGVkIGltYWdl
DQo+PiBjYW5ub3QgYmUgaW5zdGFsbGVkIGludG8gYnRyZnMgYm9vdGxvYWRlciBhcmVhIGluIHRo
ZSBzaXplIG9mIDY0S0IgYW5kDQo+PiBldmVudHVhbGx5IGZhaWxzIHdpdGggZm9sbG93aW5nIG1l
c3NhZ2UuDQo+PiANCj4+IC91c3Ivc2Jpbi9ncnViLWluc3RhbGw6IHdhcm5pbmc6IHlvdXIgY29y
ZS5pbWcgaXMgdW51c3VhbGx5IGxhcmdlLiAgSXQNCj4+IHdvbid0IGZpdCBpbiB0aGUgZW1iZWRk
aW5nIGFyZWEuDQo+PiAvdXNyL3NiaW4vZ3J1Yi1pbnN0YWxsOiBlcnJvcjogZmlsZXN5c3RlbSBg
YnRyZnMnIGRvZXNuJ3Qgc3VwcG9ydA0KPj4gYmxvY2tsaXN0cy4NCj4+IA0KPj4gVGhlIHBhdGNo
IGRpc2FibGVkIHRoZSB6c3RkIHN1cHBvcnQgb2YgYnRyZnMgaW4gcGMtYmlvcyBwbGF0Zm9ybSB0
bw0KPj4gYXZvaWQgdGhlIHJlZ3Jlc3Npb24uIFRoZSByZXN1bHRpbmcgc2l6ZSBpcyA1NktCLCBh
bGJlaXQgYSBiaXQgdG9vIGNsb3NlDQo+PiB0byB0aGUgNjRLQiBidXQgd29ya3MuIFRoaXMgaXMg
c2ltcGxlIHdvcmthcm91bmQgdW50aWwgYSBwcm9wZXIgZml4DQo+PiBsYW5kZWQgdXBzdHJlYW0u
DQo+IA0KPiBTbyBjb21iaW5hdGlvbiB6c3RkK2J0cmZzK2kzODYtcGMgbmV2ZXIgd29ya2VkPyBS
ZW1vdmluZyBzdXBwb3J0IGZvcg0KPiB6c3RkIGNvdWxkIGxlYWQgdG8gdW5ib290YWJsZSBzeXN0
ZW0sIGJ1dCBpZiB0aGF0IGhhcyBuZXZlciB3b3JrZWQNCj4gYmVmb3JlIGl0J2QgYmUgb2sgdG8g
bWFrZSB0aGUgYnVpbGQgY29uZGl0aW9uYWwuDQo+IA0KPiBMb29raW5nIGF0IHpzdGQgY29kZSwg
ZG9lcyBub3Qgc2VlbSB0byBiZSBlYXN5IHRvIHNxdWVlemUgdGhlIGFzbSB0bw0KPiBzb21ldGhp
bmcgbGlrZSA2NC01Nj04Sy4NCg0KWWVhaCwgdXBzdHJlYW0genN0ZCB3b27igJl0IGdldCBkb3du
IHRvIDhLLiBXZSByZWNlbnRseSBkaWQgc29tZSB3b3JrIHRvDQptYWtlIHRoZSBkZWNvbXByZXNz
b3Igc21hbGxlciBmb3IgbW9iaWxlIHJlZHVjaW5nIGlubGluaW5nIGFuZCBleGNsdWRpbmcNCnZh
cmlhbnRzIG9mIHNvbWUgZnVuY3Rpb25zLiBPbiB4ODZfNjQgdGhlIHVwc3RyZWFtIGxpYnJhcnkg
d2VudCBmcm9tDQo4NEtCIC0+IDYzS0IgdW5jb21wcmVzc2VkLCBhbmQgMzFLQiAtPiAyNUtCIGNv
bXByZXNzZWQuIElmIHdlIHVwZGF0ZQ0KR1JVQiB0byB0aGUgbGF0ZXN0IHpzdGQgYW5kIGRlZmlu
ZSBhIGZldyBtYWNyb3Mgd2UgY2FuIGdldCB0aGF0IGdhaW4uIEJ1dCBpdA0Kd29u4oCZdCBiZSA4
S0IuDQoNCkEgY3VzdG9tIHpzdGQgZGVjb21wcmVzcyBvcHRpbWl6ZWQgZm9yIHNpemUgY291bGQg
YmUgbWFkZSBtdWNoIHNtYWxsZXINCkJ1dCB0aGF0IHdvdWxkIGJlIGEgbGFyZ2UgbWFpbnRlbmFu
Y2UgYnVyZGVuLiBGb3IgZXhhbXBsZSwgd2UgaGF2ZSBhbg0K4oCcZWR1Y2F0aW9uYWwgZGVjb2Rl
cuKAnSB0aGF0IGlzIDE4IEtCIHVuY29tcHJlc3NlZCBhbmQgOCBLQiBjb21wcmVzc2VkLA0KYnV0
IGl0IGNhbuKAmXQgYmUgdXNlZCBpbiBwcm9kdWN0aW9uLCBzaW5jZSBpdCBpc27igJl0IGhhcmRl
bmVkIGFnYWluc3QgaW52YWxpZCBpbnB1dHMuDQpCdXQsIGl0IHNob3dzIHRoZSB6c3RkIGZvcm1h
dCBjYW4gYmUgZGVjb21wcmVzc2VkIHdpdGggYSBzbWFsbCBsaWJyYXJ5Lg0KSWYgd2UgKHVwc3Ry
ZWFtKSBhZGQgYSBzbWFsbGVyIHpzdGQgZGVjb21wcmVzc29yLCB3ZSB3aWxsIHB1dCBhIHBhdGNo
IHVwIHRvDQp1c2UgaXQgaW4gR1JVQi4NCg0KLU5pY2s=

