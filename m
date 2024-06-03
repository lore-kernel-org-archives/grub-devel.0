Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45C08C25B76
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 09:03:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sE3aP-0001U3-Jv; Mon, 03 Jun 2024 05:02:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3aB-0001Ge-Sl
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:24 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3aA-0005Sh-6w
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:23 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 8FBAD3F63C
 for <grub-devel@gnu.org>; Mon,  3 Jun 2024 09:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717405340;
 bh=m9I+D0EfCeCBhj8N3hhayexXZDG8qmS7wrGH1ggV9ho=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=XW3Gu49LaqfOf0D9IliIlkb+/dHKbxgswOIG3qOwH1E6YuFIBANNiDTiDznp/Lr6m
 p8wQY467MMw1tOak6uD/arHFQpkTZU8WijGz7fNO48S5KWfJVGqRXMhWSjM4ixmZJN
 8JbxbwFQGWDCKts9YW0NAVPsDQdZSNitmfvjBrSVMYSBqZznIfWhAZSYSVbO9eeple
 b4KpYtBixNDEGeKS+2pikGI4PRJaYyDA/i6U8epXehlbJDXkbnyVJT8LiUSm8YTUjF
 nGLMly7VCc6xz3wx4iQKToN7bXFZRBgCBc1eq19CaIxt9Jn2DT0ZvvPt2/9zrnifgw
 pBYtvpBaWfa5Q==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-35e4b4e0260so1376881f8f.0
 for <grub-devel@gnu.org>; Mon, 03 Jun 2024 02:02:20 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717405340; x=1718010140;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=m9I+D0EfCeCBhj8N3hhayexXZDG8qmS7wrGH1ggV9ho=;
 b=QWoZ70VqgfTWYPsQ2w4q3zskOXQYdBOTkEkeJ7jpVkReiIiN+0sfMQdCPRHA6c8J23
 Jj/Ogag2Mi9cmJagyeq6C8yqVyYfY2qAYi83nkNTkO0JVeUQSlE9+YFncZey7TpTRU+i
 uQTwdae/KMCDZmbkpX7yMygWQab7QY9l52ByCSfR1fPGOG3CwUzLfrvGPRaYe7sE/f9b
 0E4cZUn5J7omPRGnssyNGf4UwaN8RKgP2CJXZ5NHQMGm6nT9vxTx/7I0eXmTkgPiObK1
 tLLETvRAERAZNciGCRcLhHZoQ3u4RGIIkCX1WGLSE72ladyf3j1C85VlS8D3CU5QMWyk
 O66A==
X-Gm-Message-State: AOJu0Yx+5xRzNszi0RHTefn+5Y7eTblq3QW0554zFH1rt9MKzuXIF7YF
 /rbJwDbvYVViraRGIlsKb4Sre69+zo0D0rV9/9RMVk8swfgaoQShHCGxikwTbCWP3GUtFDnbJKC
 ejlEeKumBiDjI2C60Me5vlWIDcb5A2V/MqR3jvNP6fgx6iT8awL8gpT8LnMWNgTw8SlHpL+Nnl4
 A=
X-Received: by 2002:adf:ee0b:0:b0:35d:bfe2:baaa with SMTP id
 ffacd0b85a97d-35e0f255209mr8340887f8f.13.1717405339970; 
 Mon, 03 Jun 2024 02:02:19 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGKz0f6rOnE781a8QLUKe5ANyqCi2E2Hy/wOeDi4Nlpcp5vvFq+0vY0FUKNQnhDqTMegt6xwg==
X-Received: by 2002:adf:ee0b:0:b0:35d:bfe2:baaa with SMTP id
 ffacd0b85a97d-35e0f255209mr8340870f8f.13.1717405339689; 
 Mon, 03 Jun 2024 02:02:19 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35dd062eda6sm8200933f8f.86.2024.06.03.02.02.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Jun 2024 02:02:19 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 10/10] efi: Disallow fallback to legacy Linux loader when
 shim says NX is required.
