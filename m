Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D5E3CCD183
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:20:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kwH-0007vL-RN; Thu, 09 Oct 2025 03:19:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvz-0007nh-Or
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:33 -0400
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvt-0000Mn-QO
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:30 -0400
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-b3b3a6f4dd4so110142766b.0
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994360; x=1760599160; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DO5LmMraG8P576UaNQ87KCwh3hVRuhUexGHeiFE3VQA=;
 b=A4TulINCJ6VUYXjfxYZHUWxnjeCbtmppEtyC4WQ71fq0Sq7engLsNgfiqRet/2JO+m
 SawCb5VXnfDyurBEzmblmCc4WgGiqdE7w+fVCxKSYIVBrYNOY7QtayV7acyw0kjN/YPm
 xof9NBmCwjWqP8LSq7HLhuTjZqRTEn9yJpsl0TKw2wYcGmFlZQkbOLBIZw2VYDn2Ww6t
 EIsotMFpZHvzx02cNJZ+57QDzU1TGsHgrDDrsLGfPzvgkI2QnJTD4y4ZKMO93o46RKgT
 3C69bIvhnn9o9PhwcS8G94XQNlBbwHn3aE3vksmDEDUeHfuA5uyoWZYznXmMH4SMHiod
 VN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994360; x=1760599160;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DO5LmMraG8P576UaNQ87KCwh3hVRuhUexGHeiFE3VQA=;
 b=MbxuDhLommIWXHShjOvqPqG1TLR3R9Jk2g+G76nmuCrHCQyfJpcYaQwB+biKsRzwqC
 JauG6tsMKGeiO3QuLLG89VrjnnCp9xgmf55JDOm9lmydkUFXmnTiqjCVGCCcOhoDXM5e
 acqMxuBU0UuOrg5BU2asMcs3brP3UWWru3CWottnX2or4GiTLINhQB1Na3eMrYiZsm2h
 TxzToaB5vG04tp37o3ioMEqRU+K/gmD2Elf3VxFmxg5Uriab6uxIswhARTxziXgwV4T5
 wWN0d3yqBzLzt7UdzFhAHIDXiT4m/F0IjJiuTDhgnfYQLVt5YiAVuFdtLNx2NRgjqQ/W
 UUMg==
X-Gm-Message-State: AOJu0YxlzJiWKM0f+2LWJ9JpqNiGyda74MyeYSrV1xTzrsT0VCzYVWT+
 gu0QHzoA+s5k2pxVREpNAZEIXc7dtDYLBzvjS/fjh28oaik4eCPGNVgRuCR/xgVIGdEKL1vpTai
 LnJSY
X-Gm-Gg: ASbGncuqVY65vZ0/E1kCLLFYirqiMRl1SJD3GPuTDSirhqVTpnlb4lUp9GGeoeky8JE
 5s2s4pBNdIrKp7tSFJVGJtICuJvCoO/v9Q60n/WelYWnesGh202LryEEhPY+H2wx8iY/JhcfgyV
 KVeyedwXm28XOSdxk/XiwH9oqYj5KjOqqtnM8xRbmGeMAiDETrqjQdVRPxaG5vFupsCHF5w9kdG
 +9whgFRIJak2oi+p9FHZT/U/UXmeLaJ8kwJB1C2QJatoCwEVO5KEOG092fTxnNrQg6ZXhBZTbcl
 jzcwS4cbHPYpeskQyxd4ZZShlDh4MygUa+AEZafSjXRCe+FGNrhN268JJnqgtSAnpultmEkX0kE
 /yXm4eTej0Z4H5pZcumOYdIDxbmSvQ9PgnxdCGl4y5r/MEBLg+dWfIbpvvZk/uEPkjiG9GfHSh7
 +eLrhGn1zOL6doKBM52EwOzebJODXEVouQmC5naOM=
X-Google-Smtp-Source: AGHT+IEy5H2ZIqokJSyn7qr5jQqyHnN5cCK/js+xGoGok6y0Aq92Pxih7kEvy3SRb27tlG3SoEjEVg==
X-Received: by 2002:a17:906:c14c:b0:b3c:a161:684c with SMTP id
 a640c23a62f3a-b50aa49025cmr676074366b.2.1759994360550; 
 Thu, 09 Oct 2025 00:19:20 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b4fd7112dd8sm579633966b.30.2025.10.09.00.19.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:20 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 06/12] util/grub-editenv: add fs_envblk write helper
