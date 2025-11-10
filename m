Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7169FCCF9F8
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:05:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIIDa-0002ny-4l; Sun, 09 Nov 2025 22:05:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIDY-0002mM-Oj
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:05:20 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIDX-0006Ut-6f
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:05:20 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-b72cbc24637so464107866b.0
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762743917;
 x=1763348717; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=TaRTmj5+u5gL78anJx88LgzsS/zfbwya2zqjiphIAWE=;
 b=jnAyx4HMPUfWjExBDy3TV6zLRXVMY37EdCt2VOEWULKo+14+webScAZQcIalTJC7f7
 L9VpWsdZm3MpZHi2u1/FJXS11BiSRWh4PRT2giJ+Kj+i4nay4e/sq3bCPhVybsgz8xqU
 axwiJD8cJwAx6x3coSJWByj6lmHFapt6WeMC3o7vLYesYGkIcmdFYyVxEICd0jCcCoM+
 oyDdEs6VsTehPJZHgjqQceBh+AFEs7GPx4QAzvn1+sQMS8Q0paAP1b0bOpTVlff+E1d0
 DJA2nLpWBk+T0BNSbEO8ABc3bGLUF/WWtK0hYzRZym2obp3dQnEVbj3jB0gsvlyEJoVV
 UTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762743917; x=1763348717;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=TaRTmj5+u5gL78anJx88LgzsS/zfbwya2zqjiphIAWE=;
 b=u8n+8+WzAmGa5XA70vZs021lhhu1XFcL+N9M7Fd6TgkPtegZVIrNGKz4WVcI4ABps0
 tKZBvJsRK74nOL7uPLr7lST1mK8mkJ8IeRLAhoJ5BBm0fj+Hs97hndxvVhjAvF6p2nwc
 CKQzvOV19yr2dM6okAREWjmJsjayLa8FGNVL21PjykG+QnnIrJA532qJGTNnkRG0/SE0
 llPAmlk9fSBsDnw1s72ilCITZjBtdSpfeftb0t00NtZ30I8BTVJ6R5MVA7P46u1GJ1Da
 bsMzRV1yIh+e+XXrrGQE9AaMKgZ0a4G0PKP2MaK8MNB4ZfBnPU/BeUyRvg1eaOAaD7jH
 gSBg==
X-Gm-Message-State: AOJu0Yz9JVMI5N5fHr7VEOhNZGI8cnVPo8IcdgHXpGQUJiLHOB05IBsX
 +r0YUj4/r9mzWKhJIcIVPh4qAGGjAypR/rVbVTCMwgmqlh3iESEvAlRPfihfGpStKfLB94jKwjt
 ZmfU=
X-Gm-Gg: ASbGncvY1IsnpupaPLtnjFNNpx1PO22P4F4KdMFd0x4QO5jmvAZraeBcf8+PCg1h9/b
 U2Jtrhk3Y2lSzfYSVnUspnSYSURVIur1LgFIapJtT2JceUXHJuKPqqhSk3ZREUT/H/Db46OpXrX
 9RFbvEAxJQQZnPFGVp68Q2JpHS+s21GaAkJ/8sXpsGsAPzEunSCVFJHi1zWbkDGyJ1CgffEHlJx
 83QfXST3JIgBYTvrwlIslIIfL52IZnC01VJ5tRpnPAYyWH36Dv0OeVj12L7ZYwUB8L28fig4x1o
 eYgLL/OV5cciSo13rVVM+2/KFDnZwiV/MvsoVHtzIfPauyKm229kacH+GiIcf+RXdpdCc6KzbIs
 kicOuQndBvxemaK4GYBsMD+158MA9CK3QYsWdeYVg0IXPRCDASaEe3iMbfWqpREs2WvAMBZ1+6P
 SPq3watg/COVG2FWlK2kO1MM2H2YOOAuuoSxY=
