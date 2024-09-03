Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5309DCD342C
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 08:02:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slOTw-0007cJ-PB; Tue, 03 Sep 2024 04:01:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOTB-0006yh-Gr
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:00:59 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOT6-0004W6-Gm
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:00:53 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-a86a37208b2so569971566b.0
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 01:00:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1725350449; x=1725955249; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GpooqWVi9xFGdyJIXrxfsEeyErqE3BLd1Q5LP/PPOgA=;
 b=TNqTXF5YmRJbvDa4tggC5cT+JM29qawHi8CuYZH8+Qu+KuDKWsqCiwb5lt/VcA/aCv
 udMe+zw21UkpSbDijqqkUTEXbcqwuXqWAtk+VzgRjCkig6WDxz8ntijIZ8dGF3rKF00j
 foyJF5t4lG6iTUoSvuZDlNFRjQ0d1GWWa7QOA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725350449; x=1725955249;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GpooqWVi9xFGdyJIXrxfsEeyErqE3BLd1Q5LP/PPOgA=;
 b=PPDqC2/PG/gjZWylSuTKMnCBM4RadV5tMlxvIeVk4cMPIUFKbZMEtj4CHFywPgaSLs
 8WJBFR0TnxSO/yz9wKKU0qx2TnDhnnTOA66eDfZWQDwxCNkK7jRsacYWp24OU2PDAcVz
 fnVOmItpmtEAnKFfpu5M7i5BnW1FvO/CmfwLubmHRzjRSgvZT4f0dbSPHArCBrCwiAv/
 6ww9Wim9MSkomhduKtROTrtDZvmTSE6TTUmP7Cz5h7pOExx3TDhNhzzKEi5a/55DIKWr
 pmex82Gh1dI/uvprgRvvz3Hm3yaAh14u2MVZ2NFYdCAoT7nPuueB98avyGjU4h8YyLi7
 SfKg==
X-Gm-Message-State: AOJu0YyatZOxCfR5XqYEuLzMRHM4h2ASkvLtpzuLPj5FMvPHKJn4UNy6
 XexR7KhiqnS+nAUq4lmsML+2e6ypnrl4uqRu/Mvu4b14vVprTSJ4cWn5Jm/LYjDkVmSu3U5N5Cl
 f
X-Google-Smtp-Source: AGHT+IGiE0/9lgmEvvfU+KECEU3hHTmkfXQVGp2XTOCa2yToJrWV3VrBkRTW0N3IjNycXh83C8EdAw==
X-Received: by 2002:a17:907:e92:b0:a86:81b8:543f with SMTP id
 a640c23a62f3a-a897fad6921mr1042216566b.64.1725350449225; 
 Tue, 03 Sep 2024 01:00:49 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a89891d80fcsm650902966b.181.2024.09.03.01.00.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 01:00:47 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] loader/efi: Reuse len variable
Date: Tue,  3 Sep 2024 09:00:28 +0100
Message-ID: <20240903080033.2047077-2-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
References: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x631.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29t
PgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA1ICsrKy0tCiAxIGZpbGUgY2hh
bmdlZCwgMyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmlu
ZGV4IDgwM2QyNTQxZC4uMWZmYmNmOWNlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2Vm
aS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTIyNiw3ICsy
MjYsNyBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIs
IGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRp
b25zX3NpemUgPSBsZW4gPQogICAgIChncnViX3N0cmxlbiAoYXJncykgKyAxKSAqIHNpemVvZiAo
Z3J1Yl9lZmlfY2hhcjE2X3QpOwogICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucyA9Ci0gICAg
Z3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChHUlVCX0VGSV9CWVRFU19UT19QQUdFUyAobG9h
ZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSkpOworICAgIGdydWJfZWZpX2FsbG9jYXRlX2Fu
eV9wYWdlcyAoR1JVQl9FRklfQllURVNfVE9fUEFHRVMgKGxlbikpOwogICBpZiAoIWxvYWRlZF9p
bWFnZS0+bG9hZF9vcHRpb25zKQogICAgIHJldHVybiBncnViX2Vycm5vOwogCkBAIC0yNDAsNyAr
MjQwLDggQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChncnViX2FkZHJfdCBhZGRy
LCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogICAvKiBXaGVuIHN1Y2Nlc3NmdWwsIG5v
dCByZWFjaGVkICovCiAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgInN0YXJ0X2ltYWdl
KCkgcmV0dXJuZWQgMHglIiBQUkl4R1JVQl9FRklfVUlOVE5fVCwgc3RhdHVzKTsKICAgZ3J1Yl9l
ZmlfZnJlZV9wYWdlcyAoKGdydWJfYWRkcl90KSBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucywK
LQkJICAgICAgIEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0
aW9uc19zaXplKSk7CisJCSAgICAgICBHUlVCX0VGSV9CWVRFU19UT19QQUdFUyAobGVuKSk7Cisg
IGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zID0gTlVMTDsKIHVubG9hZDoKICAgYi0+dW5sb2Fk
X2ltYWdlIChpbWFnZV9oYW5kbGUpOwogCi0tIAoyLjQ2LjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
