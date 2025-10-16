Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ACF58CCD194
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:53:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqr-0006OD-Jp; Thu, 16 Oct 2025 02:52:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqp-0006MB-Sd
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:39 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqm-0007G2-7y
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:39 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3f0308469a4so225474f8f.0
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597553; x=1761202353; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GjUSfbC1lTCGzAP6JWGc/flrTGQ9FxMfBAWmcAjPdlI=;
 b=Sg3BDqRHOjayVFfYrOnqsV6WrHoC9Ti+LPsRnRamF7LuLSTmlaH0ZUW9GUk//hGEPJ
 y1OUFBCdmnPo2dYtXiWC9dDkXX7Gs39wqX451xlLIoDHd9KZ8TvD6iIpwO47jyY9lTKc
 3gF29AP3ZdHycY8u4bRqfW9n6fR+Yo3MegQN443aLo8V5aY5zuocIZy2mQKd7yt9y9kJ
 JTiYPQhDEJ+r1E9bx4fbiXFE2Ct/B1mEZuHMr5juliSDWH5Cx/EW2Fu2RvQTvv5zmwtZ
 gsLDQvRMjC8YoyR2eaC0UoHDsiVtGNKDVjnhfE3gT2JTRPunSxSiamg/XEc405PPeWJV
 JHtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597553; x=1761202353;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GjUSfbC1lTCGzAP6JWGc/flrTGQ9FxMfBAWmcAjPdlI=;
 b=LaPsS/3uA/yq6X+C5mOz0S2YnT6W9E8Y/hhMdm+ecuRTUcBTQQro/pkfRlrJfaUvQb
 IX8F9k32K6XSR2bAtNIUtujgIBSRbRKYSYec7JcWL030VXUrzVVEYmf88ZKQaKlSGVvD
 4Qr9/Br+FePsPgbviVEL3VFuHHZpVEvtPAYAwv3DDzitVMBboO61kywzV42NyPQMfBjh
 dwGDEz3MDPmkNXSKkg7EpXIF313t84vn0Ct1Y6QC2wWwwMbUBglkt8lndGhEYQ/Iw7m+
 CEvtB7xP4z82VpF5ViBQwG5STykIs66P3JhMAHJ2pHn3Y+XakaeCKHEzUSSKhQUqxg8u
 EmEA==
X-Gm-Message-State: AOJu0YzDEP7sCdkrqElAf7snxkai10yr5qfMhzor0raWTXJmEJFntNmw
 TFhaxQSz0zXRQmjwI+5Ry+vhRM2K5uoTg7uKb+Eka9PWbytoeHUoYuKUwPcubzWGE3VV+IxUbDy
 +sYCF
X-Gm-Gg: ASbGncv7Ntt3OySYWZjLGSRnIikHl+9cy17imTfdtF2hhl4Kc+sSm6E5M5UdqAZotsO
 vM/f6M/xPwkbgAVE7SDRPjGnMKAe7o4w1Cx1BhvrgpD5nGAlbmO5DUE+bbaCof4IdhYIz1klzrm
 IxpACXL9C1kJH21WPv5vFshNvV6Go4vONxp66dReP7VknwFiusV/GcTmiGoZoG5l2RFojwky7Dy
 b1upRLiu0oas+s7va1fueoWPhECA3IaAKqBna+IVYeWyemkVKtlq46dRWAGPuEtFGG8SH8Jxj8o
 h0rZF+Tq0Djwe1s65kURR0HgDMs3L61qi9yeqVyI2Ihh4raDdyOj0RSeBDwDrgpG+dEOFmG3VbJ
 MAyi4B3z5ZbR41dlfZgd9o32zXc1vFYwj/zXRvE8CojcX/5Cf6LtvJwh1SUZPWQB64Ng2cLYalo
 38j/+itKSrsii9SLdRqZaN7EYZPmZF+3bLc6JaskVpjrFAb9v9YvcRoa6Oz8cbiqYG/h98
X-Google-Smtp-Source: AGHT+IFPJp9Gg5yTHITgx2R1or/S9gzGuw46uVxwg1a2dWVOs7+jTDnMBlWrlDTeBY7trHsaqrKacg==
X-Received: by 2002:a05:6000:420c:b0:3f4:5bda:271a with SMTP id
 ffacd0b85a97d-42666ac39e4mr17962399f8f.6.1760597553505; 
 Wed, 15 Oct 2025 23:52:33 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-79cf0a052b8sm12698189b3a.67.2025.10.15.23.52.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:33 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 11/12] docs: add Btrfs env block and special env vars
Date: Thu, 16 Oct 2025 14:51:56 +0800
Message-ID: <20251016065157.370313-12-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=mchang@suse.com; helo=mail-wr1-x430.google.com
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

