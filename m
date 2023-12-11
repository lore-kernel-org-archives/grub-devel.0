Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66B77C4167D
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 19:28:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rClxA-0003IL-8U; Mon, 11 Dec 2023 14:28:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClx6-0003DN-BI
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:28 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClx4-0000Gm-GL
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:28 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-286e03467a3so3664597a91.2
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 11:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702322904;
 x=1702927704; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=VIMn6JNxgN5H/wk0ChSliQdxqY+NESzTtLkFBVrxQYM=;
 b=GIpdeodYDJEBjrDdvDXLyOFLoUgiYfdAVjP6UTjB8mxZJPFsgyU5kZT4R6TQptys2q
 3Q3EryD2s3Ys5WwGx4WoHQ6gh6vbZnlM4fuY/qFsw1bV61w8go3OUGkbv+zf6bFuBjBl
 DzBvE5NsYbH5KM7VJSzpjJWEM8adrKIvVo0Oi5OWnPJYOQ1KWt2QTcNwHwD+y9QenKws
 jDb7T13aWrd3IL//2++8GVJ+HhKuljpCL0i3KWYJESt9vejLeUxq3HI7fTLHMqySFrXr
 FAczaIcyhJhcRBIcueP1SS8VUblHf5Sx6HJ1kdccIvXLLyBXnKLhNJDvUUiLbllrZ7mG
 1WnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702322904; x=1702927704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=VIMn6JNxgN5H/wk0ChSliQdxqY+NESzTtLkFBVrxQYM=;
 b=I4j2rMzIBrMLsXCJIEQtFi6imTAnDvgjtE8mOw307PCY4MG3oaYhWPTwhVCQHRucqX
 AxzwiiT8Jmhjq3dsD6fbcIqzSi7Ttz7fqu1dJ+8xFhCKx35r46gg6aBq7oY7jYQkDIyx
 SuzihSekX27i2euavhPu7R7uHe5I/weCAXGBXMRciaT5Zmo+yRFyJireZPS5WQiSqijH
 A/J0IUW7JqTHH0AX2mIFeUBFzZwO3S+4PaVP7npDS2oPndiiAa2/nXBehbxuv2a1FRf5
 UzfISJBnm81uKFbjvPEzTKRE05PWT0QakanI2UDXJJU+QszM81Dwi75HeqU054e1bXP2
 d4vw==
X-Gm-Message-State: AOJu0Yzd19nhi5XjCJl27eXNH3C1YdMlhpMu3q4uR9AjbBvhKi2ysPHG
 pUA96DtXIfulgw3Qy41BkWWJWwQKhXXHB2aqxR8=
X-Google-Smtp-Source: AGHT+IE9CpcgmdgAmwjvhtOV4SH26KKK1jlpZAiaEm0g4/Nhwh9b/P2d47NthY2diMP70xLsYoPTSw==
X-Received: by 2002:a17:90a:c692:b0:28a:2946:9487 with SMTP id
 n18-20020a17090ac69200b0028a29469487mr2366893pjt.42.1702322903918; 
 Mon, 11 Dec 2023 11:28:23 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 v5-20020a17090a778500b0028098225450sm8773679pjk.1.2023.12.11.11.28.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Dec 2023 11:28:23 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/3] efi: Generate stack protector canary at build time if
 urandom is available
Date: Mon, 11 Dec 2023 13:27:49 -0600
Message-Id: <177ae1cf1015d222cb27bfe2f2f5bf0714a168e5.1702321396.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1702321396.git.development@efficientek.com>
References: <cover.1702321396.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102a.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

