Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C6E9CAC58E
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 09:10:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy5DT-0003uR-Mv; Mon, 15 Sep 2025 05:09:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5DH-0003sI-RK
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:31 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5D6-0005P1-0V
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:31 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-3eb08d8d9e7so395232f8f.0
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 02:09:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757927352; x=1758532152; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9+W4HCc3fVWHcvX2/6ZJpqzs9iu3kC0R7grUGukJDn0=;
 b=VZv+IU557vY+c+tGMKKjXrgdRtElUFbj6Mly7e8RQyFcZGMgHx5TB5lhfPtUmMXELH
 4QulVVV/HjQyb4OlCrOT6Osp31T8QKiQxw1zellYXGxXLGFRzjYG2ZRwDrpl4vKyjjX/
 d0uBekwHZIOLtQMjYpj6AB4JB9PJBhm3SdUGrvFGWiN70u1MNLsH9cweSE2gz3/Fn8M0
 UgPrkXjQuFuDIfffYNlFpD/hxQPWbtBwjPhXDVsOVAX5duA+vcQs82UXdjFB8PPtSJDq
 cavHlB2LEAkPEQTeNV0tGM/zHX/Q7YG+/ACzjgmDz41N3EOGAddaVrnImWt0urxaCAVi
 GEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757927352; x=1758532152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9+W4HCc3fVWHcvX2/6ZJpqzs9iu3kC0R7grUGukJDn0=;
 b=MchKa5W8tZWvWtOiNKqI356Z5b1Ge+SgZ+Ih+docht7WOEF5vinDM9sZgjM0OYUHdU
 4sd3IM18f2XqvnUVpSFuBLc/T3C2rqIe+xuqQ2D+KMLEr8+Gla9vkshr+heJ7v+oOSPg
 G2DYeduDVoDv5+s0SOU3MKiH8FVh1tzILVhJy68rANhY10w5dNcwyXQ0o3goY39Gl+JG
 RvlLQjPw7ocZAZ/GCZsxYThuo2KMEphOjWig9Brcn5MBMFTac+8Ap6m2xfZqy+ic0JQn
 PE/QN6mQd3RiNXhC12f8J5z7MrnVLhWzRdiyO6zRrjozJSEG/xgnI+hYQCE/xBSXVH+0
 wT6w==
X-Gm-Message-State: AOJu0YwhDlkuYaEbCFRN+E5L63G/Rkc64qhK5rMNh+m5UuGUub9U9qiD
 eCeAywk6HVgFLUrtn1YKOrE1amoBdZp86dHs3jwC0tjHkasfBBSgd7aKPsq14BLCdW++rTnNxxC
 BRloL
X-Gm-Gg: ASbGncusASLIlrL7c1q1Hz9gRhsD2DWGWQTczRnuNFq6Vn6oqYJoJbz85gldOit6SMj
 tKRshvQZrd0lXA3SNOT6wGTTFNfYVPYL7L4outVIQUlSt6tZoCJ2PxpGMvKuKiTyxLxtB1rY+8n
 ffW0IFJeuWuQRcKdOoga2dPTRV3LSIrI3lHaO9gEfXHeC0yOuwVTj2nwmWBjOV9632Xree4mtYG
 kyWZI1pPnbqzWcFKKNntK10UPJCg+nVR/E2Xpocp8XyPe8TyxFyVzxB1uTl/UfwRNWTKWmOMjf/
 /VrjVMmNxdCYg3dORQQaiXgZvvqPMt4XCBH8BsR9NYayR8IpEP2KdJjSSBejDHAp3WYNM9livpu
 J4w0NLoPbsJgoDqrayDuo88L2ycUNrGi53MLb3LDx4YXh2Z444JfreqP1FF80sJ/EK3W5gqVRAh
 wIEwgYc9wwFlxcewU=
