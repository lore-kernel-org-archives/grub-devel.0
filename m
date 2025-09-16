Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7300CAC599
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 13:49:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyW3V-00087M-PD; Tue, 16 Sep 2025 09:49:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tzimmermann@suse.de>)
 id 1uyUE4-0003wR-Od
 for grub-devel@gnu.org; Tue, 16 Sep 2025 07:52:03 -0400
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tzimmermann@suse.de>)
 id 1uyUE1-0004XN-RE
 for grub-devel@gnu.org; Tue, 16 Sep 2025 07:52:00 -0400
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id E2AE01F7E7;
 Tue, 16 Sep 2025 11:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1758023511; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=wwNuNYwnbfJEkpSP6CaiSU79MR7Br0RLNh9Dpy18aKw=;
 b=ymft7SJqqsPRlZEWW+jQKjcmRoqREf9Qev6tnogPbmFD7Tk052qsMRzkHYmsPlvzaBWIds
 maegHzRI2+tasLbW2fd1+jZRKra4cApDk9ugYd6m/OYCUzrjXffjgRN+QvrS+pgz8TNfTH
 MZUrBk5BLvlXPFjhGaLWGsmlP5hJERQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1758023511;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=wwNuNYwnbfJEkpSP6CaiSU79MR7Br0RLNh9Dpy18aKw=;
 b=duAgDO7KB6e2X/sPrz35oXYhnFFW2aujAToI2PCT+G0YhN/dN/W/+3OXfWBqy4Mvads5XA
 wTwZlsO5k3cwgjDw==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b="kR/iUHc6";
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=eLtQ+n3C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1758023510; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=wwNuNYwnbfJEkpSP6CaiSU79MR7Br0RLNh9Dpy18aKw=;
 b=kR/iUHc6OoqXDqXAYO213Zo4i0g/Agp9+YG/UCtZCtKb/JXwWHyGSArH9WiD5QglxYmHPd
 IhsoVqMRjTU//88pYv+d83RucaoyL2qYinzdo/6y7MfiAsz7qw6qkaEJ8/acGesgyusebT
 ViJ4SHwR1uhJdX3zV31Re+Je3lOCMtU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1758023510;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=wwNuNYwnbfJEkpSP6CaiSU79MR7Br0RLNh9Dpy18aKw=;
 b=eLtQ+n3C21uIBnXWXD43pAE+ytUz000R1l/f6lzMlIbc6YnjGtyNOBztv6STmEsZmTyLyo
 8Cn0zqhy9BIl42Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BDA7C139CB;
 Tue, 16 Sep 2025 11:51:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id jddsLFZPyWhUbAAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Tue, 16 Sep 2025 11:51:50 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: grub-devel@gnu.org
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH] loader/i386/linux: Transfer EDID information to kernel
Date: Tue, 16 Sep 2025 13:48:45 +0200
Message-ID: <20250916114900.266846-1-tzimmermann@suse.de>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
X-Rspamd-Queue-Id: E2AE01F7E7
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-3.01 / 50.00]; BAYES_HAM(-3.00)[99.99%];
 MID_CONTAINS_FROM(1.00)[]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; ARC_NA(0.00)[]; RCPT_COUNT_TWO(0.00)[2];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 MIME_TRACE(0.00)[0:+]; FUZZY_RATELIMITED(0.00)[rspamd.com];
 TO_DN_SOME(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 FROM_HAS_DN(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCVD_TLS_ALL(0.00)[]; DKIM_TRACE(0.00)[suse.de:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim, suse.de:mid, suse.de:email,
 imap1.dmz-prg2.suse.org:rdns, imap1.dmz-prg2.suse.org:helo]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:2;
 envelope-from=tzimmermann@suse.de; helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 16 Sep 2025 09:49:11 -0400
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
RElEIGluZm9ybWF0aW9uIGZvciBiYXNpYyBkaXNwbGF5IG91dHB1dC4KClNpZ25lZC1vZmYtYnk6
IFRob21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPgotLS0KIGdydWItY29yZS9s
b2FkZXIvaTM4Ni9saW51eC5jIHwgMTYgKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL3ZpZGVv
L3ZpZGVvLmMgICAgICAgfCAyMSArKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi92
aWRlby5oICAgICAgICAgIHwgIDIgKysKIDMgZmlsZXMgY2hhbmdlZCwgMzkgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jIGIvZ3J1Yi1jb3Jl
L2xvYWRlci9pMzg2L2xpbnV4LmMKaW5kZXggMTI3MzFmZWIyLi5hZmM4Njk5YmYgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIv
aTM4Ni9saW51eC5jCkBAIC0yMzQsNiArMjM0LDcgQEAgZ3J1Yl9lODIwX2FkZF9yZWdpb24gKHN0
cnVjdCBncnViX2Jvb3RfZTgyMF9lbnRyeSAqZTgyMF9lbnRyeSwgaW50ICplODIwX251bSwKIHN0
YXRpYyBncnViX2Vycl90CiBncnViX2xpbnV4X3NldHVwX3ZpZGVvIChzdHJ1Y3QgbGludXhfa2Vy
bmVsX3BhcmFtcyAqcGFyYW1zKQogeworICBzdHJ1Y3QgZ3J1Yl92aWRlb19lZGlkX2luZm8gZWRp
ZF9pbmZvOwogICBzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gbW9kZV9pbmZvOwogICB2b2lk
ICpmcmFtZWJ1ZmZlcjsKICAgZ3J1Yl9lcnJfdCBlcnI7CkBAIC0yNDUsNiArMjQ2LDE5IEBAIGdy
dWJfbGludXhfc2V0dXBfdmlkZW8gKHN0cnVjdCBsaW51eF9rZXJuZWxfcGFyYW1zICpwYXJhbXMp
CiAgIGlmIChkcml2ZXJfaWQgPT0gR1JVQl9WSURFT19EUklWRVJfTk9ORSkKICAgICByZXR1cm4g
MTsKIAorICBlcnIgPSBncnViX3ZpZGVvX2dldF9lZGlkICgmZWRpZF9pbmZvKTsKKyAgaWYgKGVy
cikKKyAgICBncnViX21lbXNldCAoJmVkaWRfaW5mbywgMCwgc2l6ZW9mIChlZGlkX2luZm8pKTsK
KworICAvKgorICAgKiBXZSBjYW5ub3QgdHJhbnNmZXIgYW55IGV4dGVuc2lvbnMuIFRoZXJlZm9y
ZSBjbGVhcgorICAgKiB0aGUgZXh0ZW5zaW9uIGZsYWcgZnJvbSB0aGUgY2hlY2tzdW0gYW5kIHNl
dCB0aGUKKyAgICogZmllbGQgdG8gemVyby4gQWRkaW5nIHRoZSBleHRlbnNpb24gZmxhZyB0byB0
aGUKKyAgICogY2hlY2tzdW0gZG9lcyB0aGUgdHJpY2suCisgICAqLworICBlZGlkX2luZm8uY2hl
Y2tzdW0gKz0gZWRpZF9pbmZvLmV4dGVuc2lvbl9mbGFnOworICBlZGlkX2luZm8uZXh0ZW5zaW9u
X2ZsYWcgPSAwOworCiAgIGVyciA9IGdydWJfdmlkZW9fZ2V0X2luZm9fYW5kX2ZpbmkgKCZtb2Rl
X2luZm8sICZmcmFtZWJ1ZmZlcik7CiAKICAgaWYgKGVycikKQEAgLTMzOCw2ICszNTIsOCBAQCBn
cnViX2xpbnV4X3NldHVwX3ZpZGVvIChzdHJ1Y3QgbGludXhfa2VybmVsX3BhcmFtcyAqcGFyYW1z
KQogICAgIH0KICNlbmRpZgogCisgIGdydWJfbWVtY3B5IChwYXJhbXMtPmVkaWRfaW5mbywgJmVk
aWRfaW5mbywgc2l6ZW9mIChwYXJhbXMtPmVkaWRfaW5mbykpOworCiAgIHJldHVybiBHUlVCX0VS
Ul9OT05FOwogfQogCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvdmlkZW8vdmlkZW8uYyBiL2dydWIt
Y29yZS92aWRlby92aWRlby5jCmluZGV4IDg5MzdkYTc0NS4uYjkyYjcwMzZkIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvdmlkZW8vdmlkZW8uYworKysgYi9ncnViLWNvcmUvdmlkZW8vdmlkZW8uYwpA
QCAtODksNiArODksMjcgQEAgZ3J1Yl92aWRlb19nZXRfaW5mb19hbmRfZmluaSAoc3RydWN0IGdy
dWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8sCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwog
fQogCisvKiBHZXQgaW5mb3JtYXRpb24gYWJvdXQgY29ubmVjdGVkIGRpc3BsYXkuICAqLworZ3J1
Yl9lcnJfdAorZ3J1Yl92aWRlb19nZXRfZWRpZCAoc3RydWN0IGdydWJfdmlkZW9fZWRpZF9pbmZv
ICplZGlkX2luZm8pCit7CisgIGdydWJfZXJyX3QgZXJyOworCisgIGlmICghIGdydWJfdmlkZW9f
YWRhcHRlcl9hY3RpdmUpCisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJ
Q0UsICJubyB2aWRlbyBtb2RlIGFjdGl2YXRlZCIpOworCisgIGlmIChncnViX3ZpZGVvX2FkYXB0
ZXJfYWN0aXZlLT5nZXRfZWRpZCkKKyAgICB7CisgICAgICBlcnIgPSBncnViX3ZpZGVvX2FkYXB0
ZXJfYWN0aXZlLT5nZXRfZWRpZCAoZWRpZF9pbmZvKTsKKyAgICAgIGlmIChlcnIpCisJcmV0dXJu
IGVycjsKKyAgICB9CisgIGVsc2UKKyAgICBncnViX21lbXNldCAoZWRpZF9pbmZvLCAwLCBzaXpl
b2YgKCplZGlkX2luZm8pKTsKKworICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKK30KKwogLyogRGV0
ZXJtaW5lIG9wdGltaXplZCBibGl0dGluZyBmb3JtYXRpb24gZm9yIHNwZWNpZmllZCB2aWRlbyBt
b2RlIGluZm8uICAqLwogZW51bSBncnViX3ZpZGVvX2JsaXRfZm9ybWF0CiBncnViX3ZpZGVvX2dl
dF9ibGl0X2Zvcm1hdCAoc3RydWN0IGdydWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8pCmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdmlkZW8uaCBiL2luY2x1ZGUvZ3J1Yi92aWRlby5oCmlu
ZGV4IDlkYWMwZjM3OS4uNzYxZWU5OTRhIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvdmlkZW8u
aAorKysgYi9pbmNsdWRlL2dydWIvdmlkZW8uaApAQCAtNDQ1LDYgKzQ0NSw4IEBAIGdydWJfZXJy
X3QgRVhQT1JUX0ZVTkMgKGdydWJfdmlkZW9fZ2V0X2luZm8pIChzdHJ1Y3QgZ3J1Yl92aWRlb19t
b2RlX2luZm8gKm1vZGVfCiBncnViX2Vycl90IEVYUE9SVF9GVU5DIChncnViX3ZpZGVvX2dldF9p
bmZvX2FuZF9maW5pKSAoc3RydWN0IGdydWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8sCiAJ
CQkJCSB2b2lkICoqZnJhbWVidWZmZXIpOwogCitncnViX2Vycl90IEVYUE9SVF9GVU5DIChncnVi
X3ZpZGVvX2dldF9lZGlkKSAoc3RydWN0IGdydWJfdmlkZW9fZWRpZF9pbmZvICplZGlkX2luZm8p
OworCiBlbnVtIGdydWJfdmlkZW9fYmxpdF9mb3JtYXQgRVhQT1JUX0ZVTkMoZ3J1Yl92aWRlb19n
ZXRfYmxpdF9mb3JtYXQpIChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gKm1vZGVfaW5mbyk7
CiAKIGdydWJfZXJyX3QgZ3J1Yl92aWRlb19zZXRfcGFsZXR0ZSAodW5zaWduZWQgaW50IHN0YXJ0
LCB1bnNpZ25lZCBpbnQgY291bnQsCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
