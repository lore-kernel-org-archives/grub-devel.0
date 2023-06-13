Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8uHV-0001cR-RX
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 23:01:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1q8uHT-0001c3-Q9
 for grub-devel@gnu.org; Mon, 12 Jun 2023 23:01:15 -0400
Received: from szxga03-in.huawei.com ([45.249.212.189])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1q8uHR-0007ub-C5
 for grub-devel@gnu.org; Mon, 12 Jun 2023 23:01:15 -0400
Received: from kwepemm600019.china.huawei.com (unknown [172.30.72.54])
 by szxga03-in.huawei.com (SkyGuard) with ESMTP id 4QgCty5RwLzLmg6
 for <grub-devel@gnu.org>; Tue, 13 Jun 2023 10:59:06 +0800 (CST)
Received: from dggpeml500002.china.huawei.com (7.185.36.158) by
 kwepemm600019.china.huawei.com (7.193.23.64) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.23; Tue, 13 Jun 2023 11:00:55 +0800
Received: from dggpeml500002.china.huawei.com ([7.185.36.158]) by
 dggpeml500002.china.huawei.com ([7.185.36.158]) with mapi id 15.01.2507.023;
 Tue, 13 Jun 2023 11:00:55 +0800
From: zhangqiumiao <zhangqiumiao1@huawei.com>
To: "dkiper@net-space.pl" <dkiper@net-space.pl>
CC: "Fengtao (fengtao, Euler)" <fengtao40@huawei.com>, "Yanan (Euler)"
 <yanan@huawei.com>, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Re: [PATCH] acpi: use xsdt_addr if present
Thread-Topic: Re: [PATCH] acpi: use xsdt_addr if present
Thread-Index: Admdorzo1Mo6gvZfQ02ljfAzxmge/Q==
Date: Tue, 13 Jun 2023 03:00:55 +0000
Message-ID: <e859b97a1492429db0a5072cfe84efc4@huawei.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.136.117.208]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-CFilter-Loop: Reflected
Received-SPF: pass client-ip=45.249.212.189;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga03-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 13 Jun 2023 03:01:16 -0000

T24gVGh1LCBKdW4gMDgsIDIwMjMgYXQgMDc6MDk6MzZQTSArMDgwMCwgUWl1bWlhbyBaaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToNCj4+IEFjY29yZGluZyB0byB0aGUgVUVGSSBzcGVjaWZpY2F0
aW9uLCBpbiBBQ1BJIDIuMCBvciBsYXRlciwgYW4gQUNQSS1jb21wYXRpYmxlIE9TIG11c3QgdXNl
IHRoZSBYU0RUIGlmIHByZXNlbnQuDQoNCj4gU29ycnksIEkgY2Fubm90IGZpbmQgdGhpcyBpbiB0
aGUgVUVGSSBzcGVjLiBUaG91Z2ggc29tZXRoaW5nIG1vcmUgZ2VuZXJpYyBpcyBpbiB0aGUgQUNQ
SSBzcGVjLiBDb3VsZCB5b3UgdXBkYXRlIHRoZSBjb21taXQgbWVzc2FnZSBhY2NvcmRpbmdseT8N
Cg0KU29ycnksIEkgaGF2ZSBjb25mdXNlZCB0aGUgVUVGSSBzcGVjIHdpdGggdGhlIEFDUEkgc3Bl
YywgSSB3aWxsIHVwZGF0ZSB0aGUgY29tbWl0IG1lc3NhZ2UuDQoNCj4+IFNvLCB3ZSBzaG91bGQg
dXNlIHhzZHRfYWRkciBpbnN0ZWFkIG9mIHJzZHRfYWRkciBpZiB4c2R0X2FkZHIgaXMgdmFsaWQu
DQoNCj4gSGEhIFdlIGhhdmUgdGhlIHNhbWUgcHJvYmxlbSBpbiB0aGUgZ3J1Yi1jb3JlL2tlcm4v
YWNwaS5jOmdydWJfYWNwaV9maW5kX3RhYmxlKCkuDQo+IE1heSBJIGFzayB5b3UgdG8gZml4IHRo
aXMgZnVuY3Rpb24gdG9vPyBPZiBjb3Vyc2UgaW4gc2VwYXJhdGUgcGF0Y2guDQoNCkkgd291bGQg
YmUgaGFwcHkgdG8gZG8gdGhpcy4NCg0KUWl1bWlhbw0K

