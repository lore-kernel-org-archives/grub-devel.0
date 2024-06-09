Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5DA4C27C53
	for <grub-devel@archiver.kernel.org>; Sun,  9 Jun 2024 04:43:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGAOb-0003mU-Mb; Sun, 09 Jun 2024 00:43:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sGAOX-0003ll-Q2
 for grub-devel@gnu.org; Sun, 09 Jun 2024 00:43:06 -0400
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sGAOU-00046l-Nj
 for grub-devel@gnu.org; Sun, 09 Jun 2024 00:43:04 -0400
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-6b0624d3626so10949606d6.2
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 21:43:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717908180;
 x=1718512980; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=LVTgVnmnbr7vY1KJ5G85j3L/INvt9rt9CT5uVgPlfdU=;
 b=mdOBu+MX6+cfKQG5NIf3ZH2DTkpaSgX3kfCNAqE6pTISiBKhiikgmWkipbAxsGQaOw
 g2/k5FCsf6/cqjR4ptwIy5btM1f764pmpQojwUIqytWMXW3Ydgr2veYx+YUPV/uovzaf
 eCUlv3U0LUp9k8df6bQFtlrnXTc0UWoanCIYkJw0CTESg3mhF5QcnxDPekbYCIvH78R3
 GFo2MToeK8kwWbo5lW4U0EyHMkpy49RCa0mNLplRvW4p1Tz8QJ8JbJyll0YwQBTKPFYc
 zioStk04cjGsH+rGXxBtbBxQGEY80lQ2cq0ULiMQ1oSv9XGfVWxTnh/f5/8gqkkX+vRP
 5GCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717908180; x=1718512980;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=LVTgVnmnbr7vY1KJ5G85j3L/INvt9rt9CT5uVgPlfdU=;
 b=bjKnDqDq5r6amcIqtz7rfq0DpYbRqPhdciWO2RnF0Fp6diCbbOjbz20ItSdKuGq8Qc
 FfIbIUZDeslba35tS92hLVyUgGYjj17BsfT346UsrF4+okNgfLvU7vWc38a7XBSow9P+
 D6ZdUTNYVHm80gszfEIo+ky7KqJYQj3TqdkI55bKvRvkyv57jypKqNLUVZqe5PyFKbKb
 lYDLg3uACM5xsskdSVwiOf8OmpH+7flTdLsyaRDSw3R1xHHyzP72mKGfFPzU7DSNlUOI
 /0GpWMsVv77XtiRQIDXnTYTTQepsVYrHwjMjo0mPme3OoXLa6xqCLD9E1Oxa/jt51HXW
 L2ow==
X-Gm-Message-State: AOJu0YwKTlIqgNjbhLrPfAawZUCzy8C+7Aw1LoTqvRYHZyGVX9/qfP5X
 LamPVlVUb4j0J2ppMtayXmMDlngVCUPrhzfBzHY82n66bI6rgu0DK45zImUjuD67QnyFrjtu1Iz
 gmA==
X-Google-Smtp-Source: AGHT+IF/+cLzTJnDeNywgaJ6DOAFDjMMrvsHiWFMo+Cr1AeJoJHfAMxr2LWzCiSmb7W2Y9W24qazDA==
X-Received: by 2002:a05:6214:5886:b0:6ad:670d:a4f7 with SMTP id
 6a1803df08f44-6b059ba6ccbmr69885346d6.22.1717908180556; 
 Sat, 08 Jun 2024 21:43:00 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6b07937728bsm1160866d6.14.2024.06.08.21.42.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 21:43:00 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests: Switch to requiring exfatprogs from exfat-utils
Date: Sat,  8 Jun 2024 23:42:43 -0500
Message-Id: <20240609044243.177487-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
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

