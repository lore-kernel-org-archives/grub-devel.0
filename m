Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kygaV-0001Tm-94
	for mharc-grub-devel@gnu.org; Sun, 10 Jan 2021 14:41:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35948)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=637d0f92c=hchar@amazon.com>)
 id 1kygaU-0001T8-5s
 for grub-devel@gnu.org; Sun, 10 Jan 2021 14:41:18 -0500
Received: from smtp-fw-6002.amazon.com ([52.95.49.90]:34313)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=637d0f92c=hchar@amazon.com>)
 id 1kygaQ-0004zs-IW
 for grub-devel@gnu.org; Sun, 10 Jan 2021 14:41:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazon201209;
 t=1610307675; x=1641843675;
 h=from:to:subject:date:message-id:content-id:
 content-transfer-encoding:mime-version;
 bh=JXjuVRsc9VSJyXxlQPfQyQO/I4HhjJ+Cg33zxrToU2I=;
 b=GZXLm6hFLfqVzY8B6BxAy+djuT91RvZV9GZUfdtThjjC7+S7nihsFb4A
 Swcq5BpGmLiBJRnqmij1Vm0k4X8513WhrRrHeo4QnyaBry9ze3+ueYVl/
 a13BF3cRTd0GmB8YQ8baeseQ26ls3lbG9yyBauo9pRWeaFTcstDqjzGiU c=;
X-IronPort-AV: E=Sophos;i="5.79,337,1602547200"; d="scan'208";a="76571630"
Received: from iad12-co-svc-p1-lb1-vlan2.amazon.com (HELO
 email-inbound-relay-2c-cc689b93.us-west-2.amazon.com) ([10.43.8.2])
 by smtp-border-fw-out-6002.iad6.amazon.com with ESMTP;
 10 Jan 2021 19:41:11 +0000
Received: from EX13MTAUWB001.ant.amazon.com
 (pdx1-ws-svc-p6-lb9-vlan3.pdx.amazon.com [10.236.137.198])
 by email-inbound-relay-2c-cc689b93.us-west-2.amazon.com (Postfix) with ESMTPS
 id 683B3120DC2
 for <grub-devel@gnu.org>; Sun, 10 Jan 2021 19:41:10 +0000 (UTC)
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13MTAUWB001.ant.amazon.com (10.43.161.249) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Sun, 10 Jan 2021 19:41:09 +0000
Received: from EX13D07UWB003.ant.amazon.com (10.43.161.66) by
 EX13D07UWB003.ant.amazon.com (10.43.161.66) with Microsoft SMTP Server (TLS)
 id 15.0.1497.2; Sun, 10 Jan 2021 19:41:09 +0000
Received: from EX13D07UWB003.ant.amazon.com ([10.43.161.66]) by
 EX13D07UWB003.ant.amazon.com ([10.43.161.66]) with mapi id 15.00.1497.010;
 Sun, 10 Jan 2021 19:41:09 +0000
From: "Char, Hanson" <hchar@amazon.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH] Remove unnecessary constraints on required_pages for EFI boot
Thread-Topic: [PATCH] Remove unnecessary constraints on required_pages for EFI
 boot
Thread-Index: AQHW54iL0rB9HOYN8E+lc16UG8qR9Q==
Date: Sun, 10 Jan 2021 19:41:09 +0000
Message-ID: <2264BE1F-B038-44A4-AB9E-91CD26C3B14B@amazon.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Microsoft-MacOutlook/16.43.20110804
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-exchange-transport-fromentityheader: Hosted
x-originating-ip: [10.43.162.94]
Content-Type: text/plain; charset="utf-8"
Content-ID: <0A9B6F96443E59428D2FB50DEC5FE159@amazon.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
Received-SPF: pass client-ip=52.95.49.90;
 envelope-from=prvs=637d0f92c=hchar@amazon.com; helo=smtp-fw-6002.amazon.com
