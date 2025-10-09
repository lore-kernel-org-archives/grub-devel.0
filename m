Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AAF7ACCA470
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:20:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kvn-0007mA-Oc; Thu, 09 Oct 2025 03:19:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvl-0007lZ-I0
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:17 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvf-0000Ll-35
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:17 -0400
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-634a3327ff7so1231212a12.1
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994347; x=1760599147; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6EgwiXH39/Xj92GC8mIHDOzjQ9V/e+JtFkEE6leSg8E=;
 b=XSE2sqKMAmCPIZczl3Zu0pF/kC3mlMLM0vuBSoZr37HX7oUzeIE+p+7omoOqW1jzDt
 9JP0tsSgDh2CCGC3oTXqjw3KemDyf7G+vOsUmxUckqFlY1j0krJiD/EJnZt+oagH6i9S
 Bk9U3AI0p8w/cYbTbEa9I9DZZV7fJFmqpLpd/71eSduQ9okrzwLRIcbkKnxmL0k8JZWW
 ef9GZYPoxafmzHoo2Z5nXymyV9SwxbHZXAcLepiv0JfFuIuIcmdoSP6MhBHYYPqPOkgD
 GrpIfE9nlwmizMZ2utI8IThVbhk1ovoQWZyUGxDGgsmlfEG19baenwXxRWpSlq8ehgTP
 LX6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994347; x=1760599147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6EgwiXH39/Xj92GC8mIHDOzjQ9V/e+JtFkEE6leSg8E=;
 b=DbZMYBu5q5buVcY2iz3HKE2K5ctnurUPWnDna1YRAC88HPRODYKoWCLinl6y2MacgZ
 u+U439Up9rzfSYFelzSFAasWjIV8IhB5HibkLjr+5LR4lPDVu7OwBJHFzJu2zCenkBdA
 KCd73TZYfYZtgklDX6JgoKFN0l0yxMhA7KfrZtSe6z/E+T+YJWoMK7jb4WdQnq56vAf+
 RRrz4ipd4TfbY237QBy7KWpGfOjN8Zz7er8Fhs4I2W3n8yrwU4NrapymOxBV5WGpS/Ma
 HYvNnCiZuky0aKnJZMpxA2KLGZx9vHIH202W2LlCoVjtIIxHkvRcfwTwsCWGvwWKo5wz
 ne/A==
X-Gm-Message-State: AOJu0YximqbgOox1vEb+NYQgMRgVcG9j4hGeDCBF/lEt3yIfpPzPedVK
 gLFo3klERCBtsCABH/tqKupB6/p4LqF3G87XF5tu/FL6vtOj2j2RKjuKbZezeyHZJVMKGgelxnv
 1wfWE
X-Gm-Gg: ASbGncvEfXPwT6PLwWzeFWupzNgorscz0BJty8VZvvtmGlTLgjphn3zZQoPabpq01Jd
 1IeTwn+dM982dtyBA0QE6TikEU2xmN/bxl0nwslcF1nJ1Ag1UwbFlHmkvhb4a5WCofu50eEiy1k
 oWF0xQBWIIBX9EKgL5XZVOUmU2NiUoc7mJv1DbnO9HBcNbkn2TjqgJyaRulbbTpQauFwdUlh6sc
 EQnbbYZaDleVx7ddvFNBZpSUCYYyg06dzwGodwSs3giycqQunPSrjiyX1iocxFTxJm2ex1xAmtq
 PhuSus46QxFpGLlNGcg/7ZCvogAYEUc6PHN4BAGsvaNb1LkkdNVJ54w8smn90hABrfVF5tL5dOL
 717SlQKmJmShYrsXe4mbnzCd0lnaWX/HcPpTXhR11RI2hG1ceOwONFUu97WcUsxpWv8AscCUm1p
 9nZnrz+4+4wRDgxFkK+Gz31IVvCrcfoFjKI8SvRfo=
