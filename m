Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA8A2C83F2F
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 18:06:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbm37-0006Gn-Gk; Thu, 31 Aug 2023 14:05:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbm36-0006Ge-Hd
 for grub-devel@gnu.org; Thu, 31 Aug 2023 14:05:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbm34-0001Fr-Dd
 for grub-devel@gnu.org; Thu, 31 Aug 2023 14:05:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46748 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2186057AbjHaSFj (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 31 Aug 2023 20:05:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 31 Aug 2023 20:05:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH] efi: Change grub_efi_boolean_t from char to enum
Message-ID: <20230831180537.f6y5hywifzcxcdhq@tomti.i.net-space.pl>
References: <20230814213840.1943084-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230814213840.1943084-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gTW9uLCBBdWcgMTQsIDIwMjMgYXQgMDQ6Mzg6NDBQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhpcyBhbGxvd3MgdXNpbmcgR1JVQl9FRklfVFJVRSBhbmQgR1JVQl9FRklfRkFM
U0Ugd2l0aCBwcm9wZXIgdHlwZSBhbmQKPiB2YWx1ZSBjaGVja2luZy4gVGhlIFVFRkkgMi4xMCBz
cGVjaWZpY2F0aW9uLCBpbiBzZWN0aW9uIDIuMy4xLCB0YWJsZSAyLjMsCj4gc2F5cyB0aGUgc2l6
ZSBvZiB0aGUgYm9vbGVhbiBpcyAxIGJ5dGUgYW5kIG1heSBvbmx5IGNvbnRhaW4gdGhlIHZhbHVl
cyAwIG9yCj4gMS4gSW4gb3JkZXIgdG8gaGF2ZSB0aGUgZW51bSBiZSAxLWJ5dGUgaW4gc2l6ZSBp
bnN0ZWFkIG9mIHRoZSBkZWZhdWx0Cj4gaW50LXNpemVkLCBhZGQgdGhlIHBhY2tlZCBhdHRyaWJ1
dGUgdG8gdGhlIGVudW0uCgpIbW1tLi4uIENvdWxkIHlvdSBwb2ludCBvdXQgdXMgYW4gb2ZmaWNp
YWwgZG9jIHNheWluZyAicGFja2VkIiBhdHRyaWJ1dGUKZG9lcyB0aGF0PwoKQW5kIEkgaG9wZSB5
b3UgdGVzdGVkIHRoYXQgY2hhbmdlIGJlY2F1c2Ugd2UgdXNlIGdydWJfZWZpX2Jvb2xlYW5fdCB0
eXBlCnF1aXRlIG9mdGVuLi4uCgo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZl
bG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gLS0tCj4gIGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgg
fCA4ICsrKysrKystCj4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZWZpL2FwaS5oIGIvaW5jbHVkZS9n
cnViL2VmaS9hcGkuaAo+IGluZGV4IDU5MzRkYjFjOTkyYi4uYmU3YzEyOGRmYjQyIDEwMDY0NAo+
IC0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKPiArKysgYi9pbmNsdWRlL2dydWIvZWZpL2Fw
aS5oCj4gQEAgLTU1Miw3ICs1NTIsMTMgQEAgZW51bSBncnViX2VmaV9yZXNldF90eXBlCj4gIHR5
cGVkZWYgZW51bSBncnViX2VmaV9yZXNldF90eXBlIGdydWJfZWZpX3Jlc2V0X3R5cGVfdDsKPgo+
ICAvKiBUeXBlcy4gICovCj4gLXR5cGVkZWYgY2hhciBncnViX2VmaV9ib29sZWFuX3Q7Cj4gK2Vu
dW0gR1JVQl9QQUNLRUQgZ3J1Yl9lZmlfYm9vbGVhbgo+ICsgIHsKPiArICAgIEdSVUJfRUZJX0ZB
TFNFLAoKSSB3b3VsZCBleHBsaWNpdGx5IGRvCgogIEdSVUJfRUZJX0ZBTFNFID0gMCwKCj4gKyAg
ICBHUlVCX0VGSV9UUlVFCj4gKyAgfTsKCkkgd291bGQgbW92ZSBHUlVCX1BBQ0tFRCBoZXJlIHRv
IGJlIGlubGluZSB3aXRoIGl0cyBvdGhlciB1c2VzLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
