Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F891C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:58:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQLr-0000zx-UO; Wed, 12 Jun 2024 11:57:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLq-0000ta-3u
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:30 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLl-0000Io-EB
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:29 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 1BDAE3F699
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718207844;
 bh=CConp/XsMvdEgm61+1r+9NKwfgnFLJpeCeyLCVHt+ak=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=rbKsyg0oK9kbbv+78WloqKArJfOsRyRpjSzOI5CfqSvaco1wZIoythmq4kx9qIR6u
 G25AvVzLJDPKKlLGFRsNTgOIyhM9cx4EJrlerggueEVkz5Hejo3fsIvviNS6McbInL
 mg+/yg1SS+ayTlthjX4gtOTIK6BKkFIljctFnDtVNIz3NS9la1t/OfyMHpJQOPFMjf
 ZOdJfyBzKwdJ13CLNjteGyOD2LRvhtBsSl4RsoeGG9ziNsVLAKMRViloSz8KeFoU0b
 oFIHfM4gsWUEzqF0Yi62KlG6A6UiRBpKkj7n+RQpYt1T4kHxNW9KWGM1nyfP2e/1fp
 W1sJ7lhmV0Uow==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-35f20e2f13dso24156f8f.1
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:57:24 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718207842; x=1718812642;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CConp/XsMvdEgm61+1r+9NKwfgnFLJpeCeyLCVHt+ak=;
 b=cppXVtIRtzBKhkxoiy1BH0Y6AABpeYo9RqTMsJUkhJfZ0zlnKlgdP5wZv9bU+QJhu7
 TakTmBGufYtY1MDawZSvqN2s8tqXP2z9VUpHN0LOhi8O+CvSHX5o0oGNYw4dj6av4YKP
 Pc/9ht76u3AsI2tOo36PaLWRmYi5dMwASQF3RsCMmUGeKs0dsc4N3P91OW6JVSC1njoh
 umm3Efoq9ZIqEAR0d7I7T3DD8zDEvhfqlHfsRebgm2BJC+VoqcXVoajQbbhrs05O2snw
 yR6XHXJ+MC5jNOT2ScVd9IG3X86SlosnIdFXpvJyxJ64KD8+rpEmMzqjY44g/1clJx4F
 hV9w==
X-Gm-Message-State: AOJu0YyE9CQ1cEJabL+Sj8uRthpV3lEkOjq0Dfi3qkcM8alZjXNwZk+B
 jVZhkNgsuJx7/mrZ8NvzHKedC0lBjYYIg0gODFqCCVCtnMoyOCPZO+Naei0eJiHZruztB/LenmV
 OhZKJc/tRd3t74OYEddHuxAgfA+DEGOiIAqcsUnoizOztvEQvoW8tCLl6/IjMU6l1T5pJBZM4
X-Received: by 2002:a5d:4392:0:b0:35f:cd7:5ba1 with SMTP id
 ffacd0b85a97d-35fe89252ecmr1578652f8f.60.1718207842314; 
 Wed, 12 Jun 2024 08:57:22 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFl6qDh/wyN/lRkK/YbSBdC90UvWfQ9VPo/xnyfRPVsqYvnWcXLpqyeylWUVowfpYaZTmXuMA==
X-Received: by 2002:a5d:4392:0:b0:35f:cd7:5ba1 with SMTP id
 ffacd0b85a97d-35fe89252ecmr1578638f8f.60.1718207842007; 
 Wed, 12 Jun 2024 08:57:22 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35f116540d5sm12640063f8f.15.2024.06.12.08.57.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:57:21 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4 10/10] efi: Disallow fallback to legacy Linux loader when
 shim says NX is required.
Date: Wed, 12 Jun 2024 16:57:13 +0100
Message-Id: <20240612155713.2195958-11-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240612155713.2195958-1-mate.kukri@canonical.com>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