X-Google-Smtp-Source: AGHT+IHAAtWQKY4dtAd2mPi3JcAoFIjDdag/Q4IKmHN6+yRjWKimp3TOI1nCMvVdfEWaUKoWKHCIvg==
X-Received: by 2002:a05:6000:2203:b0:3ea:c893:95b6 with SMTP id
 ffacd0b85a97d-3eac89399f3mr1972344f8f.27.1757927351631; 
 Mon, 15 Sep 2025 02:09:11 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1db4-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1db4:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-265819a6193sm32474565ad.55.2025.09.15.02.09.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Sep 2025 02:09:11 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 7/9] btrfs: add environment block to reserved header area
Date: Mon, 15 Sep 2025 17:08:46 +0800
Message-ID: <20250915090848.131937-8-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250915090848.131937-1-mchang@suse.com>
References: <20250915090848.131937-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
IG9mIDI1NiBLaUIgZnJvbSB0aGUgc3RhcnQKb2YgdGhlIGRldmljZSBhbmQgb2NjdXBpZXMgb25l
IHNlY3Rvci4gVG8gcHJvdGVjdCB0aGUgc3BhY2UsIG92ZXJmbG93Cmd1YXJkIHNlY3RvcnMgYXJl
IHBsYWNlZCBiZWZvcmUgYW5kIGFmdGVyIHRoZSByZXNlcnZlZCBibG9jay4KClRoZSBCdHJmcyBo
ZWFkZXIgYWxyZWFkeSBkZWZpbmVzIHJlZ2lvbnMgZm9yIGJvb3Rsb2FkZXIgdXNlLiBCeSBhZGRp
bmcKdGhpcyBlbnRyeSwgR1JVQiBnYWlucyBhIGZpeGVkIGFuZCBzYWZlIGxvY2F0aW9uIHRvIHN0
b3JlIHRoZQplbnZpcm9ubWVudCBibG9jayB3aXRob3V0IGNvbmZsaWN0aW5nIHdpdGggb3RoZXIg
c3RydWN0dXJlcyBpbiB0aGUKaGVhZGVyLgoKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8
bWNoYW5nQHN1c2UuY29tPgotLS0KIGdydWItY29yZS9mcy9idHJmcy5jIHwgMyArKy0KIDEgZmls
ZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZnMvYnRyZnMuYyBiL2dydWItY29yZS9mcy9idHJmcy5jCmluZGV4IDdiZjhkOTIy
Zi4uZDM1ZmY1ZmE1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYnRyZnMuYworKysgYi9ncnVi
LWNvcmUvZnMvYnRyZnMuYwpAQCAtMjM0MSw3ICsyMzQxLDcgQEAgc3RydWN0IGVtYmVkX3JlZ2lv
biB7CiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3QgewogICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIGF2YWls
YWJsZTsKLSAgc3RydWN0IGVtYmVkX3JlZ2lvbiB1c2VkWzZdOworICBzdHJ1Y3QgZW1iZWRfcmVn
aW9uIHVzZWRbN107CiB9IGJ0cmZzX2hlYWQgPSB7CiAgIC5hdmFpbGFibGUgPSB7MCwgR1JVQl9E
SVNLX0tpQl9UT19TRUNUT1JTICgxMDI0KX0sIC8qIFRoZSBmaXJzdCAxIE1pQi4gKi8KICAgLnVz
ZWQgPSB7CkBAIC0yMzQ5LDYgKzIzNDksNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHsKICAgICB7
R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2NCkgLSAxLCAxfSwgICAgICAgICAgICAgICAgICAg
ICAgICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JT
ICg2NCksIEdSVUJfRElTS19LaUJfVE9fU0VDVE9SUyAoNCl9LCAvKiA0IEtpQiBzdXBlcmJsb2Nr
LiAqLwogICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDY4KSwgMX0sICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLworICAgIHsoRU5WX0JUUkZTX09G
RlNFVCA+PiBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpIC0gMSwgM30sICAgICAgICAgIC8qIEVudmly
b25tZW50IEJsb2NrLiAqLwogICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDEwMjQpIC0g
MSwgMX0sICAgICAgICAgICAgICAgICAgICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLwogICAgIHsw
LCAwfSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIC8qIEFycmF5IHRlcm1pbmF0b3IuICovCiAgIH0KLS0gCjIuNTEuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
