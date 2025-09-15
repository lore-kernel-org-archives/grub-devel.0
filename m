Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63C43CAC58E
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 09:11:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy5DG-0003s8-Kc; Mon, 15 Sep 2025 05:09:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5DC-0003qV-Na
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:27 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5Cv-0005OC-VZ
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:22 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-45dd5e24d16so37105935e9.3
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 02:09:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757927341; x=1758532141; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=f+NNdYcLfbRT3E1VPcdaQNaN1sZ5c/QItqTHBSLkI7c=;
 b=EKv/XclzXPE/fr/Vyhq4BWVIJlsZ78oPGVJ9U0x4bSYSYksOjTUm2YUfGZQbglHSpq
 Jt2mxHbyWUKwnODnJz1yYoKcjcZE4DADToEkUxu27TXhyc2booNhA7nfTZuvuiC0RjW/
 B/btMmsEPHqaJyHhXTzE4iukY/gf39/75yAfnXV+jVqGOhSKKOV9zenvgvBLKWqf54xm
 qISGOPCn9gV2bI2enb0fwdOsPNnlduEHDGLOF1JgBAgJN9pmL6RzljfN6HgL0EHGnGSq
 GbvgMaGv0btn5dcK4+mojF+PfQ+xTWMAepWGhwmqEJW2P/fHTNPiakowgo7cmzLWraGq
 aLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757927341; x=1758532141;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=f+NNdYcLfbRT3E1VPcdaQNaN1sZ5c/QItqTHBSLkI7c=;
 b=cDsalqPfvGcCmYG5DlkNoqRop3ZsjZNMrTD/hYBgdOwXbmC8dLFj1YJaCfyvrbV4Yo
 k4DzruAg/H4tPMA2C/QzyFalsVONvAY1l1+5+G9cJHYpbkrl+23TEkBBExzUAOw3WbIf
 UQ+UkZolsgDctz28u/+lTGAaoAX5jN00SA0aZFz9fylPgAq1r+HHdfvDXWKSMd97qigC
 98zeStXjFkWtgh9SqghlTJ7X4Xy65l+WW23tvs3AlWO/vGCVxCHeoFfDvD2s5aeArMbI
 nWBJTuqHzp+npa05/tSYhzR41Z1HC9xuM8r8FWztDLQLqhQIhBv5gIDY/IBS4hljyDLU
 flXA==
X-Gm-Message-State: AOJu0YygVnKog/4W6BC5fSW4d44Z9tZlgx/LJzauzscsAAYIaeyLpcWF
 Vs6pe2898Se1tFrxGlnwyOqThaEQstZjn3ZjfFfDDzAIT8do5UwlcNgLyIsoyshODHCHRFQ2Rla
 ZtCIf
X-Gm-Gg: ASbGncu2B39LIHtbekQIMBB0RVrvDzkaTi01ayJTYjBFfV1NObBPMie93HJk5r2cJ4v
 XfjwR6pt+Tnlr/kwID1rlK81xTUB2RYVljHcdC3cV0jgUXSL14/bMJXh7IUMyDVo8lM4rGVR3JB
 ywjNRBRnjJRp4Xm1AyctqgaZea5/W4Qvr4FEh95o+2PBNUDMGjc/NE+fbYW6Jh+2/wT3+DQ7WVH
 TcXYGo0rIbN9AeczGvfsplU/A64dyip7yvO1as7lCD9026Q7DBHaHvkGkCFvVGAntQSnmGm0wcb
 y+pqjCL83sHUyofUYxR0BkGRy5N7Vj1rvUrqtE3SvLYStU9BlFdIxQQR7vXGzPoEBR4SHh4VgSv
 FLtrZq09KkdNkdbozsOkJ9BAVdWHGEf/h5Yh5T5V+9BRCvn7KJpuw2dEXKzDsDd6dFsX/UciOsf
 yT1dRPJFPGxinNZkjCkd76XrQQ8GZzzBR+ro/w
X-Google-Smtp-Source: AGHT+IHUe4wPTu4T0UVRmdLJpFm9GHyDFLA3ONgChCKCGNLvWuE1c0VudB88PqVyYQi1VUrrrWP5IQ==
X-Received: by 2002:a05:6000:24c7:b0:3e7:484a:741b with SMTP id
 ffacd0b85a97d-3e7659ead92mr8335206f8f.41.1757927340626; 
 Mon, 15 Sep 2025 02:09:00 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1db4-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1db4:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b54ac734712sm8721423a12.26.2025.09.15.02.08.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Sep 2025 02:09:00 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 3/9] util/grub-editenv: add fs_envblk write helper