R2VuZXJhdGluZyB0aGUgY2FuYXJ5IGF0IGJ1aWxkIHRpbWUgYWxsb3dzIHRoZSBjYW5hcnkgdG8g
YmUgZGlmZmVyZW50IGZvcgpldmVyeSBidWlsZCB3aGljaCBjb3VsZCBsaW1pdCB0aGUgZWZmZWN0
aXZlbmVzcyBvZiBjZXJ0YWluIGV4cGxvaXRzLgpGYWxsYmFjayB0byB0aGUgc3RhdGljYWxseSBn
ZW5lcmF0ZWQgcmFuZG9tIGJ5dGVzIGlmIC9kZXYvdXJhbmRvbSBpcyBub3QKcmVhZGFibGUgKGVn
LiBXaW5kb3dzKS4KClJlZHVjZSB0aGUgY2FuYXJ5IHRvIDMgYnl0ZXMgd2l0aCBhIE5VTEwgdXBw
ZXIgYnl0ZSBvbiAzMi1iaXQgYXJjaGl0ZWN0dXJlcywKd2hpY2ggdXNlIGEgMzItYml0IGNhbmFy
eSwgdG8gZmlsdGVyIG91dCBzdHJpbmcgYnVmZmVyIG92ZXJmbG93IGF0dGFja3MuCgpTaWduZWQt
b2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0K
IGNvbmZpZy5oLmluICAgICAgICAgICAgICAgfCAgMiArKwogY29uZmlndXJlLmFjICAgICAgICAg
ICAgICB8IDIwICsrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvaW5pdC5j
IHwgIDIgKy0KIDMgZmlsZXMgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigt
KQoKZGlmZiAtLWdpdCBhL2NvbmZpZy5oLmluIGIvY29uZmlnLmguaW4KaW5kZXggNGQxZTUwZWJh
NzljLi45YjFkMzk5NzE4NTggMTAwNjQ0Ci0tLSBhL2NvbmZpZy5oLmluCisrKyBiL2NvbmZpZy5o
LmluCkBAIC02NCw2ICs2NCw4IEBACiAjICBkZWZpbmUgR1JVQl9UQVJHRVRfQ1BVICJAR1JVQl9U
QVJHRVRfQ1BVQCIKICMgIGRlZmluZSBHUlVCX1BMQVRGT1JNICJAR1JVQl9QTEFURk9STUAiCiAK
KyMgIGRlZmluZSBHUlVCX1NUQUNLX1BST1RFQ1RPUl9JTklUIEBHUlVCX1NUQUNLX1BST1RFQ1RP
Ul9JTklUQAorCiAjICBkZWZpbmUgUkVfRU5BQkxFX0kxOE4gMQogCiAjICBkZWZpbmUgX0dOVV9T
T1VSQ0UgMQpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IGMx
OTc3OWMxNGQwOC4uNzg4ZjVmMzIwNmYxIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIv
Y29uZmlndXJlLmFjCkBAIC0xNDM4LDYgKzE0MzgsMjYgQEAgZWxzZQogICAgIEFDX01TR19FUlJP
UihbaW52YWxpZCB2YWx1ZSAkZW5hYmxlX3N0YWNrX3Byb3RlY3RvciBmb3IgLS1lbmFibGUtc3Rh
Y2stcHJvdGVjdG9yXSkKICAgZmkKICAgVEFSR0VUX0NQUEZMQUdTPSIkVEFSR0VUX0NQUEZMQUdT
IC1ER1JVQl9TVEFDS19QUk9URUNUT1I9MSIKKworICBpZiB0ZXN0IC1yIC9kZXYvdXJhbmRvbTsg
dGhlbgorICAgICAjIEdlbmVyYXRlIHRoZSA4IGJ5dGUgc3RhY2sgcHJvdGVjdG9yIGNhbmFyeSBh
dCBidWlsZCB0aW1lIGlmIC9kZXYvdXJhbmRvbQorICAgICAjIGlzIGFibGUgdG8gYmUgcmVhZC4g
VGhlIGZpcnN0IGJ5dGUgc2hvdWxkIGJlIE5VTEwgdG8gZmlsdGVyIG91dCBzdHJpbmcKKyAgICAg
IyBidWZmZXIgb3ZlcmZsb3cgYXR0YWNrcy4KKyAgICAgR1JVQl9TVEFDS19QUk9URUNUT1JfSU5J
VD0iJCgkUFlUSE9OIC1jICdpbXBvcnQgY29kZWNzOyByZj1vcGVuKCIvZGV2L3VyYW5kb20iLCAi
cmIiKTsgcHJpbnQoIjB4MDAiK2NvZGVjcy5lbmNvZGUocmYucmVhZCg3KSwgImhleCIpLmRlY29k
ZSgiYXNjaWkiKSknKSIKKyAgZWxzZQorICAgICMgU29tZSBob3N0cyBtYXkgbm90IGhhdmUgYSB1
cmFuZG9tIChlZy4gV2luZG93cyksIHNvIHVzZSBzdGF0aWNhbGx5CisgICAgIyBnZW5lcmF0ZWQg
cmFuZG9tIGJ5dGVzCisgICAgR1JVQl9TVEFDS19QUk9URUNUT1JfSU5JVD0iMHgwMGYyYjdlMmYx
OTNiMjVjIgorICBmaQorCisgIGlmIHRlc3QgeCIkdGFyZ2V0X20zMiIgPSB4MSA7IHRoZW4KKyAg
ICAjIE1ha2Ugc3VyZSB0aGF0IHRoZSBjYW5hcnkgZGVmYXVsdCB2YWx1ZSBpcyAyNC1iaXRzIGJ5
IG9ubHkgdXNpbmcgdGhlCisgICAgIyBsb3dlciAzIGJ5dGVzIG9uIDMyIGJpdCBzeXN0ZW1zLiBU
aGlzIGFsbG93cyB0aGUgdXBwZXIgYnl0ZSB0byBiZSBOVUxMCisgICAgIyB0byBmaWx0ZXIgb3V0
IHN0cmluZyBidWZmZXIgb3ZlcmZsb3cgYXR0YWNrcy4KKyAgICBHUlVCX1NUQUNLX1BST1RFQ1RP
Ul9JTklUPSIweDAwJChlY2hvICIkR1JVQl9TVEFDS19QUk9URUNUT1JfSU5JVCIgfCBzZWQgJ3Mv
LipcKC4uLi4uLlwpJC9cMS8nKSIKKyAgZmkKKworICBBQ19TVUJTVChbR1JVQl9TVEFDS19QUk9U
RUNUT1JfSU5JVF0pCiBmaQogCiBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIgpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyBiL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKaW5k
ZXggMDhlMjRkNDZmYWQ5Li42YzU0YWY2ZTc5ZTUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJu
L2VmaS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYwpAQCAtNDYsNyArNDYs
NyBAQCBzdGF0aWMgZ3J1Yl9ndWlkX3Qgcm5nX3Byb3RvY29sX2d1aWQgPSBHUlVCX0VGSV9STkdf
UFJPVE9DT0xfR1VJRDsKIHN0YXRpYyBncnViX2VmaV91aW50OF90IHN0YWNrX2Noa19ndWFyZF9i
dWZbMzJdOwogCiAvKiBJbml0aWFsaXplIGNhbmFyeSBpbiBjYXNlIHRoZXJlIGlzIG5vIFJORyBw
cm90b2NvbC4gKi8KLWdydWJfYWRkcl90IF9fc3RhY2tfY2hrX2d1YXJkID0gKGdydWJfYWRkcl90
KSAweDAwZjJiN2UyZjE5M2IyNWM7CitncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFyZCA9IChn
cnViX2FkZHJfdCkgR1JVQl9TVEFDS19QUk9URUNUT1JfSU5JVDsKIAogdm9pZCBfX2F0dHJpYnV0
ZV9fICgobm9yZXR1cm4pKQogX19zdGFja19jaGtfZmFpbCAodm9pZCkKLS0gCjIuMzQuMQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
