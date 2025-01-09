Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E2ADE7719B
	for <grub-devel@archiver.kernel.org>; Thu,  9 Jan 2025 04:00:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tVjh6-0002li-0O; Wed, 08 Jan 2025 22:58:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tVjh4-0002kt-43
 for grub-devel@gnu.org; Wed, 08 Jan 2025 22:58:50 -0500
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tVjh2-0004iO-H7
 for grub-devel@gnu.org; Wed, 08 Jan 2025 22:58:49 -0500
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-5d3e9a88793so635356a12.1
 for <grub-devel@gnu.org>; Wed, 08 Jan 2025 19:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1736395127; x=1736999927; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BxKW/rTw3DCyV+BXXuYWMut0ucLDFxLPvebJpRSit8A=;
 b=MzZC1D9qpp6vC9g9tqm4F8MPjDu9n1RZylVi6IVT+ld9QJxNbx9xdjZwScba5nMVP+
 ALQ6uUGL+koPJ3vdRSDoqGIhb5MAglXyKvYBrtTJ1tE43PTTw3u0HsaBT+rPSDGOYc98
 OxBSQXxhz1Z/VSTQK8N+4OEAyG1DUvxRQ9Q/f82rxdgg/NsUoorZtEJnSsjIeFdo2Wfr
 zeE1sOiHX9n5e6TpaCBzYZsaPm41rkzoyLDS11C8mHInMnNHs0LG2FXrXUyELOVytK+2
 Z3kpJlktaSBZttCOEDZQ0UK0WCrtX1ApROm2bLG1WlpStx8cYp9W8AzIXlA3m45mm5xz
 KgSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736395127; x=1736999927;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BxKW/rTw3DCyV+BXXuYWMut0ucLDFxLPvebJpRSit8A=;
 b=VNylV0DyvcJ5m9Du5Azf+8cbnVqg4PzEUtMhfGBg8q3fgOtH1ueTivX7FSMe0s0N10
 Vg7ecGHCvaco1sQEM19GlssRwBvYNoz9jPCfTr8BG9fshKAiBWO5TdA7NiwdYULJUpnf
 +MXICiUotLjaKQMjcqJvXjuCa0G6RS8E/8e84CK/5vjYyC2GEyJSEB9O2IeGTtWm9zr9
 g84fGvaSsFT2qo1lccHeEOIl0D5WVnj4OktdBWnuFq+J7lgcT+caG++nS6dDAmyGKxKI
 HX2D8c+yY+FH5gBUJncgec5/lNnjpuiJn3dXyH90fnJ56pjEtuJ57fprqXVCTJ01GyPw
 pCyA==
X-Gm-Message-State: AOJu0YyKbmD781z9Jb1rpwQ9Ftqmejz4gI4PaZrCHv2Gzu8W2sJYjqux
 y0kX2dlJtvEK8QDJVbAUS8T3MIoL1DDH+d19U2e2Mc2DpMKvLx1YadmJhwSu4mM5DhTdA8XlK4k
 tth0=
X-Gm-Gg: ASbGncus1JlepJHgzSLO0Kqfj32Dhakdqg9fyPsgUM6SYLlb9oNyQbQYZspSY3qNd4w
 iwDWIjySDlgZppm02+AvJAsIiJ+yNwQiZgSQfYHTlIRykuMF4+hNoxhqNFLUOUuFB+9xhhuWCIj
 iC9o78sofq8yHIVD5XzdGVrs/L5ZAgM/UH5MrB2nPp1WhUHXzh2g3nYxUtZk6YypUXCZplo6UAC
 XADWX2aBLviNhw7cari3g0Z67nevPteiIPrbtbnknknyUTZpn8Oy8fwDwF3xO7Dq9l+q/a/XP5X
 axl4OiFGUPw=