VXBkYXRlIGdydWIudGV4aSB0byBkZXNjcmliZSB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxv
Y2sgaW4gdGhlCnJlc2VydmVkIGFyZWEgb2YgQnRyZnMgaGVhZGVyIHVzZWQgZm9yIGdydWItcmVi
b290IGFuZCBzYXZlZGVmYXVsdCwgYW5kCmFkZCBhIHNlY3Rpb24gZG9jdW1lbnRpbmcgdGhlIHNh
dmVkX2VudHJ5LCBuZXh0X2VudHJ5LCBhbmQgZW52X2Jsb2NrCnZhcmlhYmxlcy4KClNpZ25lZC1v
ZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwg
R29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFu
aWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCA2MCArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQs
IDYwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1
Yi50ZXhpCmluZGV4IDM0YjM0ODRkYy4uNmZmYjNhMzcwIDEwMDY0NAotLS0gYS9kb2NzL2dydWIu
dGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMzI3MSw2ICszMjcxLDcgQEAgR1JVQi4gIE90
aGVycyBtYXkgYmUgdXNlZCBmcmVlbHkgaW4gR1JVQiBjb25maWd1cmF0aW9uIGZpbGVzLgogQG1l
bnUKICogU3BlY2lhbCBlbnZpcm9ubWVudCB2YXJpYWJsZXM6OgogKiBFbnZpcm9ubWVudCBibG9j
azo6CisqIFNwZWNpYWwgZW52aXJvbm1lbnQgYmxvY2sgdmFyaWFibGVzOjoKIEBlbmQgbWVudQog
CiAKQEAgLTM4NjgsOSArMzg2OSw2OCBAQCBGb3Igc2FmZXR5IHJlYXNvbnMsIHRoaXMgc3RvcmFn
ZSBpcyBvbmx5IGF2YWlsYWJsZSB3aGVuIGluc3RhbGxlZCBvbiBhIHBsYWluCiBkaXNrIChubyBM
Vk0gb3IgUkFJRCksIHVzaW5nIGEgbm9uLWNoZWNrc3VtbWluZyBmaWxlc3lzdGVtIChubyBaRlMp
LCBhbmQKIHVzaW5nIEJJT1Mgb3IgRUZJIGZ1bmN0aW9ucyAobm8gQVRBLCBVU0Igb3IgSUVFRTEy
NzUpLgogCitPbiBCdHJmcyBmaWxlc3lzdGVtcywgYSByZXNlcnZlZCBhcmVhIGluIHRoZSBmaWxl
c3lzdGVtIGhlYWRlciBtYXkgYmUgdXNlZCB0bworc3RvcmUgdGhlIGVudmlyb25tZW50IGJsb2Nr
LiBUaGlzIHN0YXRpYyBibG9jayBhdm9pZHMgdGhlIHByb2JsZW1zIG9mIHVwZGF0aW5nCithIG5v
cm1hbCBmaWxlIG9uIGEgY29weS1vbi13cml0ZSBmaWxlc3lzdGVtLCB3aGVyZSB3cml0aW5nIHJh
dyBibG9jayBpcyBub3QKK3N0YWJsZSBhbmQgcmVxdWlyZXMgbWV0YWRhdGEgdXBkYXRlLiBUaGUg
cmVzZXJ2ZWQgYXJlYSBwcm92aWRlcyBhIGZpeGVkCitsb2NhdGlvbiB0aGF0IEdSVUIgY2FuIHVw
ZGF0ZSBkaXJlY3RseSwgYWxsb3dpbmcgY29tbWFuZHMgc3VjaCBhcworQGNvbW1hbmR7Z3J1Yi1y
ZWJvb3R9IGFuZCBAc2FtcHtHUlVCX1NBVkVERUZBVUxUfSB0byBmdW5jdGlvbiBjb3JyZWN0bHkg
b24KK0J0cmZzIHZvbHVtZXMuCisKIEBjb21tYW5ke2dydWItbWtjb25maWd9IHVzZXMgdGhpcyBm
YWNpbGl0eSB0byBpbXBsZW1lbnQKIEBzYW1we0dSVUJfU0FWRURFRkFVTFR9IChAcHhyZWZ7U2lt
cGxlIGNvbmZpZ3VyYXRpb259KS4KIAorCitAbm9kZSBTcGVjaWFsIGVudmlyb25tZW50IGJsb2Nr
IHZhcmlhYmxlcworQHNlY3Rpb24gU3BlY2lhbCBlbnZpcm9ubWVudCBibG9jayB2YXJpYWJsZXMK
KworVGhlc2Ugc3BlY2lhbCB2YXJpYWJsZXMgYXJlIHVzdWFsbHkgd3JpdHRlbiB0byB0aGUgZW52
aXJvbm1lbnQgYmxvY2sKKyhAcHhyZWZ7RW52aXJvbm1lbnQgYmxvY2t9KSB0byBjdXN0b21pemUg
dGhlIGJlaGF2aW9yIG9mIEBmaWxle2dydWIuY2ZnfQorZ2VuZXJhdGVkIGJ5IEBjb21tYW5ke2dy
dWItbWtjb25maWd9LgorCitAbWVudQorKiBzYXZlZF9lbnRyeTo6CisqIG5leHRfZW50cnk6Ogor
KiBlbnZfYmxvY2s6OgorQGVuZCBtZW51CisKKworQG5vZGUgc2F2ZWRfZW50cnkKK0BzdWJzZWN0
aW9uIHNhdmVkX2VudHJ5CisKK1RoZSBAdmFye3NhdmVkX2VudHJ5fSB2YXJpYWJsZSBzZXRzIHRo
ZSBkZWZhdWx0IGJvb3QgZW50cnkgaW4gQGZpbGV7Z3J1Yi5jZmd9CitjcmVhdGVkIGJ5IEBjb21t
YW5ke2dydWItbWtjb25maWd9LiBJdCBjYW4gYmUgc2V0IHdpdGgKK0Bjb21tYW5ke2dydWItc2V0
LWRlZmF1bHR9IHRvIGNob29zZSBhIGRlZmF1bHQgZW50cnksIG9yIGF0IHJ1bnRpbWUgd2l0aCB0
aGUKK0Bjb2Rle3NhdmVkZWZhdWx0fSBmdW5jdGlvbiBpbiBncnViLmNmZyB0byBzYXZlIHRoZSBj
dXJyZW50IGVudHJ5IGFzIHRoZSBuZXcKK2RlZmF1bHQuIFRoaXMgbWF5IHJlcXVpcmUgd3JpdGUg
YWNjZXNzIGJ5IEdSVUIuCisKKworQG5vZGUgbmV4dF9lbnRyeQorQHN1YnNlY3Rpb24gbmV4dF9l
bnRyeQorCitUaGUgQHZhcntuZXh0X2VudHJ5fSB2YXJpYWJsZSBzZXRzIHRoZSBib290IGVudHJ5
IGZvciB0aGUgbmV4dCBib290IG9ubHkuIEFmdGVyCitpdCBpcyB1c2VkLCBHUlVCIGNsZWFycyB0
aGUgdmFsdWUgc28gaXQgaXMgbm90IHJldXNlZC4gVGhpcyByZXF1aXJlcyB3cml0ZQorYWNjZXNz
IHRvIHRoZSBlbnZpcm9ubWVudCBibG9jayAoQHB4cmVme0Vudmlyb25tZW50IGJsb2NrfSkgYXQg
cnVudGltZS4gVGhlCitAY29tbWFuZHtncnViLXJlYm9vdH0gY29tbWFuZCBpcyB1c3VhbGx5IHVz
ZWQgaW5zdGVhZCBvZiBjaGFuZ2luZyB0aGlzIHZhcmlhYmxlCitkaXJlY3RseS4KKworCitAbm9k
ZSBlbnZfYmxvY2sKK0BzdWJzZWN0aW9uIGVudl9ibG9jaworCitJZiB0aGUgZmlsZXN5c3RlbSBp
cyBCdHJmcyBhbmQgdGhlIGRpc2sgaXMgbm90IGFuIGFic3RyYWN0ZWQgZGV2aWNlIHN1Y2ggYXMK
K0xWTSwgUkFJRCwgb3IgZW5jcnlwdGlvbiwgdGhlIHJlc2VydmVkIHNwYWNlIGluIHRoZSBCdHJm
cyBoZWFkZXIgY2FuIGJlIHVzZWQgYXMKK3RoZSBlbnZpcm9ubWVudCBibG9jayAoQHB4cmVme0Vu
dmlyb25tZW50IGJsb2NrfSkuIFRoaXMgcHJvdmlkZXMgYSBmaXhlZCByYXcKK2Jsb2NrIHRoYXQg
R1JVQiBjYW4gcmVsaWFibHkgd3JpdGUgdG8uIFRoZSBAdmFye2Vudl9ibG9ja30gcmVjb3JkcyB0
aGlzCitsb2NhdGlvbiBpbiBHUlVCIGJsb2NrbGlzdCBzeW50YXggKEBweHJlZntCbG9jayBsaXN0
IHN5bnRheH0pIHNvIHRoYXQKK0Bjb21tYW5ke2dydWItZWRpdGVudn0gYW5kIEBmaWxle2dydWIu
Y2ZnfSBrbm93IGhvdyB0byBhY2Nlc3MgYW5kIHVzZSB0aGUKK2V4dGVybmFsIHJhdyBibG9jay4K
KworVGhpcyB2YXJpYWJsZSBpcyBpbml0aWFsaXplZCB3aGVuIEBmaWxle2dydWJlbnZ9IGlzIGZp
cnN0IGNyZWF0ZWQgYnkKK0Bjb21tYW5ke2dydWItZWRpdGVudn0gYW5kIGlzIHRyZWF0ZWQgYXMg
cmVhZC1vbmx5IHRvIGF2b2lkIGJlaW5nIG92ZXJ3cml0dGVuCit3aXRoIGFuIHVucHJlZGljdGFi
bGUgdmFsdWUuCisKKwogQG5vZGUgTW9kdWxlcwogQGNoYXB0ZXIgTW9kdWxlcwogCi0tIAoyLjUx
LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
