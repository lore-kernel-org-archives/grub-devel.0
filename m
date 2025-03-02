Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86E1CC282CD
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 05:16:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tobgQ-0001KU-24; Sun, 02 Mar 2025 00:16:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgO-0001Jp-60
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:08 -0500
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgM-00021W-LX
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:07 -0500
Received: by mail-qk1-x72c.google.com with SMTP id
 af79cd13be357-7be6fdeee35so663116185a.1
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 21:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740892565;
 x=1741497365; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=L2lCzGw/xgUn5xX5PBrvDFbpHMPSzqX8dvHktbidKZU=;
 b=X05TYXCherqETQeiUZjEgSspXIMrvMM+PNpVNmrp6zipzDELXAo5fMpOcdb9v53Rd9
 nPMingGDFaYmd1IKWeX/iwBRRT2sr/awcCOauoF0W5FkeWlAOQ29FgdZX+iDzZgDmTYj
 NLU8NS5pCb8z8StbuuUJABenPMm/RYtKynor2NpVQTWpPt/Sto8pt6vzAlq0UrFkKsu0
 7d4a9EYkfqVpJwGESGDmkDETV5VNLu0TkzN3gOx+UCVX+jyleiTmUe97H+Uim9ZbEAZj
 fTjIHN1+/MGT3CKp0Y89om1T+A0ADcZwT0wq8h9cfZU+S41v+WVT2XV0looqCg739zia
 9PYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740892565; x=1741497365;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=L2lCzGw/xgUn5xX5PBrvDFbpHMPSzqX8dvHktbidKZU=;
 b=B/LQdns1WMzJHNYLK2Fk0oIvkJIPVz71KkNxp+tfQEJ/tZb7URcYV4npPgQhpAmd1Y
 qcBArYMjcpNGk+g5SyIQ6LEovFp+g5YpCprFg565HaJERidVxZbzoWa3oYiLMm2jX3Rp
 VaspXno1VLmSMfHRB/FoaETQ3q8wL79EM6Pso9Zaf0fpHuOmIvrxdqbDgabV3lPUlaPi
 CEfHCMsLpTQPLy+Z5RdmLARcqXj6XwtaPjQBgCdt9k+wOcHYcfMDz71gJZbsZLwoKA7x
 zQQiYC82NhxQHnMEKRLSultKpDUAeW6ZyLC80XHdVVXZycoCsUSpzGf40d9s68w2WqGI
 OcZg==
X-Gm-Message-State: AOJu0Yygi+caItUar4mGJ22gCvZ7fYmYPSmADXUt+ImM7YMIug0atiKB
 hcQLfVclCmmXbCJwp5Nkt8kXbAph2yGYNRx9ko0mnnifY6CO5BXRP2HTnFoaaWiynej3dCm8+oM
 =
X-Gm-Gg: ASbGnctLOddn240bYYMPNbrJlgPxB44ndlnf3E8Nx8HoyI5syj79CA2Oc2rX9FuJQRb
 +ajVwKXdzbZRFTzHT6OG3i8WOSFqHMT57JDn9zlzE4dEzBEdCyjBAuTWQvjm1dqXIQojDX5SVtM
 U1MT/vw6+Q7Oh28pPrGM4og/VkgbiWkSjGOejW8wwce4cov/e1MsD4iMRhKNdE2gDP+XhROA339
 RgKPIQG8J/oa/RLvdEz3/1jtlxJALqhQk7Ng+Aqj79OuWMWBVA1W8p9p5Sd3ISSM9GI5fO2I2ON
 Ybk696fXkKAztyHBVIQoLzJWgNqxP7VEwEP63r3STz6mg90m9ubW8c3UpWF0zM6FoQ==
X-Google-Smtp-Source: AGHT+IHBBMwtUhuqT7SVN378WrVXLjZQ4ECM2q2zCOHzLzst47roCwB+Qx43UIfDfWVfxxgqfUmYnQ==
X-Received: by 2002:a05:620a:424e:b0:7c2:3265:4b34 with SMTP id
 af79cd13be357-7c39c499135mr1181709685a.10.1740892565062; 
 Sat, 01 Mar 2025 21:16:05 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c395c5376bsm405813085a.37.2025.03.01.21.16.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 21:16:03 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 3/6] commands/ls: Show modification time for file paths
