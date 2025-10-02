Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC708CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:48:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D6I-00065Z-F7; Thu, 02 Oct 2025 02:47:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5j-00060F-5M
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:04 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5N-0006lR-6q
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:46:54 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3f42b54d1b9so507504f8f.0
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387594; x=1759992394; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/tRo1mxy6w+QGa3B8i+4M9VMuDc+EQa6g9cFK0Z3a7Q=;
 b=NgQsvJl/IO5seqWMBioulR1bfqDUaO8Dxfpb6mHNKH2tws95ELAMn2fPPerBKR8Kdr
 8uYA+u/TFD8o8tvzeyZRM4HGux/CQkJoAgkdpT/Wk8zf1Hi160mzDy/KidsfJwe6sFPa
 qesrNYkBxT+wOB8qpzC1aGjmF/kk4reCI+40jKUdJMpc8MGeP/i21G122vxUvgoPeLQk
 CT4aMFDZ6UoSqdV/Yk7kfVxuxes5Rh9Hqc2vwcVPTEokWYPvnJxGomwCT3bENlubQLMc
 JUtoMyJBnB/ad1a7/Btjss6Kb88bhwWerQJ3617Yf47XlCFrI76wHqC8H8DVW7rQF05r
 PJoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387594; x=1759992394;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/tRo1mxy6w+QGa3B8i+4M9VMuDc+EQa6g9cFK0Z3a7Q=;
 b=S2wdyx+tWhJ2r2CwyG6JIvHCO5D/pG/nthP54J9vDLOpoMlx+W4+FtXB7cjDHN2Ulh
 G/IWXwlKj0T+3y2N0qlNsn/+10yLMip2GeIsg/drMChNtFJpTvywti5KIhvD1U8DSDsF
 TLtzDo0VzDeWB3WiMhv9zP/bKOdbDl2hBM/7+x1ZadGf8NpQqs07XFwxdexKr9gCg0k5
 /TXc/2WxmBLbLGtXwPGkdrdblu/JX3N4/AVB4Y8ha08ZxKQpBVbbNx6fBmtHSYbDg/3w
 Jiby/wv/bVRurMYex7kJH5xgeJ2cajZF/4SxVvDvVoFj50lJIZK9Yl0YA5ws7IL8eDPC
 PsTQ==
X-Gm-Message-State: AOJu0YwmYeCFzE5NLZ0cyunnAPpzlkamBbFqj9/gfEy+4qpJRo/8dk76
 uJPzMuI6gYkS+YjVl1SYNXncp56C+YJJ/8Lr9k6vCQAimnX3ymPZkQrJnFXXG1N0HVO2pub+x/e
 PzXjLZ+s=
X-Gm-Gg: ASbGncvyfq8Ko6Qor3AYcRCIx94Stlnd2smTdeqnPIgwRB74arcU7d5YcAPlY4sAdAC
 1vrXTav+cvs+1O1iKP+IxkbpM5WtBpMVTQ07kT8QRmxVea9WVF/XsSX7HdDbgsxbaGOFehfV3/b
 UHbxXIKSPjCKzrnXAHotKYbfqxjlftW4vxrjf/yWbKQh71iVtRcbdp6x6FkplGlHSNJPEU3L3Yw
 nQsHrdxzFaV79vdcBFE1ZyHmIIWNjp6+b8QPLhDPWu6G5Zb+T8NU2g+GlCIDnZm0M3JpC20oC0L
 WY4zBi9Cb72KUJPs0CxBfAEK72zMCZhjwjbJ5NEc3HhmtF0SmfsS08vUcRU0X4jWcPK9O/IPkt6
 Hd9WfNpTRu0QB6R47aAhQh02rNpJMJuVg7QIY57kbXx8Zt6HKeznkuvW1f8Zlpjf4RRz3ae/d81
 Naw8crXiplycoOOGVP0XVxrvren3k4HV//a2Muh5g=
X-Google-Smtp-Source: AGHT+IHFH3aQWyvciGg1D2LlCBUg7n8bKZGIbbXxPayJae+plJOeRE5jQEez3NazowO/6Ur+FB0ZEw==
X-Received: by 2002:a05:6000:420a:b0:3ee:15a3:7b9 with SMTP id
 ffacd0b85a97d-4255780508dmr3067686f8f.30.1759387594051; 
 Wed, 01 Oct 2025 23:46:34 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-28e8d1f3658sm14277705ad.140.2025.10.01.23.46.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:33 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 3/9] util/grub-editenv: add fs_envblk write helper
