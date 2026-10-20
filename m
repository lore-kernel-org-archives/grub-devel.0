Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A75E606A31A
	for <grub-devel@archiver.kernel.org>; Tue, 20 Oct 2026 13:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=starlabs-systems.20251104.gappssmtp.com header.i=@starlabs-systems.20251104.gappssmtp.com header.a=rsa-sha256 header.s=20251104 header.b=dM0wWF+Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xJ9yf-00058o-Ue; Tue, 20 Oct 2026 09:34:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sean@starlabs.systems>)
 id 1xJ9HH-00043e-2D
 for grub-devel@gnu.org; Tue, 20 Oct 2026 08:49:15 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sean@starlabs.systems>)
 id 1xJ9HD-0006fE-Bu
 for grub-devel@gnu.org; Tue, 20 Oct 2026 08:49:13 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48df4f540ebso1797850f8f.3
 for <grub-devel@gnu.org>; Tue, 20 Oct 2026 05:49:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=starlabs-systems.20251104.gappssmtp.com; s=20251104; t=1792500548;
 x=1793105348; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tXCOx7wiDI4/Kwg5StGQd7q6Og03vuMzG5KIan9g/+k=;
 b=dM0wWF+QyHRAt+TffEvPrC7KWP9o7tT4/WjL/kesnduxwbQktl46M/uIR3GvrpKk+2
 mIapSia2tOnb3ruZU6+nUuG1HgrGfmjT3Dqq4X3PI34RhpfQPCZfBFuym9LYLcafxHl6
 wlrD7n4yqS8T5wPC8TcFIHgV/6lqvx6dWwTvBoUwNoI1t9au/x7a5EyQZlwm49CGPVSv
 sSMmpG1muU6TfoOk3lU3TZ6XUfbGJbDp+7KIHGceW5hZ0Jd/pN9fuK0agsfrlEgGz5XZ
 0463ZoJttLtXr4mSPMFnEk82L0CLPhYJchF5wVh5hkzDjHAKi+dHkZHIYxnLyaN/BTC/
 RFKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1792500548; x=1793105348;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tXCOx7wiDI4/Kwg5StGQd7q6Og03vuMzG5KIan9g/+k=;
 b=ylXnkv4ryN2U7LnDJhIYspEq4jL1OoNNvzRD59HPmW03AeenlGMVFjAeMH8xjFXfd4
 Zy3UBgtVp3wp7Wf3fXNswonndzICE/deBSUR6sCWRCBDuWdMlcoy3XNDaHdOK/TjDqCx
 GlacCYkOU6qHnWavttEBQeU6zp3sbTRxM7XpDABZsSqAie9ceAsXkb4nKc+Pz84F2aw3
 cX7F+1FxhNopTSk13gUe6ZE3ZRPho2x45g/VmrJl1Yduo5jezpyapxo1GFPhaLuyU/sD
 5hD5oYKaRS1uiuNQJubHSRjPbiu6m+tfSc8+DKk4i52chzd+qPTM/YOkEyaPCkgJJs2u
 UDBw==
X-Gm-Message-State: AFq9FYKZ8yqhyBgYAKjw7OOJgmraSJjnX8T9SQhehc2iEEr3NtL+pjBB
 Slbc5WBwhc2Ni7Gnl6RsbrbiNb+wRRN0HaRmKCZpZc49Jg6sRngY+e5qAARFVzdyF465Is/3dFj
 LnjUOVQ==
X-Gm-Gg: AYBFou1xvOz/eLZdXw6DVTqMcKubmcl7qLGnQgpcSKyra4PUGPBSgKF7P60u1eHnYBr
 vhaelASFnkwKUzNnZ9kM6FenUJHIEdY2VEOqnU/nV9HCwLqSIyBuYzoYK3AYZJzm+XtUUlLnToY
 NsOgYPJAm1kbKcLLVAAXfMoZXs+60SWnY3BIHSWBywISvLULLsaOC823QoSY8qz0qPUEvTKE4cr
 3mEWVI3/Br8rXAFPJzeiKmdyrMgIX6rpijE4+4rMgr1fQwSF6beRtVIUb7j7MqKeqaNTinVQnc6
 e/SY4xeaC7kSNrDkBlzH06fDOCSU2ZVweIxpg4jXZg/9fCsEjqOv0kjSNPVpR+o2z7rJ/PS9pQV
 YWEDsb5o3NTer1enX49hXjo9RriZckI2v8IVyWmv/fsVf/+j2yrIHDT7Qo5ZDZ0j8JfUj2m3fQt
 M6jtReXkx7k5U7BjBNH/9AUz/uAzuYxK4kf64Eb5B5dtGBlKXlnMgT8xhZQemJqqUFKJ1Q0n46Q
 7rzxLGKjmUD4sjeRtGpddhDEi1xRjYjvA5m2WDB9w==
