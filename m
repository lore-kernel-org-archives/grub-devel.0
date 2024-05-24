Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BFB3C41513
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:06:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASkW-0004yb-PZ; Fri, 24 May 2024 07:06:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASjZ-0003Rr-RB
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:16 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASjR-0001hL-P2
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:13 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 0F6ED424D1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548656;
 bh=XrIU0QXi86rgs69ici0Hgd3aLZxYntvaix168K5xvzY=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=erIflqy2kczYtgqXtyt0CGUgmsRANQ0DnGTZ8GYH9J4mHoOCfSK6mGtSj/7cqbexP
 bNvzJyy3lRtpkHd/V/PDP2BEXVRL4Nlk/aNq/eZvdy60CK4iI2EbAMuJDQiLkpN2uK
 oYn8Xxeqd7bT/sMxKX4lhB2seNdRadYjPQzW5ff6K6X37kPTnLhtA2bRgdD7H7sbQc
 DAD1Q448hXUKo3ffyUUV4evkL5Tk4/8CNhkZZ/JZjzYQ/djRTuCA7lKqKF14Z7nCJD
 TkFUEKAL1ANwbwJoj2cFTteXWX42Moiz8QpDZh+3/G1lDlZb6fNlFGQMcjjMyLKn71
 e0rUwh39gjeAA==
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-3550360cc03so74465f8f.1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548650; x=1717153450;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=XrIU0QXi86rgs69ici0Hgd3aLZxYntvaix168K5xvzY=;
 b=Qk0CLVpltdaVUDHUBs+J7+OH+FRccYRpPmTk1MUi7erEtYVIfb7iphxE0uKBb8f4dR
 Zi9lJ91MW8CIjzMC46ythpoWe7AVJK/iX3sdtDlwzgFoHLiBjaj1ywL8FbQ2O2rsTglv
 uTdIFd7HV3YMfo1RN1SIuavL/EL/HuM5Pw8hPDpk73beWzXPAn7NcNTnMVss5NYMo4vN
 M58SOXEN+5qIHOYyQpDM7PDPmADR5TDkLb7Ls7RjM4iqcUivlFF7NRmQDqSWFOTq6D+b
 IBlFgyPhMyak1UQHMYx3jQku3O3ZOSCcKj3z59tdZMFM0u0Sn4q3KCXXpo+NzThBNrHA
 NaFw==
X-Gm-Message-State: AOJu0YzYWXQxH5ojvQlbaqddQkHPr2XPhseJ+U91z8jhlMG+6xPXsdB0
 2WxdNLUcn4RUln+0qwnLLzsnSPB9LnQkC+cmcQaZzN/jJmOaix5EuyNtKmtefSjLP+MsoXgSOB0
 Dr2vJ1RG5kkqRfGaNYRlT1aSVD6uc/Yp1QsrlKfw9dX+wuXyCK+QIQFfgn8/SwaEXg3jG/jLF89
 o=
X-Received: by 2002:adf:eccf:0:b0:354:f5b8:ee04 with SMTP id
 ffacd0b85a97d-355221667f8mr1367923f8f.10.1716548650304; 
 Fri, 24 May 2024 04:04:10 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHPUqrfRQGTX9WKrJxiFpVfQ9VHV8UuiXR49mg5hcUghfReAWlEtFX0dn10GV4mH5A6jV2pKw==
X-Received: by 2002:adf:eccf:0:b0:354:f5b8:ee04 with SMTP id
 ffacd0b85a97d-355221667f8mr1367920f8f.10.1716548650091; 
 Fri, 24 May 2024 04:04:10 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:09 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 08/15] nx: set the nx compatible flag in EFI grub images