Date: Thu,  9 Oct 2025 15:18:39 +0800
Message-ID: <20251009071845.318828-7-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=mchang@suse.com; helo=mail-ej1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBhZGRzIHRoZSBmdW5jdGlvbiBmc19lbnZibGtfd3JpdGUgdG8gdXBkYXRlIHRo
ZSByZXNlcnZlZAplbnZpcm9ubWVudCBibG9jayBvbiBkaXNrLiBUaGUgaGVscGVyIHRha2VzIGFu
IGluIG1lbW9yeSBlbnZibGsgYnVmZmVyCmFuZCB3cml0ZXMgaXQgYmFjayB0byB0aGUgZGV2aWNl
IGF0IHRoZSBsb2NhdGlvbiBkZWZpbmVkIGJ5IHRoZQpmc19lbnZibGsgc3BlY2lmaWNhdGlvbi4g
SXQgcGVyZm9ybXMgc2l6ZSBjaGVja3MgYW5kIHVzZXMgZmlsZSBzeW5jIHRvCmVuc3VyZSB0aGF0
IHRoZSB1cGRhdGVkIGRhdGEgaXMgZmx1c2hlZC4KClRoZSBoZWxwZXIgaXMgYWxzbyBhZGRlZCBp
bnRvIHRoZSBmc19lbnZibGsgb3BzIHRhYmxlLCB0b2dldGhlciB3aXRoIHRoZQpvcGVuIGhlbHBl
ciBmcm9tIHRoZSBwcmV2aW91cyBwYXRjaC4gV2l0aCB0aGlzIGNoYW5nZSB0aGUgYmFzaWMgaW5w
dXQKYW5kIG91dHB1dCBwYXRoIGZvciBhbiBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayBpcyBj
b21wbGV0ZS4gVGhlCmNob2ljZSBvZiB3aGljaCB2YXJpYWJsZXMgc2hvdWxkIGJlIHdyaXR0ZW4g
ZXh0ZXJuYWxseSB3aWxsIGJlIGhhbmRsZWQKYnkgbGF0ZXIgcGF0Y2hlcy4KClNpZ25lZC1vZmYt
Ynk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwgR29t
cGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5p
c2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRlbnYuYyB8IDM4ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMzcgaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGls
L2dydWItZWRpdGVudi5jCmluZGV4IDFiYmQ0YjA1MS4uNDJhMGM2M2Y4IDEwMDY0NAotLS0gYS91
dGlsL2dydWItZWRpdGVudi5jCisrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKQEAgLTEzMSw5ICsx
MzEsMTEgQEAgc3RydWN0IGZzX2VudmJsa19zcGVjIHsKIHR5cGVkZWYgc3RydWN0IGZzX2VudmJs
a19zcGVjIGZzX2VudmJsa19zcGVjX3Q7CiAKIHN0YXRpYyBncnViX2VudmJsa190IGZzX2VudmJs
a19vcGVuIChncnViX2VudmJsa190IGVudmJsayk7CitzdGF0aWMgdm9pZCBmc19lbnZibGtfd3Jp
dGUgKGdydWJfZW52YmxrX3QgZW52YmxrKTsKIAogc3RydWN0IGZzX2VudmJsa19vcHMgewogICBn
cnViX2VudmJsa190ICgqb3BlbikgKGdydWJfZW52YmxrX3QpOworICB2b2lkICgqd3JpdGUpIChn
cnViX2VudmJsa190KTsKIH07CiB0eXBlZGVmIHN0cnVjdCBmc19lbnZibGtfb3BzIGZzX2VudmJs
a19vcHNfdDsKIApAQCAtMTQ1LDcgKzE0Nyw4IEBAIHN0cnVjdCBmc19lbnZibGsgewogdHlwZWRl
ZiBzdHJ1Y3QgZnNfZW52YmxrICpmc19lbnZibGtfdDsKIAogc3RhdGljIGZzX2VudmJsa19vcHNf
dCBmc19lbnZibGtfb3BzID0gewotICAub3BlbiA9IGZzX2VudmJsa19vcGVuCisgIC5vcGVuID0g
ZnNfZW52YmxrX29wZW4sCisgIC53cml0ZSA9IGZzX2VudmJsa193cml0ZQogfTsKIAogLyogCkBA
IC0zNjYsNiArMzY5LDM5IEBAIHdyaXRlX2VudmJsayAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9l
bnZibGtfdCBlbnZibGspCiAgIGZjbG9zZSAoZnApOwogfQogCitzdGF0aWMgdm9pZAorZnNfZW52
YmxrX3dyaXRlIChncnViX2VudmJsa190IGVudmJsaykKK3sKKyAgRklMRSAqZnA7CisgIGNvbnN0
IGNoYXIgKmRldmljZTsKKyAgb2ZmX3Qgb2Zmc2V0OworICBzaXplX3Qgc2l6ZTsKKworICBpZiAo
ZW52YmxrID09IE5VTEwpCisgICAgcmV0dXJuOworCisgIGRldmljZSA9IGZzX2VudmJsay0+ZGV2
OworICBvZmZzZXQgPSBmc19lbnZibGstPnNwZWMtPm9mZnNldDsKKyAgc2l6ZSA9IGZzX2VudmJs
ay0+c3BlYy0+c2l6ZTsKKworICBpZiAoZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSA+IHNpemUp
CisgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0b28gc21h
bGwiKSk7CisKKyAgZnAgPSBncnViX3V0aWxfZm9wZW4gKGRldmljZSwgInIrYiIpOworCisgIGlm
IChmcCA9PSBOVUxMKQorICAgIGdydWJfdXRpbF9lcnJvciAoXygiY2Fubm90IG9wZW4gYCVzJzog
JXMiKSwgZGV2aWNlLCBzdHJlcnJvciAoZXJybm8pKTsKKworICBpZiAoZnNlZWsgKGZwLCBvZmZz
ZXQsIFNFRUtfU0VUKSA8IDApCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgc2VlayBg
JXMnOiAlcyIpLCBkZXZpY2UsIHN0cmVycm9yIChlcnJubykpOworCisgIGlmIChmd3JpdGUgKGdy
dWJfZW52YmxrX2J1ZmZlciAoZW52YmxrKSwgMSwgZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSwg
ZnApICE9IGdydWJfZW52YmxrX3NpemUgKGVudmJsaykpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChf
KCJjYW5ub3Qgd3JpdGUgdG8gYCVzJzogJXMiKSwgZGV2aWNlLCBzdHJlcnJvciAoZXJybm8pKTsK
KworICBncnViX3V0aWxfZmlsZV9zeW5jIChmcCk7CisgIGZjbG9zZSAoZnApOworfQorCiBzdGF0
aWMgdm9pZAogc2V0X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIg
KmFyZ3ZbXSkKIHsKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
