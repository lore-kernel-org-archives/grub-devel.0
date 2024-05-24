Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F53EC25B79
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:06:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASkR-0004DO-Qj; Fri, 24 May 2024 07:06:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASjX-0003Ph-Ua
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:13 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASjR-0001hP-1P
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:10 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id B4AFC424D4
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548659;
 bh=17VaQnBun8a09z+oummfRuV7ZSaeX2irMC2+zStgHYg=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=s+4k6eO/PUJA6RI5TjtSWRy5QtajY17Oy4AIy83DpV3l9+RhQHgnUX9VVQkOjNHuX
 9u32XGs+0/EU8GLkNyo1nBnPhh47yPWf1NtJDXQEGOl4gT2qEDdEpKSDv3x6Yscubl
 1UNEpzuRz2gbhVPWvFvYp/u6l+jTczha3IG4ymzcyCq+RDUzg3DjwEWn7uwtKIh6gi
 H0YWzLjIQf87dyyYFssvAlqqYHwVoKANqeXie5GIrXUd9RqdVlqrYN7hMiBFd7TDhB
 MEi/HNJIVggmjn7mQEhBm0APx1dnBQJlqiMF3DvLAw1dIzGKNZrlkav0m0vABxtqCy
 cfdJimSeBJfDQ==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-35508103145so100259f8f.3
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548653; x=1717153453;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=17VaQnBun8a09z+oummfRuV7ZSaeX2irMC2+zStgHYg=;
 b=fl47KhpsGzS5NhXb+t75vsVVLKV3wgDNjtfj9vdmxFwI3DJFZGLNrXHh2d1LuNm3jb
 BI6wkcIBjSgb+DtizxLeq6R/DKo/e1B2nUmiS1aRNeNvkKZ4vo07jAZfNXSifyAl5sOD
 Nr0Dw0QEImf63wzYHO62kpyysI/kUDHg9DYbTcXlBP1AD2Qa54TWZnNOxu/dHQHjEjW/
 MTErvN85qhAxBy28ZvvMgvire9bSowoUvsN2kC4bLvBJ8j+C6eQCNx7v9pmfo/XnJr5n
 Dx3JB4R6q2358iWfZTDiAJn6Jaqc5pJQp+XNxiWKHM0XzHFGCDMJqVTR5z5rOyya7XAI
 kmMQ==
X-Gm-Message-State: AOJu0Yx+d4pCnKqe6e/z7UH/7cvSY9srmnyDkk0nRTIxF4sUSZKuAXVq
 8tby7V6WWXBs2eIRNxdNUPbNr1cXUW2ATnpkWIBpkkWt6KZctJoUl/sVP7vQ15R5s6jYtaK4m1T
 wjAafVS4c1eRUeEAfe3gRyAq9QpLa4ujefH0p/ikw5eKTHULvU/phDZ+/FpN8vI+sBS9oppmEcL
 g=
X-Received: by 2002:adf:e642:0:b0:354:f724:6419 with SMTP id
 ffacd0b85a97d-35527056967mr1497699f8f.8.1716548652872; 
 Fri, 24 May 2024 04:04:12 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IE4aU5+LW8hO375DV/j40Txf4FsjweKKbuFKa5T9eOThd4JyXbPLuvs1K7EQyUrhrH1BPwqWA==
X-Received: by 2002:adf:e642:0:b0:354:f724:6419 with SMTP id
 ffacd0b85a97d-35527056967mr1497688f8f.8.1716548652687; 
 Fri, 24 May 2024 04:04:12 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:12 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 12/15] mm: Fixup bogus assumptions about types sizes in format
 strings
Date: Fri, 24 May 2024 12:03:59 +0100
Message-Id: <20240524110402.203880-13-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240524110402.203880-1-mate.kukri@canonical.com>
References: <20240524110402.203880-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