U2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0K
IGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAgICAgfCAyOCArKysrKysrKysrKysrKysrKysrKysr
KysrKysrCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgMTIgKysrKysrKy0tLS0tCiBp
bmNsdWRlL2dydWIvZWZpL2FwaS5oICAgICAgIHwgIDIgKysKIGluY2x1ZGUvZ3J1Yi9lZmkvc2Iu
aCAgICAgICAgfCAgMiArKwogNCBmaWxlcyBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspLCA1IGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9zYi5jIGIvZ3J1Yi1j
b3JlL2tlcm4vZWZpL3NiLmMKaW5kZXggZDNkZTM5NTk5Li5hYmUwOGRiNmYgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9rZXJuL2VmaS9zYi5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCkBA
IC0yMjUsMyArMjI1LDMxIEBAIGdydWJfc2hpbV9sb2NrX3ZlcmlmaWVyX3NldHVwICh2b2lkKQog
ICBncnViX2Vudl9zZXQgKCJzaGltX2xvY2siLCAieSIpOwogICBncnViX2Vudl9leHBvcnQgKCJz
aGltX2xvY2siKTsKIH0KKworaW50CitncnViX2VmaV9jaGVja19ueF9yZXF1aXJlZCAodm9pZCkK
K3sKKyAgaW50IG54X3JlcXVpcmVkID0gMTsgLyogYXNzdW1lIHJlcXVpcmVkLCB1bmxlc3Mgd2Ug
Y2FuIHByb3ZlIG90aGVyd2lzZSAqLworICBncnViX2VmaV9zdGF0dXNfdCBzdGF0dXM7CisgIGdy
dWJfc2l6ZV90IG1va19wb2xpY3lfc3ogPSAwOworICBjaGFyICptb2tfcG9saWN5ID0gTlVMTDsK
KyAgZ3J1Yl91aW50MzJfdCBtb2tfcG9saWN5X2F0dHJzID0gMDsKKworICBzdGF0dXMgPSBncnVi
X2VmaV9nZXRfdmFyaWFibGVfd2l0aF9hdHRyaWJ1dGVzICgiTW9rUG9saWN5IiwKKwkJCQkJCSAg
JihncnViX2d1aWRfdCkgR1JVQl9FRklfU0hJTV9MT0NLX0dVSUQsCisJCQkJCQkgICZtb2tfcG9s
aWN5X3N6LAorCQkJCQkJICAodm9pZCAqKikmbW9rX3BvbGljeSwKKwkJCQkJCSAgJm1va19wb2xp
Y3lfYXR0cnMpOworICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NVQ0NFU1MgfHwKKyAgICAgIG1v
a19wb2xpY3lfc3ogIT0gMSB8fAorICAgICAgbW9rX3BvbGljeSA9PSBOVUxMIHx8CisgICAgICBt
b2tfcG9saWN5X2F0dHJzICE9IEdSVUJfRUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUykK
KyAgICBnb3RvIG91dDsKKworICBueF9yZXF1aXJlZCA9ICEhKG1va19wb2xpY3lbMF0gJiBHUlVC
X01PS19QT0xJQ1lfTlhfUkVRVUlSRUQpOworCisgb3V0OgorICBncnViX2ZyZWUgKG1va19wb2xp
Y3kpOworCisgIHJldHVybiBueF9yZXF1aXJlZDsKK30KZGlmZiAtLWdpdCBhL2dydWItY29yZS9s
b2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDk5
MzY1NTM2YS4uYzMwZGZmYjU4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51
eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTQ3MiwyMSArNDcyLDIz
IEBAIGdydWJfY21kX2xpbnV4IChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVu
dXNlZCkpLAogCiAgIGtlcm5lbF9zaXplID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUpOwogCi0gIGlm
IChncnViX2FyY2hfZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9IEdS
VUJfRVJSX05PTkUpCiAjaWYgIWRlZmluZWQoX19pMzg2X18pICYmICFkZWZpbmVkKF9feDg2XzY0
X18pCisgIGlmIChncnViX2FyY2hfZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAm
bGgpICE9IEdSVUJfRVJSX05PTkUpCiAgICAgZ290byBmYWlsOwogI2Vsc2UKLSAgICBnb3RvIGZh
bGxiYWNrOwotCi0gIGlmICghaW5pdHJkX3VzZV9sb2FkZmlsZTIpCisgIGlmIChncnViX2FyY2hf
ZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9IEdSVUJfRVJSX05PTkUg
fHwKKyAgICAgICFpbml0cmRfdXNlX2xvYWRmaWxlMikKICAgICB7CisgICAgICAvKiBXZSBjYW5u
b3QgdXNlIHRoZSBsZWdhY3kgbG9hZGVyIHdoZW4gTlggaXMgcmVxdWlyZWQgKi8KKyAgICAgIGlm
IChncnViX2VmaV9jaGVja19ueF9yZXF1aXJlZCgpKQorICAgICAgICBnb3RvIGZhaWw7CisKICAg
ICAgIC8qCiAgICAgICAgKiBUaGlzIGlzIGEgRUZJIHN0dWIgaW1hZ2UgYnV0IGl0IGlzIHRvbyBv
bGQgdG8gaW1wbGVtZW50IHRoZSBMb2FkRmlsZTIKICAgICAgICAqIGJhc2VkIGluaXRyZCBsb2Fk
aW5nIHNjaGVtZSwgYW5kIExpbnV4L3g4NiBkb2VzIG5vdCBzdXBwb3J0IHRoZSBEVAogICAgICAg
ICogYmFzZWQgbWV0aG9kIGVpdGhlci4gU28gZmFsbCBiYWNrIHRvIHRoZSB4ODYtc3BlY2lmaWMg
bG9hZGVyIHRoYXQKICAgICAgICAqIGVudGVycyBMaW51eCBpbiBFRkkgbW9kZSBidXQgd2l0aG91
dCBnb2luZyB0aHJvdWdoIGl0cyBFRkkgc3R1Yi4KICAgICAgICAqLwotZmFsbGJhY2s6CiAgICAg
ICBncnViX2ZpbGVfY2xvc2UgKGZpbGUpOwogICAgICAgcmV0dXJuIGdydWJfY21kX2xpbnV4X3g4
Nl9sZWdhY3kgKGNtZCwgYXJnYywgYXJndik7CiAgICAgfQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL2VmaS9hcGkuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKaW5kZXggOWFlOTA4NzI5Li41
NzcxZDk2ZjIgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKKysrIGIvaW5jbHVk
ZS9ncnViL2VmaS9hcGkuaApAQCAtMTc4NSw2ICsxNzg1LDggQEAgc3RydWN0IGdydWJfZWZpX2Js
b2NrX2lvCiB9OwogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9lZmlfYmxvY2tfaW8gZ3J1Yl9lZmlfYmxv
Y2tfaW9fdDsKIAorI2RlZmluZSBHUlVCX01PS19QT0xJQ1lfTlhfUkVRVUlSRUQJMHgxCisKIHN0
cnVjdCBncnViX2VmaV9zaGltX2xvY2tfcHJvdG9jb2wKIHsKICAgLyoKZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9lZmkvc2IuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvc2IuaAppbmRleCBiZjhkMmRi
NWYuLjdmNmZjNGM4ZCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2VmaS9zYi5oCisrKyBiL2lu
Y2x1ZGUvZ3J1Yi9lZmkvc2IuaApAQCAtMzMsNiArMzMsOCBAQCBFWFBPUlRfRlVOQyAoZ3J1Yl9l
ZmlfZ2V0X3NlY3VyZWJvb3QpICh2b2lkKTsKIAogZXh0ZXJuIHZvaWQKIGdydWJfc2hpbV9sb2Nr
X3ZlcmlmaWVyX3NldHVwICh2b2lkKTsKK2V4dGVybiBpbnQKK0VYUE9SVF9GVU5DIChncnViX2Vm
aV9jaGVja19ueF9yZXF1aXJlZCkgKHZvaWQpOwogI2Vsc2UKIHN0YXRpYyBpbmxpbmUgZ3J1Yl91
aW50OF90CiBncnViX2VmaV9nZXRfc2VjdXJlYm9vdCAodm9pZCkKLS0gCjIuMzkuMgoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
