Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7D98C3601A
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 17:41:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0OYr-0006kf-4b; Thu, 03 Apr 2025 13:41:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0NZm-0000Cb-8u
 for grub-devel@gnu.org; Thu, 03 Apr 2025 12:37:58 -0400
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0NZk-0007FC-FT
 for grub-devel@gnu.org; Thu, 03 Apr 2025 12:37:58 -0400
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-abf3d64849dso162003466b.3
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 09:37:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743698273; x=1744303073; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=uPYD0RvO1Vi/w6SFnqyA/ITRh0Tdt/WQY/dXQKJ0ycU=;
 b=E+RShfVXl7YYhFvFuHRrrYY00EN4/WUwB7ZF14ZBtUgUWLKD3ISPUO7V6fMKEU7+FS
 36FHfpKNfxwbvmnrQusHhIzjmAohYEqNEGv6xuNIajO2mFTFY4kYyy0Xsnfj0TBewMZN
 zUYiZCjGAR6KjHVxjiozWI1mBaYwilIoAMuG+JJ4LGm5ZqhiqlwYUKIyeBuTxNCLcbL7
 r4XB564T/3ANrNcPgo3R6zkf0/NhRK0+/SEWavY8StIHxBCitsH6nF9T7jCDC41/AFHq
 m7R1wBOLN7sYyW2Orj+PPx0YXjwBhg38MIFadP/g0ZG7EDOg2osglD882E0KMSW0ug24
 J7wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743698273; x=1744303073;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=uPYD0RvO1Vi/w6SFnqyA/ITRh0Tdt/WQY/dXQKJ0ycU=;
 b=MGgjmZkT25b8ps4ch+L2NWYvd67SZulk6yGbAzg4NfmMvbUAEFp72cejbHFr9LEBnz
 ypXCknIF43bepMo7VV/J2ftIC26b5075NVRzZHu7K+xGwGJpi4GWhiAsjKPwIWLA8pXl
 vcCNbzqAsdsh1F5lzEWWGb5Mlca67yqYFR1r2z+RUOCLMIGqX9RIsTQzf0LPvJRkfgcs
 E7r+7LseCtzY2FYY0c6rSx4tHSu/qIap23aTEGnPIkoHp6RBaY7Ln0pXyC/G0ZQ6ytXo
 CVzKJ3U2ghgW8yJCJ9/ML2PIawsI/X0RjJ5j1VXV5KJfOH1v19O9Q0KuuuWPwXQR8RMC
 zUKQ==
X-Gm-Message-State: AOJu0Yzrr8vLhP8uiNR0hoi31Y7EZqUbP4dZq/FoMfwoCbEOvfVtM6B1
 pffjG5pgSaqe6vEn3rUOCQJU1/RKA8WmzrjypA//RYBuxkD1ylR4FkS9bKX2Qxgu2BiPML58Ar+
 wVpAD2WHM6KrXjtbaJ6m5XX30LUpwAW++
X-Gm-Gg: ASbGncuC+B78d0HNprZJjhDmmR1jHnzmOLzADtA7zogiXslYEk5MCT0xqVpZuzfSoFt
 GtosKupImZzL6ViXjJmupJvcB1DRGCp0xlMOItDqQzyM6r0z3EDuBvD2suLIO1oczcBcmAzC0s8
 CBVTlaRE9jehV9guszm8J1I9bI
X-Google-Smtp-Source: AGHT+IEc4ieG69H/XTVhqveRobehgNL7l2EduNdEmpXBrkPnrNqp98E8XSkJicT2kiS+MXWuR9pUmZdcfzm5BR/wvkE=
X-Received: by 2002:a17:907:3d92:b0:ac3:ccf7:3a11 with SMTP id
 a640c23a62f3a-ac7d198f6d6mr22099266b.44.1743698273285; Thu, 03 Apr 2025
 09:37:53 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Thu, 3 Apr 2025 19:37:42 +0300
X-Gm-Features: AQ5f1JqyS-OwBO4hf2Iag2G6yz8IgdvkPNvxDhmYedq8wCCCyhAq0QhSR4Iz8uc
Message-ID: <CADnyKV-JhiCHVzPq7g55xJqUY2NzF8AnoyKN5NxCAqjvP4wOaA@mail.gmail.com>
Subject: Subject: [PATCH] loader/efi: Enhance error messages in chainloader
 command
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x633.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Apr 2025 13:40:58 -0400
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

