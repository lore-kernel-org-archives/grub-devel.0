Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6CB61C282CD
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:13:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0vb-0007D7-N0; Mon, 03 Mar 2025 03:13:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0ue-0006Pl-BA
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:32 -0500
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uc-0006PL-KG
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:31 -0500
Received: by mail-qk1-x736.google.com with SMTP id
 af79cd13be357-7c0bb7328fbso479070285a.2
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989549;
 x=1741594349; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2bWzaAMg4kASdUqVVZ9ydiQyLTblLkI7JPuPoEO89lI=;
 b=djAL/On1j3EL4swGGdWN3m8EOM3jeL2VKOu4kCmtMZysIVrobLU9fzwafx0reX5cRT
 W3j/p9v+mzeutYmHA6vooXpPQBvzmfxeeKqzTjB108/xkwMOuo7491755doc+SeSPnc0
 U7mPePNOvddakIJf4TMGXMn6ZSR3uM3P5klE5Lr97vrzlBNyQXXTc+e2Vx9kHtPRRGON
 MES4FildAs2wtLb0A5xr2/foyYSrWcEcMd+KjnMcz1krdq2KxdfaWrLEbkm/NxbTlv9O
 AycQzUrVCb2R/jXySkJ/JKA7eQpiXdxr3A/Z+aOI1YZF1Z9hYzzBi2paTj9jfbImJp4C
 ukgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989549; x=1741594349;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2bWzaAMg4kASdUqVVZ9ydiQyLTblLkI7JPuPoEO89lI=;
 b=tbSWj+LpT6J1VdEHbDpzQNWUrkEVL6USCthvyeFd0Qu6avXZ5u3ijq+zNf3LhhxepZ
 JBy0wHnIv97CjbfBs95MXzCiyDqCEgSyO5gboPCqAMi8m1Loo9oYsd9PvIOQndhkGDdg
 cQx4GfKTwo6oPHPFBSmmsFQdVfi4jRfw8DY6iECts2Oy34zQkqgL7QNjQEYQeFf4EQNN
 /c8OWZtY6fbxbZkg87iZuLFCZMZWO0P6+InitaZER6mfWTodLc+Tco1PgSDI+AYOVF7P
 iSCiRvc5YLWIYAeW5srXSMzHf2n8hJW6w7Ku2YzYjRvpBWa+7FiqehNDcKK5Nc8sSTuV
 fTeQ==
X-Gm-Message-State: AOJu0Yx5A+ZlaURGpIMMETvTBBkUdOGvvhcdNOlWXa+MGRbXMLGUBRuS
 pvR4M0xSws/ZIpoxxsdf8KP3KU5jfdFkEbg1W6W9dd3PpFzcDn74lklvx6OTG6XQG47tJyDzhQQ
 =
X-Gm-Gg: ASbGnctFuGuOHnaUvDP/GKrfVvT2v0fUsMndQOBnRZ/R46N3QMnqlU4GDqO5OwtSZ7y
 qFx6V9yhRpW8gKSGzXPDcLzzdrnoLiZhIvWpiG2h7g/RB2FG/93P5Zwcsvc0PO8f8anGQ93QTyG
 YVcn5dhjGOhtpvg8aQVa6hUsIsQbzJCUsxNaw9IPI/w8tya/bjrF1yXuQq0MX9vfLjfCoFaRNOG
 Gjlq0hGLaG5ayuZpAmykDuIpkOFN/kR7Qrnp+l0r7T7rYZq1X+vvvkGgAhrp/saILumCXIFcMZq
 OHxDOrf71SGz2YA7l4bGU5Er9xnerOOC/dtwbYZdc1pA6IAok6rjU5n0u6svB/U+Ug==
X-Google-Smtp-Source: AGHT+IGVC80a9hUr/907ql43kG+9aDFej+N0AxETUbqggznHaMT0DIY654slevCsdQS4LXBuPcKGmw==
X-Received: by 2002:a05:620a:2945:b0:7c0:a46d:fa8d with SMTP id
 af79cd13be357-7c39c4ce48fmr1739379685a.31.1740989549416; 
 Mon, 03 Mar 2025 00:12:29 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3c1c5b10asm58798585a.100.2025.03.03.00.12.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:12:28 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 3/6] tests/grub_cmd_cryptomount: Cleanup the cryptsetup
 script unless debug is enabled
Date: Mon,  3 Mar 2025 02:12:03 -0600
Message-Id: <1d1faee928cf118da4f768c46f824f22d4c50661.1740988397.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740988397.git.development@efficientek.com>
References: <cover.1740988397.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::736;
 envelope-from=development@efficientek.com; helo=mail-qk1-x736.google.com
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

VGhpcyBmaXhlcyBhbiBpc3N1ZSB3aGVyZSB0aGUgZ3J1Yl9jbWRfY3J5cHRvbW91bnQgdGVzdCBs
ZWF2ZXMgYSBmaWxlCndpdGggYW4gYW1iaWd1b3VzIG5hbWUgaW4gdGhlIC8gZGlyZWN0b3J5IHdo
ZW4gVE1QRElSIGlzIG5vdCBzZXQuCgpSZXBvcnRlZC1ieTogVGhvbWFzIFNjaG1pdHQgPHNjZGJh
Y2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRA
ZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIHwgMyAr
KysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy9n
cnViX2NtZF9jcnlwdG9tb3VudC5pbiBiL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCmlu
ZGV4IDYzZWQ4ZTUxYmVjMy4uMmZiYThhOGUwZTNhIDEwMDY0NAotLS0gYS90ZXN0cy9ncnViX2Nt
ZF9jcnlwdG9tb3VudC5pbgorKysgYi90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgpAQCAt
MzcsNiArMzcsOCBAQCBmaQogCiBDT01NT05fT1BUUz0nJHtWOistLWRlYnVnPSRWfSAtLWNzLW9w
dHM9Ii0tcGJrZGYtZm9yY2UtaXRlcmF0aW9ucyAxMDAwIicKIAorZGVidWc9JHtHUlVCX1NIRUxM
X0RFRkFVTFRfREVCVUc6LSRHUlVCX1RFU1RfREVGQVVMVF9ERUJVR30KKwogX3Rlc3RjYXNlKCkg
ewogICAgIGxvY2FsIEVYUEVDVEVEUkVTPSQxCiAgICAgbG9jYWwgTE9HUFJFRklYPSQyCkBAIC0x
ODMsNCArMTg1LDUgQEAgZXZhbCB0ZXN0Y2FzZSAiJ0xVS1MyIHRlc3Qgd2l0aCBzZWNvbmQga2V5
IHNsb3QgYW5kIGZpcnN0IHNsb3QgdXNpbmcgZGlmZmVyZW50IHAKICAgICBAYnVpbGRkaXJAL2dy
dWItc2hlbGwtbHVrcy10ZXN0ZXIgJExVS1MyX0NPTU1PTl9PUFRTICRDT01NT05fT1BUUyBcCiAg
ICAgICAgICItLWNzLXNjcmlwdD0nJGNzc2NyaXB0JyIKIAordGVzdCAtbiAiJGRlYnVnIiB8fCBy
bSAiJGNzc2NyaXB0IgogZXhpdCAwCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
