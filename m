Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E508FD2A53A
	for <grub-devel@archiver.kernel.org>; Fri, 18 Oct 2024 08:09:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1i2R-0001ys-Gv; Fri, 18 Oct 2024 04:08:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1t1i2Q-0001yV-3p
 for grub-devel@gnu.org; Fri, 18 Oct 2024 04:08:46 -0400
Received: from szxga03-in.huawei.com ([45.249.212.189])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1t1i2M-0007tN-R5
 for grub-devel@gnu.org; Fri, 18 Oct 2024 04:08:45 -0400
Received: from mail.maildlp.com (unknown [172.19.163.174])
 by szxga03-in.huawei.com (SkyGuard) with ESMTP id 4XVHPV2X0RzQrqK;
 Fri, 18 Oct 2024 16:07:42 +0800 (CST)
Received: from kwepemj100008.china.huawei.com (unknown [7.202.194.2])
 by mail.maildlp.com (Postfix) with ESMTPS id C022A14011A;
 Fri, 18 Oct 2024 16:08:28 +0800 (CST)
Received: from dggpeml500002.china.huawei.com (7.185.36.158) by
 kwepemj100008.china.huawei.com (7.202.194.2) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.11; Fri, 18 Oct 2024 16:08:28 +0800
Received: from dggpeml500002.china.huawei.com ([7.185.36.158]) by
 dggpeml500002.china.huawei.com ([7.185.36.158]) with mapi id 15.01.2507.039;
 Fri, 18 Oct 2024 16:08:28 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>,
 "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>
Subject: Re: Re: [PATCH] efinet: Skip virtual VLAN devices during card
 enumeration
Thread-Topic: Re: [PATCH] efinet: Skip virtual VLAN devices during card
 enumeration
Thread-Index: AdshM40MO73KdSUTQtGti8SrGGBFPw==
Date: Fri, 18 Oct 2024 08:08:28 +0000
Message-ID: <233d567325794050a83aa7143c6ef221@huawei.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.136.117.208]
MIME-Version: 1.0
Received-SPF: pass client-ip=45.249.212.189;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga03-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: zhangqiumiao via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: zhangqiumiao <zhangqiumiao1@huawei.com>, Michael Chang <mchang@suse.com>,
 "Fengtao \(fengtao, Euler\)" <fengtao40@huawei.com>,
 "Yanan \(Euler\)" <yanan@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiBPbiBUaHUsIE9jdCAwMywgMjAyNCBhdCAwMzoyMzoxNVBNICswODAwLCBNaWNoYWVsIENoYW5n
IHZpYSBHcnViLWRldmVsIHdyb3RlOg0KPj4gU2ltaWxhciB0byB0aGUgZml4IGluIGNvbW1pdCAi
YzUyYWU0MDU3IGVmaW5ldDogc2tpcCB2aXJ0dWFsIElQdjQgYW5kDQo+PiBJUHY2IGRldmljZXMg
ZHVyaW5nIGNhcmQgZW51bWVyYXRpb24iLCB0aGUgVUVGSSBQWEUgZHJpdmVyIGNyZWF0ZXMNCj4+
IGFkZGl0aW9uYWwgVkxBTiBjaGlsZCBkZXZpY2VzIHdoZW4gYSBWTEFOIElEIGlzIGNvbmZpZ3Vy
ZWQgb24gYSBuZXR3b3JrDQo+PiBpbnRlcmZhY2UgYXNzb2NpYXRlZCB3aXRoIGEgcGh5c2ljYWwg
TklDLiBUaGVzZSB2aXJ0dWFsIFZMQU4gZGV2aWNlcw0KPj4gbXVzdCBiZSBza2lwcGVkIGR1cmlu
ZyBjYXJkIGVudW1lcmF0aW9uIHRvIGVuc3VyZSB0aGF0IHRoZSBzdWJzZXF1ZW50DQo+PiBTTlAg
ZXhjbHVzaXZlIG9wZW4gb3BlcmF0aW9uIHRhcmdldHMgdGhlIGNvcnJlY3QgcGh5c2ljYWwgY2Fy
ZA0KPj4gaW5zdGFuY2VzLCBvdGhlcndpc2UgcGFja2V0IHRyYW5zZmVyIHdvdWxkIGZhaWwuDQo+
Pg0KPj4gRXhhbXBsZSBkZXZpY2UgcGF0aCB3aXRoIFZMQU4gbm9kZXM6DQo+Pg0KPj4gL01BQygx
MjM0NTY3ODlBQkMsMHgxKS9WbGFuKDIwKS9JUHY0KDAuMC4wLjAsMHgwLERIQ1AsMC4wLjAuMCww
LjAuMC4wLDAuMC4wLjApDQo+Pg0KPj4gU2lnbmVkLU9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNo
Li4uQHN1c2UuY29tPg0KPg0KPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2ku
Li5Ab3JhY2xlLmNvbT4NCj4NCj4gRGFuaWVsDQoNCkkgc3VibWl0dGVkIGFsbW9zdCB0aGUgc2Ft
ZSBwYXRjaCBpbiBBdWd1c3QgdGhpcyB5ZWFyLCBtb3JlIHRoYW4gYSBtb250aCBlYXJsaWVyIHRo
YW4gTWljaGFlbCBDaGFuZydzIHBhdGNoLiBXaHkgZGlkIHRoZSBjb21tdW5pdHkgaWdub3JlIG15
IHBhdGNoIGFuZCBhY2NlcHQgaGlzIHBhdGNoIGluc3RlYWQ/DQoNClRoZSBwYXRjaCBJIHN1Ym1p
dHRlZCBpbiBBdWd1c3Q6DQpodHRwczovL3d3dy5tYWlsLWFyY2hpdmUuY29tL2dydWItZGV2ZWxA
Z251Lm9yZy9tc2czODg2MC5odG1sDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
