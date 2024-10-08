Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D2D6CEFC25
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 15:31:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syCAs-0002Hm-2D; Tue, 08 Oct 2024 11:30:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syCAk-0002H4-0u
 for grub-devel@gnu.org; Tue, 08 Oct 2024 11:30:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syCAY-00017N-H8
 for grub-devel@gnu.org; Tue, 08 Oct 2024 11:30:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33796 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2242318AbkJHPa3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Oct 2024 17:30:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Oct 2024 17:30:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: Re: [PATCH v7 06/10] nx: set page permissions for loaded modules.
Message-ID: <20241008153028.ooke4x5vesstch4u@tomti.i.net-space.pl>
References: <20241004144132.193965-1-mate.kukri@canonical.com>
 <20241004144132.193965-7-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241004144132.193965-7-mate.kukri@canonical.com>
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

T24gRnJpLCBPY3QgMDQsIDIwMjQgYXQgMDM6NDE6MjhQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBGb3IgTlgsIHdlIG5lZWQgdG8gc2V0IHdyaXRlIGFuZCBleGVjdXRhYmxlIHBlcm1pc3Np
b25zIG9uIHRoZSBzZWN0aW9ucwo+IG9mIEdSVUIgbW9kdWxlcyB3aGVuIHdlIGxvYWQgdGhlbS4K
Pgo+IEFsbCBhbGxvY2F0YWJsZSBzZWN0aW9ucyBhcmUgbWFya2VkIHJlYWRhYmxlLiBJbiBhZGRp
dGlvbiwKPiAtIFNIRl9XUklURSBzZWN0aW9ucyBhcmUgbWFya2VkIGFzIHdyaXRhYmxlLAo+IC0g
YW5kIFNIRl9FWEVDSU5TVFIgc2VjdGlvbnMgYXJlIG1hcmtlZCBhcyBleGVjdXRhYmxlLgo+Cj4g
V2hlcmUgcmVsZXZhbnQgZm9yIHRoZSBwbGFmb3JtLCB0aGUgdHJhbXAgYW5kIEdPVCBhcmVhcyBh
cmUgbWFya2VkCj4gbm9uLXdyaXRhYmxlLgo+Cj4gU2lnbmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMg
PHBqb25lc0ByZWRoYXQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxyaGFy
d29vZEByZWRoYXQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IExhc3psbyBFcnNlayA8bGVyc2VrQHJl
ZGhhdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogSmFuIFNldGplLUVpbGVycyA8amFuLnNldGplZWls
ZXJzQG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBj
YW5vbmljYWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+CgouLi4gYnV0Li4uCgo+IC0tLQo+ICBncnViLWNvcmUva2Vybi9kbC5jIHwgODkg
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystCj4gIDEgZmlsZSBj
aGFuZ2VkLCA4OCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2tlcm4vZGwuYyBiL2dydWItY29yZS9rZXJuL2RsLmMKPiBpbmRleCA1ZGMxNWYw
NzAuLjg0MDcxNGUyNyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9kbC5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2tlcm4vZGwuYwo+IEBAIC02MjcsNiArNjI3LDkyIEBAIGdydWJfZGxfcmVsb2Nh
dGVfc3ltYm9scyAoZ3J1Yl9kbF90IG1vZCwgdm9pZCAqZWhkcikKPiAgICByZXR1cm4gR1JVQl9F
UlJfTk9ORTsKPiAgfQo+Cj4gKy8qIE9ubHkgZGVmaW5lIHRoaXMgb24gRUZJIHRvIHNhdmUgc3Bh
Y2UgaW4gY29yZSAqLwo+ICsjaWZkZWYgR1JVQl9NQUNISU5FX0VGSQo+ICtzdGF0aWMgZ3J1Yl9l
cnJfdAo+ICtncnViX2RsX3NldF9tZW1fYXR0cnMgKGdydWJfZGxfdCBtb2QsIHZvaWQgKmVoZHIp
Cj4gK3sKPiArICB1bnNpZ25lZCBpOwo+ICsgIGNvbnN0IEVsZl9TaGRyICpzOwo+ICsgIGNvbnN0
IEVsZl9FaGRyICplID0gZWhkcjsKPiArICBncnViX2Vycl90IGVycjsKPiArI2lmICFkZWZpbmVk
IChfX2kzODZfXykgJiYgIWRlZmluZWQgKF9feDg2XzY0X18pICYmICFkZWZpbmVkKF9fcmlzY3Yp
ICYmIFwKPiArICAhZGVmaW5lZCAoX19sb29uZ2FyY2hfXykKPiArICBncnViX3NpemVfdCBhcmNo
X2FkZHJhbGlnbiA9IEdSVUJfRExfQUxJR047Cj4gKyAgZ3J1Yl9hZGRyX3QgdGdhZGRyOwo+ICsg
IGdydWJfc2l6ZV90IHRnc3o7Cj4gKyNlbmRpZgo+ICsKPiArICBmb3IgKGkgPSAwLCBzID0gKGNv
bnN0IEVsZl9TaGRyICopICgoY29uc3QgY2hhciAqKSBlICsgZS0+ZV9zaG9mZik7Cj4gKyAgICAg
ICBpIDwgZS0+ZV9zaG51bTsKPiArICAgICAgIGkrKywgcyA9IChjb25zdCBFbGZfU2hkciAqKSAo
KGNvbnN0IGNoYXIgKikgcyArIGUtPmVfc2hlbnRzaXplKSkKPiArICAgIHsKPiArICAgICAgZ3J1
Yl9kbF9zZWdtZW50X3Qgc2VnOwo+ICsgICAgICBncnViX3VpbnQ2NF90IHNldF9hdHRycyA9IEdS
VUJfTUVNX0FUVFJfUjsKPiArICAgICAgZ3J1Yl91aW50NjRfdCBjbGVhcl9hdHRycyA9IEdSVUJf
TUVNX0FUVFJfVyB8IEdSVUJfTUVNX0FUVFJfWDsKPiArCj4gKyAgICAgIGZvciAoc2VnID0gbW9k
LT5zZWdtZW50OyBzZWc7IHNlZyA9IHNlZy0+bmV4dCkKPiArCWlmIChzZWctPnNlY3Rpb24gPT0g
cy0+c2hfaW5mbykKPiArCSAgYnJlYWs7CgpUaGlzLi4uCgo+ICsKPiArICAgICAgaWYgKCFzZWcp
Cj4gKwljb250aW51ZTsKCi4uLiBhbmQgdGhpcyBjb25kaXRpb24gYmVnIGZvciBjb21tZW50cy4g
TWF5IEkgYXNrIHlvdSB0byBhZGQgdGhlbT8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