Date: Fri, 24 May 2024 12:03:55 +0100
Message-Id: <20240524110402.203880-9-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240524110402.203880-1-mate.kukri@canonical.com>
References: <20240524110402.203880-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKRm9yIE5YLCB3ZSBuZWVkIHRo
ZSBncnViIGJpbmFyeSB0byBhbm5vdW5jZSB0aGF0IGl0IGlzIGNvbXBhdGlibGUgd2l0aAp0aGUg
TlggZmVhdHVyZS4gIFRoaXMgaW1wbGllcyB0aGF0IHdoZW4gbG9hZGluZyB0aGUgZXhlY3V0YWJs
ZSBncnViCmltYWdlLCBzZXZlcmFsIGF0dHJpYnV0ZXMgYXJlIHRydWU6CgotIHRoZSBiaW5hcnkg
ZG9lc24ndCBuZWVkIGFuIGV4ZWN1dGFibGUgc3RhY2sKLSB0aGUgYmluYXJ5IGRvZXNuJ3QgbmVl
ZCBzZWN0aW9ucyB0byBiZSBib3RoIGV4ZWN1dGFibGUgYW5kIHdyaXRhYmxlCi0gdGhlIGJpbmFy
eSBrbm93cyBob3cgdG8gdXNlIHRoZSBFRkkgTWVtb3J5IEF0dHJpYnV0ZXMgcHJvdG9jb2wgb24g
Y29kZQogIGl0IGlzIGxvYWRpbmcuCgpUaGlzIHBhdGNoIGFkZHMgYSBkZWZpbml0aW9uIGZvciB0
aGUgUEUgRExMIENoYXJhY3RlcmlzdGljcyBmbGFnCkdSVUJfUEUzMl9OWF9DT01QQVQsIGFuZCBj
aGFuZ2VzIGdydWItbWtpbWFnZSB0byBzZXQgdGhhdCBmbGFnLgoKU2lnbmVkLW9mZi1ieTogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgooY2hlcnJ5IHBpY2tlZCBmcm9tIGNvbW1pdCBh
OWVjODU4YmQ2MmIwMDRjMzMxY2FkOWI1YjAwMDcxZDMwODFiNjI2KQpTaWduZWQtb2ZmLWJ5OiBK
YW4gU2V0amUtRWlsZXJzIDxqYW4uc2V0amVlaWxlcnNAb3JhY2xlLmNvbT4KCiBDb25mbGljdHM6
Cgl1dGlsL21raW1hZ2UuYwoKU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBj
YW5vbmljYWwuY29tPgotLS0KIHV0aWwvbWtpbWFnZS5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKykKCmRpZmYgLS1naXQgYS91dGlsL21raW1hZ2UuYyBiL3V0aWwvbWtpbWFn
ZS5jCmluZGV4IDQyMzczODNhYy4uOWI0NzIwZTIxIDEwMDY0NAotLS0gYS91dGlsL21raW1hZ2Uu
YworKysgYi91dGlsL21raW1hZ2UuYwpAQCAtMTQwMyw2ICsxNDAzLDcgQEAgZ3J1Yl9pbnN0YWxs
X2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKICNw
cmFnbWEgR0NDIGRpYWdub3N0aWMgcHVzaAogI3ByYWdtYSBHQ0MgZGlhZ25vc3RpYyBpZ25vcmVk
ICItV2RhbmdsaW5nLXBvaW50ZXIiCiAjZW5kaWYKKwlQRV9PSERSIChvMzIsIG82NCwgZGxsX2No
YXJhY3RlcmlzdGljcykgPSBncnViX2hvc3RfdG9fdGFyZ2V0MTYgKEdSVUJfUEUzMl9OWF9DT01Q
QVQpOwogCVBFX09IRFIgKG8zMiwgbzY0LCBoZWFkZXJfc2l6ZSkgPSBncnViX2hvc3RfdG9fdGFy
Z2V0MzIgKGhlYWRlcl9zaXplKTsKIAlQRV9PSERSIChvMzIsIG82NCwgZW50cnlfYWRkcikgPSBn
cnViX2hvc3RfdG9fdGFyZ2V0MzIgKGxheW91dC5zdGFydF9hZGRyZXNzKTsKIAlQRV9PSERSIChv
MzIsIG82NCwgaW1hZ2VfYmFzZSkgPSAwOwotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