X-Received: by 2002:a05:600c:870b:b0:4a1:d487:2dc8 with SMTP id
 5b1f17b1804b1-4a1d760518amr227985035e9.18.1792500548203; 
 Tue, 20 Oct 2026 05:49:08 -0700 (PDT)
Received: from fighter.localdomain ([216.128.28.240])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4a1f0ca36acsm57055085e9.0.2026.10.20.05.49.06
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 Oct 2026 05:49:07 -0700 (PDT)
From: Sean Rhodes <sean@starlabs.systems>
To: grub-devel@gnu.org
Subject: [PATCH 0/2] term: Defer configfile clear on inactive output terminals
Date: Tue, 20 Oct 2026 13:49:04 +0100
Message-ID: <cover.1792500545.git.sean@starlabs.systems>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=sean@starlabs.systems; helo=mail-wr1-x435.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 20 Oct 2026 09:34:03 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QSBjb25maWdmaWxlIGNhbiBydW4gYmVmb3JlIGl0cyB0YXJnZXQgaGFzIHNlbGVjdGVkIHZpc2li
bGUgb3V0cHV0LiBPbiBFRkksCmNsZWFyaW5nIGltbWVkaWF0ZWx5IGFjdGl2YXRlcyB0ZXh0IG1v
ZGUgYW5kIGVyYXNlcyB0aGUgZmlybXdhcmUgc3BsYXNoIGV2ZW4Kd2hlbiB0aGUgdGFyZ2V0IHBy
b2NlZWRzIHdpdGggYSBoaWRkZW4tbWVudSBhdXRvYm9vdC4KCkRlZmVyIHRoZSBjbGVhciBvbiBp
bmFjdGl2ZSBvdXRwdXQgdGVybWluYWxzIHVudGlsIHRoZXkgcHJlcGFyZSBmb3IgdmlzaWJsZQpv
dXRwdXQuIEFjdGl2ZSB0ZXJtaW5hbHMgcmV0YWluIHRoZSBleGlzdGluZyBpbW1lZGlhdGUtY2xl
YXIgYmVoYXZpb3VyLiBUaGUKc2Vjb25kIHBhdGNoIGFkZHMgZnVuY3Rpb25hbCBjb3ZlcmFnZSBm
b3Igc2lsZW50IGFuZCBuZXN0ZWQgY29uZmlnZmlsZXMsCnN1YnNlcXVlbnQgb3V0cHV0LCBtdWx0
aXBsZSB0ZXJtaW5hbHMsIGV4cGxpY2l0IGNsZWFycywgZW1wdHkgb3V0cHV0LCBhbmQKdmVyYm9z
ZSBzbGVlcCBjdXJzb3Igb3JkZXJpbmcuCgpTZWFuIFJob2RlcyAoMik6CiAgdGVybTogRGVmZXIg
Y29uZmlnZmlsZSBjbGVhciBwZXIgb3V0cHV0IHRlcm1pbmFsCiAgdGVzdHM6IEV4ZXJjaXNlIGRl
ZmVycmVkIGNvbmZpZ2ZpbGUgY2xlYXIKClNlYW4gUmhvZGVzICgyKToKICB0ZXJtOiBEZWZlciBj
b25maWdmaWxlIGNsZWFyIHBlciBvdXRwdXQgdGVybWluYWwKICB0ZXN0czogRXhlcmNpc2UgZGVm
ZXJyZWQgY29uZmlnZmlsZSBjbGVhcgoKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAg
ICAgICAgfCAgIDUgKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2NvbmZpZ2ZpbGUuYyAgICAgICB8ICAg
MyArLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL3NsZWVwLmMgICAgICAgICAgICB8ICAgNCArCiBncnVi
LWNvcmUvbm9ybWFsL3Rlcm0uYyAgICAgICAgICAgICAgIHwgIDM1ICsrKwogZ3J1Yi1jb3JlL3Rl
cm0vZWZpL2NvbnNvbGUuYyAgICAgICAgICB8ICAxOSArKwogZ3J1Yi1jb3JlL3Rlc3RzL2RlZmVy
cmVkX2NsZWFyX3Rlc3QuYyB8IDMxNyArKysrKysrKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1j
b3JlL3Rlc3RzL2xpYi9mdW5jdGlvbmFsX3Rlc3QuYyB8ICAgMSArCiBpbmNsdWRlL2dydWIvdGVy
bS5oICAgICAgICAgICAgICAgICAgIHwgIDExICsKIDggZmlsZXMgY2hhbmdlZCwgMzk0IGluc2Vy
dGlvbnMoKyksIDEgZGVsZXRpb24oLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvdGVz
dHMvZGVmZXJyZWRfY2xlYXJfdGVzdC5jCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
