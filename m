Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B128FC41535
	for <grub-devel@archiver.kernel.org>; Tue, 19 Dec 2023 06:01:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rFT9u-0004Xf-KI; Tue, 19 Dec 2023 01:00:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFT9j-0004X3-Uu
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:00:42 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFT9c-0005ky-Nf
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:00:34 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-33668cdb982so2044976f8f.0
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 22:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702965630;
 x=1703570430; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UgZE5N0PoZccLSG+6aDNm5NbNmjycxKqqZZWpVt5Tck=;
 b=CoT7B/kRVLuXX+6FzeXSfL+T/IfnBvpoaDXjZ9BvmjS6sp3vKJnfBE1Z/vPrM9GHei
 tNBxy7dgu2M1vi1jBU0iKkzH3fbvrFvMeUBy4b+fQpCkPOL08d7MNKrjqw/1V1znXDab
 QQV+nHD16Q3lGkoO4S6BQUJ9CSuQSI6QGf4u7DIVcQ5n7EZ8DwL2dK0a4PLHuv/jlm7g
 VCCbjW3Dl2iVewiiopNDTk5yJhBEavu4yCY/COm5no27/ILCnTCmLE0OwK70PhTSs3GN
 fDUBjRysnQxF+lkeVSG4l3wWVk1pFdoG9hC3oqSRsQwTKH1lVOOzK4wZglW7q57KyXwu
 fpXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702965630; x=1703570430;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UgZE5N0PoZccLSG+6aDNm5NbNmjycxKqqZZWpVt5Tck=;
 b=hQdfl1TChQK39OvqEYRsIMgN/Rh2KIH8tBn3yCdcXvoYT4DP7kc3dmrITEe2eefBD1
 81iyP6V/JWHweYNERE+5m1vAXWsMbYQ3PvhncpLdxN+LZPl4APTfEHHeelNn5M5qkmkv
 rTHcmkKubQYJf06NYmixCnTvJNNq5haNuvliOf71oxIcEoKfsG7N8BMHmmkcM+zYMurd
 mf7QC4sE7zT73sBCxp5Vu/eq/8SQvv5VTbkXtF15P9xVnYKvo7JGx0/CJ5HJYr1JokFx
 WTa34hW0jxjHefoF/OjlBewDDC3KONwGi4oK7lPKJJlSrFahlFGPXE65CfX3tDe9aWy1
 2xfA==
X-Gm-Message-State: AOJu0YzfP0yNEzbreQkoMe4g/A83Gb6HWey51FW+83a8hPIqvrNOaYy9
 r3ZwSLN6iBaGN/bsKyd6I+MTGfQ80Jt8Evcz5xo=
X-Google-Smtp-Source: AGHT+IFFKHolt4Pg8Ae54ASsXgplAjSjFuaXceRrq1beX653+hHhksdYnRnSpTT7gBhy015pyuf5Bw==
X-Received: by 2002:a5d:5cc1:0:b0:333:2fd2:2ed1 with SMTP id
 cg1-20020a5d5cc1000000b003332fd22ed1mr7150336wrb.74.1702965629650; 
 Mon, 18 Dec 2023 22:00:29 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 f10-20020adffcca000000b003364bb3e989sm12712967wrs.110.2023.12.18.22.00.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 18 Dec 2023 22:00:29 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 2/3] efi: Generate stack protector canary at build time if
 urandom is available