Date: Thu,  2 Oct 2025 14:46:16 +0800
Message-ID: <20251002064622.154952-4-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251002064622.154952-1-mchang@suse.com>
References: <20251002064622.154952-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=mchang@suse.com; helo=mail-wr1-x429.google.com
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
cGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KLS0tCiB1dGlsL2dydWItZWRpdGVudi5jIHwgMzggKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAzNyBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWVkaXRl
bnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggODI5Mzg0MzkyLi40NTBiYjAwYTUgMTAw
NjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIvdXRpbC9ncnViLWVkaXRlbnYuYwpA
QCAtMTMxLDkgKzEzMSwxMSBAQCBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgewogdHlwZWRlZiBzdHJ1
Y3QgZnNfZW52YmxrX3NwZWMgKmZzX2VudmJsa19zcGVjX3Q7CiAKIHN0YXRpYyBncnViX2VudmJs
a190IGZzX2VudmJsa19vcGVuIChncnViX2VudmJsa190IGVudmJsayk7CitzdGF0aWMgdm9pZCBm
c19lbnZibGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52YmxrKTsKIAogc3RydWN0IGZzX2VudmJs
a19vcHMgewogICBncnViX2VudmJsa190ICgqb3BlbikgKGdydWJfZW52YmxrX3QpOworICB2b2lk
ICgqd3JpdGUpIChncnViX2VudmJsa190KTsKIH07CiAKIHN0cnVjdCBmc19lbnZibGsgewpAQCAt
MTQ0LDcgKzE0Niw4IEBAIHN0cnVjdCBmc19lbnZibGsgewogdHlwZWRlZiBzdHJ1Y3QgZnNfZW52
YmxrICpmc19lbnZibGtfdDsKIAogc3RhdGljIHN0cnVjdCBmc19lbnZibGtfb3BzIGZzX2VudmJs
a19vcHMgPSB7Ci0gIC5vcGVuID0gZnNfZW52YmxrX29wZW4KKyAgLm9wZW4gPSBmc19lbnZibGtf
b3BlbiwKKyAgLndyaXRlID0gZnNfZW52YmxrX3dyaXRlCiB9OwogCiBzdGF0aWMgc3RydWN0IGZz
X2VudmJsa19zcGVjIGZzX2VudmJsa19zcGVjW10gPSB7CkBAIC0zNTgsNiArMzYxLDM5IEBAIHdy
aXRlX2VudmJsayAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9lbnZibGtfdCBlbnZibGspCiAgIGZj
bG9zZSAoZnApOwogfQogCitzdGF0aWMgdm9pZAorZnNfZW52YmxrX3dyaXRlIChncnViX2VudmJs
a190IGVudmJsaykKK3sKKyAgRklMRSAqZnA7CisgIGNvbnN0IGNoYXIgKmRldmljZTsKKyAgb2Zm
X3Qgb2Zmc2V0OworICBzaXplX3Qgc2l6ZTsKKworICBpZiAoZW52YmxrID09IE5VTEwpCisgICAg
cmV0dXJuOworCisgIGRldmljZSA9IGZzX2VudmJsay0+ZGV2OworICBvZmZzZXQgPSBmc19lbnZi
bGstPnNwZWMtPm9mZnNldDsKKyAgc2l6ZSA9IGZzX2VudmJsay0+c3BlYy0+c2l6ZTsKKworICBp
ZiAoZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSA+IHNpemUpCisgICAgZ3J1Yl91dGlsX2Vycm9y
ICgiJXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0b28gc21hbGwiKSk7CisKKyAgZnAgPSBncnVi
X3V0aWxfZm9wZW4gKGRldmljZSwgInIrYiIpOworCisgIGlmIChmcCA9PSBOVUxMKQorICAgIGdy
dWJfdXRpbF9lcnJvciAoXygiY2Fubm90IG9wZW4gYCVzJzogJXMiKSwgZGV2aWNlLCBzdHJlcnJv
ciAoZXJybm8pKTsKKworICBpZiAoZnNlZWsgKGZwLCBvZmZzZXQsIFNFRUtfU0VUKSA8IDApCisg
ICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgc2VlayBgJXMnOiAlcyIpLCBkZXZpY2UsIHN0
cmVycm9yIChlcnJubykpOworCisgIGlmIChmd3JpdGUgKGdydWJfZW52YmxrX2J1ZmZlciAoZW52
YmxrKSwgMSwgZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSwgZnApICE9IGdydWJfZW52YmxrX3Np
emUgKGVudmJsaykpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgd3JpdGUgdG8gYCVz
JzogJXMiKSwgZGV2aWNlLCBzdHJlcnJvciAoZXJybm8pKTsKKworICBncnViX3V0aWxfZmlsZV9z
eW5jIChmcCk7CisgIGZjbG9zZSAoZnApOworfQorCiBzdGF0aWMgdm9pZAogc2V0X3ZhcmlhYmxl
cyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKLS0gCjIuNTEu
MAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