X-Google-Smtp-Source: AGHT+IGfALaYrGiLxT8Xfx2qDjdsrus4nB3OV7MJkBDGlr2rjHAU4g8LScOh9rFL9o+jLH2XDhL2wA==
X-Received: by 2002:a17:907:d86:b0:b49:a362:323b with SMTP id
 a640c23a62f3a-b50a73e2d0bmr717733566b.0.1759994346892; 
 Thu, 09 Oct 2025 00:19:06 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b486970a60dsm1811579966b.63.2025.10.09.00.19.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:06 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 03/12] btrfs: add environment block to reserved header area
Date: Thu,  9 Oct 2025 15:18:36 +0800
Message-ID: <20251009071845.318828-4-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=mchang@suse.com; helo=mail-ed1-x536.google.com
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

VGhpcyBwYXRjaCByZXNlcnZlcyBzcGFjZSBmb3IgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sg
aW5zaWRlIHRoZQpCdHJmcyBoZWFkZXIuIFRoZSBibG9jayBpcyBwbGFjZWQgYXQgYW4gb2Zmc2V0
IG9mIEdSVUJfRU5WX0JUUkZTX09GRlNFVAosIDI1NiBLaUIgZnJvbSB0aGUgc3RhcnQgb2YgdGhl
IGRldmljZSwgYW5kIG9jY3VwaWVzIG9uZSBzZWN0b3IuIFRvCnByb3RlY3QgdGhlIHNwYWNlLCBv
dmVyZmxvdyBndWFyZCBzZWN0b3JzIGFyZSBwbGFjZWQgYmVmb3JlIGFuZCBhZnRlcgp0aGUgcmVz
ZXJ2ZWQgYmxvY2suCgpUaGUgQnRyZnMgaGVhZGVyIGFscmVhZHkgZGVmaW5lcyByZWdpb25zIGZv
ciBib290bG9hZGVyIHVzZS4gQnkgYWRkaW5nCnRoaXMgZW50cnksIEdSVUIgZ2FpbnMgYSBmaXhl
ZCBhbmQgc2FmZSBsb2NhdGlvbiB0byBzdG9yZSB0aGUKZW52aXJvbm1lbnQgYmxvY2sgd2l0aG91
dCBjb25mbGljdGluZyB3aXRoIG90aGVyIHN0cnVjdHVyZXMgaW4gdGhlCmhlYWRlci4KClNpZ25l
ZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5l
YWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvYnRyZnMuYyB8
IDEwICsrKysrKysrKy0KIGluY2x1ZGUvZ3J1Yi9mcy5oICAgIHwgIDIgKysKIDIgZmlsZXMgY2hh
bmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9mcy9idHJmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKaW5kZXggN2JmOGQ5MjJmLi5m
YTVkODYwZWIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9idHJmcy5jCisrKyBiL2dydWItY29y
ZS9mcy9idHJmcy5jCkBAIC0yMzM3LDExICsyMzM3LDE2IEBAIHN0cnVjdCBlbWJlZF9yZWdpb24g
ewogICogaHR0cHM6Ly9idHJmcy53aWtpLmtlcm5lbC5vcmcvaW5kZXgucGhwL01hbnBhZ2UvYnRy
ZnMoNSkjQk9PVExPQURFUl9TVVBQT1JUCiAgKiBUaGUgZmlyc3QgMSBNaUIgb24gZWFjaCBkZXZp
Y2UgaXMgdW51c2VkIHdpdGggdGhlIGV4Y2VwdGlvbiBvZiBwcmltYXJ5CiAgKiBzdXBlcmJsb2Nr
IHRoYXQgaXMgb24gdGhlIG9mZnNldCA2NCBLaUIgYW5kIHNwYW5zIDQgS2lCLgorICoKKyAqIE5v
dGU6IElmIHRoaXMgdGFibGUgaXMgbW9kaWZpZWQsIGFsc28gdXBkYXRlCisgKiB1dGlsL2dydWIt
ZWRpdGVudi5jOjpmc19lbnZibGtfc3BlYywgd2hpY2ggZGVzY3JpYmVzIHRoZSBmaWxlLXN5c3Rl
bQorICogc3BlY2lmaWMgbGF5b3V0IG9mIHJlc2VydmVkIHJhdyBibG9ja3MgdXNlZCBhcyBlbnZp
cm9ubWVudCBibG9ja3Mgc28gdGhhdAorICogYm90aCBzdGF5IGNvbnNpc3RlbnQuCiAgKi8KIAog
c3RhdGljIGNvbnN0IHN0cnVjdCB7CiAgIHN0cnVjdCBlbWJlZF9yZWdpb24gYXZhaWxhYmxlOwot
ICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIHVzZWRbNl07CisgIHN0cnVjdCBlbWJlZF9yZWdpb24gdXNl
ZFs5XTsKIH0gYnRyZnNfaGVhZCA9IHsKICAgLmF2YWlsYWJsZSA9IHswLCBHUlVCX0RJU0tfS2lC
X1RPX1NFQ1RPUlMgKDEwMjQpfSwgLyogVGhlIGZpcnN0IDEgTWlCLiAqLwogICAudXNlZCA9IHsK
QEAgLTIzNDksNiArMjM1NCw5IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgewogICAgIHtHUlVCX0RJ
U0tfS2lCX1RPX1NFQ1RPUlMgKDY0KSAtIDEsIDF9LCAgICAgICAgICAgICAgICAgICAgICAgIC8q
IE92ZXJmbG93IGd1YXJkLiAqLwogICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDY0KSwg
R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg0KX0sIC8qIDQgS2lCIHN1cGVyYmxvY2suICovCiAg
ICAge0dSVUJfRElTS19LaUJfVE9fU0VDVE9SUyAoNjgpLCAxfSwgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgLyogT3ZlcmZsb3cgZ3VhcmQuICovCisgICAgeyhHUlVCX0VOVl9CVFJGU19PRkZT
RVQgPj4gR1JVQl9ESVNLX1NFQ1RPUl9CSVRTKSAtIDEsIDF9LCAgICAgLyogT3ZlcmZsb3cgZ3Vh
cmQuICovCisgICAgeyhHUlVCX0VOVl9CVFJGU19PRkZTRVQgPj4gR1JVQl9ESVNLX1NFQ1RPUl9C
SVRTKSwgMX0sICAgICAgICAgLyogRW52aXJvbm1lbnQgQmxvY2suICovCisgICAgeyhHUlVCX0VO
Vl9CVFJGU19PRkZTRVQgPj4gR1JVQl9ESVNLX1NFQ1RPUl9CSVRTKSArIDEsIDF9LCAgICAgLyog
T3ZlcmZsb3cgZ3VhcmQuICovCiAgICAge0dSVUJfRElTS19LaUJfVE9fU0VDVE9SUyAoMTAyNCkg
LSAxLCAxfSwgICAgICAgICAgICAgICAgICAgICAgLyogT3ZlcmZsb3cgZ3VhcmQuICovCiAgICAg
ezAsIDB9ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgLyogQXJyYXkgdGVybWluYXRvci4gKi8KICAgfQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL2ZzLmggYi9pbmNsdWRlL2dydWIvZnMuaAppbmRleCBkZjRjOTNiMTYuLjg5ZTRkMmI5YiAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2ZzLmgKKysrIGIvaW5jbHVkZS9ncnViL2ZzLmgKQEAg
LTEzMiw0ICsxMzIsNiBAQCBncnViX2ZzX3VucmVnaXN0ZXIgKGdydWJfZnNfdCBmcykKIAogZ3J1
Yl9mc190IEVYUE9SVF9GVU5DKGdydWJfZnNfcHJvYmUpIChncnViX2RldmljZV90IGRldmljZSk7
CiAKKyNkZWZpbmUgR1JVQl9FTlZfQlRSRlNfT0ZGU0VUICgyNTYgKiAxMDI0KQorCiAjZW5kaWYg
LyogISBHUlVCX0ZTX0hFQURFUiAqLwotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
