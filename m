Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D1EACF3973
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 22:23:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPYt-0006Xv-HQ; Thu, 19 Sep 2024 18:23:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPYq-0006Xf-O4
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:23:41 -0400
Received: from 5.mo560.mail-out.ovh.net ([87.98.181.248])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPYm-0000UE-8u
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:23:39 -0400
Received: from director3.ghost.mail-out.ovh.net (unknown [10.108.17.59])
 by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4X8qmN2pLJz1bLy
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 22:23:32 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-4przm (unknown [10.110.164.49])
 by director3.ghost.mail-out.ovh.net (Postfix) with ESMTPS id EBAFD1FD22;
 Thu, 19 Sep 2024 22:23:31 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.99])
 by ghost-submission-55b549bf7b-4przm with ESMTPSA
 id EWIgMWOk7GZpNQIAH/72dA
 (envelope-from <sergii.dmytruk@3mdeb.com>); Thu, 19 Sep 2024 22:23:31 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-99G00354c2942e-7212-427a-9c8a-7d5ea8c9fa02,
 99C041162C0C259C77A0020EFE842F0BAA4C6341) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
Date: Fri, 20 Sep 2024 01:23:23 +0300
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Subject: Re: [PATCH 07/24] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
Message-ID: <ZuykWzLX1xtgv6fv@MjU3Nj>
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
 <53b0bed98ecce34d8b5a4dadb6b4fbf769dd5d36.1724676214.git.sergii.dmytruk@3mdeb.com>
 <ce831709-19c3-4b9d-a89a-0f6019559e41@oracle.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ce831709-19c3-4b9d-a89a-0f6019559e41@oracle.com>
X-Ovh-Tracer-Id: 11845592923274327196
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudelvddguddtucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmnecujfgurhepfffhvfevuffkfhggtggujgesthdtredttddtvdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpeffgeegleejleeiieetfeelkeeiteefvedtudejkedthedvhfelhfeukefhtefgfeenucffohhmrghinhepghhnuhdrohhrghenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddrleelnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheeitddpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=oohKTaQzK6QtRQ1zSwFFNR0prstwBdDuEePoBXOWcCE=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1726784612; v=1;
 b=ezkVwcRqeTEiP62UFc6qP40pZyyw8y/mysQcwGBZjFDrzyoopVGdqKmF74Wo8mChVzo0rqwf
 buAFou3RkqujXvIFiXTrQ/SxNOKVgwbe2aqsB0LnQIO6IUEGD0cEKrGZqwNeM3mff9GrJpj7Crk
 inX7TpOiedzHvdXEJF1ykEVqFCOxtjdpNd8TYWAIkIE+uWS+HXLqB1wbEAwzOy0butSegHFdxvN
 j5qYHm7f7p94U9BvrbjNesv7/Fjuo5YxZwRUeiaiFIzl8ZwJZg93Bnci/HCMwJn7vJjaaBm8hSw
 mRHwJfBMvCghal5PNcQ4WclPE2l2YjgIAxbygMmzQkq3A==