Date: Sat,  1 Mar 2025 23:15:34 -0600
Message-Id: <01532280401b14a05686d5da382c6fa92a5f9ce6.1740892196.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740892196.git.development@efficientek.com>
References: <cover.1740892196.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIG1vZGlmaWNhdGlvbiB0aW1lIGZvciBwYXRocyB0byBmaWxlcyB3YXMgbm90IGJlaW5nIHBy
aW50ZWQgYmVjYXVzZQp0aGUgZ3J1Yl9kaXJob29rX2luZm8sIHdoaWNoIGNvbnRhaW5zIHRoZSBt
dGltZSwgd2FzIGluaXRpYWxpemVkIHRvIE5VTEwuCkluc3RlYWQgb2YgY2FsbGluZyBwcmludF9m
aWxlKCkgZGlyZWN0bHksIHVzZSBmcy0+ZnNfZGlyKCkgdG8gY2FsbApwcmludF9maWxlKCkgd2l0
aCBhIHByb3Blcmx5IGZpbGxlZCBpbiBncnViX2Rpcmhvb2tfaW5mby4gVGhpcyBoYXMgdGhlCmFk
ZGVkIGJlbmVmaXQgb2YgcmVkdWNpbmcgY29kZSBjb21wbGV4aXR5LgoKU2lnbmVkLW9mZi1ieTog
R2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNv
cmUvY29tbWFuZHMvbHMuYyB8IDM0ICsrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCAxOCBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dydWItY29yZS9jb21tYW5kcy9scy5j
CmluZGV4IDJlYWVmYWY5MDI3YS4uMWI0NDdhY2Y3YzM0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
Y29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwpAQCAtODcsNiArODcs
NyBAQCBncnViX2xzX2xpc3RfZGV2aWNlcyAoaW50IGxvbmdsaXN0KQogc3RydWN0IGdydWJfbHNf
bGlzdF9maWxlc19jdHgKIHsKICAgY2hhciAqZGlybmFtZTsKKyAgY2hhciAqZmlsZW5hbWU7CiAg
IGludCBhbGw7CiAgIGludCBodW1hbjsKICAgaW50IGxvbmdsaXN0OwpAQCAtMTAyLDYgKzEwMyw5
IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9k
aXJob29rX2luZm8gKmluZm8sCiAgIGlmICgoISBjdHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09
ICcuJykpCiAgICAgcmV0dXJuIDA7CiAKKyAgaWYgKChjdHgtPmZpbGVuYW1lICE9IE5VTEwpICYm
IChncnViX3N0cmNtcCAoZmlsZW5hbWUsIGN0eC0+ZmlsZW5hbWUpICE9IDApKQorICAgIHJldHVy
biAwOworCiAgIGlmICghIGN0eC0+bG9uZ2xpc3QpCiAgICAgewogICAgICAgZ3J1Yl9wcmludGYg
KCIlcyVzICIsIGZpbGVuYW1lLCBpbmZvLT5kaXIgPyAiLyIgOiAiIik7CkBAIC0yMTAsNiArMjE0
LDcgQEAgZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGlu
dCBhbGwsIGludCBodW1hbikKICAgICB7CiAgICAgICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVz
X2N0eCBjdHggPSB7CiAJLmRpcm5hbWUgPSBkaXJuYW1lLAorCS5maWxlbmFtZSA9IE5VTEwsCiAJ
LmFsbCA9IGFsbCwKIAkuaHVtYW4gPSBodW1hbiwKIAkubG9uZ2xpc3QgPSBsb25nbGlzdApAQCAt
MjIwLDMwICsyMjUsMjMgQEAgZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQg
bG9uZ2xpc3QsIGludCBhbGwsIGludCBodW1hbikKICAgICAgIGlmIChncnViX2Vycm5vID09IEdS
VUJfRVJSX0JBRF9GSUxFX1RZUEUKIAkgICYmIHBhdGhbZ3J1Yl9zdHJsZW4gKHBhdGgpIC0gMV0g
IT0gJy8nKQogCXsKLQkgIC8qIFBBVEggbWlnaHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLwotCSAg
Y2hhciAqcDsKLQkgIGdydWJfZmlsZV90IGZpbGU7Ci0JICBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2lu
Zm8gaW5mbzsKLQkgIGdydWJfZXJybm8gPSAwOwotCi0JICBmaWxlID0gZ3J1Yl9maWxlX29wZW4g
KGRpcm5hbWUsIEdSVUJfRklMRV9UWVBFX0dFVF9TSVpFCi0JCQkJIHwgR1JVQl9GSUxFX1RZUEVf
Tk9fREVDT01QUkVTUyk7Ci0JICBpZiAoISBmaWxlKQotCSAgICBnb3RvIGZhaWw7CisJICAvKgor
CSAgICogUmVzZXQgZXJybm8gYXMgaXQgaXMgY3VycmVudGx5IHNldCwgYnV0IHdpbGwgY2F1c2Ug
c3Vic2VxdWVudCBjb2RlCisJICAgKiB0byB0aGluayB0aGVyZSBpcyBhbiBlcnJvci4KKwkgICAq
LworCSAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAKLQkgIGdydWJfZmlsZV9jbG9zZSAo
ZmlsZSk7Ci0KLQkgIHAgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcvJyk7Ci0JICBpZiAocCA9
PSBOVUxMKQorCSAgLyogUEFUSCBtaWdodCBiZSBhIHJlZ3VsYXIgZmlsZS4gICovCisJICBjdHgu
ZmlsZW5hbWUgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcvJyk7CisJICBpZiAoY3R4LmZpbGVu
YW1lID09IE5VTEwpCiAJICAgIGdvdG8gZmFpbDsKLQkgICsrcDsKKwkgICsrKGN0eC5maWxlbmFt
ZSk7CiAKLQkgIGN0eC5kaXJuYW1lID0gZ3J1Yl9zdHJuZHVwIChkaXJuYW1lLCBwIC0gZGlybmFt
ZSk7CisJICBjdHguZGlybmFtZSA9IGdydWJfc3RybmR1cCAoZGlybmFtZSwgY3R4LmZpbGVuYW1l
IC0gZGlybmFtZSk7CiAJICBpZiAoY3R4LmRpcm5hbWUgPT0gTlVMTCkKIAkgICAgZ290byBmYWls
OwogCi0JICBncnViX21lbXNldCAoJmluZm8sIDAsIHNpemVvZiAoaW5mbykpOwotCSAgcHJpbnRf
ZmlsZSAocCwgJmluZm8sICZjdHgpOworCSAgKGZzLT5mc19kaXIpIChkZXYsIGN0eC5kaXJuYW1l
ICsgKHBhdGggLSBkaXJuYW1lKSwgcHJpbnRfZmlsZSwgJmN0eCk7CiAKIAkgIGdydWJfZnJlZSAo
Y3R4LmRpcm5hbWUpOwogCX0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