X-Spam_score_int: -121
X-Spam_score: -12.2
X-Spam_bar: ------------
X-Spam_report: (-12.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.251,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-List-Received-Date: Sun, 10 Jan 2021 19:41:18 -0000

QXMgcmVwb3J0ZWQgZWFybGllciwgd2hlbiBib290ZWQgaW4gVUVGSSBtb2RlLCBHcnViIHdvdWxk
IGZhaWwgdG8gbG9hZCBhIHJhbWRpc2sgb2Ygc2l6ZSBsYXJnZXIgdGhhbiAiKHRvdGFsX3BhZ2Vz
ID4+IDIpIiB3aXRoDQoNCsKgIMKgICJlcnJvcjogb3V0IG9mIG1lbW9yeSINCg0KKGh0dHBzOi8v
Z2l0LnNhdmFubmFoLmdudS5vcmcvY2dpdC9ncnViLmdpdC90cmVlL2dydWItY29yZS9rZXJuL2Vm
aS9tbS5jI242MTYpDQoNCkZ1cnRoZXIgaW52ZXN0aWdhdGlvbiBpbnRvIHRoZSBFRkkgbWVtb3J5
IG1hcCBpbmRpY2F0ZXMgdGhlIGN1cnJlbnQgbGltaXQgb2YgTUFYX0hFQVBfTUVNT1JZIGFuZCB0
aGUgdXNlIG9mIGEgcXVhcnRlciBvZiB0aGUgdG90YWxfcGFnZXMgcmV0dXJuZWQgZnJvbSBFRkkg
YXZhaWxhYmxlIG1lbW9yeSAodHlwZSA3KSBhcyB0aGUgZGVmYXVsdCBzZWVtcyBhcmJpdHJhcnkg
YW5kIHVubmVjZXNzYXJ5Lg0KDQpUaGVyZWZvcmUgdGhpcyBwcm9wb3NlZCBwYXRjaCByZW1vdmVz
IHRoZSBhcmlicmFyeSBsaW1pdCwgYW5kIGxldHMgR3J1YiBtYWtlIGZ1bGwgdXNlIG9mIHRoZSBF
RkkgYXZhaWxhYmxlIG1lbW9yeSByZXBvcnRlZCBieSB0aGUgQklPUy4NCg0KVGhlIHBhdGNoIGhh
cyBiZWVuIHN1Y2Nlc3NmdWxseSB0ZXN0ZWQgdG8gbG9hZCBsYXJnZSByYW1kaXNrIHdpdGggc2l6
ZSB0aGF0IHdvdWxkIG90aGVyd2lzZSBmYWlsLg0KDQpSZWdhcmRzLA0KSGFuc29uDQoNCkZyb20g
Y2ViMjc0MDRlYjI4MWE3NGFhODI3OTk4ODVjZDc0YjUzMGU5MjM3ZSBNb24gU2VwIDE3IDAwOjAw
OjAwIDIwMDENCkZyb206IEhhbnNvbiBDaGFyIDxoY2hhckBhbWF6b24uY29tPg0KRGF0ZTogU3Vu
LCAxMCBKYW4gMjAyMSAxMDo1NzowNiAtMDgwMA0KU3ViamVjdDogW1BBVENIXSBSZW1vdmUgdW5u
ZWNlc3NhcnkgY29uc3RyYWludHMgb24gcmVxdWlyZWRfcGFnZXMgZm9yIEVGSSBib290DQoNCi0t
LQ0KwqBncnViLWNvcmUva2Vybi9lZmkvbW0uYyB8IDEyICsrKy0tLS0tLS0tLQ0KwqAxIGZpbGUg
Y2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0uYw0KaW5kZXgg
NDU3NzcyZDU3Li45Y2Y2YTRkMzQgMTAwNjQ0DQotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvbW0u
Yw0KKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMNCkBAIC0zOCw5ICszOCw4IEBADQrCoCDC
oCBhIG11bHRpcGxpZXIgb2YgNEtCLiDCoCovDQrCoCNkZWZpbmUgTUVNT1JZX01BUF9TSVpFIMKg
IMKgMHgzMDAwDQoNCi0vKiBUaGUgbWluaW11bSBhbmQgbWF4aW11bSBoZWFwIHNpemUgZm9yIEdS
VUIgaXRzZWxmLiDCoCovDQorLyogVGhlIG1pbmltdW0gaGVhcCBzaXplIGZvciBHUlVCIGl0c2Vs
Zi4gwqAqLw0KwqAjZGVmaW5lIE1JTl9IRUFQX1NJWkUgwqAweDEwMDAwMA0KLSNkZWZpbmUgTUFY
X0hFQVBfU0laRSDCoCgxNjAwICogMHgxMDAwMDApDQoNCsKgc3RhdGljIHZvaWQgKmZpbmlzaF9t
bWFwX2J1ZiA9IDA7DQrCoHN0YXRpYyBncnViX2VmaV91aW50bl90IGZpbmlzaF9tbWFwX3NpemUg
PSAwOw0KQEAgLTU2OSw3ICs1NjgsNiBAQCBncnViX2VmaV9tbV9pbml0ICh2b2lkKQ0KwqAgwqBn
cnViX2VmaV9tZW1vcnlfZGVzY3JpcHRvcl90ICpmaWx0ZXJlZF9tZW1vcnlfbWFwX2VuZDsNCsKg
IMKgZ3J1Yl9lZmlfdWludG5fdCBtYXBfc2l6ZTsNCsKgIMKgZ3J1Yl9lZmlfdWludG5fdCBkZXNj
X3NpemU7DQotIMKgZ3J1Yl9lZmlfdWludDY0X3QgdG90YWxfcGFnZXM7DQrCoCDCoGdydWJfZWZp
X3VpbnQ2NF90IHJlcXVpcmVkX3BhZ2VzOw0KwqAgwqBpbnQgbW1fc3RhdHVzOw0KDQpAQCAtNjEw
LDE0ICs2MDgsMTAgQEAgZ3J1Yl9lZmlfbW1faW5pdCAodm9pZCkNCsKgIMKgZmlsdGVyZWRfbWVt
b3J5X21hcF9lbmQgPSBmaWx0ZXJfbWVtb3J5X21hcCAobWVtb3J5X21hcCwgZmlsdGVyZWRfbWVt
b3J5X21hcCwNCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZGVzY19z
aXplLCBtZW1vcnlfbWFwX2VuZCk7DQoNCi0gwqAvKiBCeSBkZWZhdWx0LCByZXF1ZXN0IGEgcXVh
cnRlciBvZiB0aGUgYXZhaWxhYmxlIG1lbW9yeS4gwqAqLw0KLSDCoHRvdGFsX3BhZ2VzID0gZ2V0
X3RvdGFsX3BhZ2VzIChmaWx0ZXJlZF9tZW1vcnlfbWFwLCBkZXNjX3NpemUsDQotIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgZmlsdGVyZWRfbWVtb3J5X21hcF9lbmQpOw0KLSDCoHJlcXVpcmVkX3Bh
Z2VzID0gKHRvdGFsX3BhZ2VzID4+IDIpOw0KKyDCoHJlcXVpcmVkX3BhZ2VzID0gZ2V0X3RvdGFs
X3BhZ2VzIChmaWx0ZXJlZF9tZW1vcnlfbWFwLCBkZXNjX3NpemUsDQorIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZmlsdGVyZWRfbWVtb3J5X21h
cF9lbmQpOw0KwqAgwqBpZiAocmVxdWlyZWRfcGFnZXMgPCBCWVRFU19UT19QQUdFUyAoTUlOX0hF
QVBfU0laRSkpDQrCoCDCoCDCoHJlcXVpcmVkX3BhZ2VzID0gQllURVNfVE9fUEFHRVMgKE1JTl9I
RUFQX1NJWkUpOw0KLSDCoGVsc2UgaWYgKHJlcXVpcmVkX3BhZ2VzID4gQllURVNfVE9fUEFHRVMg
KE1BWF9IRUFQX1NJWkUpKQ0KLSDCoCDCoHJlcXVpcmVkX3BhZ2VzID0gQllURVNfVE9fUEFHRVMg
KE1BWF9IRUFQX1NJWkUpOw0KDQrCoCDCoC8qIFNvcnQgdGhlIGZpbHRlcmVkIGRlc2NyaXB0b3Jz
LCBzbyB0aGF0IEdSVUIgY2FuIGFsbG9jYXRlIHBhZ2VzDQrCoCDCoCDCoCBmcm9tIHNtYWxsZXIg
cmVnaW9ucy4gwqAqLw0KLS0NCjIuMjkuMg0KDQo=

