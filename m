Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kz3ie-0005M6-5x
	for mharc-grub-devel@gnu.org; Mon, 11 Jan 2021 15:23:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37176)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=638d273b5=hchar@amazon.com>)
 id 1kz3iY-0005L2-Ps
 for grub-devel@gnu.org; Mon, 11 Jan 2021 15:23:10 -0500
Received: from smtp-fw-9101.amazon.com ([207.171.184.25]:15677)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=638d273b5=hchar@amazon.com>)
 id 1kz3iQ-0000rH-PY
 for grub-devel@gnu.org; Mon, 11 Jan 2021 15:23:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazon201209;
 t=1610396584; x=1641932584;
 h=from:to:subject:date:message-id:content-id:
 content-transfer-encoding:mime-version;
 bh=sop6jFO0E97Bl80V2vgVegThEJL2bkTGvDsl1Vd3hGI=;
 b=uLctXCpWdAksEndcRcbhbV2zSfDHYlcvV3C39ClZDJUf8bWSNtkiKgOe
 SBMwH9QSuF9wSG7Q9u6LlnvNQcae9LGR/yAS/p/qwi5xvMDu9Smgsg0fh
 lSM0K2KbYL4ffLig3RauWzNulj4WBbVRIypXulHZ4/K6rBDEwHr52BU+q g=;
X-IronPort-AV: E=Sophos;i="5.79,339,1602547200"; d="scan'208";a="103045764"
Received: from sea32-co-svc-lb4-vlan3.sea.corp.amazon.com (HELO
 email-inbound-relay-2a-c5104f52.us-west-2.amazon.com) ([10.47.23.38])
 by smtp-border-fw-out-9101.sea19.amazon.com with ESMTP;
 11 Jan 2021 20:23:01 +0000
Received: from EX13MTAUWB001.ant.amazon.com
 (pdx1-ws-svc-p6-lb9-vlan3.pdx.amazon.com [10.236.137.198])
 by email-inbound-relay-2a-c5104f52.us-west-2.amazon.com (Postfix) with ESMTPS
 id 60BEBA17ED
 for <grub-devel@gnu.org>; Mon, 11 Jan 2021 20:23:00 +0000 (UTC)
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13MTAUWB001.ant.amazon.com (10.43.161.249) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Mon, 11 Jan 2021 20:22:59 +0000
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13D07UWB003.ant.amazon.com (10.43.161.66) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Mon, 11 Jan 2021 20:22:59 +0000
Received: from EX13D07UWB003.ant.amazon.com ([10.43.161.66]) by
 EX13D07UWB003.ant.amazon.com ([10.43.161.66]) with mapi id 15.00.1497.010;
 Mon, 11 Jan 2021 20:22:59 +0000
From: "Char, Hanson" <hchar@amazon.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH] Remove unnecessary constraints on required_pages for EFI boot
Thread-Topic: [PATCH] Remove unnecessary constraints on required_pages for EFI
 boot
Thread-Index: AQHW6FeOLSjHThs/rEOcnzFTp3EYLA==
Date: Mon, 11 Jan 2021 20:22:59 +0000
Message-ID: <9687E11F-2DB8-48C0-9F89-EDC1831D0468@amazon.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Microsoft-MacOutlook/16.43.20110804
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
x-originating-ip: [10.43.160.132]
Content-Type: text/plain; charset="utf-8"
Content-ID: <37E52CD32E49194E971364309074D760@amazon.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
Received-SPF: pass client-ip=207.171.184.25;
 envelope-from=prvs=638d273b5=hchar@amazon.com; helo=smtp-fw-9101.amazon.com
