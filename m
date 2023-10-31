Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6C35C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 19:21:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxuIq-00058L-KB; Tue, 31 Oct 2023 15:21:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuIp-000548-8b
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:21:27 -0400
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuIn-0001rB-NO
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:21:26 -0400
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-6bd0e1b1890so5044901b3a.3
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 12:21:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698780082; x=1699384882; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rGG9v03nVauCDEPnLiDxsi5L905yn5qZcYfHE8X2Xnk=;
 b=LIa0OZmo3VxTH62ZwX5lNrwROEyMZuJ7Qb5Bd/rA0epAY+OOm1C/YF2ZYRRtlZSVOK
 Y5t4qvXWGERza2ZiGZ2d3TEq9lxHBRSQC4eXW8I11NbWtMERP3bQ+swioQSyTsSCNSQv
 5u/bBhIrPMiCXdQj8bKlZ+c9k33t59GwfwA0jrV7ZKMtuaGXB5bXYDNGQrPuewhLMkIl
 3Hg89oROBw95JyrhhwkA3A2ktprKWhxi0nmro4R6bjHfOzCOiJxazZlgyzKNivjZCtH0
 wETYgoUkpXZVfcgstTsefxQLMgQuZwtD2LajCqOkempJmH/+Ey6XxOTURaXOpflIo0EN
 b25A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698780082; x=1699384882;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rGG9v03nVauCDEPnLiDxsi5L905yn5qZcYfHE8X2Xnk=;
 b=Wec3fPDs/Ew4SkYvLCUCRyZduaJXCVD4hR6NZA7BJMwqvRIqGVfRJrZx1tT9pxoS6E
 2dqJ8j1zr2wweHxCl618OMG9ITy0YCq9jw/kE9NjDfLgau3TTsvlrVjfdt/JF4bENDz6
 dT7jeTE/EkpvoNnkRtHiVvhEqyHrt5S8Db5xvJrM7TOtS6mg64IsDlYKSXs2pktne1us
 1g1iJdzkisdu3lwuI9fKfQ7CzIh02+a7rCTZDxAu1nmhbufhLS+JA/CEqUhajrTN9HwZ
 t4W7zhR2yT45lltr5jJdXUAsQvy1+O6i8q0AVHxrdHcCQ7PyoVBvwzDkFqVLTZxZUge8
 evtg==
X-Gm-Message-State: AOJu0YxTuiJJDxv5Z36BYLEDvn+YU74CXFd48WPWCo5blyohmZdiWYay
 +1XC57xvEC/o77rnbApoXWAWm8RkEKImTklJSCRh4dzgHJHrA2mx
X-Google-Smtp-Source: AGHT+IHWMEpKh8kh9381+5FGTOAnxy7gJbNmjR8tqsLkvJk5YN0Frg6Y615dQP7wcayRyCTn3ePma2d8qyLHz3yvxbI=
X-Received: by 2002:a05:6a20:918d:b0:17a:eddb:ac65 with SMTP id
 v13-20020a056a20918d00b0017aeddbac65mr13499720pzd.9.1698780082151; Tue, 31
 Oct 2023 12:21:22 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 20:21:08 +0100
Message-ID: <CAEaD8JNu51cZ-p7qvXd_neBu-CynE4R7oc5BKsbaWx+Z5YcRHg@mail.gmail.com>
Subject: [PATCH] lsefi: Add missing static qualifier
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000059ae050609080f6c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000059ae050609080f6c
Content-Type: text/plain; charset="UTF-8"

known_protocols isn't used anywhere else and even misses grub_ prefix, so
let's make it local (static).

-- 
Regards
Vladimir 'phcoder' Serbinenko

--00000000000059ae050609080f6c
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-lsefi-Add-missing-static-qualifier.patch"
Content-Disposition: attachment; 
	filename="0001-lsefi-Add-missing-static-qualifier.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_loeps6zg0>
X-Attachment-Id: f_loeps6zg0

RnJvbSA0MmIwMjZhNjliZGI2OTAyNTQ5OWJhNzYxZjQwZDdjYjdlMGExNmQxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxNTo1NCArMDIwMApTdWJqZWN0OiBbUEFUQ0hd
IGxzZWZpOiBBZGQgbWlzc2luZyBzdGF0aWMgcXVhbGlmaWVyCgprbm93bl9wcm90b2NvbHMgaXNu
J3QgdXNlZCBhbnl3aGVyZSBlbHNlIGFuZCBldmVuIG1pc3NlcyBncnViXyBwcmVmaXgsIHNvCmxl
dCdzIG1ha2UgaXQgbG9jYWwgKHN0YXRpYykuCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJi
aW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL2xz
ZWZpLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgYi9ncnViLWNv
cmUvY29tbWFuZHMvZWZpL2xzZWZpLmMKaW5kZXggMDVlMmU1MTFlLi45NWNiYTViYWYgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYworKysgYi9ncnViLWNvcmUvY29t
bWFuZHMvZWZpL2xzZWZpLmMKQEAgLTI5LDcgKzI5LDcgQEAKIAogR1JVQl9NT0RfTElDRU5TRSAo
IkdQTHYzKyIpOwogCi1zdHJ1Y3Qga25vd25fcHJvdG9jb2wKK3N0YXRpYyBzdHJ1Y3Qga25vd25f
cHJvdG9jb2wKIHsKICAgZ3J1Yl9ndWlkX3QgZ3VpZDsKICAgY29uc3QgY2hhciAqbmFtZTsKLS0g
CjIuMzkuMgoK
--00000000000059ae050609080f6c
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000059ae050609080f6c--