X-Google-Smtp-Source: AGHT+IHTQQ2gTaNESah0jBSH7WvC4FFXkJvbzcO3zflqvaBRbiSAy86+03MHfcdMD6DXF5jx9+y9sw==
X-Received: by 2002:a05:6402:34d2:b0:5d0:d5af:d417 with SMTP id
 4fb4d7f45d1cf-5d972dfbd30mr3908461a12.1.1736395126707; 
 Wed, 08 Jan 2025 19:58:46 -0800 (PST)
Received: from localhost (111-240-139-233.dynamic-ip.hinet.net.
 [111.240.139.233]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72aad8fcd22sm36213852b3a.167.2025.01.08.19.58.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 08 Jan 2025 19:58:46 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 02/10] tpm2_key_protector: Add 'tpm2_dump_pcr' command
Date: Thu,  9 Jan 2025 11:58:27 +0800
Message-ID: <20250109035835.22002-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250109035835.22002-1-glin@suse.com>
References: <20250109035835.22002-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=glin@suse.com; helo=mail-ed1-x536.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHVzZXIgbWF5IG5lZWQgdG8gaW5zcGVjdCB0aGUgVFBNIDIuMCBQQ1IgdmFsdWVzIHdpdGgg
dGhlIEdSVUIgc2hlbGwsCnNvIHRoZSBuZXcgJ3RwbTJfZHVtcF9wY3InIGNvbW1hbmQgaXMgYWRk
ZWQgdG8gcHJpbnQgYWxsIFBDUnMgb2YgdGhlCnNwZWNpZmllZCBiYW5rLgoKU2lnbmVkLW9mZi1i
eTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClRlc3RlZC1ieTogU3RlZmFuIEJlcmdlciA8c3Rl
ZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIC4uLi9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3Iv
bW9kdWxlLmMgICAgICB8IDM1ICsrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAz
NSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5
X3Byb3RlY3Rvci9tb2R1bGUuYyBiL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0
b3IvbW9kdWxlLmMKaW5kZXggZDVlNTMwZjc3Li4wYTVkODFlNGMgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKKysrIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwpAQCAtMTYwLDYgKzE2MCw4IEBA
IHN0YXRpYyBncnViX2V4dGNtZF90IHRwbTJfcHJvdGVjdG9yX2luaXRfY21kOwogc3RhdGljIGdy
dWJfZXh0Y21kX3QgdHBtMl9wcm90ZWN0b3JfY2xlYXJfY21kOwogc3RhdGljIHRwbTJfcHJvdGVj
dG9yX2NvbnRleHRfdCB0cG0yX3Byb3RlY3Rvcl9jdHggPSB7MH07CiAKK3N0YXRpYyBncnViX2Nv
bW1hbmRfdCB0cG0yX2R1bXBfcGNyX2NtZDsKKwogc3RhdGljIGdydWJfZXJyX3QKIHRwbTJfcHJv
dGVjdG9yX3Nya19yZWFkX2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVwYXRoLCB2b2lkICoqYnVmZmVy
LCBncnViX3NpemVfdCAqYnVmZmVyX3NpemUpCiB7CkBAIC0xMzE1LDYgKzEzMTcsMzMgQEAgc3Rh
dGljIHN0cnVjdCBncnViX2tleV9wcm90ZWN0b3IgdHBtMl9rZXlfcHJvdGVjdG9yID0KICAgICAu
cmVjb3Zlcl9rZXkgPSB0cG0yX3Byb3RlY3Rvcl9yZWNvdmVyX2tleQogICB9OwogCitzdGF0aWMg
Z3J1Yl9lcnJfdAordHBtMl9kdW1wX3BjciAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRl
X18oKF9fdW51c2VkX18pKSwKKwkgICAgICAgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKK3sKKyAg
VFBNX0FMR19JRF90IHBjcl9iYW5rOworCisgIGlmIChhcmdjID09IDApCisgICAgcGNyX2Jhbmsg
PSBUUE1fQUxHX1NIQTI1NjsKKyAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAgKGFyZ3ZbMF0sICJzaGEx
IikgPT0gMCkKKyAgICBwY3JfYmFuayA9IFRQTV9BTEdfU0hBMTsKKyAgZWxzZSBpZiAoZ3J1Yl9z
dHJjbXAgKGFyZ3ZbMF0sICJzaGEyNTYiKSA9PSAwKQorICAgIHBjcl9iYW5rID0gVFBNX0FMR19T
SEEyNTY7CisgIGVsc2UgaWYgKGdydWJfc3RyY21wIChhcmd2WzBdLCAic2hhMzg0IikgPT0gMCkK
KyAgICBwY3JfYmFuayA9IFRQTV9BTEdfU0hBMzg0OworICBlbHNlIGlmIChncnViX3N0cmNtcCAo
YXJndlswXSwgInNoYTUxMiIpID09IDApCisgICAgcGNyX2JhbmsgPSBUUE1fQUxHX1NIQTUxMjsK
KyAgZWxzZQorICAgIHsKKyAgICAgIGdydWJfcHJpbnRmICgiVW5rbm93biBQQ1IgYmFua1xuIik7
CisgICAgICByZXR1cm4gR1JVQl9FUlJfQkFEX0FSR1VNRU5UOworICAgIH0KKworICB0cG0yX3By
b3RlY3Rvcl9kdW1wX3BjciAocGNyX2JhbmspOworCisgIHJldHVybiBHUlVCX0VSUl9OT05FOwor
fQorCiBHUlVCX01PRF9JTklUICh0cG0yX2tleV9wcm90ZWN0b3IpCiB7CiAgIHRwbTJfcHJvdGVj
dG9yX2luaXRfY21kID0KQEAgLTEzMzYsNiArMTM2NSwxMCBAQCBHUlVCX01PRF9JTklUICh0cG0y
X2tleV9wcm90ZWN0b3IpCiAJCQkgIE5fKCJDbGVhciB0aGUgVFBNMiBrZXkgcHJvdGVjdG9yIGlm
IHByZXZpb3VzbHkgaW5pdGlhbGl6ZWQuIiksCiAJCQkgIE5VTEwpOwogICBncnViX2tleV9wcm90
ZWN0b3JfcmVnaXN0ZXIgKCZ0cG0yX2tleV9wcm90ZWN0b3IpOworCisgIHRwbTJfZHVtcF9wY3Jf
Y21kID0KKyAgICBncnViX3JlZ2lzdGVyX2NvbW1hbmQgKCJ0cG0yX2R1bXBfcGNyIiwgdHBtMl9k
dW1wX3BjciwgTl8oIkR1bXAgVFBNMiBQQ1JzIiksCisJCQkgICBOXygiUHJpbnQgYWxsIFBDUnMg
b2YgdGhlIHNwZWNpZmllZCBUUE0gMi4wIGJhbmsiKSk7CiB9CiAKIEdSVUJfTU9EX0ZJTkkgKHRw
bTJfa2V5X3Byb3RlY3RvcikKQEAgLTEzNDUsNCArMTM3OCw2IEBAIEdSVUJfTU9EX0ZJTkkgKHRw
bTJfa2V5X3Byb3RlY3RvcikKICAgZ3J1Yl9rZXlfcHJvdGVjdG9yX3VucmVnaXN0ZXIgKCZ0cG0y
X2tleV9wcm90ZWN0b3IpOwogICBncnViX3VucmVnaXN0ZXJfZXh0Y21kICh0cG0yX3Byb3RlY3Rv
cl9jbGVhcl9jbWQpOwogICBncnViX3VucmVnaXN0ZXJfZXh0Y21kICh0cG0yX3Byb3RlY3Rvcl9p
bml0X2NtZCk7CisKKyAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKHRwbTJfZHVtcF9wY3JfY21k
KTsKIH0KLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