Date: Mon, 15 Sep 2025 17:08:42 +0800
Message-ID: <20250915090848.131937-4-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250915090848.131937-1-mchang@suse.com>
References: <20250915090848.131937-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mchang@suse.com; helo=mail-wm1-x332.google.com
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
Ynk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KLS0tCiB1dGlsL2dydWItZWRpdGVu
di5jIHwgMzggKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBj
aGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRp
bC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggNGU1ZGZmYTg2Li4y
NmE4MWQyZDAgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIvdXRpbC9ncnVi
LWVkaXRlbnYuYwpAQCAtMTMxLDkgKzEzMSwxMSBAQCBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgewog
dHlwZWRlZiBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgKmZzX2VudmJsa19zcGVjX3Q7CiAKIHN0YXRp
YyBncnViX2VudmJsa190IGZzX2VudmJsa19vcGVuIChncnViX2VudmJsa190IGVudmJsayk7Citz
dGF0aWMgdm9pZCBmc19lbnZibGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52YmxrKTsKIAogc3Ry
dWN0IGZzX2VudmJsa19vcHMgewogICBncnViX2VudmJsa190ICgqb3BlbikgKGdydWJfZW52Ymxr
X3QpOworICB2b2lkICgqd3JpdGUpIChncnViX2VudmJsa190KTsKIH07CiAKIHN0cnVjdCBmc19l
bnZibGsgewpAQCAtMTQ0LDcgKzE0Niw4IEBAIHN0cnVjdCBmc19lbnZibGsgewogdHlwZWRlZiBz
dHJ1Y3QgZnNfZW52YmxrICpmc19lbnZibGtfdDsKIAogc3RhdGljIHN0cnVjdCBmc19lbnZibGtf
b3BzIGZzX2VudmJsa19vcHMgPSB7Ci0gIC5vcGVuID0gZnNfZW52YmxrX29wZW4KKyAgLm9wZW4g
PSBmc19lbnZibGtfb3BlbiwKKyAgLndyaXRlID0gZnNfZW52YmxrX3dyaXRlCiB9OwogCiBzdGF0
aWMgc3RydWN0IGZzX2VudmJsa19zcGVjIGZzX2VudmJsa19zcGVjW10gPSB7CkBAIC0zNTgsNiAr
MzYxLDM5IEBAIHdyaXRlX2VudmJsayAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9lbnZibGtfdCBl
bnZibGspCiAgIGZjbG9zZSAoZnApOwogfQogCitzdGF0aWMgdm9pZAorZnNfZW52YmxrX3dyaXRl
IChncnViX2VudmJsa190IGVudmJsaykKK3sKKyAgRklMRSAqZnA7CisgIGNvbnN0IGNoYXIgKmRl
dmljZTsKKyAgb2ZmX3Qgb2Zmc2V0OworICBzaXplX3Qgc2l6ZTsKKworICBpZiAoZW52YmxrID09
IE5VTEwpCisgICAgcmV0dXJuOworCisgIGRldmljZSA9IGZzX2VudmJsay0+ZGV2OworICBvZmZz
ZXQgPSBmc19lbnZibGstPnNwZWMtPm9mZnNldDsKKyAgc2l6ZSA9IGZzX2VudmJsay0+c3BlYy0+
c2l6ZTsKKworICBpZiAoZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSA+IHNpemUpCisgICAgZ3J1
Yl91dGlsX2Vycm9yICgiJXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0b28gc21hbGwiKSk7CisK
KyAgZnAgPSBncnViX3V0aWxfZm9wZW4gKGRldmljZSwgInIrYiIpOworCisgIGlmICghIGZwKQor
ICAgIGdydWJfdXRpbF9lcnJvciAoXygiY2Fubm90IG9wZW4gYCVzJzogJXMiKSwgZGV2aWNlLCBz
dHJlcnJvciAoZXJybm8pKTsKKworICBpZiAoZnNlZWsgKGZwLCBvZmZzZXQsIFNFRUtfU0VUKSA8
IDApCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgc2VlayBgJXMnOiAlcyIpLCBkZXZp
Y2UsIHN0cmVycm9yIChlcnJubykpOworCisgIGlmIChmd3JpdGUgKGdydWJfZW52YmxrX2J1ZmZl
ciAoZW52YmxrKSwgMSwgZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSwgZnApICE9IGdydWJfZW52
YmxrX3NpemUgKGVudmJsaykpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgd3JpdGUg
dG8gYCVzJzogJXMiKSwgZGV2aWNlLCBzdHJlcnJvciAoZXJybm8pKTsKKworICBncnViX3V0aWxf
ZmlsZV9zeW5jIChmcCk7CisgIGZjbG9zZSAoZnApOworfQorCiBzdGF0aWMgdm9pZAogc2V0X3Zh
cmlhYmxlcyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKLS0g
CjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
