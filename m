Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E56F3C77B7C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 06:44:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUJqR-0007SE-0M; Wed, 25 Jun 2025 02:42:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqK-0007QL-GI
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:48 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqD-0007Oi-6k
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:48 -0400
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-60bf5a08729so4340379a12.0
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 23:42:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750833758; x=1751438558; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=i1xbRggE5EEiqqjygeMDPJdF7iw3sQN40tDvEq5dEs0=;
 b=bpHRjoqyjoMsAzZwg5m9HFYu09yHmIQ96GYcSsTjbnRRWt3OjrTPn9wf/1Y/ONGego
 wlmArjPqSzoibW6yUTWPF4X7DZ5y53f85QrH15EjC0i1X3PhiAtpVeyIkA58YhGCTsuM
 mjyxSeg2vplxmXDszygrmjDlnICOSb3LS3TdI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750833758; x=1751438558;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=i1xbRggE5EEiqqjygeMDPJdF7iw3sQN40tDvEq5dEs0=;
 b=VOsWYaRcNqc/Bp6C84R49V2O8ZjFsUAY2kefF+2eTrP+91Skc7TAAL2aLQI8QQyUPt
 /9oA3Y3K3jJU7/f7Jr1GH+ea0v1ThdBbAny60Kzv+dvv2RO2TC4XpXoI3JyekR7LeJab
 +zt0ddL1PYxIf73+/1XAJedrlnGQ80REJim/XOuKOSG/COw6XqM2FN2oY9vqYJRtnsMk
 V/clLGhqlS4ue+w6KvWD1JvAlfd5yLlAlETV5D/N4xl67xdvr+Es+6yVfj0kSxhC/I4K
 fAz9DbPWsLB2ARbl66xD+v+tmpT6F/MG0MBhIWW3WfyUJwIMJskHFxgVAJAYJvtaBrSN
 9ktA==
X-Gm-Message-State: AOJu0YxTUD20hEkB835khByMpkQjlnHppA6YZjoOIAdnxFByjR0fAEaE
 HAebRYCM0c28NTevV8cDysa78bC8wPDN08mA4D1wJvNUOzNJyhvMLTo/yxsp1uQ4MeijsBnp5OL
 n+bRSPqsGJQ==
X-Gm-Gg: ASbGncu7TVTe4TDqXWrf/2bi4llYOIqfXvWIJuIH8qbggrjGIUKJLrzZJ2XqbbYezLq
 qu6RrO+Q2aLGSC7m0Y3weP8+W59z7ZTAE7pVoHXgg7tiWzjvI/9LId7+ihVv4zYrw5dpV2lWBAB
 aM/a+tG97tk5KQDBFJihn7O5O66uFxQ3E5Pzt3wD9+0QIV/+IqeRmSY0VSKJHF948twVj07gMnU
 UA4XHQ+tqLtAUu/vzUmni7TrveDgyf5VIFeQ6vN1BkjJIjgPd0FdrEK/WcF8+4N2c7bCP7VBicE
 wwnjMYj1gt7spF7a/nE9+HkK/iuowRadMzY1D83YM+lUYIetr326nKgVAdOO4qR9HY0rgXWOQbN
 AID/cHpoGp0rSQ3e9tdqazEcj8Q==
X-Google-Smtp-Source: AGHT+IFJPYg5P7vLi/EpU0lbiEpBm0pWiQjWropE/FPe2vOcjsm/pQtzvBSn84wn1ILXBlEQDMathg==
X-Received: by 2002:a17:906:6a1f:b0:ae0:c729:8646 with SMTP id
 a640c23a62f3a-ae0c7298adfmr58100266b.30.1750833758366; 
 Tue, 24 Jun 2025 23:42:38 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ae0a1f704ecsm302430666b.97.2025.06.24.23.42.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Jun 2025 23:42:38 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v3 5/6] loader/efi/linux: Use sizeof instead of constant
Date: Wed, 25 Jun 2025 07:42:26 +0100
Message-ID: <20250625064229.17960-5-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625064229.17960-1-frediano.ziglio@cloud.com>
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x52c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBpcyBtb3JlIGNvbnNpc3RlbnQgd2l0aCB0aGUgYWJvdmUgY29kZSB1c2luZwpzaXplb2Yg
KGdydWJfZWZpX2NoYXIxNl90KS4KClNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJl
ZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KLS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5j
IHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUv
bG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDNiNWM0ZWQxNy4uOWRmNDkxNTBlIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMKQEAgLTIyOSw5ICsyMjksOSBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1h
Z2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgIGlm
ICghbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMpCiAgICAgcmV0dXJuIGdydWJfZXJybm87CiAK
LSAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9Ci0gICAgMiAqIGdydWJfdXRmOF90
b191dGYxNiAobG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsIGxlbiwKKyAgbGVuID0gZ3J1Yl91
dGY4X3RvX3V0ZjE2IChsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucywgbGVuLAogCQkJICAgIChn
cnViX3VpbnQ4X3QgKikgYXJncywgKGdydWJfc2l6ZV90KSAtMSwgTlVMTCk7CisgIGxvYWRlZF9p
bWFnZS0+bG9hZF9vcHRpb25zX3NpemUgPSBsZW4gKiBzaXplb2YgKGdydWJfZWZpX2NoYXIxNl90
KTsKIAogICBncnViX2RwcmludGYgKCJsaW51eCIsICJzdGFydGluZyBpbWFnZSAlcFxuIiwgaW1h
Z2VfaGFuZGxlKTsKICAgc3RhdHVzID0gYi0+c3RhcnRfaW1hZ2UgKGltYWdlX2hhbmRsZSwgMCwg
TlVMTCk7Ci0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
