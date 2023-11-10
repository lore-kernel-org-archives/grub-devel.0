Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66391C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 17:32:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1VMI-0004XS-Kx; Fri, 10 Nov 2023 12:31:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r1VMF-0004XB-Vl
 for grub-devel@gnu.org; Fri, 10 Nov 2023 12:31:51 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r1VME-0002yW-9p
 for grub-devel@gnu.org; Fri, 10 Nov 2023 12:31:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39558 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S205886AbjKJRbl (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 10 Nov 2023 18:31:41 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 10 Nov 2023 18:31:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>,
	phcoder@gmail.com
Subject: Re: Module dependencies
Message-ID: <20231110173134.w62bz2bwxh3zugq4@tomti.i.net-space.pl>
References: <CA+bRGFqEZ8hJzH58Yw4vSgmq+8kGXSpa3DF3nm1U6ow+sr3jQw@mail.gmail.com>
 <176B18AB-FFA9-4CA0-BA67-CC69957BC7F5@axtens.net>
 <CA+bRGFpz3-CdTRB2XtJk4QCwSMeS5=W2adqqQjWUK94sPa66vg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+bRGFpz3-CdTRB2XtJk4QCwSMeS5=W2adqqQjWUK94sPa66vg@mail.gmail.com>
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

QWRkaW5nIFZsYWRpbWlyLi4uCgpPbiBUaHUsIE9jdCAxOSwgMjAyMyBhdCAwNDo1MDoxMEFNIC0w
NzAwLCBPbGl2ZXIgU3RlZmZlbiB3cm90ZToKPiBRdW90aW5nIERhbmllbCBBeHRlbnMgKDIwMjMt
MTAtMDUgMDg6MDc6NDcpCj4gPiAoVW5sZXNzIGFueXRoaW5nIGhhcyBjaGFuZ2VkIGRyYW1hdGlj
YWxseSBpbiB0aGUgbGFzdCB5ZWFyOikgRGVwZW5kZW5jaWVzIGFyZSBjYWxjdWxhdGVkIGF1dG9t
YXRpY2FsbHkgb24gdGhlIGJhc2lzIG9mIHN5bWJvbHMgdGhhdCB5b3UgdXNlIGluIHlvdXIgbW9k
dWxlLiBJZiB5b3UgbG9vayBhdCBnZW5tb2RkZXAuYXdrIGFuZCB3b3JrIG91dCBmcm9tIHRoZXJl
IHlvdSBjYW4gZ2V0IGEgaGFuZGxlIG9uIHRoZSBwcm9jZXNzLiBJZiB5b3Ugb25seSB1c2Ugc3lt
Ym9scyBwcm92aWRlZCBieSB0aGUg4oCYa2VybmVs4oCZLCB0aGVuIHlvdSB3b27igJl0IGhhdmUg
YW55IGRlcGVuZGVuY2llcy4KPiA+Cj4gVGhhbmtzIGZvciB0aGUgaW5mbywgdGhhdCBtYWtlcyBz
ZW5zZS4KPgo+ID4gSWYgeW91IGFyZSB3cml0aW5nIGEgbmV3IG1vZHVsZSwgbWFrZSBzdXJlIGl0
4oCZcyBzcGVjaWZpZWQgaW4gTWFrZWZpbGUuY29yZS5kZWYgYW5kIHlvdeKAmXZlIHJlZ2VuZXJh
dGVkIHRoZSBuZWNlc3NhcnkgZmlsZXMuIChGcm9tIG1lbW9yeSBJIHVzZWQgdG8gbmVlZCBhIGZ1
bGwgYm9vdHN0cmFwIHRvIGdldCBjaGFuZ2VzIHRvIHBlcmNvbGF0ZSB0aHJvdWdoLikKPiA+Cj4g
PiBLaW5kIHJlZ2FyZHMsCj4gPiBEYW5pZWwKPgo+IFRoZXJlIGlzIHRoZSBwcm9ibGVtIHdpdGgg
dGhlIG5ldyBibGkgbW9kdWxlLCB0aGF0IGl0IHJlcXVpcmVzIHRoZQo+IHBhcnRfZ3B0IG1vZHVs
ZSB0byBiZSBsb2FkZWQgYmVmb3JlaGFuZCwgYnV0IHRoZSBtb2R1bGUgZGVwZW5kZW5jeSBsaXN0
Cj4gZm9yIGJsaSBpcyBlbXBsdHkgKHNlZSBtb2RkZXAubHN0KS4KPgo+IFRoZSBwYXJ0X2dwdCBt
b2R1bGUgb25seSBleHBvcnRzIG9uZSBmdW5jdGlvbiwKPiBncnViX2dwdF9wYXJ0aXRpb25fbWFw
X2l0ZXJhdGUoKS4gVGhpcyBpcyBub3QgdXNlZCBpbiB0aGUgYmxpIG1vZHVsZS4KPiBIb3dldmVy
LCBpZiBwYXJ0X2dwdCBpcyBub3QgbG9hZGVkIGdydWIgZG9lcyBub3Qga25vdyBob3cgdG8gd29y
ayB3aXRoCj4gZ3B0IGZvcm1hdHRlZCBkaXNrcyBhbmQgdGhlc2UgYXJlIG5vdCB2aXNpYmxlLgo+
IFRoZSBibGkgbW9kdWxlIHRoZW4gY2FuJ3QgdXNlIGdydWJfZGV2aWNlX29wZW4oKSwgZ3J1Yl9k
aXNrX29wZW4oKSwgZXRjLgo+IHRvIGdldCB0aGUgcGFydGl0aW9uIFVVSUQgb2YgdGhlIEVTUC4K
Pgo+IEFkZGluZyB0aGlzIGR1bW15IGNhbGwgdG8gYmxpLmMgY2F1c2VzIHBhcnRfZ3B0IHRvIGFw
cGVhciBhcyBhCj4gZGVwZW5kZW5jeToKPiAgICh2b2lkKSBncnViX2dwdF9wYXJ0aXRpb25fbWFw
X2l0ZXJhdGUgKE5VTEwsIE5VTEwsIE5VTEwpOwo+Cj4gVGhhbmtzLCBJIHVuZGVyc3RhbmQgdGhl
IHByb2JsZW0gbm93LgoKSSBjaGF0dGVkIHdpdGggVmxhZGltaXIgYW5kIGhlIHN1Z2dlc3RlZCB0
aGlzOgoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZW5tb2RkZXAuYXdrIGIvZ3J1Yi1jb3JlL2dl
bm1vZGRlcC5hd2sKaW5kZXggMjQ3NDM2MzkyLi43MTY3MzJhOTEgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9nZW5tb2RkZXAuYXdrCisrKyBiL2dydWItY29yZS9nZW5tb2RkZXAuYXdrCkBAIC01MSw2
ICs1MSw5IEBAIEVORCB7CiAgICAgZm9yIChkZXBtb2QgaW4gdW5pcW1vZHMpIHsKICAgICAgIGRl
bGV0ZSB1bmlxbW9kc1tkZXBtb2RdOwogICAgIH0KKyAgICBpZiAobW9kID09ICJibGkiKSB7Cisg
ICAgICB1bmlxbW9kc1sicGFydF9ncHQiXSA9IDE7CisgICAgfQogICAgIGZvciAoaSBpbiBkZXBt
b2RzKSB7CiAgICAgICBkZXBtb2QgPSBkZXBtb2RzW2ldOwogICAgICAgIyBJZ25vcmUga2VybmVs
LCBhcyBhbHdheXMgbG9hZGVkLgoKSSB0aGluayBpdCBtYWtlcyBzZW5zZS4gVGhvdWdoIEkgd291
bGQgZ28gYSBiaXQgZnVydGhlciBhbmQgY3JlYXRlCmEgaGFzaCBvZiBhcnJheXMgd2hpY2ggd291
bGQgY29udGFpbiBleHRyYSBkZXBlbmRlbmNpZXMgZm9yIG1vZHVsZXMuCklmIHlvdSBhcmUgT0sg
d2l0aCB0aGlzIGlkZWEgcGxlYXNlIGNyZWF0ZSBhIHBhdGNoIGZvciBibGkgbW9kdWxlCmFuZCBw
b3N0IGl0IG9uIHRoZSBncnViLWRldmVsLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
