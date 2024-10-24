Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D000D0BB4F
	for <grub-devel@archiver.kernel.org>; Thu, 24 Oct 2024 02:18:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3nQo-0006NE-43; Wed, 23 Oct 2024 22:18:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1t3nQl-0006Mj-GD
 for grub-devel@gnu.org; Wed, 23 Oct 2024 22:18:31 -0400
Received: from szxga05-in.huawei.com ([45.249.212.191])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1t3nQj-0000QM-8o
 for grub-devel@gnu.org; Wed, 23 Oct 2024 22:18:31 -0400
Received: from mail.maildlp.com (unknown [172.19.163.17])
 by szxga05-in.huawei.com (SkyGuard) with ESMTP id 4XYqKq2gpQz1jvr1;
 Thu, 24 Oct 2024 10:16:47 +0800 (CST)
Received: from dggpeml500002.china.huawei.com (unknown [7.185.36.158])
 by mail.maildlp.com (Postfix) with ESMTPS id 346091A0188;
 Thu, 24 Oct 2024 10:18:11 +0800 (CST)
Received: from huawei.com (10.136.117.208) by dggpeml500002.china.huawei.com
 (7.185.36.158) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.39; Thu, 24 Oct
 2024 10:18:10 +0800
To: <daniel.kiper@oracle.com>
Subject: Re: [PATCH] efinet: Skip virtual VLAN devices during card enumeration
Date: Thu, 24 Oct 2024 10:18:10 +0800
Message-ID: <20241024021810.2024-1-zhangqiumiao1@huawei.com>
X-Mailer: git-send-email 2.28.0.windows.1
In-Reply-To: <ZxewvKbn9uwLV/xG@tomti.i.net-space.pl>
References: <ZxewvKbn9uwLV/xG@tomti.i.net-space.pl>
MIME-Version: 1.0
X-Originating-IP: [10.136.117.208]
X-ClientProxiedBy: dggems701-chm.china.huawei.com (10.3.19.178) To
 dggpeml500002.china.huawei.com (7.185.36.158)
Received-SPF: pass client-ip=45.249.212.191;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga05-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
From: Qiumiao Zhang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Qiumiao Zhang <zhangqiumiao1@huawei.com>, grub-devel@gnu.org,
 mchang@suse.com, fengtao40@huawei.com, yanan@huawei.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMjIsIDIwMjQgYXQgMTA6MDQ6MjVQTSArMDgwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgT2N0IDE4LCAyMDI0IGF0IDA3OjQ4OjI0UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgd3JvdGU6Cj4gPiBPbiBGcmksIE9jdCAxOCwgMjAyNCBhdCAwODowODoyOEFNIEdNVCwg
