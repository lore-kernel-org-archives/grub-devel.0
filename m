Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6B100D6DDDB
	for <grub-devel@archiver.kernel.org>; Fri, 15 Nov 2024 07:38:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tBquB-0003cE-DN; Fri, 15 Nov 2024 02:38:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tBqta-00021C-If
 for grub-devel@gnu.org; Fri, 15 Nov 2024 02:37:35 -0500
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tBqtQ-0000Hr-GP
 for grub-devel@gnu.org; Fri, 15 Nov 2024 02:37:34 -0500
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-53da5a27771so1638691e87.2
 for <grub-devel@gnu.org>; Thu, 14 Nov 2024 23:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731656230; x=1732261030; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8vXqU9gGqa4Zh9w4EtYaVjQ29kkaT2CgCT7KijS7Z3o=;
 b=YVHpzK/DrPnbAVgTOcMxlo5RmfxiGVjMBh84D0LppirJitP0SGywhC37T7wrEz5Qrp
 7Y0DjQ7RX4L0Mgvp08NPQ8zsImAe+JgSzuLKrGeziKcHMyCiBUoYJrTZ2dqLJ4jCLiAK
 38gkmWHhYK2Vt560PkkhyJtCLa6KlmG5U3xc4skmVPkVceoaFyy7IPdgp0rQIeBNxYwY
 6Rvm7l1EXHPIoXJdLsyRo73bwpdkU4BQcreMzKyF0cUKIzj0gn5pIjezR9/nTjttdGkp
 YrSXVkHVuo09ZhYKSLHaUByrU9WjeruzAluI9SJcB8wzZFYPtCukWse5FWc7kVEC2/Cp
 e3zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731656230; x=1732261030;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8vXqU9gGqa4Zh9w4EtYaVjQ29kkaT2CgCT7KijS7Z3o=;
 b=JZuwZVyF+j7Jd3Ik29Hu8j2FjIIsTXsi0w2NV9WTIfUL67E1L0yCUIbObtzJMrwTy1
 TxU0jhg+HR538aZuRFSXu7wVEhdFE8lewgrFOQ3syOA3Vw5dcHb/iEBcbA2fzE25/PhR
 CdK5Co06Qsaerc8GgaUj7RB3YuGh14SkCM8Q45fJbPp4fdobsvGgi2vyySEtWlvBtx1A
 J5uT1DSq+8YYbUQ9XV7LWx/T8prLsNy1FU+BI0zM65OX4/p6TwrQNHi58YNdujCTLCcu
 d1GbBTBeCYVJ1sBSERI16TlZgqgSS7FA8VPX/kEpKx21Sp2r6eD3WHzG03vH4LGYQPeg
 DnrQ==
X-Gm-Message-State: AOJu0Yx99+mRuU1qSoKtlTE8foafifqO+BAflJ7CDuEZY76cW4faxkd4
 OWsdabyjhB2T61/lSXFHB19XzYx/1QknVO5SeXDadMqe1iz/qa+Rzi7dRGyg7EFbnUenawvaZvh
 6
X-Google-Smtp-Source: AGHT+IF6NWuiDuxOPLUsP2o3xzsvs8g9d+ZMjL9x11D9bQc6SAo+Xyqv0o6PylgftqJFSxHZ19arZQ==
X-Received: by 2002:a05:6512:3da0:b0:53d:a08f:59ff with SMTP id
 2adb3069b0e04-53dab2b3c8cmr669839e87.37.1731656229804; 
 Thu, 14 Nov 2024 23:37:09 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7f8c1c1942asm725349a12.5.2024.11.14.23.37.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Nov 2024 23:37:09 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v23 30/33] diskfilter: look up cryptodisk devices first