X-Spam_score_int: -147
X-Spam_score: -14.8
X-Spam_bar: --------------
X-Spam_report: (-14.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.251,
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
X-List-Received-Date: Mon, 11 Jan 2021 20:23:11 -0000

QXMgcmVwb3J0ZWQgZWFybGllciwgd2hlbiBib290ZWQgaW4gVUVGSSBtb2RlLCBHcnViIHdvdWxk
IGZhaWwgdG8gbG9hZCBhIA0KcmFtZGlzayBvZiBzaXplIGxhcmdlciB0aGFuICIodG90YWxfcGFn
ZXMgPj4gMikiIHdpdGgNCg0KICAgICJlcnJvcjogb3V0IG9mIG1lbW9yeSINCg0KKGh0dHBzOi8v
Z2l0LnNhdmFubmFoLmdudS5vcmcvY2dpdC9ncnViLmdpdC90cmVlL2dydWItY29yZS9rZXJuL2Vm
aS9tbS5jI242MTYpDQoNCkZ1cnRoZXIgaW52ZXN0aWdhdGlvbiBpbnRvIHRoZSBFRkkgbWVtb3J5
IG1hcCBpbmRpY2F0ZXMgdGhlIGN1cnJlbnQgbGltaXQgb2YgDQpNQVhfSEVBUF9NRU1PUlkgYW5k
IHRoZSB1c2Ugb2YgYSBxdWFydGVyIG9mIHRoZSB0b3RhbF9wYWdlcyByZXR1cm5lZCBmcm9tIEVG
SSANCmF2YWlsYWJsZSBtZW1vcnkgKHR5cGUgNykgYXMgdGhlIGRlZmF1bHQgc2VlbXMgYXJiaXRy
YXJ5IGFuZCB1bm5lY2Vzc2FyeS4NCg0KVGhlcmVmb3JlIHRoaXMgcHJvcG9zZWQgcGF0Y2ggcmVt
b3ZlcyB0aGUgYXJpYnJhcnkgbGltaXQsIGFuZCBsZXRzIEdydWIgbWFrZSANCmZ1bGwgdXNlIG9m
IHRoZSBFRkkgYXZhaWxhYmxlIG1lbW9yeSByZXBvcnRlZCBieSB0aGUgQklPUy4NCg0KVGhlIHBh
dGNoIGhhcyBiZWVuIHN1Y2Nlc3NmdWxseSB0ZXN0ZWQgdG8gbG9hZCBsYXJnZSByYW1kaXNrIHdp
dGggc2l6ZSB0aGF0IA0Kd291bGQgb3RoZXJ3aXNlIGZhaWwuDQoNClJlZ2FyZHMsDQpIYW5zb24N
Cg0KU2lnbmVkLW9mZi1ieTogSGFuc29uIENoYXIgPGhjaGFyQGFtYXpvbi5jb20+DQotLS0NCiBn
cnViLWNvcmUva2Vybi9lZmkvbW0uYyB8IDEyICsrKy0tLS0tLS0tLQ0KIDEgZmlsZSBjaGFuZ2Vk
LCAzIGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUva2Vybi9lZmkvbW0uYyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jDQppbmRleCA0NTc3NzJk
NTcuLjljZjZhNGQzNCAxMDA2NDQNCi0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9tbS5jDQorKysg
Yi9ncnViLWNvcmUva2Vybi9lZmkvbW0uYw0KQEAgLTM4LDkgKzM4LDggQEANCiAgICBhIG11bHRp
cGxpZXIgb2YgNEtCLiAgKi8NCiAjZGVmaW5lIE1FTU9SWV9NQVBfU0laRQkweDMwMDANCiANCi0v
KiBUaGUgbWluaW11bSBhbmQgbWF4aW11bSBoZWFwIHNpemUgZm9yIEdSVUIgaXRzZWxmLiAgKi8N
CisvKiBUaGUgbWluaW11bSBoZWFwIHNpemUgZm9yIEdSVUIgaXRzZWxmLiAgKi8NCiAjZGVmaW5l
IE1JTl9IRUFQX1NJWkUJMHgxMDAwMDANCi0jZGVmaW5lIE1BWF9IRUFQX1NJWkUJKDE2MDAgKiAw
eDEwMDAwMCkNCiANCiBzdGF0aWMgdm9pZCAqZmluaXNoX21tYXBfYnVmID0gMDsNCiBzdGF0aWMg
Z3J1Yl9lZmlfdWludG5fdCBmaW5pc2hfbW1hcF9zaXplID0gMDsNCkBAIC01NjksNyArNTY4LDYg
QEAgZ3J1Yl9lZmlfbW1faW5pdCAodm9pZCkNCiAgIGdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9y
X3QgKmZpbHRlcmVkX21lbW9yeV9tYXBfZW5kOw0KICAgZ3J1Yl9lZmlfdWludG5fdCBtYXBfc2l6
ZTsNCiAgIGdydWJfZWZpX3VpbnRuX3QgZGVzY19zaXplOw0KLSAgZ3J1Yl9lZmlfdWludDY0X3Qg
dG90YWxfcGFnZXM7DQogICBncnViX2VmaV91aW50NjRfdCByZXF1aXJlZF9wYWdlczsNCiAgIGlu
dCBtbV9zdGF0dXM7DQogDQpAQCAtNjEwLDE0ICs2MDgsMTAgQEAgZ3J1Yl9lZmlfbW1faW5pdCAo
dm9pZCkNCiAgIGZpbHRlcmVkX21lbW9yeV9tYXBfZW5kID0gZmlsdGVyX21lbW9yeV9tYXAgKG1l
bW9yeV9tYXAsIGZpbHRlcmVkX21lbW9yeV9tYXAsDQogCQkJCQkgICAgICAgZGVzY19zaXplLCBt
ZW1vcnlfbWFwX2VuZCk7DQogDQotICAvKiBCeSBkZWZhdWx0LCByZXF1ZXN0IGEgcXVhcnRlciBv
ZiB0aGUgYXZhaWxhYmxlIG1lbW9yeS4gICovDQotICB0b3RhbF9wYWdlcyA9IGdldF90b3RhbF9w
YWdlcyAoZmlsdGVyZWRfbWVtb3J5X21hcCwgZGVzY19zaXplLA0KLQkJCQkgZmlsdGVyZWRfbWVt
b3J5X21hcF9lbmQpOw0KLSAgcmVxdWlyZWRfcGFnZXMgPSAodG90YWxfcGFnZXMgPj4gMik7DQor
ICByZXF1aXJlZF9wYWdlcyA9IGdldF90b3RhbF9wYWdlcyAoZmlsdGVyZWRfbWVtb3J5X21hcCwg
ZGVzY19zaXplLA0KKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGZpbHRlcmVk
X21lbW9yeV9tYXBfZW5kKTsNCiAgIGlmIChyZXF1aXJlZF9wYWdlcyA8IEJZVEVTX1RPX1BBR0VT
IChNSU5fSEVBUF9TSVpFKSkNCiAgICAgcmVxdWlyZWRfcGFnZXMgPSBCWVRFU19UT19QQUdFUyAo
TUlOX0hFQVBfU0laRSk7DQotICBlbHNlIGlmIChyZXF1aXJlZF9wYWdlcyA+IEJZVEVTX1RPX1BB
R0VTIChNQVhfSEVBUF9TSVpFKSkNCi0gICAgcmVxdWlyZWRfcGFnZXMgPSBCWVRFU19UT19QQUdF
UyAoTUFYX0hFQVBfU0laRSk7DQogDQogICAvKiBTb3J0IHRoZSBmaWx0ZXJlZCBkZXNjcmlwdG9y
cywgc28gdGhhdCBHUlVCIGNhbiBhbGxvY2F0ZSBwYWdlcw0KICAgICAgZnJvbSBzbWFsbGVyIHJl
Z2lvbnMuICAqLw0KLS0gDQoyLjI5LjINCg0KDQo=

