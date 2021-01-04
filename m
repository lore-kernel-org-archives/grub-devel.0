Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kwVcn-0005yl-Fg
	for mharc-grub-devel@gnu.org; Mon, 04 Jan 2021 14:34:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40040)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=631a9a97e=hchar@amazon.com>)
 id 1kwVci-0005xb-Hh
 for grub-devel@gnu.org; Mon, 04 Jan 2021 14:34:40 -0500
Received: from smtp-fw-9101.amazon.com ([207.171.184.25]:23156)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=631a9a97e=hchar@amazon.com>)
 id 1kwVce-0005fu-0Y
 for grub-devel@gnu.org; Mon, 04 Jan 2021 14:34:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazon201209;
 t=1609788872; x=1641324872;
 h=from:to:subject:date:message-id:content-id:
 content-transfer-encoding:mime-version;
 bh=Xbbse+VlK6n/f+jvRNmK6QUySeEMYjTKuiR6eNtGx2s=;
 b=jnLGaph6tLEc5yFsxO+G4kkzt7Bbv1CWx7Ue7ME+x9wzyEl7ItiEXoh1
 zjPNnsiuAs8t2SGELXnuIDDZjRyayptgpYToA/cfBXAKuwYxGph1vFg6U
 krPdfZnVnhtYV9JDZQx5Pgf30CWPYAXz7BxfO5LkB3pu50vkLqQvclC2H 8=;
X-IronPort-AV: E=Sophos;i="5.78,474,1599523200"; d="scan'208";a="101091320"
Received: from sea32-co-svc-lb4-vlan3.sea.corp.amazon.com (HELO
 email-inbound-relay-1e-303d0b0e.us-east-1.amazon.com) ([10.47.23.38])
 by smtp-border-fw-out-9101.sea19.amazon.com with ESMTP;
 04 Jan 2021 19:34:24 +0000
Received: from EX13MTAUWB001.ant.amazon.com
 (iad12-ws-svc-p26-lb9-vlan3.iad.amazon.com [10.40.163.38])
 by email-inbound-relay-1e-303d0b0e.us-east-1.amazon.com (Postfix) with ESMTPS
 id 2EE7EA281D
 for <grub-devel@gnu.org>; Mon,  4 Jan 2021 19:34:23 +0000 (UTC)
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13MTAUWB001.ant.amazon.com (10.43.161.249) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Mon, 4 Jan 2021 19:34:23 +0000
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13D07UWB003.ant.amazon.com (10.43.161.66) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Mon, 4 Jan 2021 19:34:23 +0000
Received: from EX13D07UWB003.ant.amazon.com ([10.43.161.66]) by
 EX13D07UWB003.ant.amazon.com ([10.43.161.66]) with mapi id 15.00.1497.010;
 Mon, 4 Jan 2021 19:34:23 +0000
From: "Char, Hanson" <hchar@amazon.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH] Make EFI minimum heap size configurable via
 --enable-efi-min-heap-mb
Thread-Topic: [PATCH] Make EFI minimum heap size configurable via
 --enable-efi-min-heap-mb
Thread-Index: AQHW4tCayM6WMQF8SEOWSqHSXCuCKw==
Date: Mon, 4 Jan 2021 19:34:23 +0000
Message-ID: <9B5320C5-BCDE-4EEB-876B-8A0965A488FF@amazon.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Microsoft-MacOutlook/16.43.20110804
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
x-originating-ip: [10.43.162.252]
Content-Type: text/plain; charset="utf-8"
Content-ID: <0340F4BED5071040BF02A0ACDBE86983@amazon.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
Received-SPF: pass client-ip=207.171.184.25;
 envelope-from=prvs=631a9a97e=hchar@amazon.com; helo=smtp-fw-9101.amazon.com
