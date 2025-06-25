Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5727C7EE2A
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:44:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQP8-0004l0-LW; Wed, 25 Jun 2025 09:43:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP3-0004iu-TL
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:06 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP1-0001GI-3t
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:04 -0400
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-60c4521ae2cso2023948a12.0
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:43:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858980; x=1751463780; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=WW0Pt5mBDsLflG6qKnnLIu50cApUA7QOgcXJa12GGmM=;
 b=ipBgl2QdOEYKh/WJCue8jE75UdWsd4Oga6Eq6IGLqOs+N7y7YgjwdlVpZeeaqA7L1T
 SrXUsxo85KobeTOxNVIm6YNms0IKYj69d2k1+2q0IUSJH3dGC4cEvLGZwMEZAPhthb8/
 6v8bPpNXSC0ud3TvbxLAMuEp0ORl2295FiGq4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858980; x=1751463780;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=WW0Pt5mBDsLflG6qKnnLIu50cApUA7QOgcXJa12GGmM=;
 b=CQrhwAHvFKhCo02PwKzgh0Jsr3xfjGT/cBV3NP7hWowDhPek4P8x9kMD1qr+XVP/5e
 T8bqcfrIfqch45heXU6p2jF4Pxa8oTaqMyyx1ZW+EmNOxdyp5+1OyRovH1aMbryQHGBY
 0N8J5Ivw81b+8vbec7YeIl+2EF4RzIOaFVJdM938pIuH1RMutaCtX8FRlbdVT+sfm3Wt
 IINwHCb04Ftiu2Wai0IRI2WSt7V565uBAUPISsJF7j2+FE9AYqJjeGe56Fuz7p7YDT+Y
 VLgL+xTmcsQbD7Caqd0lTisEV6GdrT05G3vN5owuYU5cLoeU3XgRTxdePALTTHFuPNRS
 Ff+A==
X-Gm-Message-State: AOJu0YxC3lLqt3jQrgJjUWaQ+v2jjfbxyuOHZ9hz3NBTDRPWdyA56KaV
 ueBjRNrzQPycMOC9H1WEygvc9DkeolBQtNZgplvd3iFJLR6yfHLL9Tds38N+1fpG9s5W9xv3Goh
 YwLe7xC0=
X-Gm-Gg: ASbGncsbNjVJfA1RrUSGaNgcf79Jjb/Jvwt2x0zYNT59C3z+wotAjD/sVLE6m7XCziR
 sOLqH+7OKhG4R6xU0Axq0ud1w40OOexU/8E0pqfI4JkNUvBqqsOxJ9Lpp4mjxjyYr8FGuMpkgMz
 n6xS5oE7/8OQlYZobtiImNDw8GnnHa65EIzncDMce4J5eE7kgqCzbtkT2YdFiw2R5mP1hr27tvP
 heY6106tnGJxQskT9qonsK1zwY3l+B0jUi0jdq7h6opvO97+/L3mhhOM7v1fwjroOeFGVGkHn5Y
 npNUY6fhmzLn3uIqK9p7Q8Tj6UMTWBZ8zjCC8JVKd423qy9DnOXN+TcE5+A0mRv94fUIj12J8cz
 wkzdJjD6sh0xsItzIOZCV0qpvYi/6+jxNbMGQ
X-Google-Smtp-Source: AGHT+IFmsIIrDOa8avSC7v/+DfS52SDtza7p+SamTNU66Ay3ixaxLP8tBf1yfeQpM7Nu0Tk3NLfxMA==
X-Received: by 2002:a05:6402:34ce:b0:607:4500:2841 with SMTP id
 4fb4d7f45d1cf-60c4dd9f1admr2559504a12.25.1750858980565; 
 Wed, 25 Jun 2025 06:43:00 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-60c2f4682e0sm2595047a12.46.2025.06.25.06.43.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jun 2025 06:43:00 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4 5/6] loader/efi/linux: Use sizeof instead of constant
Date: Wed, 25 Jun 2025 14:42:42 +0100
Message-ID: <20250625134245.36800-6-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625134245.36800-1-frediano.ziglio@cloud.com>
References: <20250625134245.36800-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x536.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBpcyBtb3JlIGNvbnNpc3RlbnQgd2l0aCB0aGUgYWJvdmUgY29kZSB1c2luZwpzaXplb2Yg
KGdydWJfZWZpX2NoYXIxNl90KS4KClNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJl
ZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGtpcGVy
QG5ldC1zcGFjZS5wbD4KLS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgNCArKy0t
CiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2Vm
aS9saW51eC5jCmluZGV4IDIxMTU3OGZlMi4uNWEyYjdiNWExIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMK
QEAgLTIzMSw5ICsyMzEsOSBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJf
YWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgIGlmICghbG9hZGVk
X2ltYWdlLT5sb2FkX29wdGlvbnMpCiAgICAgcmV0dXJuIGdydWJfZXJybm87CiAKLSAgbG9hZGVk
X2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9Ci0gICAgMiAqIGdydWJfdXRmOF90b191dGYxNiAo
bG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsIGxlbiwKKyAgbGVuID0gZ3J1Yl91dGY4X3RvX3V0
ZjE2IChsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucywgbGVuLAogCQkJICAgIChncnViX3VpbnQ4
X3QgKikgYXJncywgYXJnc19sZW4sIE5VTEwpOworICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9u
c19zaXplID0gbGVuICogc2l6ZW9mIChncnViX2VmaV9jaGFyMTZfdCk7CiAKICAgZ3J1Yl9kcHJp
bnRmICgibGludXgiLCAic3RhcnRpbmcgaW1hZ2UgJXBcbiIsIGltYWdlX2hhbmRsZSk7CiAgIHN0
YXR1cyA9IGItPnN0YXJ0X2ltYWdlIChpbWFnZV9oYW5kbGUsIDAsIE5VTEwpOwotLSAKMi40OS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
