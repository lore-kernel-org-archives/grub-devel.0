Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37C83CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 12:50:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4Ijt-0004ew-MH; Thu, 02 Oct 2025 08:48:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tzimmermann@suse.de>)
 id 1v4Ijp-0004b2-D9
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:48:50 -0400
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tzimmermann@suse.de>)
 id 1v4Ijg-0002jx-Ha
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:48:49 -0400
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 2606C22423;
 Thu,  2 Oct 2025 12:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1759409308; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=PiNkO8sTGVFwdFSwwyqpjZMj0KKQESowSxCLjGLziQc=;
 b=Yl1UccwhuMZiCFY+UXOPEEZz/24Lf37mbQpvwTFxc43bh4pNWwgvt95Gktk7yxXaTdaUhc
 fbzTh+shvkJHgPaZdBbARXWzVfpRAvByvqGNSGlt4miKNXDwH4h0zKa4t0j+R89OXcnYCR
 SOE80Bj4PZHUPufsq6HYOPio+IcR9Hc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1759409308;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=PiNkO8sTGVFwdFSwwyqpjZMj0KKQESowSxCLjGLziQc=;
 b=5WerEUN36mklNv3LZolO6jEjo5NWOu5+rPwMC8Bm1669RkuuM2SWsub28OVVbE8Xr7XCjP
 meO/YZ5RuO6N3QBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1759409307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=PiNkO8sTGVFwdFSwwyqpjZMj0KKQESowSxCLjGLziQc=;
 b=fppkOrz+kZYwUZHb18zTlxBRx59Yfc8DNhf2crHYVpoLEEathJT2yl21jL1veJGUMRKX6d
 iHNt7cIZozRAnbONnZ/t7RN+ZKa+AWpnbfGGWdHke13dP+19cUTTL5HPYimC+3+JVDCAkR
 HPb7fVQHL76E+tAG5lyrmrMCZ+HPDTI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1759409307;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=PiNkO8sTGVFwdFSwwyqpjZMj0KKQESowSxCLjGLziQc=;
 b=9De46nivInJ2rd5xrBwO2yo8jmQkHZwmy6EzQw2x7OW0G3JcCqp88fIWWKjH0yf/Usc4dH
 CbBKlDjMslBPLfBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EF74013990;
 Thu,  2 Oct 2025 12:48:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id lbdBOZp03mh9LgAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Thu, 02 Oct 2025 12:48:26 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: grub-devel@gnu.org
Cc: Thomas Zimmermann <tzimmermann@suse.de>,
 Daniel Kiper <daniel.kiper@oracle.com>, Michael Chang <mchang@suse.com>,
 Neal Gompa <ngompa13@gmail.com>