X-Spam_score_int: -147
X-Spam_score: -14.8
X-Spam_bar: --------------
X-Spam_report: (-14.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.243,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 04 Jan 2021 19:34:40 -0000

V2hlbiBib290ZWQgaW4gVUVGSSBtb2RlLCBHcnViIHdvdWxkIGZhaWwgdG8gbG9hZCBhIHJhbWRp
c2sgb2Ygc2l6ZSBsYXJnZXIgdGhhbiAiKHRvdGFsX3BhZ2VzID4+IDIpIiB3aXRoDQoNCiAgICAi
ZXJyb3I6IG91dCBvZiBtZW1vcnkiDQoNCihodHRwczovL2dpdC5zYXZhbm5haC5nbnUub3JnL2Nn
aXQvZ3J1Yi5naXQvdHJlZS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYyNuNjE2KQ0KDQpUaGlzIHBy
b3Bvc2VkIHBhdGNoIGFkZHMgYSBuZXcgb3B0aW9uIHRoYXQgY2FuIGJlIHVzZWQgdG8gc3BlY2lm
eSB0aGUgIkVGSSBtaW4gaGVhcCBzaXplIiBpbiBNQi4gIEZvciBleGFtcGxlLA0KDQogICAgLi9j
b25maWd1cmUgLS13aXRoLXBsYXRmb3JtPWVmaSAtLXRhcmdldD14ODZfNjQgLS1lbmFibGUtZWZp
LW1pbi1oZWFwLW1iPTYwMA0KDQpUaGUgcGF0Y2ggaGFzIGJlZW4gc3VjY2Vzc2Z1bGx5IHRlc3Rl
ZCB0byBsb2FkIGxhcmdlIHJhbWRpc2sgd2l0aCBzaXplIHRoYXQgd291bGQgb3RoZXJ3aXNlIGZh
aWwuDQoNClJlZ2FyZHMsDQpIYW5zb24NCg0KRnJvbSA5YmQ0MjIwYTZiMGZlMmQ0OWM2YWVkMzQ3
ZjVkMmJiZmY1ZmIyZDhkIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQ0KRnJvbTogSGFuc29uIENo
YXIgPGhjaGFyQGFtYXpvbi5jb20+DQpEYXRlOiBUaHUsIDMxIERlYyAyMDIwIDEyOjQ5OjMzIC0w
ODAwDQpTdWJqZWN0OiBbUEFUQ0hdIE1ha2UgRUZJIG1pbmltdW0gaGVhcCBzaXplIGNvbmZpZ3Vy
YWJsZSB2aWENCi0tZW5hYmxlLWVmaS1taW4taGVhcC1tYg0KDQotLS0NCmNvbmZpZy5oLmluICAg
ICAgICAgICAgIHwgIDIgKysNCmNvbmZpZ3VyZS5hYyAgICAgICAgICAgIHwgMTggKysrKysrKysr
KysrKysrKysrDQpncnViLWNvcmUva2Vybi9lZmkvbW0uYyB8ICAyICstDQozIGZpbGVzIGNoYW5n
ZWQsIDIxIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCg0KZGlmZiAtLWdpdCBhL2NvbmZp
Zy5oLmluIGIvY29uZmlnLmguaW4NCmluZGV4IDllOGY5OTExYi4uNDEzMjg3NDEwIDEwMDY0NA0K
LS0tIGEvY29uZmlnLmguaW4NCisrKyBiL2NvbmZpZy5oLmluDQpAQCAtMTMsNiArMTMsOCBAQA0K
I2RlZmluZSBESVNLX0NBQ0hFX1NUQVRTIEBESVNLX0NBQ0hFX1NUQVRTQA0KI2RlZmluZSBCT09U
X1RJTUVfU1RBVFMgQEJPT1RfVElNRV9TVEFUU0ANCg0KKyNkZWZpbmUgRUZJX01JTl9IRUFQX01C
IEBFRklfTUlOX0hFQVBfTUJADQorDQovKiBXZSBkb24ndCBuZWVkIHRob3NlLiAgKi8NCiNkZWZp
bmUgTUlOSUxaT19DRkdfU0tJUF9MWk9fUFRSIDENCiNkZWZpbmUgTUlOSUxaT19DRkdfU0tJUF9M
Wk9fVVRJTCAxDQpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjDQppbmRl
eCA3YzEwYTRkYjcuLjhjNGJiODIwZSAxMDA2NDQNCi0tLSBhL2NvbmZpZ3VyZS5hYw0KKysrIGIv
Y29uZmlndXJlLmFjDQpAQCAtMTkzNCw2ICsxOTM0LDIxIEBAIEFDX1NVQlNUKEhPU1RfQ0NBU0ZM
QUdTKQ0KDQpBQ19TVUJTVChCVUlMRF9MSUJNKQ0KDQorIw0KKyMgRUZJIG1pbmltdW0gaGVhcCBz
aXplIGluIE1CIHJhbmdpbmcgZnJvbSAxIHRvIDE2MDAuICBEZWZhdWx0IGlzIDEuDQorIw0KK0FD
X0FSR19FTkFCTEUoW2VmaS1taW4taGVhcC1tYl0sDQorICAgICAgICAgICAgICBbQVNfSEVMUF9T
VFJJTkcoWy0tZW5hYmxlLWVmaS1taW4taGVhcC1tYj1TSVpFX0lOX01CXSwNCisgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBbc2V0IHRoZSBFRkkgbWluaW11bSBoZWFwIHNpemUgaW4gTUIg
YmV0d2VlbiAxIGFuZCAxNjAwIGluY2x1c2l2ZV0pXSkNCitBU19JRihbdGVzdCB4IiRlbmFibGVf
ZWZpX21pbl9oZWFwX21iIiA9IHggLW8geCIkZW5hYmxlX2VmaV9taW5faGVhcF9tYiIgPSB4bm9d
LA0KKyAgICAgIFtFRklfTUlOX0hFQVBfTUI9MV0sDQorICAgICAgW0FTX0lGKFt0ZXN0IHgiJHtl
bmFibGVfZWZpX21pbl9oZWFwX21iLy9APDpAMC05QDo+QC99IiAhPSB4IFwNCisgICAgICAgICAg
IHx8IHRlc3QgIiRlbmFibGVfZWZpX21pbl9oZWFwX21iIiAtbHQgMSAtbyAiJGVuYWJsZV9lZmlf
bWluX2hlYXBfbWIiIC1ndCAxNjAwXSwNCisgICAgICAgICAgICAgW0FDX01TR19FUlJPUihbRUZJ
IG1pbmltdW0gaGVhcCBzaXplIG11c3QgYmUgYmV0d2VlbiAxIGFuZCAxNjAwIGluY2x1c2l2ZV0p
XSwNCisgICAgICAgICAgICAgW0VGSV9NSU5fSEVBUF9NQj0kZW5hYmxlX2VmaV9taW5faGVhcF9t
Yl0pXSkNCisNCitBQ19TVUJTVChbRUZJX01JTl9IRUFQX01CXSkNCisNCiMNCiMgQXV0b21ha2Ug
Y29uZGl0aW9uYWxzDQojDQpAQCAtMjEzMiw1ICsyMTQ3LDggQEAgZWNobyAiV2l0aG91dCBsaWJs
em1hIChubyBzdXBwb3J0IGZvciBYWi1jb21wcmVzc2VkIG1pcHMgaW1hZ2VzKSAoJGxpYmx6bWFf
ZXhjdXMNCmVsc2UNCmVjaG8gIldpdGggbGlibHptYSBmcm9tICRMSUJMWk1BIChzdXBwb3J0IGZv
ciBYWi1jb21wcmVzc2VkIG1pcHMgaW1hZ2VzKSINCmZpDQoraWYgWyB4IiRlbmFibGVfZWZpX21p
bl9oZWFwX21iIiAhPSB4IF07IHRoZW4NCitlY2hvIGVmaS1taW4taGVhcC1tYjogJEVGSV9NSU5f
SEVBUF9NQg0KK2ZpDQplY2hvICIqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqIg0KXQ0KZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9t
bS5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMNCmluZGV4IDQ1Nzc3MmQ1Ny4uYWM1MTEyYjU3
IDEwMDY0NA0KLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMNCisrKyBiL2dydWItY29yZS9r
ZXJuL2VmaS9tbS5jDQpAQCAtMzksNyArMzksNyBAQA0KI2RlZmluZSBNRU1PUllfTUFQX1NJWkUg
MHgzMDAwDQoNCi8qIFRoZSBtaW5pbXVtIGFuZCBtYXhpbXVtIGhlYXAgc2l6ZSBmb3IgR1JVQiBp
dHNlbGYuICAqLw0KLSNkZWZpbmUgTUlOX0hFQVBfU0laRSAgMHgxMDAwMDANCisjZGVmaW5lIE1J
Tl9IRUFQX1NJWkUgIChFRklfTUlOX0hFQVBfTUIgKiAweDEwMDAwMCkNCiNkZWZpbmUgTUFYX0hF
QVBfU0laRSAgICgxNjAwICogMHgxMDAwMDApDQoNCnN0YXRpYyB2b2lkICpmaW5pc2hfbW1hcF9i
dWYgPSAwOw0KLS0NCjIuMjkuMg0KDQo=

