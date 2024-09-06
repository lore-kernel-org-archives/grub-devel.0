Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0D29CE7AF3
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV1S-0006eK-M8; Fri, 06 Sep 2024 05:12:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1R-0006Z0-LT
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:53 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1P-0002op-TL
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:53 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-42c828c8863so14069585e9.3
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:12:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613970; x=1726218770; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/sGcmpu6S3uTjeigLQ9Eh57K2scK8KMIyj55ENmoDgQ=;
 b=bCw4/WfdjbugEyXlrUTXU4IWI67SfX6NfqlZpgZ3UfAmgtvf9v7aOQZrOJOayG5aC6
 alKQf7mES9knmPsbMm86dOCffzowa69jVu1CW998TAQMLZLT/VdXYVAFSu5aJsZYD6/P
 U7uTIXXDKZUsdUAzqjgJcrgOXZlGLRFWYaVzVTx/bp6wj++v+fk6PQAo3s5RgSQjifK2
 wB+ZUJyi716c+1Eg5TGweUE5NF5uFgGLm/kuNOY1Mnonuyt+afqRZJcWW+YlFWdgMnbY
 wojoQnk8qvqppvsh38awOaJ7CQQezN89hjiPo24jLJWU4Dh80Vx3XUlTK7kQydG12kda
 ZaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613970; x=1726218770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/sGcmpu6S3uTjeigLQ9Eh57K2scK8KMIyj55ENmoDgQ=;
 b=bUENUJ9nbMkdDOnBgnfPfOwKIiHzmZsmLlvJUDLoPNGRUr2HtNM8eWaOQG9bXU69+B
 y46TkrddIMXWX4EKj28CNCjWdvDHalH7sfsmZ4CTBMKqTBB9it2HksgO1LwyKFCcPn4a
 26D4InhYvx/4m0svgMVuS/NFaHN7RnO1Tc9cIr1flP+jJ/jgZ0wEJZx7hVLMxjH4SkFN
 Z18w2kcm+C9ca4FVTSOys/QrgP6weoB+XbKmzKS7tvOR37KcCjnPAn/oQZOzOnXnvQB7
 rLd/ytK+aKNoGa2bGCFlF3vCq1umS8NLI6vb8piuoVCi4Y/vvSQ9VegHSH0s/GVe/7yy
 hOrw==
X-Gm-Message-State: AOJu0YxapxETiSeJyloQNHgPHL2ZGhyaSL9miPLKyJV8VH7uw4zumA4J
 fwbIaLmUCsWVGpc09q9cX9lwUyKLVIcaNS789N46fdVqZXoI03Ak+vHDIhpGw2mkuJ/qz1sCABn
 O1eI=
X-Google-Smtp-Source: AGHT+IGqpZPsmjk/yA8Zi8K/FnEpV9/uREZDVkSy+zGOH0/iasOHSMFc4AN4VHlAnZt1Uhox1DPzeg==
X-Received: by 2002:adf:dd81:0:b0:371:8eb3:603a with SMTP id
 ffacd0b85a97d-378895de693mr1369763f8f.27.1725613970285; 
 Fri, 06 Sep 2024 02:12:50 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-206ae95a51csm39743465ad.117.2024.09.06.02.12.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:12:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 27/33] cryptodisk: Fallback to passphrase