VGhlIGN1cnJlbnQgRGViaWFuIHN0YWJsZSwgbm93IDEyLCBoYXMgZHJvcHBlZCB0aGUgZXhmYXQt
dXRpbHMgcGFja2FnZQp0aGF0IHRoZSBleGZhdCBmaWxlc3lzdGVtIHRlc3QgcmVxdWlyZXMgdG8g
cnVuLiBUaGVyZSBpcyBhbiBleGZhdHByb2dzCnBhY2thZ2UgdGhhdCByZXBsYWNlcyBleGZhdC11
dGlscywgdGhvdWdoIGl0IGlzIG5vdCBhIGRyb3AtaW4gcmVwbGFjZW1lbnQKYmVjYXVzZSBta2Zz
LmV4ZmF0IGhhcyBkaWZmZXJpbmcgY29tbWFuZCBsaW5lIG9wdGlvbiBuYW1lcy4gTm90ZSwgdGhh
dAp3ZSdyZSBub3QgeWV0IHN3aXRjaGluZyB0byB1c2luZyB0aGUgZXhmYXQga2VybmVsIG1vZHVs
ZSBiZWNhdXNlIHRoaXMKYWxsb3dzIHRoZSB0ZXN0aW5ncyBvbiBrZXJuZWxzIHRoYXQgZG8gbm90
IGhhdmUgdGhlIG1vZHVsZS4KClVwZGF0ZSBta2ZzLmV4ZmF0IHVzYWdlIHRvIGFkaGVyZSB0byB0
aGUgZGlmZmVyZW50IGV4ZmF0cHJvZ3MgdXNhZ2UuIEFsc28sCnRoZSBleGZhdHByb2dzIG1rZnMu
ZXhmYXQsIGZvbGxvd2luZyB0aGUgZXhmYXQgc3BlY2lmaWNhdGlvbiBtb3JlIGNsb3NlbHksCm9u
bHkgYWxsb3dzIGEgbWF4aW11bSBvZiAyMiBieXRlcyBvZiBVVEYtMTYgY2hhcmFjdGVycyBpbiB0
aGUgdm9sdW1lIGxhYmVsCmNvbXBhcmVkIHRvIDMwIGJ5dGVzIGZyb20gZXhmYXQtdXRpbHMuIFNv
IHRoZSBleGZhdCBsYWJlbCB0ZXN0IGlzIHVwZGF0ZWQKYWNjb3JkaW5nbHkuCgpVcGRhdGUgZG9j
dW1lbnRhdGlvbiB0byBub3QgdGhhdCBleGZhdHByb2dzIGlzIG5vdyBuZWVkZWQgYW5kIGFsc28K
ZXhmYXQtZnVzZSwgd2hpY2ggaXMgbmVlZGVkIGRvIHRoZSBmdXNlIG1vdW50LgoKU2lnbmVkLW9m
Zi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBJ
TlNUQUxMICAgICAgICAgICAgICAgICAgICAgIHwgNiArKystLS0KIHRlc3RzL3V0aWwvZ3J1Yi1m
cy10ZXN0ZXIuaW4gfCA2ICsrKy0tLQogMiBmaWxlcyBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyks
IDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvSU5TVEFMTCBiL0lOU1RBTEwKaW5kZXggODQw
MzBjOWY0MGFiLi42YjA0ZTMwMTZmODcgMTAwNjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFM
TApAQCAtODMsOSArODMsOSBAQCBQcmVyZXF1aXNpdGVzIGZvciBtYWtlLWNoZWNrOgogICAgIGV4
ZmF0IEZVU0UgZmlsZXN5c3RlbQogKiBUaGUgZm9sbG93aW5nIGFyZSBEZWJpYW4gbmFtZWQgcGFj
a2FnZXMgcmVxdWlyZWQgbW9zdGx5IGZvciB0aGUgZnVsbAogICBzdWl0ZSBvZiBmaWxlc3lzdGVt
IHRlc3RpbmcgKGJ1dCBzb21lIGFyZSBuZWVkZWQgYnkgb3RoZXIgdGVzdHMgYXMgd2VsbCk6Ci0g
IC0gYnRyZnMtcHJvZ3MsIGRvc2ZzdG9vbHMsIGUyZnNwcm9ncywgZXJvZnMtdXRpbHMsIGV4ZmF0
LXV0aWxzLCBmMmZzLXRvb2xzLAotICAgIGdlbnJvbWZzLCBoZnNwcm9ncywgamZzdXRpbHMsIG5p
bGZzLXRvb2xzLCBudGZzLTNnLCByZWlzZXJmc3Byb2dzLAotICAgIHNxdWFzaGZzLXRvb2xzLCBy
ZWlzZXJmc3Byb2dzLCB1ZGZ0b29scywgeGZzcHJvZ3MsIHpmcy1mdXNlCisgIC0gYnRyZnMtcHJv
Z3MsIGRvc2ZzdG9vbHMsIGUyZnNwcm9ncywgZXJvZnMtdXRpbHMsIGV4ZmF0cHJvZ3MsIGV4ZmF0
LWZ1c2UsCisgICAgZjJmcy10b29scywgZ2Vucm9tZnMsIGhmc3Byb2dzLCBqZnN1dGlscywgbmls
ZnMtdG9vbHMsIG50ZnMtM2csCisgICAgcmVpc2VyZnNwcm9ncywgc3F1YXNoZnMtdG9vbHMsIHJl
aXNlcmZzcHJvZ3MsIHVkZnRvb2xzLCB4ZnNwcm9ncywgemZzLWZ1c2UKICAgLSBleGZhdC1mdXNl
LCBpZiBub3QgdXNpbmcgdGhlIGV4ZmF0IGtlcm5lbCBtb2R1bGUKICAgLSBnemlwLCBsem9wLCB4
ei11dGlscwogICAtIGF0dHIsIGNwaW8sIGcrKywgZ2F3aywgcGFydGVkLCByZWNvZGUsIHRhciwg
dXRpbC1saW51eApkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rl
c3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggZGY1ZGM3NTQyYTM4Li5kMGJhODUzMjQz
ZTYgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMv
dXRpbC9ncnViLWZzLXRlc3Rlci5pbgpAQCAtMzYyLDkgKzM2Miw5IEBAIGZvciBMT0dTRUNTSVpF
IGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQl4
ImYyZnMiKQogCQkgICAgRlNMQUJFTD0iZ3J1Yl87L3Rlc3TDqeSPjOSQk+SPldC60LjRgNC40YJp
dXJld2ZjZW5pdWV3cnVld251dWlyZXVyZXZ1ZXVybmlldnJld2ZuZXJmY25ldmlyaXZpbnJld3Zu
aXJld25pdnJld2l1dmNyZXd2bnVld3ZycnJld25pdWVyd3JlaXV2aXVyZXdpdXZpdXJld251dmV3
bnZyZW51cm51bnV2cmV2dXVyZXJlamlyZW12cmVpam52dmNyZWl2aXJlIG52ZXJpdm5yZWl2cmV2
bnVyZWlvcmZuZnJ2b2VvaXJvaXJlb2lyZW9pZnJlZm9pZXJvaWZvaXJ2Y3JlaXZpcmUgbnZlcml2
bnJlaXZyZXZudXJlaW9yZm5mcnZvZW9pcm9pcmVvaXJlb2lmcmVmb2llcm9pZm9pcmNyZWl2aXJl
IG52ZXJpdm5yZWl2cmV2bnVyZWlvcmZuZnJ2b2VvaXJvaXJlb2lyZW9pZnJlZm9pZXJvaWZvaXJl
b2lmb2lxIjs7CiAKLQkJIyBGUyBMSU1JVEFUSU9OOiBleGZhdCBpcyBhdCBtb3N0IDE1IFVURi0x
NiBjaGFycworCQkjIEZTIExJTUlUQVRJT046IGV4ZmF0IGlzIGF0IG1vc3QgMjIgYnl0ZXMgb2Yg
VVRGLTE2IGNoYXJzCiAJCXgiZXhmYXQiKQotCQkgICAgRlNMQUJFTD0iZ8Op0YIgOy/wr6ab8K+m
nfCfmIHQutC40YAiOzsKKwkJICAgIEZTTEFCRUw9IsOp0YIgOy/wr6ab8K+mnfCfmIEiOzsKIAkJ
IyBGUyBMSU1JVEFUSU9OOiBudGZzIGxhYmVsIGlzIGF0IG1vc3QgPz8gVVRGLTE2IGNoYXJzCiAJ
CXgibnRmcyIqKQogCQkgICAgRlNMQUJFTD0iZ3J1Yl87L3Rlc3TDqdGCaSB18K+mm/CfmIHwr6aZ
0LrQuNGA0LhyZXdmY2VuaXVld3J1ZXZyZXdudXVpcmV1cmV2dWV1cm5pZXZyZXdmbmVyZmNuZXZp
cml2aW5yZXd2bml3bml2cmV3aXV2Y3Jld3ZudWV3dnJycmV3bml1cmVpZml1ZXdpZmppd3ciOzsK
QEAgLTcxMCw3ICs3MTAsNyBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIkTUlOTE9HU0VD
U0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJICAgIE1PVU5URlM9ImJ0cmZzIgogCQkg
ICAgOzsKIAkJeCJleGZhdCIpCi0JCSAgICAibWtmcy4kZnMiIC1zICQoKEJMS1NJWkUvNTEyKSkg
LW4gIiRGU0xBQkVMIiAiJHtNT1VOVERFVklDRX0iCisJCSAgICAibWtmcy4kZnMiIC1jICRTRUNT
SVpFIC1MICIkRlNMQUJFTCIgIiR7TU9VTlRERVZJQ0V9IgogCQkgICAgTU9VTlRPUFRTPSJpb2No
YXJzZXQ9dXRmOCwiCiAJCSAgICBNT1VOVEZTPSJleGZhdC1mdXNlIjs7CiAJCXgibWluaXgiKQot
LSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