emhhbmdxaXVtaWFvIHdyb3RlOgo+ID4gPiA+IE9uIFRodSwgT2N0IDAzLCAyMDI0IGF0IDAzOjIz
OjE1UE0gKzA4MDAsIE1pY2hhZWwgQ2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiA+ID4+
IFNpbWlsYXIgdG8gdGhlIGZpeCBpbiBjb21taXQgImM1MmFlNDA1NyBlZmluZXQ6IHNraXAgdmly
dHVhbCBJUHY0IAo+ID4gPiA+PiBhbmQKPiA+ID4gPj4gSVB2NiBkZXZpY2VzIGR1cmluZyBjYXJk
IGVudW1lcmF0aW9uIiwgdGhlIFVFRkkgUFhFIGRyaXZlciAKPiA+ID4gPj4gY3JlYXRlcyBhZGRp
dGlvbmFsIFZMQU4gY2hpbGQgZGV2aWNlcyB3aGVuIGEgVkxBTiBJRCBpcyAKPiA+ID4gPj4gY29u
ZmlndXJlZCBvbiBhIG5ldHdvcmsgaW50ZXJmYWNlIGFzc29jaWF0ZWQgd2l0aCBhIHBoeXNpY2Fs
IE5JQy4gCj4gPiA+ID4+IFRoZXNlIHZpcnR1YWwgVkxBTiBkZXZpY2VzIG11c3QgYmUgc2tpcHBl
ZCBkdXJpbmcgY2FyZCAKPiA+ID4gPj4gZW51bWVyYXRpb24gdG8gZW5zdXJlIHRoYXQgdGhlIHN1
YnNlcXVlbnQgU05QIGV4Y2x1c2l2ZSBvcGVuIAo+ID4gPiA+PiBvcGVyYXRpb24gdGFyZ2V0cyB0
aGUgY29ycmVjdCBwaHlzaWNhbCBjYXJkIGluc3RhbmNlcywgb3RoZXJ3aXNlIHBhY2tldCB0cmFu
c2ZlciB3b3VsZCBmYWlsLgo+ID4gPiA+Pgo+ID4gPiA+PiBFeGFtcGxlIGRldmljZSBwYXRoIHdp
dGggVkxBTiBub2RlczoKPiA+ID4gPj4KPiA+ID4gPj4gL01BQygxMjM0NTY3ODlBQkMsMHgxKS9W
bGFuKDIwKS9JUHY0KDAuMC4wLjAsMHgwLERIQ1AsMC4wLjAuMCwwLjAKPiA+ID4gPj4gLjAuMCww
LjAuMC4wKQo+ID4gPiA+Pgo+ID4gPiA+PiBTaWduZWQtT2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxt
Y2guLi5Ac3VzZS5jb20+Cj4gPiA+ID4KPiA+ID4gPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2kuLi5Ab3JhY2xlLmNvbT4KPiA+ID4gPgo+ID4gPiA+IERhbmllbAo+ID4gPgo+
ID4gPiBJIHN1Ym1pdHRlZCBhbG1vc3QgdGhlIHNhbWUgcGF0Y2ggaW4gQXVndXN0IHRoaXMgeWVh
ciwgbW9yZSB0aGFuIGEgCj4gPiA+IG1vbnRoIGVhcmxpZXIgdGhhbiBNaWNoYWVsIENoYW5nJ3Mg
cGF0Y2guIFdoeSBkaWQgdGhlIGNvbW11bml0eSAKPiA+ID4gaWdub3JlIG15IHBhdGNoIGFuZCBh
Y2NlcHQgaGlzIHBhdGNoIGluc3RlYWQ/Cj4gPgo+ID4gSGkgemhhbmdxaXVtaWFvLAo+ID4KPiA+
IEkgZG9uJ3QgdGhpbmsgaXQgd2FzIGludGVudGlvbmFsLiBUaGVyZSB3ZXJlIHRpbWVzIG15IHBh
dGNoIHdhcyAKPiA+IG92ZXJsb29rZWQgYXMgd2VsbC4gV2l0aCB0aGUgbWFpbGluZyBsaXN0IGNv
bnN0YW50bHkgZmxvb2RlZCB3aXRoIG5ldyAKPiA+IHBhdGNoZXMgZXZlcnkgZGF5LCBpdCdzIHBv
c3NpYmxlIHRoYXQgaXQgc2ltcGx5IGdvdCBidXJpZWQgYW5kIHdlbnQgCj4gPiB1bm5vdGljZWQu
IEluIHN1Y2ggY2FzZXMsIHJlc2VuZGluZyB0aGUgcGF0Y2ggbWlnaHQgaGVscCByZW1pbmQgdGhl
IAo+ID4gbWFpbnRhaW5lci4KPiA+Cj4gPiA+IFRoZSBwYXRjaCBJIHN1Ym1pdHRlZCBpbiBBdWd1
c3Q6Cj4gPiA+IGh0dHBzOi8vd3d3Lm1haWwtYXJjaGl2ZS5jb20vZ3J1Yi1kZXZlbEBnbnUub3Jn
L21zZzM4ODYwLmh0bWwKPiA+Cj4gPiBVbmZvcnR1bmF0ZWx5IEkgb3Zlcmxvb2tlZCB5b3VycyBm
aXggaW4gdGhlIG1haWxpbmcgbGlzdCBhcyB3ZWxsIHdoZW4gCj4gPiB0cnlpbmcgdG8gc29sdmVk
IHRoZSByZXBvcnRlZCBpc3N1ZSAoYW5kIGNvaW5jaWRlbnRseSB0aGF0IHdhcyAKPiA+IHJlcG9y
dGVkIG9uIGEgaHVhd2VpIHN5c3RlbSB0b28pLgo+ID4KPiA+IEFueXdheSwgTGV0J3MgcGluZyBE
YW5pZWwgaWYgaGUgY2FuIGhlbHAgdG8gZHJvcCBtaW5lIGFuZCBjb21taXQgeW91cnMuCj4gPgo+
ID4gSGkgRGFuaWVsLAo+ID4KPiA+IENvdWxkIHlvdSBwbGVhc2UgaGVscCBvbiB0aGF0ID8KPiAK
PiBBcyBNaWNoYWVsIHNhaWQsIGl0IHdhcyBub3QgaW50ZW50aW9uYWwuIFNpbXBseSBJIG1pc3Nl
ZCB5b3VyIHBhdGNoIGluIGFuIGluZmx1eCBvZiBvdGhlciBwYXRjaGVzLiBTb3JyeSA+IGFib3V0
IHRoYXQuIElmIHlvdSB0aGluayB5b3VyIHBhdGNoIGlzIGJldHRlciBpbiBvbmUgd2F5IG9yIGFu
b3RoZXIgZHJvcCB1cyBhIGxpbmUuCj4gCj4gRGFuaWVsCgpIaSBEYW5pZWwsCgpDb3VsZCB5b3Ug
cGxlYXNlIGFkZCAnQ28tYXV0aG9yZWQtYnk6IHpoYW5ncWl1bWlhbzFAaHVhd2VpLmNvbScgaW4g
dGhlIGNvbW1pdCBtZXNzYWdlPwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
