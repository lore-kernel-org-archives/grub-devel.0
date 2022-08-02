Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIq7g-0003OD-1p
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 07:31:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57958)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1oIq7e-0003NP-BW
 for grub-devel@gnu.org; Tue, 02 Aug 2022 07:31:38 -0400
Received: from szxga03-in.huawei.com ([45.249.212.189]:5167)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1oIq7b-0001AM-6l
 for grub-devel@gnu.org; Tue, 02 Aug 2022 07:31:38 -0400
Received: from canpemm500006.china.huawei.com (unknown [172.30.72.53])
 by szxga03-in.huawei.com (SkyGuard) with ESMTP id 4Lxt7r27C3zTgVw
 for <grub-devel@gnu.org>; Tue,  2 Aug 2022 19:30:00 +0800 (CST)
Received: from dggpeml500002.china.huawei.com (7.185.36.158) by
 canpemm500006.china.huawei.com (7.192.105.130) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.24; Tue, 2 Aug 2022 19:31:16 +0800
Received: from dggpeml500002.china.huawei.com ([7.185.36.158]) by
 dggpeml500002.china.huawei.com ([7.185.36.158]) with mapi id 15.01.2375.024;
 Tue, 2 Aug 2022 19:31:16 +0800
From: zhangqiumiao <zhangqiumiao1@huawei.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "Fengtao (fengtao, Euler)" <fengtao40@huawei.com>, "Chenxiang(Euler)"
 <rose.chen@huawei.com>, "Zhaowei (EulerOS)" <zhaowei23@huawei.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: =?gb2312?B?tPC4tDogW1BBVENIXSB1dGlsL2dydWItbWtmb250OiBGaXggcmVzb3VyY2Ug?=
 =?gb2312?Q?leaks?=
Thread-Topic: [PATCH] util/grub-mkfont: Fix resource leaks
Thread-Index: AQHYpYEJ+Jr3p1ivPEmIpr+/M0jjlK2a6IUAgACS+nA=
Date: Tue, 2 Aug 2022 11:31:16 +0000
Message-ID: <c20d7fa1ab884a19a270f52f3e313b48@huawei.com>
References: <20220801083102.209-1-zhangqiumiao1@huawei.com>
 <20220802104420.zeqmjkkng2ykmu72@tomti.i.net-space.pl>
In-Reply-To: <20220802104420.zeqmjkkng2ykmu72@tomti.i.net-space.pl>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.136.117.208]
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-CFilter-Loop: Reflected
Received-SPF: pass client-ip=45.249.212.189;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga03-in.huawei.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, CHARSET_FARAWAY_HEADER=3.2,
 MIME_CHARSET_FARAWAY=2.45, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Aug 2022 11:31:38 -0000

T0ssIHRoYXQncyBwZXJmZWN0Lg0KDQotLS0tLdPKvP7Urbz+LS0tLS0NCreivP7IyzogRGFuaWVs
IEtpcGVyIFttYWlsdG86ZGtpcGVyQG5ldC1zcGFjZS5wbF0gDQq3osvNyrG85DogMjAyMsTqONTC
MsjVIDE4OjQ0DQrK1bz+yMs6IHpoYW5ncWl1bWlhbyA8emhhbmdxaXVtaWFvMUBodWF3ZWkuY29t
Pg0Ks63LzTogRmVuZ3RhbyAoZmVuZ3RhbywgRXVsZXIpIDxmZW5ndGFvNDBAaHVhd2VpLmNvbT47
IENoZW54aWFuZyhFdWxlcikgPHJvc2UuY2hlbkBodWF3ZWkuY29tPjsgWmhhb3dlaSAoRXVsZXJP
UykgPHpoYW93ZWkyM0BodWF3ZWkuY29tPjsgZ3J1Yi1kZXZlbEBnbnUub3JnDQrW98ziOiBSZTog
W1BBVENIXSB1dGlsL2dydWItbWtmb250OiBGaXggcmVzb3VyY2UgbGVha3MNCg0KTWlzc2luZyBT
aWduZWQtb2ZmLWJ5OiBRaXVtaWFvIFpoYW5nIDx6aGFuZ3FpdW1pYW8xQGh1YXdlaS5jb20+DQoN
CklmIHlvdSBhcmUgT0sgSSBjYW4gYWRkIGl0IG9uIHlvdXIgYmVoYWxmIHRoaXMgdGltZS4NCg0K
T24gTW9uLCBBdWcgMDEsIDIwMjIgYXQgMDQ6MzE6MDJQTSArMDgwMCwgUWl1bWlhbyBaaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToNCj4gLS0tDQo+ICB1dGlsL2dydWItbWtmb250LmMgfCA1ICsr
KysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspDQo+DQo+IGRpZmYgLS1naXQg
YS91dGlsL2dydWItbWtmb250LmMgYi91dGlsL2dydWItbWtmb250LmMgaW5kZXggDQo+IGYwNzU2
NmFkZS4uMDA3MGVkZjE5IDEwMDY0NA0KPiAtLS0gYS91dGlsL2dydWItbWtmb250LmMNCj4gKysr
IGIvdXRpbC9ncnViLW1rZm9udC5jDQo+IEBAIC02OTksNiArNjk5LDcgQEAgYWRkX2ZvbnQgKHN0
cnVjdCBncnViX2ZvbnRfaW5mbyAqZm9udF9pbmZvLCBGVF9GYWNlIGZhY2UsIGludCBub2N1dCkN
Cj4gIAkgICAgICB9DQo+ICAJICAgIH0NCj4gIAl9DQo+ICsgICAgICBmcmVlKGdzdWIpOw0KPiAg
ICAgIH0NCj4NCj4gICAgaWYgKGZvbnRfaW5mby0+bnVtX3JhbmdlKQ0KPiBAQCAtMTMyMiwxMSAr
MTMyMywxNSBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQ0KPiAgICBpZiAoZm9udF92
ZXJib3NpdHkgPiAxKQ0KPiAgICAgIHByaW50X2dseXBocyAoJmFyZ3VtZW50cy5mb250X2luZm8p
Ow0KPg0KPiArICBmcmVlKGFyZ3VtZW50cy5mb250X2luZm8uZ2x5cGhzX3NvcnRlZCk7DQo+ICsN
Cj4gICAgew0KPiAgICAgIHNpemVfdCBpOw0KPiAgICAgIGZvciAoaSA9IDA7IGkgPCBhcmd1bWVu
dHMubmZpbGVzOyBpKyspDQo+ICAgICAgICBmcmVlIChhcmd1bWVudHMuZmlsZXNbaV0pOw0KPiAg
ICB9DQo+DQo+ICsgIGZyZWUoYXJndW1lbnRzLmZpbGVzKTsNCj4gKw0KPiAgICByZXR1cm4gMDsN
Cj4gIH0NCg0KT3RoZXJ3aXNlIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPg0KDQpUaGFuayB5b3UgZm9yIGZpeGluZyB0aGVzZSBpc3N1ZXMuDQoNCkRh
bmllbA0K