Date: Tue, 19 Dec 2023 00:00:00 -0600
Message-Id: <01a56aed2f263ec96b9f54faf0a4745bb086bc6f.1702965318.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1702965318.git.development@efficientek.com>
References: <cover.1702965318.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=development@efficientek.com; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
LiBXaW5kb3dzKS4KCk9uIDMyLWJpdCBhcmNoaXRlY3R1cmVzLCB3aGljaCB1c2UgYSAzMi1iaXQg
Y2FuYXJ5LCByZWR1Y2UgdGhlIGNhbmFyeSB0byA0CmJ5dGVzIHdpdGggb25lIGJ5dGUgYmVpbmcg
TlVMIHRvIGZpbHRlciBvdXQgc3RyaW5nIGJ1ZmZlciBvdmVyZmxvdyBhdHRhY2tzLgoKU2lnbmVk
LW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0t
CiBjb25maWcuaC5pbiAgICAgICAgICAgICAgIHwgIDIgKysKIGNvbmZpZ3VyZS5hYyAgICAgICAg
ICAgICAgfCAyMCArKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQu
YyB8ICAyICstCiAzIGZpbGVzIGNoYW5nZWQsIDIzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9jb25maWcuaC5pbiBiL2NvbmZpZy5oLmluCmluZGV4IDRkMWU1MGVi
YTc5Yy4uOWIxZDM5OTcxODU4IDEwMDY0NAotLS0gYS9jb25maWcuaC5pbgorKysgYi9jb25maWcu
aC5pbgpAQCAtNjQsNiArNjQsOCBAQAogIyAgZGVmaW5lIEdSVUJfVEFSR0VUX0NQVSAiQEdSVUJf
VEFSR0VUX0NQVUAiCiAjICBkZWZpbmUgR1JVQl9QTEFURk9STSAiQEdSVUJfUExBVEZPUk1AIgog
CisjICBkZWZpbmUgR1JVQl9TVEFDS19QUk9URUNUT1JfSU5JVCBAR1JVQl9TVEFDS19QUk9URUNU
T1JfSU5JVEAKKwogIyAgZGVmaW5lIFJFX0VOQUJMRV9JMThOIDEKIAogIyAgZGVmaW5lIF9HTlVf
U09VUkNFIDEKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCBj
MTk3NzljMTRkMDguLmYxNWQzMWVjNGMwZSAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisrKyBi
L2NvbmZpZ3VyZS5hYwpAQCAtMTQzOCw2ICsxNDM4LDI2IEBAIGVsc2UKICAgICBBQ19NU0dfRVJS
T1IoW2ludmFsaWQgdmFsdWUgJGVuYWJsZV9zdGFja19wcm90ZWN0b3IgZm9yIC0tZW5hYmxlLXN0
YWNrLXByb3RlY3Rvcl0pCiAgIGZpCiAgIFRBUkdFVF9DUFBGTEFHUz0iJFRBUkdFVF9DUFBGTEFH
UyAtREdSVUJfU1RBQ0tfUFJPVEVDVE9SPTEiCisKKyAgaWYgdGVzdCAtciAvZGV2L3VyYW5kb207
IHRoZW4KKyAgICAgIyBHZW5lcmF0ZSB0aGUgOCBieXRlIHN0YWNrIHByb3RlY3RvciBjYW5hcnkg
YXQgYnVpbGQgdGltZSBpZiAvZGV2L3VyYW5kb20KKyAgICAgIyBpcyBhYmxlIHRvIGJlIHJlYWQu
IFRoZSBmaXJzdCBieXRlIHNob3VsZCBiZSBOVUwgdG8gZmlsdGVyIG91dCBzdHJpbmcKKyAgICAg
IyBidWZmZXIgb3ZlcmZsb3cgYXR0YWNrcy4KKyAgICAgR1JVQl9TVEFDS19QUk9URUNUT1JfSU5J
VD0iJCgkUFlUSE9OIC1jICdpbXBvcnQgY29kZWNzOyByZj1vcGVuKCIvZGV2L3VyYW5kb20iLCAi
cmIiKTsgcHJpbnQoIjB4MDAiK2NvZGVjcy5lbmNvZGUocmYucmVhZCg3KSwgImhleCIpLmRlY29k
ZSgiYXNjaWkiKSknKSIKKyAgZWxzZQorICAgICMgU29tZSBob3N0cyBtYXkgbm90IGhhdmUgYSB1
cmFuZG9tIChlZy4gV2luZG93cyksIHNvIHVzZSBzdGF0aWNhbGx5CisgICAgIyBnZW5lcmF0ZWQg
cmFuZG9tIGJ5dGVzCisgICAgR1JVQl9TVEFDS19QUk9URUNUT1JfSU5JVD0iMHgwMGYyYjdlMmYx
OTNiMjVjIgorICBmaQorCisgIGlmIHRlc3QgeCIkdGFyZ2V0X20zMiIgPSB4MSA7IHRoZW4KKyAg
ICAjIE1ha2Ugc3VyZSB0aGF0IHRoZSBjYW5hcnkgZGVmYXVsdCB2YWx1ZSBpcyAyNC1iaXRzIGJ5
IG9ubHkgdXNpbmcgdGhlCisgICAgIyBsb3dlciAzIGJ5dGVzIG9uIDMyIGJpdCBzeXN0ZW1zLiBU
aGlzIGFsbG93cyB0aGUgdXBwZXIgYnl0ZSB0byBiZSBOVUwKKyAgICAjIHRvIGZpbHRlciBvdXQg
c3RyaW5nIGJ1ZmZlciBvdmVyZmxvdyBhdHRhY2tzLgorICAgIEdSVUJfU1RBQ0tfUFJPVEVDVE9S
X0lOSVQ9IjB4MDAkKGVjaG8gIiRHUlVCX1NUQUNLX1BST1RFQ1RPUl9JTklUIiB8IHNlZCAncy8u
KlwoLi4uLi4uXCkkL1wxLycpIgorICBmaQorCisgIEFDX1NVQlNUKFtHUlVCX1NUQUNLX1BST1RF
Q1RPUl9JTklUXSkKIGZpCiAKIENGTEFHUz0iJFRBUkdFVF9DRkxBR1MiCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9lZmkvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYwppbmRl
eCAwOGUyNGQ0NmZhZDkuLjZjNTRhZjZlNzllNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL2luaXQuYworKysgYi9ncnViLWNvcmUva2Vybi9lZmkvaW5pdC5jCkBAIC00Niw3ICs0Niw3
IEBAIHN0YXRpYyBncnViX2d1aWRfdCBybmdfcHJvdG9jb2xfZ3VpZCA9IEdSVUJfRUZJX1JOR19Q
Uk9UT0NPTF9HVUlEOwogc3RhdGljIGdydWJfZWZpX3VpbnQ4X3Qgc3RhY2tfY2hrX2d1YXJkX2J1
ZlszMl07CiAKIC8qIEluaXRpYWxpemUgY2FuYXJ5IGluIGNhc2UgdGhlcmUgaXMgbm8gUk5HIHBy
b3RvY29sLiAqLwotZ3J1Yl9hZGRyX3QgX19zdGFja19jaGtfZ3VhcmQgPSAoZ3J1Yl9hZGRyX3Qp
IDB4MDBmMmI3ZTJmMTkzYjI1YzsKK2dydWJfYWRkcl90IF9fc3RhY2tfY2hrX2d1YXJkID0gKGdy
dWJfYWRkcl90KSBHUlVCX1NUQUNLX1BST1RFQ1RPUl9JTklUOwogCiB2b2lkIF9fYXR0cmlidXRl
X18gKChub3JldHVybikpCiBfX3N0YWNrX2Noa19mYWlsICh2b2lkKQotLSAKMi4zNC4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