Received-SPF: pass client-ip=87.98.181.248;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=5.mo560.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2VudCAwLTcgYW5kIHBhcnQgb2YgMTEgc2VwYXJhdGVseSB0YWtpbmcgYWxsIHRoZSBjb21tZW50
cyBpbnRvIGFjY291bnQ6CgogICAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9n
cnViLWRldmVsLzIwMjQtMDkvbXNnMDAxOTQuaHRtbAoKUmVnYXJkcywKU2VyZ2lpCgpPbiBUdWUs
IFNlcCAxNywgMjAyNCBhdCAxMTowNjo1MUFNIC0wNzAwLCBSb3NzIFBoaWxpcHNvbiB2aWEgR3J1
Yi1kZXZlbCB3cm90ZToKPiBPbiA4LzI2LzI0IDU6NDQgQU0sIFNlcmdpaSBEbXl0cnVrIHdyb3Rl
Ogo+ID4gRnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiA+IAo+
ID4gVGhlIGZ1bmN0aW9ucyBjYWxjdWxhdGUgbG93ZXN0IGFuZCBoaWdoZXN0IGF2YWlsYWJsZSBS
QU0KPiA+IGFkZHJlc3NlcyByZXNwZWN0aXZlbHkuCj4gPiAKPiA+IEJvdGggZnVuY3Rpb25zIGFy
ZSBuZWVkZWQgdG8gY2FsY3VsYXRlIFBNUiBib3VuZGFyaWVzIGZvcgo+ID4gSW50ZWwgVFhUIHNl
Y3VyZSBsYXVuY2hlciBpbnRyb2R1Y2VkIGJ5IHN1YnNlcXVlbnQgcGF0Y2hlcy4KPiAKPiBBZnRl
ciBkaXNjdXNzaW5nIHRoaXMgd2UgdGhpbmsgdGhlIGJlc3QgY291cnNlIG9mIGFjdGlvbiBpcyB0
byBzdWJtaXQgdGhlCj4gZmlyc3QgNyBwYXRjaGVzIHN0YW5kYWxvbmUgKGFsc28gc2VlIG15IHJl
c3BvbnNlIHRvIHBhdGNoIDExIHRoYXQgaXMKPiBjb21pbmcpLiBGb3IgdGhpcyBwYXRjaCBJIHdv
dWxkIGp1c3QgcmVtb3ZlIHRoZSBsYXN0IHNlbnRlbmNlIGFib3V0IFRYVCBzbwo+IGl0IGlzIG5v
dCB0aWVkIHRvIHRoZSBEUlRNIHdvcmsuCj4gCj4gVGhlbiB5b3UgY2FuIHN1Ym1pdCB0aGlzIHNl
dCAod2l0aCB0aGUgY291cGxlIG9mIHRoZSBjaGFuZ2VzIEkgc3VnZ2VzdGVkCj4gZWFybGllcikg
YW5kIHdlIGNhbiBtb3JlIGVhc2lseSBnZXQgdGhpcyBwYXJ0IGluLgo+IAo+IFRoYW5rcwo+IFJv
c3MKPiAKPiA+IAo+ID4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KPiA+IC0tLQo+ID4gICBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCA4MyArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gPiAgIGluY2x1ZGUvZ3J1
Yi9tZW1vcnkuaCB8ICAzICsrCj4gPiAgIDIgZmlsZXMgY2hhbmdlZCwgODYgaW5zZXJ0aW9ucygr
KQo+ID4gCj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jIGIvZ3J1Yi1jb3Jl
L21tYXAvbW1hcC5jCj4gPiBpbmRleCBjOGM4MzEyYzUuLjgwZDZjNjBiOCAxMDA2NDQKPiA+IC0t
LSBhL2dydWItY29yZS9tbWFwL21tYXAuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL21tYXAvbW1hcC5j
Cj4gPiBAQCAtMjYsNiArMjYsNyBAQAo+ID4gICAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+Cj4g
PiAgICNpbmNsdWRlIDxncnViL2RsLmg+Cj4gPiAgICNpbmNsdWRlIDxncnViL2kxOG4uaD4KPiA+
ICsjaW5jbHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgo+ID4gICBHUlVCX01PRF9MSUNFTlNFICgiR1BM
djMrIik7Cj4gPiBAQCAtMzQzLDYgKzM0NCw4OCBAQCBncnViX21tYXBfdW5yZWdpc3RlciAoaW50
IGhhbmRsZSkKPiA+ICAgI2VuZGlmIC8qICEgR1JVQl9NTUFQX1JFR0lTVEVSX0JZX0ZJUk1XQVJF
ICovCj4gPiArdHlwZWRlZiBzdHJ1Y3QKPiA+ICt7Cj4gPiArICBncnViX3VpbnQ2NF90IGFkZHI7
Cj4gPiArICBncnViX3VpbnQ2NF90IGxpbWl0Owo+ID4gK30gYWRkcl9saW1pdF90Owo+ID4gKwo+
ID4gKy8qIEhlbHBlciBmb3IgZ3J1Yl9tbWFwX2dldF9sb3dlc3QoKS4gKi8KPiA+ICtzdGF0aWMg
aW50Cj4gPiArbG93ZXN0X2hvb2sgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBz
aXplLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKPiA+ICsgICAgICAgICAgICAgdm9pZCAqZGF0
YSkKPiA+ICt7Cj4gPiArICBhZGRyX2xpbWl0X3QgKmFsID0gZGF0YTsKPiA+ICsgIGdydWJfdWlu
dDY0X3QgZW5kOwo+ID4gKwo+ID4gKyAgaWYgKHR5cGUgIT0gR1JVQl9NRU1PUllfQVZBSUxBQkxF
KQo+ID4gKyAgICByZXR1cm4gMDsKPiA+ICsKPiA+ICsgIGlmIChncnViX2FkZCAoYWRkciwgc2l6
ZSwgJmVuZCkpCj4gPiArICAgIHJldHVybiAwOwo+ID4gKwo+ID4gKyAgaWYgKGFkZHIgPj0gYWwt
PmxpbWl0KQo+ID4gKyAgICBhbC0+YWRkciA9IGdydWJfbWluIChhbC0+YWRkciwgYWRkcik7Cj4g
PiArCj4gPiArICBpZiAoKGFkZHIgPCBhbC0+bGltaXQpICYmIChlbmQgPiBhbC0+bGltaXQpKQo+
ID4gKyAgICBhbC0+YWRkciA9IGFsLT5saW1pdDsKPiA+ICsKPiA+ICsgIHJldHVybiAwOwo+ID4g
K30KPiA+ICsKPiA+ICsvKgo+ID4gKyAqIFRoaXMgZnVuY3Rpb24gY2FsY3VsYXRlcyBsb3dlc3Qg
YXZhaWxhYmxlIFJBTSBhZGRyZXNzIHRoYXQgaXMgYXQgb3IgYWJvdmUKPiA+ICsgKiB0aGUgcGFz
c2VkIGxpbWl0LiAgSWYgbm8gUkFNIGV4aXN0cyBhYm92ZSB0aGUgbGltaXQsIH4wIGlzIHJldHVy
bmVkLgo+ID4gKyAqLwo+ID4gK2dydWJfdWludDY0X3QKPiA+ICtncnViX21tYXBfZ2V0X2xvd2Vz
dCAoZ3J1Yl91aW50NjRfdCBsaW1pdCkKPiA+ICt7Cj4gPiArICBhZGRyX2xpbWl0X3QgYWwgPSB7
fjAsIGxpbWl0fTsKPiA+ICsKPiA+ICsgIGdydWJfbW1hcF9pdGVyYXRlIChsb3dlc3RfaG9vaywg
JmFsKTsKPiA+ICsKPiA+ICsgIHJldHVybiBhbC5hZGRyOwo+ID4gK30KPiA+ICsKPiA+ICsvKiBI
ZWxwZXIgZm9yIGdydWJfbW1hcF9nZXRfaGlnaGVzdCgpLiAqLwo+ID4gK3N0YXRpYyBpbnQKPiA+
ICtoaWdoZXN0X2hvb2sgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBzaXplLCBn
cnViX21lbW9yeV90eXBlX3QgdHlwZSwKPiA+ICsgICAgICAgICAgICAgIHZvaWQgKmRhdGEpCj4g
PiArewo+ID4gKyAgYWRkcl9saW1pdF90ICphbCA9IGRhdGE7Cj4gPiArICBncnViX3VpbnQ2NF90
IGVuZDsKPiA+ICsKPiA+ICsgIGlmICh0eXBlICE9IEdSVUJfTUVNT1JZX0FWQUlMQUJMRSkKPiA+
ICsgICAgcmV0dXJuIDA7Cj4gPiArCj4gPiArICBpZiAoZ3J1Yl9hZGQgKGFkZHIsIHNpemUsICZl
bmQpKQo+ID4gKyAgICByZXR1cm4gMDsKPiA+ICsKPiA+ICsgIGlmIChlbmQgPCBhbC0+bGltaXQp
Cj4gPiArICAgIGFsLT5hZGRyID0gZ3J1Yl9tYXggKGFsLT5hZGRyLCBlbmQpOwo+ID4gKwo+ID4g
KyAgaWYgKChhZGRyIDwgYWwtPmxpbWl0KSAmJiAoZW5kID49IGFsLT5saW1pdCkpCj4gPiArICAg
IGFsLT5hZGRyID0gYWwtPmxpbWl0Owo+ID4gKwo+ID4gKyAgcmV0dXJuIDA7Cj4gPiArfQo+ID4g
Kwo+ID4gKy8qCj4gPiArICogVGhpcyBmdW5jdGlvbiBjYWxjdWxhdGVzIGhpZ2hlc3QgYXZhaWxh
YmxlIFJBTSBhZGRyZXNzIHRoYXQgaXMgYmVsb3cgdGhlCj4gPiArICogcGFzc2VkIGxpbWl0LiAg
UmV0dXJuZWQgYWRkcmVzcyBpcyBlaXRoZXIgb25lIGJ5dGUgYWZ0ZXIgbGFzdCBieXRlIG9mIFJB
TSBvcgo+ID4gKyAqIGVxdWFsIHRvIGxpbWl0LCB3aGljaGV2ZXIgaXMgbG93ZXIuICBJZiBubyBS
QU0gZXhpc3RzIGJlbG93IGxpbWl0LCAwIGlzCj4gPiArICogcmV0dXJuZWQuCj4gPiArICovCj4g
PiArZ3J1Yl91aW50NjRfdAo+ID4gK2dydWJfbW1hcF9nZXRfaGlnaGVzdCAoZ3J1Yl91aW50NjRf
dCBsaW1pdCkKPiA+ICt7Cj4gPiArICBhZGRyX2xpbWl0X3QgYWwgPSB7MCwgbGltaXR9Owo+ID4g
Kwo+ID4gKyAgZ3J1Yl9tbWFwX2l0ZXJhdGUgKGhpZ2hlc3RfaG9vaywgJmFsKTsKPiA+ICsKPiA+
ICsgIHJldHVybiBhbC5hZGRyOwo+ID4gK30KPiA+ICsKPiA+ICAgI2RlZmluZSBDSFVOS19TSVpF
CTB4NDAwCj4gPiAgIHN0cnVjdCBiYWRyYW1fZW50cnkgewo+ID4gZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9tZW1vcnkuaCBiL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAo+ID4gaW5kZXggNmRhMTE0
YTFiLi44ZjIyZjc1MjUgMTAwNjQ0Cj4gPiAtLS0gYS9pbmNsdWRlL2dydWIvbWVtb3J5LmgKPiA+
ICsrKyBiL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAo+ID4gQEAgLTY5LDYgKzY5LDkgQEAgdm9pZCAq
Z3J1Yl9tbWFwX21hbGlnbl9hbmRfcmVnaXN0ZXIgKGdydWJfdWludDY0X3QgYWxpZ24sIGdydWJf
dWludDY0X3Qgc2l6ZSwKPiA+ICAgdm9pZCBncnViX21tYXBfZnJlZV9hbmRfdW5yZWdpc3RlciAo
aW50IGhhbmRsZSk7Cj4gPiArZXh0ZXJuIGdydWJfdWludDY0X3QgZ3J1Yl9tbWFwX2dldF9sb3dl
c3QgKGdydWJfdWludDY0X3QgbGltaXQpOwo+ID4gK2V4dGVybiBncnViX3VpbnQ2NF90IGdydWJf
bW1hcF9nZXRfaGlnaGVzdCAoZ3J1Yl91aW50NjRfdCBsaW1pdCk7Cj4gPiArCj4gPiAgICNpZm5k
ZWYgR1JVQl9NTUFQX1JFR0lTVEVSX0JZX0ZJUk1XQVJFCj4gPiAgIHN0cnVjdCBncnViX21tYXBf
cmVnaW9uCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
