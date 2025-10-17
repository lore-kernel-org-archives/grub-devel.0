Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BAED1CCD195
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:04:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gLo-0005Yq-9k; Fri, 17 Oct 2025 05:02:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLi-0005WP-Mv
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:10 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLb-0007Zh-6T
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:09 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3ed20bdfdffso1557205f8f.2
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691719; x=1761296519; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Y7pHFYgQHhYkKPl0UE2V7iyS0pUsp9X5C7bt4+oVsyA=;
 b=QsfEgr9fKnZou+NrCCVwgQSpNQb/WfTEIAnnXM22OzrEBFaWKL+W0fMtYSJ4upz7iA
 qbyIhhh8w0Im1BcjFrEDV7wzNLAZ/ZIWzbcWjvOT637cqMTMHuB7rtg3BCjuRjA6mWpP
 KY6qCHLKgucJgAKtNpywUf3+lo6VSzclciVBSShP1X23seoZavYcWYvqWFJWHflErQYH
 96rWUxOxRdGJiAxniRounswEurkDmmRq/dFVydPQO+gT/G8l9n1Z695FrvGnybg+mFmm
 7gsmZbTxgHcyMYbD06/6niLFqp+bi8ll5UnfeIOSi5NxdfhioAb+VWCWEPenzZF7BWQB
 zfrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691719; x=1761296519;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Y7pHFYgQHhYkKPl0UE2V7iyS0pUsp9X5C7bt4+oVsyA=;
 b=dhFeQAq0prxm1ZWCq6ae5jVT+deVkB1BHqWunHNJA689M+HLSwlZ2Co8jS8O914aRS
 tTpknRDDFavyj8VFDpRI9rcAvtvM4JGleMfAnfK0A2o80kyfhMAogXxEvvJ84Df1Ud52
 dwN3HHk90PCVOnH4LDPSNb3CHqfTj0R2XPvRaFQWy44bkIWR/08xB2a3jRMHSQpOwIsb
 XmyKR7lsgbm9wvQtNzY7O215wcxGocra03m+ynLVLKf/KBnsJEjSslnMpcCpngNferCP
 Jtxc2WIkZCOa5NuNOealvuiGRzom65yIE9oLa8gtXdCRIdwfFFyqpRW7baL+oUyf+bzb
 gPNw==
X-Gm-Message-State: AOJu0Yyufi10OUXmOrvau7DU/hw696Zul5dp1AbBcan+fjN2GSMCBGBd
 1H0GI5m+VgQHAhbDCA3hRvC04kydw/xYYcvOYOzfAJbWn7EWtw/TqLKp2F75vaKOoc8ZMhp8En7
 ggBr4
X-Gm-Gg: ASbGnctXgCow66Ss1x3UEX6zvmwUk0shkMoyTrYs6AFLnyKNCkYYAYK4t6WLbQgtYDl
 a1hWEa9ni5kf4bTKHueH7Skhat59ZFENPC5veuGGYqHA55qIm8cQdcmRh/W0eUDYy3iL0f20LrL
 juikLHMtdgu2w1mhIHDrun8CLGXyJ/CEscgeYSjb3U1bHuNAKoFuyfJnK/YIak/jnBgVJtGE1AZ
 HBpxjdj/orgUzuSTgt1ncopPEfmsHi+J7KkMhNeQXPT8Wkq3umk6pBaKYuEeXfUmTX2e/s/vSXh
 wnM5s2AtxP3/6rcjzZtzvyts5STBujhAWFkp6mXBGrZ7wqc2iL8q62CfEkTAnuk+ypufQUIZlKe
 G7gP/QlPB8vJBix9zxy/Id4sLNYv7270IhbPpC35I7f2Gc65BvPzmIzSNb194aFOB3D8/ohbXqx
 J0x2hQYAEKAqUPXPr8dk8jQv9UVcsfN8vKa1b6LMm3T9Yf4x6OTcOj+bccGFO7ODE35+UnkqOpJ
 4oQF34=
X-Google-Smtp-Source: AGHT+IFckpRIo3v4TmdUszN03m5QvYzHL3+wfQafXiL4MA4dyirOphcdXIB2rZBO+IVcG+F4L76QrQ==
X-Received: by 2002:a05:6000:24c9:b0:427:6a4:93d0 with SMTP id
 ffacd0b85a97d-42706a49731mr1084863f8f.59.1760691718672; 
 Fri, 17 Oct 2025 02:01:58 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-b6a6b3b697fsm1516548a12.42.2025.10.17.02.01.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:01:58 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 04/12] util/grub-editenv: add fs_envblk write helper
