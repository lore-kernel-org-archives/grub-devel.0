Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DAD5C27C77
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 16:04:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI9Ou-0003m0-VA; Fri, 14 Jun 2024 12:03:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sI9Or-0003l9-3t
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:03:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sI9Om-0006KE-Ki
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:03:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37512 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2172245AbkFNQDY (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2024 18:03:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2024 18:03:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] loader/efi/fdt: Add fdtdump command to access device
 tree
Message-ID: <20240614160323.uy6wpkesyoz5z6xf@tomti.i.net-space.pl>
References: <20240612111229.737034-1-tobias.heider@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612111229.737034-1-tobias.heider@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDE6MTI6MjhQTSArMDIwMCwgVG9iaWFzIEhlaWRlciB3
cm90ZToKPiBUaGUgZmR0ZHVtcCBjb21tYW5kIGFsbG93cyBkdW1waW5nIGFyYml0cmFyeSBkZXZp
Y2UgdHJlZSBwcm9wZXJ0aWVzCj4gYW5kIHNhdmluZyB0aGVtIHRvIGEgdmFyaWFibGUgc2ltaWxh
ciB0byB0aGUgc21iaW9zIGNvbW1hbmQuCj4KPiBUaGlzIGlzIHVzZWZ1bCBpbiBzY3JpcHRzIHdo
ZXJlIGZ1cnRoZXIgYWN0aW9ucyBzdWNoIGFzIHNlbGVjdGluZyBhCj4ga2VybmVsIG9yIGxvYWRp
bmcgYW5vdGhlciBkZXZpY2UgdHJlZSBkZXBlbmQgb24gdGhlIGNvbXBhdGlibGUgb3IKPiBtb2Rl
bCB2YWx1ZXMgb2YgdGhlIGRldmljZSB0cmVlIHByb3ZpZGVkIGJ5IHRoZSBmaXJtd2FyZS4KPgo+
IEZvciBub3cgb25seSB0aGUgcm9vdCBsZXZlbCBwcm9wZXJ0aWVzIG9mIHRoZSBkdGIgYXJlIGV4
cG9zZWQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBUb2JpYXMgSGVpZGVyIDx0b2JpYXMuaGVpZGVyQGNh
bm9uaWNhbC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jIHwgNTEgKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDUw
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bG9hZGVyL2VmaS9mZHQuYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jCj4gaW5kZXggNDM5
OTY0YjljLi44ZmEwYjNiMDkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvZmR0
LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYwo+IEBAIC0xLDYgKzEsNyBAQAo+
ICAvKgo+ICAgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgo+ICAgKiAgQ29w
eXJpZ2h0IChDKSAyMDEzLTIwMTUgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo+ICsg
KiAgQ29weXJpZ2h0IChDKSAyMDI0ICAgICAgIENhbm9uaWNhbCwgTHRkLgo+ICAgKgo+ICAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5Cj4gICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQo+IEBAIC0xOCwxNSArMTksMTggQEAKPgo+ICAjaW5jbHVk
ZSA8Z3J1Yi9mZHQuaD4KPiAgI2luY2x1ZGUgPGdydWIvbW0uaD4KPiArI2luY2x1ZGUgPGdydWIv
ZW52Lmg+Cj4gICNpbmNsdWRlIDxncnViL2Vyci5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9kbC5oPgo+
ICAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+Cj4gKyNpbmNsdWRlIDxncnViL2V4dGNtZC5oPgo+
ICAjaW5jbHVkZSA8Z3J1Yi9maWxlLmg+Cj4gICNpbmNsdWRlIDxncnViL2VmaS9lZmkuaD4KPiAg
I2luY2x1ZGUgPGdydWIvZWZpL2ZkdGxvYWQuaD4KPiAgI2luY2x1ZGUgPGdydWIvZWZpL21lbW9y
eS5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9jcHUvZWZpL21lbW9yeS5oPgo+Cj4gK3N0YXRpYyB2b2lk
ICpmd19mZHQ7Cj4gIHN0YXRpYyB2b2lkICpsb2FkZWRfZmR0Owo+ICBzdGF0aWMgdm9pZCAqZmR0
Owo+Cj4gQEAgLTM2LDYgKzQwLDEzIEBAIHN0YXRpYyB2b2lkICpmZHQ7Cj4gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgc2l6ZW9mIChGRFRfQUREUl9DRUxMU19TVFJJTkcpICsgXAo+ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVvZiAoRkRUX1NJWkVfQ0VMTFNfU1RSSU5H
KSkKPgo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zX2ZkdGR1
bXBbXSA9IHsKPiArICB7InByb3AiLAkncCcsIDAsIE5fKCJHZXQgcHJvcGVydHkuIiksIE5fKCJw
cm9wIiksIEFSR19UWVBFX1NUUklOR30sCj4gKyAgeyJzZXQiLCAgICAgICAnXDAnLCAwLCBOXygi
U3RvcmUgdGhlIHZhbHVlIGluIHRoZSBnaXZlbiB2YXJpYWJsZSBuYW1lLiIpLAo+ICsgICAgICAg
ICAgICAgICAgICAgICAgICAgTl8oInZhcmlhYmxlIiksIEFSR19UWVBFX1NUUklOR30sCj4gKyAg
ezAsIDAsIDAsIDAsIDAsIDB9Cj4gK307Cj4gKwo+ICB2b2lkICoKPiAgZ3J1Yl9mZHRfbG9hZCAo
Z3J1Yl9zaXplX3QgYWRkaXRpb25hbF9zaXplKQo+ICB7Cj4gQEAgLTUxLDcgKzYyLDcgQEAgZ3J1
Yl9mZHRfbG9hZCAoZ3J1Yl9zaXplX3QgYWRkaXRpb25hbF9zaXplKQo+ICAgIGlmIChsb2FkZWRf
ZmR0KQo+ICAgICAgcmF3X2ZkdCA9IGxvYWRlZF9mZHQ7Cj4gICAgZWxzZQo+IC0gICAgcmF3X2Zk
dCA9IGdydWJfZWZpX2dldF9maXJtd2FyZV9mZHQoKTsKPiArICAgIHJhd19mZHQgPSBmd19mZHQ7
CgpUaGlzIGNoYW5nZSBzZWVtcyBzdXNwaWNpb3VzIGZvciBtZS4gQ291bGQgeW91IGV4cGxhaW4g
d2h5IGl0IGlzIG5lZWRlZD8KCj4gICAgaWYgKHJhd19mZHQpCj4gICAgICAgIHNpemUgPSBncnVi
X2ZkdF9nZXRfdG90YWxzaXplIChyYXdfZmR0KTsKPiBAQCAtMTY3LDEwICsxNzgsNDcgQEAgb3V0
Ogo+ICAgIHJldHVybiBncnViX2Vycm5vOwo+ICB9Cj4KPiArc3RhdGljIGdydWJfZXJyX3QKPiAr
Z3J1Yl9jbWRfZmR0ZHVtcCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsCj4gKyAgICAgICAg
ICAgICAgICAgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ICsgICAgICAgICAg
ICAgICAgIGNoYXIgKiphcmd2IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSkKPiArewo+ICsgIHN0
cnVjdCBncnViX2FyZ19saXN0ICpzdGF0ZSA9IGN0eHQtPnN0YXRlOwo+ICsgIGNvbnN0IGNoYXIg
KnZhbHVlID0gTlVMTDsKPiArCj4gKyAgaWYgKGZ3X2ZkdCA9PSBOVUxMKQo+ICsgICAgICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfSU8sCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICBO
XygiTm8gZGV2aWNlIHRyZWUgZm91bmQiKSk7Cj4gKwo+ICsgIGlmIChzdGF0ZVswXS5zZXQpCj4g
KyAgICB7Cj4gKyAgICAgIHZhbHVlID0gZ3J1Yl9mZHRfZ2V0X3Byb3AoZndfZmR0LCAwLCBzdGF0
ZVswXS5hcmcsIE5VTEwpOwoKTWlzc2luZyBzcGFjZSBiZWZvcmUgIigiLgoKPiArICAgIH0KClBs
ZWFzZSBkcm9wIHJlZHVuZGFudCBjdXJseSBicmFjZXMuCgo+ICsgIGlmICh2YWx1ZSA9PSBOVUxM
KQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwKPiArICAg
ICAgICAgICAgICAgICAgICAgICBOXygiZmFpbGVkIHRvIHJldHJpZXZlIHRoZSBwcm9wIGZpZWxk
IikpOwo+ICsKPiArICBpZiAoc3RhdGVbMV0uc2V0KQo+ICsgICAgZ3J1Yl9lbnZfc2V0IChzdGF0
ZVsxXS5hcmcsIHZhbHVlKTsKPiArICBlbHNlCj4gKyAgICBncnViX3ByaW50ZiAoIiVzXG4iLCB2
YWx1ZSk7Cj4gKwo+ICsgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+ICt9CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
