Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D256C25B78
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:35:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gsg-0003DA-8m; Thu, 16 May 2024 15:35:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gsd-0003Cm-Dp
 for grub-devel@gnu.org; Thu, 16 May 2024 15:35:08 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gsa-0007XW-4L
 for grub-devel@gnu.org; Thu, 16 May 2024 15:35:05 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-a59a0e4b773so368389466b.2
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:35:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715888100; x=1716492900; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SfDPWt46FFJumUff9wzW4L8qacIo5qvhkhkqOn+kjnc=;
 b=Ybh/S8dm/PfHm/uoiE6ZAhIr2G9PnEuLT7nugAYpTJKdMQUxRDhXMuLJbnXaYB2yDg
 V+wqdKSKTgKELtD3pQ+8aIP6dRKm5fwTObsLXSBuHIYOfHvutao4DdQbmuKtfIgo5QHl
 80uJ6RLw3hARnorj8K2UeJQ7KG231DUmSlrZ71/NM1Hm9pUCg9QjSlRZaUlD90DYF2ME
 4yHBOlIJLdoebi4COFW7HV70caPj3/uAF899vGqczK6hQsqFuiP2/+jE07yFGy52S3Iq
 nY/9VE+QklQBr11E0Y0YeikbaSYpbpF+6sMW62URKwWJyyQHfgVNTD9cg645HiadyRRV
 nRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715888100; x=1716492900;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SfDPWt46FFJumUff9wzW4L8qacIo5qvhkhkqOn+kjnc=;
 b=Nov9MAfgqgzeRWhAq/ezTotKcPGaOOvQb71yznwKwKYZQrwyuq8KbKJ8SX8xdds5tx
 PMgbtYgKh8osn5V+CUoH/y0QK+uC5JeSG57iTk4CGnE3ysw/RoufEgmzvXo+69bnbDgP
 vWwN4TGWsV16V/gs4BphdqRqpVMdoOkMyXTfMaVJrsPjZ2b4YQ2dpG0UC3GdfpPX8GwZ
 pw/Tcg9Z0HP8U+tiF86rz28+3VnMEMlrGbRcac6IMIRHTmawwUZX3th3hOrJYGt0Rnsl
 o3twliZLWNHQJn1BFWkTczELE5zzwUccnXMDNp1gOv3gEIdt3Iimb6265wvwsG/F4HGp
 5k5A==
X-Gm-Message-State: AOJu0YxwavuCe7ADsz8OSf0nWqOi/ixuYhU4CO/UcGNhtoP+2M2qaBXb
 C3zxA2yI4pfCfz8cU5OOgi+3dhyl055Ew4tOm5/9sDzFiNJD4ixzu/RI1LaN
X-Google-Smtp-Source: AGHT+IHS6HyWEwOS0HrUYm/R5Cbhz8fRP1wbTAjKjW/qBJ2h66pK7QNLARPJm6H3gmYtCXkzUflekQ==
X-Received: by 2002:a17:906:6882:b0:a5a:76e2:c2a8 with SMTP id
 a640c23a62f3a-a5a76e2c306mr742036066b.23.1715888100681; 
 Thu, 16 May 2024 12:35:00 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a1789247csm1008407966b.82.2024.05.16.12.35.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:35:00 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 3/3] grub_unicode_destroy_glyph: Don't destroy NULL glyph
Date: Thu, 16 May 2024 22:34:44 +0300
Message-Id: <20240516193444.4750-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240516193444.4750-1-phcoder@gmail.com>
References: <20240516193444.4750-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBpcyBtb3JlIGluLWxpbmUgd2l0aCBmcmVlKCkgYmVoYXZpb3VyLgoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogaW5jbHVkZS9n
cnViL3VuaWNvZGUuaCB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdW5pY29kZS5oIGIvaW5jbHVkZS9ncnViL3VuaWNvZGUu
aAppbmRleCA5MzYwYjBiOTcuLjlhM2ExZDAyYSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Vu
aWNvZGUuaAorKysgYi9pbmNsdWRlL2dydWIvdW5pY29kZS5oCkBAIC0yODEsNiArMjgxLDggQEAg
Z3J1Yl91bmljb2RlX2dldF9jb21iIChjb25zdCBzdHJ1Y3QgZ3J1Yl91bmljb2RlX2dseXBoICpp
bikKIHN0YXRpYyBpbmxpbmUgdm9pZAogZ3J1Yl91bmljb2RlX2Rlc3Ryb3lfZ2x5cGggKHN0cnVj
dCBncnViX3VuaWNvZGVfZ2x5cGggKmdseXBoKQogeworICBpZiAoIWdseXBoKQorICAgIHJldHVy
bjsKICAgaWYgKGdseXBoLT5uY29tYiA+IEFSUkFZX1NJWkUgKGdseXBoLT5jb21iaW5pbmdfaW5s
aW5lKSkKICAgICBncnViX2ZyZWUgKGdseXBoLT5jb21iaW5pbmdfcHRyKTsKICAgZ2x5cGgtPm5j
b21iID0gMDsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
