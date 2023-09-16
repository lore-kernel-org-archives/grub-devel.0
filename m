Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AE740C2BA12
	for <grub-devel@archiver.kernel.org>; Sat, 16 Sep 2023 20:27:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qhbsH-0000UD-7P; Sat, 16 Sep 2023 16:26:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qhbsE-0000U3-PP
 for grub-devel@gnu.org; Sat, 16 Sep 2023 16:26:38 -0400
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qhbsC-0002bU-FM
 for grub-devel@gnu.org; Sat, 16 Sep 2023 16:26:38 -0400
Received: from feynman.vault24.org (unknown [76.20.183.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id 3575060EE
 for <grub-devel@gnu.org>; Sat, 16 Sep 2023 16:26:34 -0400 (EDT)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id 5272D302DCAB; Sat, 16 Sep 2023 16:26:33 -0400 (EDT)
Date: Sat, 16 Sep 2023 16:26:33 -0400
From: Jon DeVree <nuxi@vault24.org>
To: grub-devel@gnu.org
Subject: Re: [PATCH v2] Fix XFS directory extent parsing
Message-ID: <ZQYPeSlVZZgeL86A@feynman.vault24.org>
Mail-Followup-To: grub-devel@gnu.org
References: <20230915215121.53937-1-nuxi@vault24.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230915215121.53937-1-nuxi@vault24.org>
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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

SSdtIGFib3V0IHRvIGhlYWQgb3V0IGNhbXBpbmcgZm9yIGEgZmV3IGRheXMgc28gSSBkb24ndCBo
YXZlIHRpbWUgdG8KbG9vayBpbnRvIHRoaXMgYnV0IEkgdGhpbmsgSSBmb3VuZCBhbm90aGVyIGJ1
ZyBpbiB0aGUgb3JpZ2luYWwgZnV6emVyCnBhdGNoLiBTZWUgYmVsb3cuCgpPbiBGcmksIFNlcCAx
NSwgMjAyMyBhdCAxNzo1MToyMSAtMDQwMCwgSm9uIERlVnJlZSB3cm90ZToKPiBAQCAtOTE3LDcg
KzkzNSw3IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAo+
ICAJCSAgfQo+ICAKPiAgCQlmaWxlbmFtZSA9IChjaGFyICopKGRpcmVudHJ5ICsgMSk7Cj4gLQkJ
aWYgKGZpbGVuYW1lICsgZGlyZW50cnktPmxlbiAtIDEgPiAoY2hhciAqKSB0YWlsKQo+ICsJCWlm
IChmaWxlbmFtZSArIGRpcmVudHJ5LT5sZW4gLSAxID4gKGNoYXIgKikgZW5kKQo+ICAJCSAgcmV0
dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImludmFsaWQgWEZTIGRpcmVjdG9yeSBl
bnRyeSIpOwo+ICAKPiAgCQkvKiBUaGUgYnl0ZSBhZnRlciB0aGUgZmlsZW5hbWUgaXMgZm9yIHRo
ZSBmaWxldHlwZSwgcGFkZGluZywgb3IKClRoZSAtMSBpbiB0aGF0IGlmIHN0YXRlbWVudCBpcyBw
cm9iYWJseSBzdXBwb3NlZCB0byBiZSBhICsxLiBUaGUgLTEKbWlnaHQgaGF2ZSBiZWVuIGVub3Vn
aCB0byBtYWtlIHRoZSBmdXp6ZXIgaGFwcHksIGJ1dCBhIGZldyBsaW5lcyBsYXRlcgpvdXRzaWRl
IG9mIHRoZSBkaWZmIGNvbnRleHQgaXM6CgogICAgZmlsZW5hbWVbZGlyZW50cnktPmxlbl0gPSAn
XDAnOwoKU28gSSdtIHByZXR0eSBzdXJlIHRoZSBib3VuZHMgY2hlY2sgc2hvdWxkIGJlICJmaWxl
bmFtZSArIGxlbiArIDEiCnJhdGhlciB0aGFuICJmaWxlbmFtZSArIGxlbiAtIDEiLiBUaGUgaW5j
b3JyZWN0IGJvdW5kcyBjaGVjayBpcyBoYXJtbGVzcwphcyBsb25nIGFzIHRoZSBmaWxlc3lzdGVt
IGlzIHZhbGlkIHRob3VnaC4gSSBkb24ndCBoYXZlIHJlYWR5IGFjY2VzcyB0bwphbnkgdG9vbHMg
dGhhdCB3b3VsZCBsZXQgbWUgY3JlYXRlIGEgY29ycnVwdGVkIGZpbGVzeXN0ZW0gdG8gdGVzdCB0
aGlzLgoKCgotLSAKSm9uCkRvZ2UgV3JhbmdsZXIKWCg3KTogQSBwcm9ncmFtIGZvciBtYW5hZ2lu
ZyB0ZXJtaW5hbCB3aW5kb3dzLiBTZWUgYWxzbyBzY3JlZW4oMSkgYW5kIHRtdXgoMSkuCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