Date: Mon,  3 Jun 2024 10:02:08 +0100
Message-Id: <20240603090208.337999-11-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240603090208.337999-1-mate.kukri@canonical.com>
References: <20240603090208.337999-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
IGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAgICAgfCAyNyArKysrKysrKysrKysrKysrKysrKysr
KysrKysKIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAxMiArKysrKysrLS0tLS0KIGlu
Y2x1ZGUvZ3J1Yi9lZmkvYXBpLmggICAgICAgfCAgMiArKwogaW5jbHVkZS9ncnViL2VmaS9zYi5o
ICAgICAgICB8ICAyICsrCiA0IGZpbGVzIGNoYW5nZWQsIDM4IGluc2VydGlvbnMoKyksIDUgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgYi9ncnViLWNv
cmUva2Vybi9lZmkvc2IuYwppbmRleCBkM2RlMzk1OTkuLjJlYWU3YzRmOCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKQEAg
LTIyNSwzICsyMjUsMzAgQEAgZ3J1Yl9zaGltX2xvY2tfdmVyaWZpZXJfc2V0dXAgKHZvaWQpCiAg
IGdydWJfZW52X3NldCAoInNoaW1fbG9jayIsICJ5Iik7CiAgIGdydWJfZW52X2V4cG9ydCAoInNo
aW1fbG9jayIpOwogfQorCitpbnQKK2dydWJfZWZpX2NoZWNrX254X3JlcXVpcmVkICh2b2lkKQor
eworICBncnViX2VmaV9zdGF0dXNfdCBzdGF0dXM7CisgIGdydWJfZ3VpZF90IGd1aWQgPSBHUlVC
X0VGSV9TSElNX0xPQ0tfR1VJRDsKKyAgZ3J1Yl9zaXplX3QgbW9rX3BvbGljeV9zeiA9IDA7Cisg
IGNoYXIgKm1va19wb2xpY3kgPSBOVUxMOworICBncnViX3VpbnQzMl90IG1va19wb2xpY3lfYXR0
cnMgPSAwOworCisgIHN0YXR1cyA9IGdydWJfZWZpX2dldF92YXJpYWJsZV93aXRoX2F0dHJpYnV0
ZXMgKCJNb2tQb2xpY3kiLCAmZ3VpZCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgJm1va19wb2xpY3lfc3osCisgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICh2b2lkICoqKSZtb2tfcG9saWN5LAorICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmbW9rX3BvbGljeV9h
dHRycyk7CisgIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfTk9UX0ZPVU5EIHx8CisgICAgICBtb2tf
cG9saWN5X3N6ID09IDAgfHwKKyAgICAgIG1va19wb2xpY3kgPT0gTlVMTCkKKyAgICByZXR1cm4g
MTsKKworICBpZiAobW9rX3BvbGljeV9zeiAhPSAxIHx8CisgICAgICAobW9rX3BvbGljeVswXSAm
IEdSVUJfTU9LX1BPTElDWV9OWF9SRVFVSVJFRCkgfHwKKyAgICAgIChtb2tfcG9saWN5X2F0dHJz
ICE9IChHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NFU1MpKSkKKyAgICBy
ZXR1cm4gMTsKKworICByZXR1cm4gMDsKK30KZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDk5MzY1NTM2
YS4uYzMwZGZmYjU4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisr
KyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTQ3MiwyMSArNDcyLDIzIEBAIGdy
dWJfY21kX2xpbnV4IChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkp
LAogCiAgIGtlcm5lbF9zaXplID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUpOwogCi0gIGlmIChncnVi
X2FyY2hfZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9IEdSVUJfRVJS
X05PTkUpCiAjaWYgIWRlZmluZWQoX19pMzg2X18pICYmICFkZWZpbmVkKF9feDg2XzY0X18pCisg
IGlmIChncnViX2FyY2hfZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9
IEdSVUJfRVJSX05PTkUpCiAgICAgZ290byBmYWlsOwogI2Vsc2UKLSAgICBnb3RvIGZhbGxiYWNr
OwotCi0gIGlmICghaW5pdHJkX3VzZV9sb2FkZmlsZTIpCisgIGlmIChncnViX2FyY2hfZWZpX2xp
bnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9IEdSVUJfRVJSX05PTkUgfHwKKyAg
ICAgICFpbml0cmRfdXNlX2xvYWRmaWxlMikKICAgICB7CisgICAgICAvKiBXZSBjYW5ub3QgdXNl
IHRoZSBsZWdhY3kgbG9hZGVyIHdoZW4gTlggaXMgcmVxdWlyZWQgKi8KKyAgICAgIGlmIChncnVi
X2VmaV9jaGVja19ueF9yZXF1aXJlZCgpKQorICAgICAgICBnb3RvIGZhaWw7CisKICAgICAgIC8q
CiAgICAgICAgKiBUaGlzIGlzIGEgRUZJIHN0dWIgaW1hZ2UgYnV0IGl0IGlzIHRvbyBvbGQgdG8g
aW1wbGVtZW50IHRoZSBMb2FkRmlsZTIKICAgICAgICAqIGJhc2VkIGluaXRyZCBsb2FkaW5nIHNj
aGVtZSwgYW5kIExpbnV4L3g4NiBkb2VzIG5vdCBzdXBwb3J0IHRoZSBEVAogICAgICAgICogYmFz
ZWQgbWV0aG9kIGVpdGhlci4gU28gZmFsbCBiYWNrIHRvIHRoZSB4ODYtc3BlY2lmaWMgbG9hZGVy
IHRoYXQKICAgICAgICAqIGVudGVycyBMaW51eCBpbiBFRkkgbW9kZSBidXQgd2l0aG91dCBnb2lu
ZyB0aHJvdWdoIGl0cyBFRkkgc3R1Yi4KICAgICAgICAqLwotZmFsbGJhY2s6CiAgICAgICBncnVi
X2ZpbGVfY2xvc2UgKGZpbGUpOwogICAgICAgcmV0dXJuIGdydWJfY21kX2xpbnV4X3g4Nl9sZWdh
Y3kgKGNtZCwgYXJnYywgYXJndik7CiAgICAgfQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Vm
aS9hcGkuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKaW5kZXggOWFlOTA4NzI5Li41NzcxZDk2
ZjIgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2VmaS9hcGkuaApAQCAtMTc4NSw2ICsxNzg1LDggQEAgc3RydWN0IGdydWJfZWZpX2Jsb2NrX2lv
CiB9OwogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9lZmlfYmxvY2tfaW8gZ3J1Yl9lZmlfYmxvY2tfaW9f
dDsKIAorI2RlZmluZSBHUlVCX01PS19QT0xJQ1lfTlhfUkVRVUlSRUQJMHgxCisKIHN0cnVjdCBn
cnViX2VmaV9zaGltX2xvY2tfcHJvdG9jb2wKIHsKICAgLyoKZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9lZmkvc2IuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvc2IuaAppbmRleCBiZjhkMmRiNWYuLjdm
NmZjNGM4ZCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2VmaS9zYi5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9lZmkvc2IuaApAQCAtMzMsNiArMzMsOCBAQCBFWFBPUlRfRlVOQyAoZ3J1Yl9lZmlfZ2V0
X3NlY3VyZWJvb3QpICh2b2lkKTsKIAogZXh0ZXJuIHZvaWQKIGdydWJfc2hpbV9sb2NrX3Zlcmlm
aWVyX3NldHVwICh2b2lkKTsKK2V4dGVybiBpbnQKK0VYUE9SVF9GVU5DIChncnViX2VmaV9jaGVj
a19ueF9yZXF1aXJlZCkgKHZvaWQpOwogI2Vsc2UKIHN0YXRpYyBpbmxpbmUgZ3J1Yl91aW50OF90
CiBncnViX2VmaV9nZXRfc2VjdXJlYm9vdCAodm9pZCkKLS0gCjIuMzkuMgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