Date: Fri,  6 Sep 2024 17:11:19 +0800
Message-Id: <20240906091125.11570-28-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=glin@suse.com; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCklmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCnRvIGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuCgpCZWZvcmUgcmVxdWVzdGluZyB0aGUg
cGFzc3BocmFzZSwgdGhlIGVycm9yIGZyb20gdGhlIGtleSBwcm90ZWN0b3IocykKaGFzIHRvIGJl
IGNsZWFyZWQsIG9yIHRoZSBsYXRlciBjb2RlIChlLmcuLCBMVUtTIGNvZGUpIG1heSBzdG9wIGFz
CidncnViX2Vycm5vJyBpcyBzZXQuIFRoaXMgY29tbWl0IHByaW50cyBlcnJvciBmcm9tIHRoZSBr
ZXkgcHJvdGVjdG9yKHMpCmFuZCBzZXRzICdncnViX2Vycm5vJyB0byAnR1JVQl9FUlJfTk9ORScg
dG8gaGF2ZSBhIGZyZXNoIHN0YXJ0LgoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBDb2xwIDxwYXRy
aWNrLmNvbHBAb3JhY2xlLmNvbT4KU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Ci0t
LQogZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jIHwgMjMgKysrKysrKysrKysrKysrKysrKysr
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAyMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5
cHRvZGlzay5jCmluZGV4IDZmNzM5NDk0Mi4uNDIxOWYxZmI2IDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvZGlzay9jcnlwdG9kaXNrLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCkBA
IC0xMTY3LDYgKzExNjcsMTAgQEAgZ3J1Yl9jcnlwdG9kaXNrX3NjYW5fZGV2aWNlX3JlYWwgKGNv
bnN0IGNoYXIgKm5hbWUsCiAJICByZXQgPSBjci0+cmVjb3Zlcl9rZXkgKHNvdXJjZSwgZGV2LCBj
YXJncyk7CiAJICBpZiAocmV0ICE9IEdSVUJfRVJSX05PTkUpCiAJICAgIHsKKwkgICAgICAvKiBS
ZXNldCBrZXkgZGF0YSB0byB0cmlnZ2VyIHRoZSBwYXNzcGhyYXNlIHByb21wdCBsYXRlciAqLwor
CSAgICAgIGNhcmdzLT5rZXlfZGF0YSA9IE5VTEw7CisJICAgICAgY2FyZ3MtPmtleV9sZW4gPSAw
OworCiAJICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3VyY2UtPnBhcnRp
dGlvbik7CiAJICAgICAgZ3J1Yl9kcHJpbnRmICgiY3J5cHRvZGlzayIsCiAJCQkgICAgInJlY292
ZXJlZCBhIGtleSBmcm9tIGtleSBwcm90ZWN0b3IgJXMgYnV0IGl0ICIKQEAgLTExOTIsNyArMTE5
Niw2IEBAIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25zdCBjaGFyICpuYW1l
LAogCQkgIHNvdXJjZS0+bmFtZSwgc291cmNlLT5wYXJ0aXRpb24gIT0gTlVMTCA/ICIsIiA6ICIi
LAogCQkgIHBhcnQgIT0gTlVMTCA/IHBhcnQgOiBOXygiVU5LTk9XTiIpLCBkZXYtPnV1aWQpOwog
ICAgICAgZ3J1Yl9mcmVlIChwYXJ0KTsKLSAgICAgIGdvdG8gZXJyb3I7CiAgICAgfQogCiAgIGlm
IChjYXJncy0+a2V5X2xlbikKQEAgLTEyMDcsNiArMTIxMCwyNCBAQCBncnViX2NyeXB0b2Rpc2tf
c2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKICAgICAgIHVuc2lnbmVkIGxvbmcg
dHJpZXMgPSAzOwogICAgICAgY29uc3QgY2hhciAqdHJpZXNfZW52OwogCisgICAgICAvKgorICAg
ICAgICogUHJpbnQgdGhlIGVycm9yIGZyb20ga2V5IHByb3RlY3RvcnMgYW5kIGNsZWFyIGdydWJf
ZXJybm8uCisgICAgICAgKgorICAgICAgICogU2luY2UgJy0tcHJvdGVjdG9yJyBjYW5ub3QgY29l
eGlzdCB3aXRoICctLXBhc3N3b3JkJyBhbmQKKyAgICAgICAqICctLWtleS1maWxlJywgaW4gY2Fz
ZSBrZXkgcHJvdGVjdG9ycyBmYWlsLCBvbmx5CisgICAgICAgKiAiY2FyZ3MtPmtleV9sZW4gPT0g
MCIgaXMgZXhwZWN0ZWQsIHNvIGNyeXB0b21vdW50IGZhbGxzIGJhY2sKKyAgICAgICAqIGhlcmUg
dG8gcmVxdWVzdCB0aGUgcGFzc3BocmFzZS4KKyAgICAgICAqCisgICAgICAgKiBUbyBhdm9pZCB0
aGUgZXJyb3IgZnJvbSBrZXkgcHJvdGVjdG9ycyBzdG9wcyB0aGUgZnVydGhlciBjb2RlLAorICAg
ICAgICogcHJpbnQgdGhlIGVycm9yIHRvIG5vdGlmeSB0aGUgdXNlciB3aHkga2V5IHByb3RlY3Rv
cnMgZmFpbCBhbmQKKyAgICAgICAqIGNsZWFyIGdydWJfZXJybm8gdG8gaGF2ZSBhIGZyZXNoIHN0
YXJ0LgorICAgICAgICovCisgICAgICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FKQor
CXsKKwkgIGdydWJfcHJpbnRfZXJyb3IgKCk7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9O
RTsKKwl9CisKICAgICAgIGFza3Bhc3MgPSAxOwogICAgICAgY2FyZ3MtPmtleV9kYXRhID0gZ3J1
Yl9tYWxsb2MgKEdSVUJfQ1JZUFRPRElTS19NQVhfUEFTU1BIUkFTRSk7CiAgICAgICBpZiAoY2Fy
Z3MtPmtleV9kYXRhID09IE5VTEwpCi0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
