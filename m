Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6607CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:48:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D5z-00062L-0O; Thu, 02 Oct 2025 02:47:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5i-00060C-2p
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:04 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5R-0006om-0l
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:46:57 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3b9edf4cf6cso433527f8f.3
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387597; x=1759992397; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jXAPniYra9ihmVmkEZv6TGA6Ngllw9FuCCIPAtMHS1I=;
 b=CpcoRRNVeJXNAHMThIrjztW0w+TKVZR2hovq0mnz2yyDpiStle6Y8Pbh0m61HT1Vqz
 urPqVTaLsFq8Yeeqq0bYQgnTkQe4VjCSsowevK2cZccpCpuGHUT73bicnYuWxvpWJqE2
 4GPCRF3QORARahEQTshhCR3IqQeNnyKgErvsXCMgr8rI5B+2m+xEbnqPeptadIsA0LFl
 dP4BQTNf6xjz2OkB3LPe8jIKxDdLX6TqG422MtNVpxZPSjC8orIkc9lLlf231t8IOUri
 Ncz8VP3d07s+H4lUYBNiPCRnYzVrLYBInE+zkB5ese0dT+wXt/aodpz6bd9XvH/WELeJ
 vQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387597; x=1759992397;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=jXAPniYra9ihmVmkEZv6TGA6Ngllw9FuCCIPAtMHS1I=;
 b=KxJ61STwpuCjunBGHsyzEZYDek5pStnRvmXhfVeW9wQ6XENgjt0yC55Ru7kLSuWYet
 1anh4maVGHFUcp3xuc85Vj466UHh+UUFTNH0meTrt4ZCO+uAPIZjg3ix7HwBOHikB+nc
 fHFramuXT3gPARrl+bXtD7xf9OhpDjGTXGKG+Kl9sEJrY2VYIL7pydj1ILQgxjit3bqd
 wbT8fC7zQNd2Jqd1dr73ruGnhYJyNs7hpYICT5Qqxb9KZ2Kubvykjf6KcbCiXDf+w2Ye
 cnSh7HeWF+WNkmt5eU/ihOYeTwiRKvY7FI+uPOR9xqSrL3QhQqga5kDPhuEyvhcvoLLl
 vqFw==
X-Gm-Message-State: AOJu0YyJRBx/3GBA5Aqd1dT1X933wprFwfMnXKgm3eRvdkQSFXP1qyAN
 ItQhNV+zdm5eNEmhpT2EdlOjAKuooDSx3aRistKSGdVYVUZQSa9ONxoeUPfUHe1VNaohgt8K2Zr
 gLf5+HhY=
X-Gm-Gg: ASbGncsJnToPSZzLSe6GxlUyqElpkpBi6Dg/CwYsxHzpL3fikm0DI0Kv044V4raRpGy
 +GEvFCIVO+MwihzgZZOiTHYCtnXjpKPqP9okl5g9oInSpG4bnH3BX+V1PTeG3lAcDJjFaYxWpB+
 0pLg6tAS7WNC/44ccmA8+59shJSCOhbJPFBdpxNeZiaZAaq+860ODTuauMo7RHUEzTdq6DfFPu3
 xCU5wXdjPBZ1+DqYi7W1yMxf6HY4Sa+aLJio4gfh1MLvDQt+5bJ8NOMEV0C+zO3QAsznhh4sAaB
 RJJGkqffeufcYcf0MTXNosTas2LS+nOCy92JYrYwzNMY9BXP5/fEjvKaVNEJ8oJmFe0EFdJ92fi
 WoYdVIE2BFyDUPrs+LQEkreOdZRgRr0YzFeeOPGMOyiutRwuaUpEezYXMYhc5Aj8o6PoJ9GrkXS
 F+Se88+HdaS2qHuybKeibvDzb604kE8D1k/x7XSoU=
X-Google-Smtp-Source: AGHT+IEbFqRN/rr9MEm5WorHgLsFutAUdVHFmk2gGgQ29WRxQU32W5YZdDh78NaNqalZeEAnA78w8Q==
X-Received: by 2002:a05:6000:2388:b0:3ea:bccc:2a2c with SMTP id
 ffacd0b85a97d-425577ed5d2mr5012160f8f.11.1759387596887; 
 Wed, 01 Oct 2025 23:46:36 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-28e8d134859sm14722945ad.57.2025.10.01.23.46.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:36 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 4/9] util/grub-editenv: wire set_variables to optional
 fs_envblk