U2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0K
IGdydWItY29yZS9rZXJuL2VmaS9tbS5jIHwgOCArKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDQg
aW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vy
bi9lZmkvbW0uYyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCmluZGV4IDQ2ZjIyNjZlMS4uMTA2
NDAzNmY0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYworKysgYi9ncnViLWNv
cmUva2Vybi9lZmkvbW0uYwpAQCAtNzQxLDcgKzc0MSw3IEBAIGdydWJfZ2V0X21lbV9hdHRycyAo
Z3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgZ3J1Yl91aW50NjRfdCAqYXR0cnMp
CiAgIGlmIChwaHlzYWRkciAmIDB4ZmZmIHx8IHNpemUgJiAweGZmZiB8fCBzaXplID09IDAgfHwg
YXR0cnMgPT0gTlVMTCkKICAgICB7CiAgICAgICBncnViX2RwcmludGYgKCJueCIsICIlcyBjYWxs
ZWQgb24gMHglIlBSSXhHUlVCX0FERFIiLTB4JSJQUkl4R1JVQl9BRERSIiBhbmQgYXR0cnMgJXBc
biIsCi0JCSAgICBfX2Z1bmNfXywgcGh5c2FkZHIsIHBoeXNhZGRyK3NpemUtMSwgYXR0cnMpOwor
CQkgICAgX19mdW5jX18sIChncnViX2FkZHJfdClwaHlzYWRkciwgKGdydWJfYWRkcl90KShwaHlz
YWRkcitzaXplLTEpLCBhdHRycyk7CiAgICAgICByZXR1cm4gMDsKICAgICB9CiAKQEAgLTc3NCw3
ICs3NzQsNyBAQCBncnViX3VwZGF0ZV9tZW1fYXR0cnMgKGdydWJfYWRkcl90IGFkZHIsIGdydWJf
c2l6ZV90IHNpemUsCiAgIGlmIChwaHlzYWRkciAmIDB4ZmZmIHx8IHNpemUgJiAweGZmZiB8fCBz
aXplID09IDApCiAgICAgewogICAgICAgZ3J1Yl9kcHJpbnRmICgibngiLCAiJXMgY2FsbGVkIG9u
IDB4JSJQUkl4R1JVQl9BRERSIi0weCUiUFJJeEdSVUJfQUREUiIgKyVzJXMlcyAtJXMlcyVzXG4i
LAotCQkgICAgX19mdW5jX18sIHBoeXNhZGRyLCBwaHlzYWRkciArIHNpemUgLSAxLAorCQkgICAg
X19mdW5jX18sIChncnViX2FkZHJfdClwaHlzYWRkciwgKGdydWJfYWRkcl90KShwaHlzYWRkciAr
IHNpemUgLSAxKSwKIAkJICAgIChzZXRfYXR0cnMgJiBHUlVCX01FTV9BVFRSX1IpID8gInIiIDog
IiIsCiAJCSAgICAoc2V0X2F0dHJzICYgR1JVQl9NRU1fQVRUUl9XKSA/ICJ3IiA6ICIiLAogCQkg
ICAgKHNldF9hdHRycyAmIEdSVUJfTUVNX0FUVFJfWCkgPyAieCIgOiAiIiwKQEAgLTc4NSw5ICs3
ODUsOSBAQCBncnViX3VwZGF0ZV9tZW1fYXR0cnMgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6
ZV90IHNpemUsCiAgICAgfQogCiAgIHVlZmlfc2V0X2F0dHJzID0gZ3J1Yl9tZW1fYXR0cnNfdG9f
dWVmaV9tZW1fYXR0cnMgKHNldF9hdHRycyk7Ci0gIGdydWJfZHByaW50ZiAoIm54IiwgInRyYW5z
bGF0aW5nIHNldF9hdHRycyBmcm9tIDB4JWx4IHRvIDB4JWx4XG4iLCBzZXRfYXR0cnMsIHVlZmlf
c2V0X2F0dHJzKTsKKyAgZ3J1Yl9kcHJpbnRmICgibngiLCAidHJhbnNsYXRpbmcgc2V0X2F0dHJz
IGZyb20gMHglIlBSSXhHUlVCX1VJTlQ2NF9UIiB0byAweCUiUFJJeEdSVUJfVUlOVDY0X1QiXG4i
LCBzZXRfYXR0cnMsIHVlZmlfc2V0X2F0dHJzKTsKICAgdWVmaV9jbGVhcl9hdHRycyA9IGdydWJf
bWVtX2F0dHJzX3RvX3VlZmlfbWVtX2F0dHJzIChjbGVhcl9hdHRycyk7Ci0gIGdydWJfZHByaW50
ZiAoIm54IiwgInRyYW5zbGF0aW5nIGNsZWFyX2F0dHJzIGZyb20gMHglbHggdG8gMHglbHhcbiIs
IGNsZWFyX2F0dHJzLCB1ZWZpX2NsZWFyX2F0dHJzKTsKKyAgZ3J1Yl9kcHJpbnRmICgibngiLCAi
dHJhbnNsYXRpbmcgY2xlYXJfYXR0cnMgZnJvbSAweCUiUFJJeEdSVUJfVUlOVDY0X1QiIHRvIDB4
JSJQUkl4R1JVQl9VSU5UNjRfVCJcbiIsIGNsZWFyX2F0dHJzLCB1ZWZpX2NsZWFyX2F0dHJzKTsK
ICAgaWYgKHVlZmlfc2V0X2F0dHJzKQogICAgIGVmaV9zdGF0dXMgPSBwcm90by0+c2V0X21lbW9y
eV9hdHRyaWJ1dGVzKHByb3RvLCBwaHlzYWRkciwgc2l6ZSwgdWVmaV9zZXRfYXR0cnMpOwogICBp
ZiAoZWZpX3N0YXR1cyA9PSBHUlVCX0VGSV9TVUNDRVNTICYmIHVlZmlfY2xlYXJfYXR0cnMpCi0t
IAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