Subject: [PATCH v2] loader/i386/linux: Transfer EDID information to kernel
Date: Thu,  2 Oct 2025 14:44:01 +0200
Message-ID: <20251002124539.46131-1-tzimmermann@suse.de>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
X-Spamd-Result: default: False [-2.80 / 50.00]; BAYES_HAM(-3.00)[99.99%];
 MID_CONTAINS_FROM(1.00)[]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_MISSING_CHARSET(0.50)[]; NEURAL_HAM_SHORT(-0.20)[-1.000];
 MIME_GOOD(-0.10)[text/plain]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 ARC_NA(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 FUZZY_RATELIMITED(0.00)[rspamd.com];
 FREEMAIL_CC(0.00)[suse.de,oracle.com,suse.com,gmail.com];
 RCVD_TLS_ALL(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_FIVE(0.00)[5];
 RCVD_COUNT_TWO(0.00)[2]; RCVD_VIA_SMTP_AUTH(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[oracle.com:email,imap1.dmz-prg2.suse.org:helo,suse.de:mid,suse.de:email];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=tzimmermann@suse.de; helo=smtp-out1.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

VGhlIExpbnV4IGtlcm5lbCdzIHN0cnVjdCBib290cGFyYW1zIHByb3ZpZGVzIGEgZmllbGQgYXQg
b2Zmc2V0IDB4MTQwCmZvciBzdG9yaW5nIGFuIEVESUQgaGVhZGVyLiBDb3B5IHRoZSB2aWRlbyBh
ZGFwdGVyJ3MgZGF0YSB0byB0aGUgZmllbGQuCgpUaGUgZWRpZF9pbmZvIGZpZWxkIHdhcyBhZGRl
ZCBpbiAyMDAzIChzZWUgIltGQkRFVl0gRURJRCBzdXBwb3J0IGZyb20KT3BlbkZpcm13YXJlIG9u
IFBQQyBwbGF0b2Zvcm1zIGFuZCBmcm9tIHRoZSBCSU9TIG9uIGludGVsIHBsYXRmb3Jtcy4iKSwK
YnV0IG9ubHkgZ290IHVzZWFibGUgaW4gMjAwNCAoc2VlICJbUEFUQ0hdIEZpeCBFRElEX0lORk8g
aW4gemVyby1wYWdlIikuClRoZSBib290IHByb3RvY29sIHdhcyBhdCB2ZXJzaW9uIDIuMDMgYXQg
dGhhdCB0aW1lLgoKVGhlIGZpZWxkIHdhcyBuZXZlciB1c2VkIG11Y2gsIGJ1dCB3aXRoIHRoZSBy
ZWNlbnQgYWRkaXRpb24gb2YgdGhlIGVmaWRybQphbmQgdmVzYWRybSBkcml2ZXJzIHRvIHRoZSBr
ZXJuZWwsIGl0IGJlY29tZXMgbXVjaCBtb3JlIHVzZWZ1bC4gQXMgd2l0aAp0aGUgaW5pdGlhbCBz
Y3JlZW4gc2V0dXAsIHRoZXNlIGRyaXZlcnMgY2FuIG1ha2UgdXNlIG9mIHRoZSBwcm92aWRlZApF
RElEIGluZm9ybWF0aW9uIGZvciBiYXNpYyBkaXNwbGF5IG91dHB1dC4KCnYyOgotIGZpeCBjb2Rp
bmcgc3R5bGUgKERhbmllbCkKClNpZ25lZC1vZmYtYnk6IFRob21hcyBaaW1tZXJtYW5uIDx0emlt
bWVybWFubkBzdXNlLmRlPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KUmV2aWV3ZWQtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4K
UmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KLS0tCiBncnViLWNv
cmUvbG9hZGVyL2kzODYvbGludXguYyB8IDE2ICsrKysrKysrKysrKysrKysKIGdydWItY29yZS92
aWRlby92aWRlby5jICAgICAgIHwgMjEgKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dy
dWIvdmlkZW8uaCAgICAgICAgICB8ICAyICsrCiAzIGZpbGVzIGNoYW5nZWQsIDM5IGluc2VydGlv
bnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYyBiL2dydWIt
Y29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCmluZGV4IDEyNzMxZmViMi4uZDZlMjkxYjJjIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYworKysgYi9ncnViLWNvcmUvbG9h
ZGVyL2kzODYvbGludXguYwpAQCAtMjM0LDYgKzIzNCw3IEBAIGdydWJfZTgyMF9hZGRfcmVnaW9u
IChzdHJ1Y3QgZ3J1Yl9ib290X2U4MjBfZW50cnkgKmU4MjBfZW50cnksIGludCAqZTgyMF9udW0s
CiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9saW51eF9zZXR1cF92aWRlbyAoc3RydWN0IGxpbnV4
X2tlcm5lbF9wYXJhbXMgKnBhcmFtcykKIHsKKyAgc3RydWN0IGdydWJfdmlkZW9fZWRpZF9pbmZv
IGVkaWRfaW5mbzsKICAgc3RydWN0IGdydWJfdmlkZW9fbW9kZV9pbmZvIG1vZGVfaW5mbzsKICAg
dm9pZCAqZnJhbWVidWZmZXI7CiAgIGdydWJfZXJyX3QgZXJyOwpAQCAtMjQ1LDYgKzI0NiwxOSBA
QCBncnViX2xpbnV4X3NldHVwX3ZpZGVvIChzdHJ1Y3QgbGludXhfa2VybmVsX3BhcmFtcyAqcGFy
YW1zKQogICBpZiAoZHJpdmVyX2lkID09IEdSVUJfVklERU9fRFJJVkVSX05PTkUpCiAgICAgcmV0
dXJuIDE7CiAKKyAgZXJyID0gZ3J1Yl92aWRlb19nZXRfZWRpZCAoJmVkaWRfaW5mbyk7CisgIGlm
IChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICBncnViX21lbXNldCAoJmVkaWRfaW5mbywgMCwg
c2l6ZW9mIChlZGlkX2luZm8pKTsKKworICAvKgorICAgKiBXZSBjYW5ub3QgdHJhbnNmZXIgYW55
IGV4dGVuc2lvbnMuIFRoZXJlZm9yZSBjbGVhcgorICAgKiB0aGUgZXh0ZW5zaW9uIGZsYWcgZnJv
bSB0aGUgY2hlY2tzdW0gYW5kIHNldCB0aGUKKyAgICogZmllbGQgdG8gemVyby4gQWRkaW5nIHRo
ZSBleHRlbnNpb24gZmxhZyB0byB0aGUKKyAgICogY2hlY2tzdW0gZG9lcyB0aGUgdHJpY2suCisg
ICAqLworICBlZGlkX2luZm8uY2hlY2tzdW0gKz0gZWRpZF9pbmZvLmV4dGVuc2lvbl9mbGFnOwor
ICBlZGlkX2luZm8uZXh0ZW5zaW9uX2ZsYWcgPSAwOworCiAgIGVyciA9IGdydWJfdmlkZW9fZ2V0
X2luZm9fYW5kX2ZpbmkgKCZtb2RlX2luZm8sICZmcmFtZWJ1ZmZlcik7CiAKICAgaWYgKGVycikK
QEAgLTMzOCw2ICszNTIsOCBAQCBncnViX2xpbnV4X3NldHVwX3ZpZGVvIChzdHJ1Y3QgbGludXhf
a2VybmVsX3BhcmFtcyAqcGFyYW1zKQogICAgIH0KICNlbmRpZgogCisgIGdydWJfbWVtY3B5IChw
YXJhbXMtPmVkaWRfaW5mbywgJmVkaWRfaW5mbywgc2l6ZW9mIChwYXJhbXMtPmVkaWRfaW5mbykp
OworCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQogCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
dmlkZW8vdmlkZW8uYyBiL2dydWItY29yZS92aWRlby92aWRlby5jCmluZGV4IDg5MzdkYTc0NS4u
Y2UxZWEwMjg4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvdmlkZW8vdmlkZW8uYworKysgYi9ncnVi
LWNvcmUvdmlkZW8vdmlkZW8uYwpAQCAtODksNiArODksMjcgQEAgZ3J1Yl92aWRlb19nZXRfaW5m
b19hbmRfZmluaSAoc3RydWN0IGdydWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8sCiAgIHJl
dHVybiBHUlVCX0VSUl9OT05FOwogfQogCisvKiBHZXQgaW5mb3JtYXRpb24gYWJvdXQgY29ubmVj
dGVkIGRpc3BsYXkuICAqLworZ3J1Yl9lcnJfdAorZ3J1Yl92aWRlb19nZXRfZWRpZCAoc3RydWN0
IGdydWJfdmlkZW9fZWRpZF9pbmZvICplZGlkX2luZm8pCit7CisgIGdydWJfZXJyX3QgZXJyOwor
CisgIGlmIChncnViX3ZpZGVvX2FkYXB0ZXJfYWN0aXZlID09IE5VTEwpCisgICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsICJubyB2aWRlbyBtb2RlIGFjdGl2YXRlZCIp
OworCisgIGlmIChncnViX3ZpZGVvX2FkYXB0ZXJfYWN0aXZlLT5nZXRfZWRpZCAhPSBOVUxMKQor
ICAgIHsKKyAgICAgIGVyciA9IGdydWJfdmlkZW9fYWRhcHRlcl9hY3RpdmUtPmdldF9lZGlkIChl
ZGlkX2luZm8pOworICAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQorCXJldHVybiBlcnI7
CisgICAgfQorICBlbHNlCisgICAgZ3J1Yl9tZW1zZXQgKGVkaWRfaW5mbywgMCwgc2l6ZW9mICgq
ZWRpZF9pbmZvKSk7CisKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9CisKIC8qIERldGVybWlu
ZSBvcHRpbWl6ZWQgYmxpdHRpbmcgZm9ybWF0aW9uIGZvciBzcGVjaWZpZWQgdmlkZW8gbW9kZSBp
bmZvLiAgKi8KIGVudW0gZ3J1Yl92aWRlb19ibGl0X2Zvcm1hdAogZ3J1Yl92aWRlb19nZXRfYmxp
dF9mb3JtYXQgKHN0cnVjdCBncnViX3ZpZGVvX21vZGVfaW5mbyAqbW9kZV9pbmZvKQpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL3ZpZGVvLmggYi9pbmNsdWRlL2dydWIvdmlkZW8uaAppbmRleCA5
ZGFjMGYzNzkuLjc2MWVlOTk0YSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3ZpZGVvLmgKKysr
IGIvaW5jbHVkZS9ncnViL3ZpZGVvLmgKQEAgLTQ0NSw2ICs0NDUsOCBAQCBncnViX2Vycl90IEVY
UE9SVF9GVU5DIChncnViX3ZpZGVvX2dldF9pbmZvKSAoc3RydWN0IGdydWJfdmlkZW9fbW9kZV9p
bmZvICptb2RlXwogZ3J1Yl9lcnJfdCBFWFBPUlRfRlVOQyAoZ3J1Yl92aWRlb19nZXRfaW5mb19h
bmRfZmluaSkgKHN0cnVjdCBncnViX3ZpZGVvX21vZGVfaW5mbyAqbW9kZV9pbmZvLAogCQkJCQkg
dm9pZCAqKmZyYW1lYnVmZmVyKTsKIAorZ3J1Yl9lcnJfdCBFWFBPUlRfRlVOQyAoZ3J1Yl92aWRl
b19nZXRfZWRpZCkgKHN0cnVjdCBncnViX3ZpZGVvX2VkaWRfaW5mbyAqZWRpZF9pbmZvKTsKKwog
ZW51bSBncnViX3ZpZGVvX2JsaXRfZm9ybWF0IEVYUE9SVF9GVU5DKGdydWJfdmlkZW9fZ2V0X2Js
aXRfZm9ybWF0KSAoc3RydWN0IGdydWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8pOwogCiBn
cnViX2Vycl90IGdydWJfdmlkZW9fc2V0X3BhbGV0dGUgKHVuc2lnbmVkIGludCBzdGFydCwgdW5z
aWduZWQgaW50IGNvdW50LAotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