Date: Thu,  2 Oct 2025 14:46:17 +0800
Message-ID: <20251002064622.154952-5-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251002064622.154952-1-mchang@suse.com>
References: <20251002064622.154952-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=mchang@suse.com; helo=mail-wr1-x432.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBjaGFuZ2VzIHNldF92YXJpYWJsZXMgc28gdGhhdCBpdCBjYW4gdXNlIGFuIGV4
dGVybmFsCmVudmlyb25tZW50IGJsb2NrIHdoZW4gb25lIGlzIHByZXNlbnQuIFRoZSB2YXJpYWJs
ZSBuZXh0X2VudHJ5IGlzCndyaXR0ZW4gaW50byB0aGUgZXh0ZXJuYWwgYmxvY2ssIGVudl9ibG9j
ayBpcyB0cmVhdGVkIGFzIHJlYWQgb25seSwgYW5kCmFsbCBvdGhlciB2YXJpYWJsZXMgYXJlIHdy
aXR0ZW4gaW50byB0aGUgbm9ybWFsIGZpbGUgYmFzZWQgZW52YmxrLgoKQSBjbGVhbnVwIHN0ZXAg
aXMgYWRkZWQgdG8gaGFuZGxlIGNhc2VzIHdoZXJlIEdSVUIgYXQgcnVudGltZSB3cml0ZXMKdmFy
aWFibGVzIGludG8gdGhlIGV4dGVybmFsIGJsb2NrIGJlY2F1c2UgZmlsZSBiYXNlZCB1cGRhdGVz
IGFyZSBub3QKc2FmZSBvbiBhIGNvcHkgb24gd3JpdGUgZmlsZXN5c3RlbSBzdWNoIGFzIEJ0cmZz
LiBGb3IgZXhhbXBsZSwgdGhlCnNhdmVkZWZhdWx0IGNvbW1hbmQgY2FuIHVwZGF0ZSBzYXZlZF9l
bnRyeSwgYW5kIG9uIEJ0cmZzIEdSVUIgd2lsbCBwbGFjZQp0aGF0IHVwZGF0ZSBpbiB0aGUgZXh0
ZXJuYWwgYmxvY2sgaW5zdGVhZCBvZiB0aGUgZmlsZSBlbnZibGsuIElmIGFuCm9sZGVyIGNvcHkg
cmVtYWlucyBpbiB0aGUgZXh0ZXJuYWwgYmxvY2ssIGl0IHdvdWxkIG92ZXJyaWRlIHRoZSBuZXdl
cgp2YWx1ZSBmcm9tIHRoZSBmaWxlIGVudmJsayB3aGVuIEdSVUIgZmlyc3QgbG9hZHMgdGhlIGZp
bGUgYW5kIHRoZW4KYXBwbGllcyB0aGUgZXh0ZXJuYWwgYmxvY2sgb24gdG9wIG9mIGl0LiBUbyBh
dm9pZCB0aGlzLCB3aGVuZXZlciBhCnZhcmlhYmxlIGlzIHVwZGF0ZWQgaW4gdGhlIGZpbGUgZW52
YmxrLCBhbnkgc2FtZSBuYW1lZCBrZXkgaW4gdGhlCmV4dGVybmFsIGJsb2NrIGlzIGRlbGV0ZWQu
CgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2Vk
LWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRl
bnYuYyB8IDU1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQog
MSBmaWxlIGNoYW5nZWQsIDUzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvdXRpbC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggNDUw
YmIwMGE1Li5lZmM2ZWM1ZjIgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIv
dXRpbC9ncnViLWVkaXRlbnYuYwpAQCAtMzk0LDEyICszOTQsMzMgQEAgZnNfZW52YmxrX3dyaXRl
IChncnViX2VudmJsa190IGVudmJsaykKICAgZmNsb3NlIChmcCk7CiB9CiAKK3N0cnVjdCB2YXJf
bG9va3VwX2N0eCB7CisgIGNvbnN0IGNoYXIgKnZhcm5hbWU7CisgIGJvb2wgZm91bmQ7Cit9Owor
CitzdGF0aWMgaW50Cit2YXJfbG9va3VwX2l0ZXIgKGNvbnN0IGNoYXIgKnZhcm5hbWUsIGNvbnN0
IGNoYXIgKnZhbHVlIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwgdm9pZCAqaG9va19kYXRhKQor
eworICBzdHJ1Y3QgdmFyX2xvb2t1cF9jdHggKmN0eCA9IChzdHJ1Y3QgdmFyX2xvb2t1cF9jdHgg
KikgaG9va19kYXRhOworICBpZiAoZ3J1Yl9zdHJjbXAgKGN0eC0+dmFybmFtZSwgdmFybmFtZSkg
PT0gMCkKKyAgICB7CisgICAgICBjdHgtPmZvdW5kID0gdHJ1ZTsKKyAgICAgIHJldHVybiAxOwor
ICAgIH0KKyAgcmV0dXJuIDA7Cit9CisKIHN0YXRpYyB2b2lkCiBzZXRfdmFyaWFibGVzIChjb25z
dCBjaGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAqYXJndltdKQogewogICBncnViX2VudmJsa190
IGVudmJsazsKKyAgZ3J1Yl9lbnZibGtfdCBlbnZibGtfZnMgPSBOVUxMOwogCiAgIGVudmJsayA9
IG9wZW5fZW52YmxrX2ZpbGUgKG5hbWUpOworICBpZiAoZnNfZW52YmxrICE9IE5VTEwpCisgICAg
ZW52YmxrX2ZzID0gZnNfZW52YmxrLT5vcHMtPm9wZW4gKGVudmJsayk7CisKICAgd2hpbGUgKGFy
Z2MpCiAgICAgewogICAgICAgY2hhciAqcDsKQEAgLTQxMCw4ICs0MzEsMzIgQEAgc2V0X3Zhcmlh
YmxlcyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAogICAgICAg
KihwKyspID0gMDsKIAotICAgICAgaWYgKCEgZ3J1Yl9lbnZibGtfc2V0IChlbnZibGssIGFyZ3Zb
MF0sIHApKQotICAgICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJs
b2NrIHRvbyBzbWFsbCIpKTsKKyAgICAgIGlmICgoc3RyY21wIChhcmd2WzBdLCAibmV4dF9lbnRy
eSIpID09IDApICYmIGVudmJsa19mcykKKwl7CisJICBpZiAoISBncnViX2VudmJsa19zZXQgKGVu
dmJsa19mcywgYXJndlswXSwgcCkpCisJICAgIGdydWJfdXRpbF9lcnJvciAoIiVzIiwgXygiZW52
aXJvbm1lbnQgYmxvY2sgdG9vIHNtYWxsIikpOworCX0KKyAgICAgIGVsc2UgaWYgKHN0cmNtcCAo
YXJndlswXSwgImVudl9ibG9jayIpID09IDApCisJeworCSAgZ3J1Yl91dGlsX3dhcm4gKF8oImNh
bid0IHNldCBlbnZfYmxvY2sgYXMgaXQncyByZWFkLW9ubHkiKSk7CisJfQorICAgICAgZWxzZQor
CXsKKwkgIGlmICghIGdydWJfZW52YmxrX3NldCAoZW52YmxrLCBhcmd2WzBdLCBwKSkKKwkgICAg
Z3J1Yl91dGlsX2Vycm9yICgiJXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0b28gc21hbGwiKSk7
CisKKwkgIGlmIChlbnZibGtfZnMpCisJICAgIHsKKwkgICAgICBzdHJ1Y3QgdmFyX2xvb2t1cF9j
dHggY3R4ID0geworCQkudmFybmFtZSA9IGFyZ3ZbMF0sCisJCS5mb3VuZCA9IGZhbHNlCisJICAg
ICAgfTsKKworCSAgICAgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsa19mcywgJmN0eCwgdmFy
X2xvb2t1cF9pdGVyKTsKKwkgICAgICBpZiAoY3R4LmZvdW5kID09IHRydWUpCisJCWdydWJfZW52
YmxrX2RlbGV0ZSAoZW52YmxrX2ZzLCBhcmd2WzBdKTsKKwkgICAgfQorCX0KIAogICAgICAgYXJn
Yy0tOwogICAgICAgYXJndisrOwpAQCAtNDE5LDYgKzQ2NCwxMiBAQCBzZXRfdmFyaWFibGVzIChj
b25zdCBjaGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAqYXJndltdKQogCiAgIHdyaXRlX2VudmJs
ayAobmFtZSwgZW52YmxrKTsKICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVudmJsayk7CisKKyAgaWYg
KGVudmJsa19mcyAhPSBOVUxMKQorICAgIHsKKyAgICAgIGZzX2VudmJsay0+b3BzLT53cml0ZSAo
ZW52YmxrX2ZzKTsKKyAgICAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGtfZnMpOworICAgIH0K
IH0KIAogc3RhdGljIHZvaWQKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