X-Google-Smtp-Source: AGHT+IGKsnAA7jxKooYZ56lechPwptPu1CpJDwfSnjU+YGiWyRU0DfR2zdg3D1ncURFyBZ0RoxWPuQ==
X-Received: by 2002:a17:906:c14f:b0:b3f:a960:e057 with SMTP id
 a640c23a62f3a-b72e04e4ac3mr722845966b.31.1762743917543; 
 Sun, 09 Nov 2025 19:05:17 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bf723172sm950764766b.32.2025.11.09.19.05.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:05:17 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] gitignore: Remove po/*.po and po/LINGUAS
Date: Sun,  9 Nov 2025 21:04:48 -0600
Message-Id: <20251110030448.3826278-3-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20251110030448.3826278-1-development@efficientek.com>
References: <20251110030448.3826278-1-development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=development@efficientek.com; helo=mail-ej1-x629.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

cG8gZmlsZXMgd2lsbCBub3cgYmUgdHJhY2tlZC4gVGhpcyBoYXMgdGhlIGZvbGxvd2luZyBiZW5l
Zml0cyBhcyBsaXN0ZWQKYnkgQ29saW4gV2F0c29uOgoKICAqIEJ1aWxkIHByb2Nlc3NlcyB3b3Vs
ZCBubyBsb25nZXIgYmUgdnVsbmVyYWJsZSB0byBhbiBleHRlcm5hbCBzZXJ2ZXIKICAgIHBvdGVu
dGlhbGx5IGdvaW5nIGRvd24gZm9yIGFuIGV4dGVuZGVkIHBlcmlvZCBvZiB0aW1lOyB0aGV5J2Qg
YmUKICAgIHN0dWNrIHdpdGggb3V0ZGF0ZWQgdHJhbnNsYXRpb25zIHVudGlsIHRoZSBzZXJ2ZXIg
d2FzIGZpeGVkIG9yIGNhbWUKICAgIHVwIHdpdGggYSB3b3JrYXJvdW5kLCBidXQgdGhhdCdzIGJl
dHRlciB0aGFuIG5vdGhpbmcuCgogICogSXQgd291bGQgYmUgZWFzaWVyIHRvIG1hbmFnZSBicmFu
Y2hlcyBvZiBzdGFibGUgcmVsZWFzZXMsIHJhdGhlciB0aGFuCiAgICBhc3N1bWluZyB0aGF0IHRy
YW5zbGF0aW9ucyBkb3dubG9hZGVkIGZvciBtYXN0ZXIgd2lsbCBtYXRjaCB0aGUgUE9UCiAgICBm
aWxlcyBmb3IgYSBzdGFibGUgcmVsZWFzZS4KCiAgKiBUZXN0cyB3b3VsZCBiZSBhYmxlIHRvIHBh
c3MgZnJvbSBhIGNsZWFuIGdpdCBjaGVja291dCB3aXRob3V0IHJlbHlpbmcKICAgIG9uIGFuIGV4
dGVybmFsIHNlcnZlciwgaW1wcm92aW5nIFFBIHJlbGlhYmlsaXR5LgoKICAqIEl0IHdvdWxkIGJl
IGVhc2llciB0byBtYWtlIGFuZCB0ZXN0IGJyYW5jaGVzIHdoaWxlIG9mZmxpbmUuCgogICogVGhl
IHRyYW5zbGF0aW9ucyBzaGlwcGVkIHdpdGggYSByZWxlYXNlIHRhcmJhbGwgY291bGQgYmUgdGFn
Z2VkIGluCiAgICBnaXQgc28gdGhhdCBpdCdzIGVhc3kgdG8gaW52ZXN0aWdhdGUgYnVncyBpbiB0
aGVtLgoKICAqIERvd25zdHJlYW0gZGlzdHJpYnV0b3JzIHdvdWxkIGJlIGFibGUgdG8gdXNlIGdp
dCBicmFuY2hlcyB3aXRob3V0CiAgICBoYXZpbmcgdG8gZmlsbCBpbiBhZGRpdGlvbmFsIGZpbGVz
LgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVr
LmNvbT4KLS0tCiAuZ2l0aWdub3JlIHwgMiAtLQogMSBmaWxlIGNoYW5nZWQsIDIgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvLmdpdGlnbm9yZSBiLy5naXRpZ25vcmUKaW5kZXggNTI0ZjJlNmQw
MDcwLi45ZTMzMzg4NmM5OWMgMTAwNjQ0Ci0tLSBhLy5naXRpZ25vcmUKKysrIGIvLmdpdGlnbm9y
ZQpAQCAtMjQ5LDggKzI0OSw2IEBAIHdpZHRoc3BlYy5iaW4KIC9wYXRhX3Rlc3QKIC9wby8qLmdt
bwogL3BvLyoubW8KLS9wby8qLnBvCi0vcG8vTElOR1VBUwogL3BvL01ha2VmaWxlLmluLmluCiAv
cG8vTWFrZXZhcnMKIC9wby9NYWtldmFycy50ZW1wbGF0ZQotLSAKMi4zNC4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