Date: Fri, 17 Oct 2025 17:01:35 +0800
Message-ID: <20251017090143.326215-5-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mchang@suse.com; helo=mail-wr1-x434.google.com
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
L2dydWItZWRpdGVudi5jCmluZGV4IDdjMDEwNTE4OC4uYzFhOGE1MTE3IDEwMDY0NAotLS0gYS91
dGlsL2dydWItZWRpdGVudi5jCisrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKQEAgLTEyOCw5ICsx
MjgsMTEgQEAgc3RydWN0IGZzX2VudmJsa19zcGVjIHsKIHR5cGVkZWYgc3RydWN0IGZzX2VudmJs
a19zcGVjIGZzX2VudmJsa19zcGVjX3Q7CiAKIHN0YXRpYyBncnViX2VudmJsa190IGZzX2VudmJs
a19vcGVuIChncnViX2VudmJsa190IGVudmJsayk7CitzdGF0aWMgdm9pZCBmc19lbnZibGtfd3Jp
dGUgKGdydWJfZW52YmxrX3QgZW52YmxrKTsKIAogc3RydWN0IGZzX2VudmJsa19vcHMgewogICBn
cnViX2VudmJsa190ICgqb3BlbikgKGdydWJfZW52YmxrX3QpOworICB2b2lkICgqd3JpdGUpIChn
cnViX2VudmJsa190KTsKIH07CiB0eXBlZGVmIHN0cnVjdCBmc19lbnZibGtfb3BzIGZzX2VudmJs
a19vcHNfdDsKIApAQCAtMTQyLDcgKzE0NCw4IEBAIHN0cnVjdCBmc19lbnZibGsgewogdHlwZWRl
ZiBzdHJ1Y3QgZnNfZW52YmxrICpmc19lbnZibGtfdDsKIAogc3RhdGljIGZzX2VudmJsa19vcHNf
dCBmc19lbnZibGtfb3BzID0gewotICAub3BlbiA9IGZzX2VudmJsa19vcGVuCisgIC5vcGVuID0g
ZnNfZW52YmxrX29wZW4sCisgIC53cml0ZSA9IGZzX2VudmJsa193cml0ZQogfTsKIAogLyoKQEAg
LTM3OCw2ICszODEsMzkgQEAgd3JpdGVfZW52YmxrIChjb25zdCBjaGFyICpuYW1lLCBncnViX2Vu
dmJsa190IGVudmJsaykKICAgZmNsb3NlIChmcCk7CiB9CiAKK3N0YXRpYyB2b2lkCitmc19lbnZi
bGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52YmxrKQoreworICBGSUxFICpmcDsKKyAgY29uc3Qg
Y2hhciAqZGV2aWNlOworICBvZmZfdCBvZmZzZXQ7CisgIHNpemVfdCBzaXplOworCisgIGlmIChl
bnZibGsgPT0gTlVMTCkKKyAgICByZXR1cm47CisKKyAgZGV2aWNlID0gZnNfZW52YmxrLT5kZXY7
CisgIG9mZnNldCA9IGZzX2VudmJsay0+c3BlYy0+b2Zmc2V0OworICBzaXplID0gZnNfZW52Ymxr
LT5zcGVjLT5zaXplOworCisgIGlmIChncnViX2VudmJsa19zaXplIChlbnZibGspID4gc2l6ZSkK
KyAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFs
bCIpKTsKKworICBmcCA9IGdydWJfdXRpbF9mb3BlbiAoZGV2aWNlLCAicitiIik7CisKKyAgaWYg
KGZwID09IE5VTEwpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgb3BlbiBgJXMnOiAl
cyIpLCBkZXZpY2UsIHN0cmVycm9yIChlcnJubykpOworCisgIGlmIChmc2VlayAoZnAsIG9mZnNl
dCwgU0VFS19TRVQpIDwgMCkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCBzZWVrIGAl
cyc6ICVzIiksIGRldmljZSwgc3RyZXJyb3IgKGVycm5vKSk7CisKKyAgaWYgKGZ3cml0ZSAoZ3J1
Yl9lbnZibGtfYnVmZmVyIChlbnZibGspLCAxLCBncnViX2VudmJsa19zaXplIChlbnZibGspLCBm
cCkgIT0gZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8o
ImNhbm5vdCB3cml0ZSB0byBgJXMnOiAlcyIpLCBkZXZpY2UsIHN0cmVycm9yIChlcnJubykpOwor
CisgIGdydWJfdXRpbF9maWxlX3N5bmMgKGZwKTsKKyAgZmNsb3NlIChmcCk7Cit9CisKIHN0YXRp
YyB2b2lkCiBzZXRfdmFyaWFibGVzIChjb25zdCBjaGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAq
YXJndltdKQogewotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