SGVsbG8gR1JVQiBEZXZlbG9wZXJzLAoKSSBob3BlIHRoaXMgbWVzc2FnZSBmaW5kcyB5b3Ugd2Vs
bC4gRHVyaW5nIG15IHdvcmsgd2l0aCB0aGUgR1JVQgpjaGFpbmxvYWRlciBjb21tYW5kIGluIGNv
bmp1bmN0aW9uIHdpdGggZ3J1Yi10by1ib290bWdyLCBJIGVuY291bnRlcmVkCnRoZSBlcnJvciBt
ZXNzYWdlOiAiZmFpbGVkIHRvIGxvYWQgaW1hZ2UuIiBUaGlzIG1lc3NhZ2UgbGFja2VkCnN1ZmZp
Y2llbnQgZGV0YWlsIHRvIGRpYWdub3NlIHRoZSB1bmRlcmx5aW5nIGlzc3VlLgoKVXBvbiBpbnZl
c3RpZ2F0aW9uLCBJIGRpc2NvdmVyZWQgdGhhdCB0aGUgVUVGSSBCb290IFNlcnZpY2VzIGZ1bmN0
aW9uCmBMb2FkSW1hZ2UoKWAgd2FzIHJldHVybmluZyB2YXJpb3VzIGVycm9yIHN0YXR1c2VzLiBI
b3dldmVyLCBHUlVCJ3MKY3VycmVudCBpbXBsZW1lbnRhdGlvbiBoYW5kbGVzIG9ubHkgYSBnZW5l
cmljIGVycm9yIGNvZGUsIG9taXR0aW5nCm1vcmUgc3BlY2lmaWMgYW5kIGluZm9ybWF0aXZlIHN0
YXR1c2VzIGRlZmluZWQgaW4gdGhlIFVFRkkKc3BlY2lmaWNhdGlvbi4KCkFjY29yZGluZyB0byB0
aGUgVUVGSSBTcGVjaWZpY2F0aW9uICh2ZXJzaW9uIDIuMTEpLCBgTG9hZEltYWdlKClgIGNhbgpy
ZXR1cm4gbXVsdGlwbGUgZXJyb3Igc3RhdHVzIGNvZGVzIHRoYXQgb2ZmZXIgcHJlY2lzZSBpbmZv
cm1hdGlvbgphYm91dCB0aGUgbmF0dXJlIG9mIHRoZSBmYWlsdXJlLgoKUGF0Y2g6CgoqIGxvYWRl
ci9lZmkvY2hhaW5sb2FkZXIuYyAoZ3J1Yl9jbWRfY2hhaW5sb2FkZXIpOiBFbmhhbmNlIGVycm9y
CmhhbmRsaW5nIGJ5IGFkZGluZyBzcGVjaWZpYyBtZXNzYWdlcyBmb3IgaW52YWxpZCBwYXJhbWV0
ZXJzLCBpbWFnZSBub3QKZm91bmQsIGFuZCB1bnN1cHBvcnRlZCBpbWFnZSB0eXBlcyBiYXNlZCBv
biBVRUZJIExvYWRJbWFnZSgpIGVycm9yCmNvZGVzLgoKYGBgZGlmZgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwpiL2dydWItY29yZS9sb2FkZXIvZWZpL2No
YWlubG9hZGVyLmMKaW5kZXggODY5MzA3YmYzLi40ZmQ0NmRmZGEgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkv
Y2hhaW5sb2FkZXIuYwpAQCAtMzQ2LDYgKzM0NiwxMiBAQCBncnViX2NtZF9jaGFpbmxvYWRlciAo
Z3J1Yl9jb21tYW5kX3QgY21kCl9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgewogICAgIGlm
IChzdGF0dXMgPT0gR1JVQl9FRklfT1VUX09GX1JFU09VUkNFUykKICAgICAgZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIk91dCBvZiByZXNvdXJjZXMiKTsKKyAgICAgIGVsc2Ug
aWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9JTlZBTElEX1BBUkFNRVRFUikKKyAgICAgICBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJJbnZhbGlkIGltYWdlIHBhcmFtZXRlcnMiKTsK
KyAgICAgIGVsc2UgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9OT1RfRk9VTkQpCisgICAgICAgZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfRklMRV9OT1RfRk9VTkQsICJJbWFnZSBub3QgZm91bmQiKTsKKyAg
ICAgIGVsc2UgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9VTlNVUFBPUlRFRCkKKyAgICAgICBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJVbnN1cHBvcnRlZCBpbWFnZSB0eXBlIik7CiAgICAg
ZWxzZQogICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJDYW5ub3QgbG9hZCBpbWFn
ZSIpOwogICB9CmBgYGRpZmYKCldoaWxlIHRoaXMgcGF0Y2ggYWRkcmVzc2VzIHNvbWUgb2YgdGhl
IG1vc3QgY29tbW9uIGVycm9yIHN0YXR1c2VzLCB0aGUKVUVGSSBgTG9hZEltYWdlKClgIGZ1bmN0
aW9uIGRlZmluZXMgMTEgcmV0dXJuIHN0YXR1cyBjb2RlcyAoZXhjbHVkaW5nCkVGSV9TVUNDRVNT
KS4gRnV0dXJlIGVuaGFuY2VtZW50cyBjb3VsZCBhaW0gdG8gY292ZXIgYWRkaXRpb25hbApzdGF0
dXNlcyBmb3IgbW9yZSBpbmZvcm1hdGl2ZSBtZXNzYWdlcy4KCkJlc3QgcmVnYXJkcywKS2hhYWxp
ZAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
