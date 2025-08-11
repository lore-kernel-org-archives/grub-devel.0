Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7700CA0EC4
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 15:55:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulUrU-0002Vj-4d; Mon, 11 Aug 2025 11:55:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulUrH-0002Se-4f
 for grub-devel@gnu.org; Mon, 11 Aug 2025 11:54:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulUrD-0005J6-Qj
 for grub-devel@gnu.org; Mon, 11 Aug 2025 11:54:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59514 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947945AblHKPyh (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 Aug 2025 17:54:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 Aug 2025 17:54:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v6 10/20] appended signatures: Support verifying appended
 signatures
Message-ID: <20250811155436.m7tbkoyrmq4xis7b@tomti.i.net-space.pl>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-11-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250729145156.3522-11-sudhakar@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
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

T24gVHVlLCBKdWwgMjksIDIwMjUgYXQgMDg6MjE6NDZQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEJ1aWxkaW5nIG9uIHRoZSBwYXJzZXJzIGFuZCB0aGUgYWJpbGl0eSB0byBl
bWJlZCBYLjUwOSBjZXJ0aWZpY2F0ZXMsIGFzCj4gd2VsbCBhcyB0aGUgZXhpc3RpbmcgZ2NyeXB0
IGZ1bmN0aW9uYWxpdHksIGFkZCBhIG1vZHVsZSBmb3IgdmVyaWZ5aW5nCj4gYXBwZW5kZWQgc2ln
bmF0dXJlcy4KPgo+IFRoaXMgaW5jbHVkZXMgYSB2ZXJpZmllciB0aGF0IHJlcXVpcmVzIHRoYXQg
TGludXgga2VybmVscyBhbmQKPiBHUlVCIG1vZHVsZXMgaGF2ZSBhcHBlbmRlZCBzaWduYXR1cmVz
LCBhbmQgY29tbWFuZHMgdG8gbWFuYWdlIHRoZQo+IGxpc3Qgb2YgdHJ1c3RlZCBjZXJ0aWZpY2F0
ZXMgZm9yIHZlcmlmaWNhdGlvbi4KPgo+IFZlcmlmaWNhdGlvbiBtdXN0IGJlIGVuYWJsZWQgYnkg
c2V0dGluZyBjaGVja19hcHBlbmRlZF9zaWduYXR1cmVzLiBJZgo+IHNlY3VyZSBib290IGlzIGVu
YWJsZWQgd2l0aCBlbmZvcmNlZCBtb2RlIHdoZW4gdGhlIG1vZHVsZSBpcyBsb2FkZWQsCj4gdmVy
aWZpY2F0aW9uIHdpbGwgYmUgZW5hYmxlZCBhbmQgbG9ja2VkIGF1dG9tYXRpY2FsbHkuIElmIHZl
cmlmaWNhdGlvbgo+IGlzIGVuYWJsZWQsIGV4dHJhY3QgdHJ1c3RlZCBrZXlzIGZyb20gdGhlIEdS
VUIgRUxGIE5vdGUgYW5kIHN0b3JlIHRoZW0gaW4gdGhlIGRiLgo+Cj4gQXMgd2l0aCB0aGUgUEdQ
IHZlcmlmaWVyLCBpdCBpcyBub3QgYSBjb21wbGV0ZSBzZWN1cmUtYm9vdCBzb2x1dGlvbjoKPiBv
dGhlciBtZWNoYW5pc21zLCBzdWNoIGFzIGEgcGFzc3dvcmQgb3IgbG9ja2Rvd24sIG11c3QgYmUg
dXNlZCB0byBlbnN1cmUKPiB0aGF0IGEgdXNlciBjYW5ub3QgZHJvcCB0byB0aGUgR1JVQiBzaGVs
bCBhbmQgZGlzYWJsZSB2ZXJpZmljYXRpb24uCj4KPiBJbnRyb2R1Y2luZyB0aGUgZm9sbG93aW5n
IEdSVUIgY29tbWFuZHMuCj4KPiAgMS4gYXBwZW5kX2xpc3RfZGI6Cj4gICAgICAgU2hvdyB0aGUg
bGlzdCBvZiB0cnVzdGVkIGNlcnRpZmljYXRlcyBmcm9tIHRoZSBkYiBsaXN0Cj4gIDIuIGFwcGVu
ZF9hZGRfZGJfY2VydDoKPiAgICAgICBBZGQgdGhlIHRydXN0ZWQgY2VydGlmaWNhdGUgdG8gdGhl
IGRiIGxpc3QKPiAgMy4gYXBwZW5kX3JtX2RieF9jZXJ0Ogo+ICAgICAgIFJlbW92ZSB0aGUgZGlz
dHJ1c3RlZCBjZXJ0aWZpY2F0ZSBmcm9tIHRoZSBkYiBsaXN0Cj4gIDQuIGFwcGVuZF92ZXJpZnk6
Cj4gICAgICAgVmVyaWZ5IHRoZSBzaWduZWQgZmlsZSB1c2luZyBkYiBsaXN0Cj4KPiBTaWduZWQt
b2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBT
dWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6
IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogQXZu
aXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKWy4uLl0KCj4gK3N0YXRpYyBib29s
Cj4gK2lzX2NlcnRfcmVtb3ZlZF9mcm9tX2RiIChjb25zdCBzdHJ1Y3QgeDUwOV9jZXJ0aWZpY2F0
ZSAqY2VydCkKCnMvaXNfY2VydF9yZW1vdmVkX2Zyb21fZGIvcmVtb3ZlX2NlcnRfZnJvbV9kYi8K
CkFuZCB0aGVuIEkgd291bGQgcmV0dXJuIGdydWJfZXJyX3QsIEdSVUJfRVJSX05PTkUvR1JVQl9F
UlJfRklMRV9OT1RfRk9VTkQsCm9yIGV2ZW4gdm9pZC4uLiBNb3JlIGRldGFpbHMgYmVsb3cuLi4K
Cj4gK3sKPiArICBpbnQgaSA9IDE7Cj4gKyAgc3RydWN0IHg1MDlfY2VydGlmaWNhdGUgKmN1cnJf
Y2VydCwgKnByZXZfY2VydDsKPiArCj4gKyAgZm9yIChjdXJyX2NlcnQgPSBwcmV2X2NlcnQgPSBk
YjsgY3Vycl9jZXJ0ICE9IE5VTEw7IGN1cnJfY2VydCA9IGN1cnJfY2VydC0+bmV4dCkKPiArICAg
IHsKPiArICAgICAgaWYgKGlzX2NlcnRfbWF0Y2ggKGN1cnJfY2VydCwgY2VydCkgPT0gdHJ1ZSkK
PiArICAgICAgICB7Cj4gKyAgICAgICAgICBpZiAoaSA9PSAxKSAvKiBNYXRjaCB3aXRoIGZpcnN0
IGNlcnRpZmljYXRlIGluIHRoZSBkYiBsaXN0LiAqLwo+ICsgICAgICAgICAgICBkYiA9IGN1cnJf
Y2VydC0+bmV4dDsKPiArICAgICAgICAgIGVsc2UKPiArICAgICAgICAgICAgcHJldl9jZXJ0LT5u
ZXh0ID0gY3Vycl9jZXJ0LT5uZXh0Owo+ICsKPiArICAgICAgICAgIGdydWJfZHByaW50ZiAoImFw
cGVuZGVkc2lnIiwKPiArICAgICAgICAgICAgICAgICAgICAgICAgInJlbW92ZWQgY2VydGlmaWNh
dGUgd2l0aCBDTjogJXMgZnJvbSB0aGUgZGIgbGlzdFxuIiwgY3Vycl9jZXJ0LT5zdWJqZWN0KTsK
PiArICAgICAgICAgIGN1cnJfY2VydC0+bmV4dCA9IE5VTEw7Cj4gKyAgICAgICAgICBjZXJ0aWZp
Y2F0ZV9yZWxlYXNlIChjdXJyX2NlcnQpOwo+ICsgICAgICAgICAgZ3J1Yl9mcmVlIChjdXJyX2Nl
cnQpOwo+ICsgICAgICAgICAgcmV0dXJuIHRydWU7Cj4gKwl9Cj4gKyAgICAgIGVsc2UKPiArICAg
ICAgICBwcmV2X2NlcnQgPSBjdXJyX2NlcnQ7Cj4gKwo+ICsgICAgICBpKys7Cj4gKyAgICB9Cj4g
Kwo+ICsgIHJldHVybiBmYWxzZTsKPiArfQoKWy4uLl0KCj4gK3N0YXRpYyBncnViX2Vycl90Cj4g
K2dydWJfY21kX2RieF9jZXJ0IChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVu
dXNlZCkpLCBpbnQgYXJnYywgY2hhciAqKmFyZ3MpCj4gK3sKPiArICBncnViX2Vycl90IGVycjsK
PiArICBncnViX2ZpbGVfdCBjZXJ0X2ZpbGU7Cj4gKyAgc3RydWN0IHg1MDlfY2VydGlmaWNhdGUg
KmNlcnQgPSBOVUxMOwo+ICsKPiArICBpZiAoYXJnYyAhPSAxKQo+ICsgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwKPiArICAgICAgICAgICAgICAgICAgICAgICAi
YSBkaXN0cnVzdGVkIFguNTA5IGNlcnRpZmljYXRlIGZpbGUgaXMgZXhwZWN0ZWQgaW4gREVSIGZv
cm1hdFxuIgo+ICsgICAgICAgICAgICAgICAgICAgICAgICJFeGFtcGxlOlxuXHRhcHBlbmRfcm1f
ZGJ4X2NlcnQgPFg1MDlfQ0VSVElGSUNBVEU+XG4iKTsKPiArCj4gKyAgaWYgKCphcmdzID09IE5V
TEwpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZJTEVOQU1FLCAibWlz
c2luZyBkaXN0cnVzdGVkIFguNTA5IGNlcnRpZmljYXRlIGZpbGUiKTsKPiArCj4gKyAgY2VydF9m
aWxlID0gZ3J1Yl9maWxlX29wZW4gKGFyZ3NbMF0sCj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIEdSVUJfRklMRV9UWVBFX0NFUlRJRklDQVRFX1RSVVNUIHwgR1JVQl9GSUxFX1RZUEVf
Tk9fREVDT01QUkVTUyk7Cj4gKyAgaWYgKGNlcnRfZmlsZSA9PSBOVUxMKQo+ICsgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsICJjb3VsZCBub3Qgb3BlbiAlcyBm
aWxlIiwgYXJnc1swXSk7Cj4gKwo+ICsgIGVyciA9IHJlYWRfY2VydF9mcm9tX2ZpbGUgKGNlcnRf
ZmlsZSwgJmNlcnQpOwo+ICsgIGdydWJfZmlsZV9jbG9zZSAoY2VydF9maWxlKTsKPiArICBpZiAo
ZXJyICE9IEdSVUJfRVJSX05PTkUpCj4gKyAgICBncnViX2ZyZWUgKGNlcnQpOwo+ICsKPiArICBp
ZiAoaXNfY2VydF9yZW1vdmVkX2Zyb21fZGIgKGNlcnQpID09IGZhbHNlKQo+ICsgICAgZXJyID0g
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfRU9GLAo+ICsgICAgICAgICAgICAgICAgICAgICAgIm5vdCBm
b3VuZCBjZXJ0aWZpY2F0ZSB3aXRoIENOOiVzIGluIHRoZSBkYiBsaXN0IiwgY2VydC0+c3ViamVj
dCk7CgpGaXJzdCBvZiBhbGwsIEkgYW0gbm90IGNvbnZpbmNlZCB0aGUgY2VydCBzaG91bGQgYmUg
cmVtb3ZlZCBhdXRvbWF0aWNhbGx5CmZyb20gdGhlIGRiLiBJIHRoaW5rIGl0IHdvdWxkIGJlIGJl
dHRlciBpZiBpdCBpcyBkb2N1bWVudGVkIGl0IHNob3VsZCBiZQpkb25lIG1hbnVhbGx5LiBIb3dl
dmVyLCBpZiB5b3UgY29udmluY2UgbWUgaXQgc2hvdWxkIGJlIGRvbmUgYXV0b21hdGljYWxseQpo
ZXJlIHRoZW4gbGFjayBvZiBjZXJ0IGluIHRoZSBkYiBzaG91bGQgbm90IHRyaWdnZXIgYW4gZXJy
b3IuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