Date: Fri, 15 Nov 2024 15:34:58 +0800
Message-ID: <20241115073506.2784-31-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241115073506.2784-1-glin@suse.com>
References: <20241115073506.2784-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=glin@suse.com; helo=mail-lf1-x134.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwg
Z3J1Yi5jZmcgbWF5Cmxvb2sgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAt
LXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIvc2VhbGVkLnRwbQogIGNyeXB0b21vdW50IC11
IDxQQVJULVVVSUQ+IC1QIHRwbTIKICBzZWFyY2ggLS1mcy11dWlkIC0tc2V0PXJvb3QgPEZTLVVV
SUQ+CgpTaW5jZSB0aGUgZGlzayBzZWFyY2ggb3JkZXIgaXMgYmFzZWQgb24gdGhlIG9yZGVyIG9m
IG1vZHVsZSBsb2FkaW5nLCB0aGUKYXR0YWNrZXIgY291bGQgaW5zZXJ0IGEgbWFsaWNpb3VzIGRp
c2sgd2l0aCB0aGUgc2FtZSBGUy1VVUlEIHJvb3QgdG8KdHJpY2sgR1JVQiB0byBib290IGludG8g
dGhlIG1hbGljaW91cyByb290IGFuZCBmdXJ0aGVyIGR1bXAgbWVtb3J5IHRvCnN0ZWFsIHRoZSB1
bnNlYWxlZCBrZXkuCgpEbyBkZWZlbmQgYWdhaW5zdCBzdWNoIGFuIGF0dGFjaywgd2UgY2FuIHNw
ZWNpZnkgdGhlIGhpbnQgcHJvdmlkZWQgYnkKJ2dydWItcHJvYmUnIHRvIHNlYXJjaCB0aGUgZW5j
cnlwdGVkIHBhcnRpdGlvbiBmaXJzdDoKCnNlYXJjaCAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAtLWhp
bnQ9J2NyeXB0b3V1aWQvPFBBUlQtVVVJRD4nIDxGUy1VVUlEPgoKSG93ZXZlciwgZm9yIExWTSBv
biBhbiBlbmNyeXB0ZWQgcGFydGl0aW9uLCB0aGUgc2VhcmNoIGhpbnQgcHJvdmlkZWQgYnkKJ2dy
dWItcHJvYmUnIGlzOgoKICAtLWhpbnQ9J2x2bWlkLzxWRy1VVUlEPi88TFYtVVVJRD4nCgpJdCBk
b2Vzbid0IGd1YXJhbnRlZSB0byBsb29rIHVwIHRoZSBsb2dpY2FsIHZvbHVtZSBmcm9tIHRoZSBl
bmNyeXB0ZWQKcGFydGl0aW9uLCBzbyB0aGUgYXR0YWNrZXIgbWF5IGhhdmUgdGhlIGNoYW5jZSB0
byBmb29sIEdSVUIgdG8gYm9vdAppbnRvIHRoZSBtYWxpY2lvdXMgZGlzay4KClRvIG1pbmltaXpl
IHRoZSBhdHRhY2sgc3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBkaXNrIGRldmljZSBz
ZWFyY2gKaW4gZGlza2ZpbHRlciB0byBsb29rIHVwIGNyeXB0b2Rpc2sgZGV2aWNlcyBmaXJzdCBh
bmQgdGhlbiBvdGhlcnMsIHNvCnRoYXQgdGhlIGF1dG8tdW5sb2NrZWQgZGlzayB3aWxsIGJlIGZv
dW5kIGZpcnN0LCBub3QgdGhlIGF0dGFja2VyJ3MgZGlzay4KCkNjOiBGYWJpYW4gVm9ndCA8ZnZv
Z3RAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZp
ZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUv
ZGlzay9kaXNrZmlsdGVyLmMgfCAzMSArKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tCiAx
IGZpbGUgY2hhbmdlZCwgMjIgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgYi9ncnViLWNvcmUvZGlzay9kaXNrZmls
dGVyLmMKaW5kZXggMjFlMjM5NTExLi42MDYxOTVjMjYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9k
aXNrL2Rpc2tmaWx0ZXIuYworKysgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKQEAgLTIy
NiwxNSArMjI2LDI4IEBAIHNjYW5fZGV2aWNlcyAoY29uc3QgY2hhciAqYXJuYW1lKQogICBpbnQg
bmVlZF9yZXNjYW47CiAKICAgZm9yIChwdWxsID0gMDsgcHVsbCA8IEdSVUJfRElTS19QVUxMX01B
WDsgcHVsbCsrKQotICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5l
eHQpCi0gICAgICBpZiAocC0+aWQgIT0gR1JVQl9ESVNLX0RFVklDRV9ESVNLRklMVEVSX0lECi0J
ICAmJiBwLT5kaXNrX2l0ZXJhdGUpCi0JewotCSAgaWYgKChwLT5kaXNrX2l0ZXJhdGUpIChzY2Fu
X2Rpc2tfaG9vaywgTlVMTCwgcHVsbCkpCi0JICAgIHJldHVybjsKLQkgIGlmIChhcm5hbWUgJiYg
aXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQotCSAgICByZXR1cm47Ci0JfQor
ICAgIHsKKyAgICAgIC8qIGxvb2sgdXAgdGhlIGNyeXRvZGlzayBkZXZpY2VzIGZpcnN0ICovCisg
ICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQorCWlmIChw
LT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQgJiYgcC0+ZGlza19pdGVyYXRl
KQorCSAgeworCSAgICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBOVUxM
LCBwdWxsKSkKKwkgICAgICByZXR1cm47CisJICAgIGlmIChhcm5hbWUgJiYgaXNfbHZfcmVhZGFi
bGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQorCSAgICAgIHJldHVybjsKKwkgICAgYnJlYWs7CisJ
ICB9CisKKyAgICAgIC8qIGNoZWNrIHRoZSBkZXZpY2VzIG90aGVyIHRoYW4gY3J5dG9kaXNrICov
CisgICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQorCWlm
IChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJU0tGSUxURVJfSUQgJiYgcC0+ZGlza19pdGVy
YXRlKQorCSAgeworCSAgICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBO
VUxMLCBwdWxsKSkKKwkgICAgICByZXR1cm47CisJICAgIGlmIChhcm5hbWUgJiYgaXNfbHZfcmVh
ZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQorCSAgICAgIHJldHVybjsKKwkgIH0KKyAgICB9
CiAKICAgc2Nhbl9kZXB0aCA9IDA7CiAgIG5lZWRfcmVzY2FuID0gMTsKLS0gCjIuNDMuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
