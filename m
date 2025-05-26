Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A55B4C54FB3
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 17:59:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJc5k-0001Kj-Jt; Mon, 26 May 2025 13:58:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJc5i-0001KF-3V
 for grub-devel@gnu.org; Mon, 26 May 2025 13:58:26 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJc5g-0003vN-Ks
 for grub-devel@gnu.org; Mon, 26 May 2025 13:58:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748282301; bh=iRL1j3a84pUElcecwQVE3JRWiJ5saIgpLzblYRsP0BM=;
 h=Date:Subject:From:To:References:In-Reply-To:From;
 b=VzFLHx6etiQ2+fG8giLt38kECH4MU6v6c8Ep7QyNqFj6hh7/+fdlFXPb01tOAZMcv
 NQaOpV3MtwIyd2ojo2l8v2AallqzoMSat8X7lOzq9HZzQqXd+Mz7T7as7wjaHfZjiN
 fSV18br8fYnc3YDrB9z0dnGo2bd85Tohm5/fIUON8Q1+6c2AbTyLJod20UatTv0D1E
 Mwj2u/lJDybHqP6K6fQfJLdICQ8WlaB9XQtLmgkAWbIy897Lv+lHIvWKjnWvHwzUBM
 OAeO9qM0aoGN+GFAzhqNmhGvDWi4o/zIXoIR+1yy2BZOhVm/RdaO8zh6hVr3KphkLe
 s+6X0mTn7+Jug==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id EA3834F28DB
 for <grub-devel@gnu.org>; Mon, 26 May 2025 17:58:21 +0000 (UTC)
Message-ID: <00a983f7-4af4-4f6e-b069-7d9014b2b4a4@jwo.cz>
Date: Mon, 26 May 2025 19:53:04 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 1/3] Customization of GRUB menu title
To: grub-devel@gnu.org
References: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz>
Content-Language: en-US
In-Reply-To: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz>
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=projects@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 RDNS_NONE=0.793, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: =?utf-8?q?Ji=C5=99=C3=AD_=27bindiff=27_Wolker_via_Grub-devel?=
 <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?SmnFmcOtICdiaW5kaWZmJyBXb2xrZXI=?= <projects@jwo.cz>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2luY2UgdGhlc2UgY2hhbmdlcywgdGhlIG1vZHVsZSDigJhub3JtYWzigJkgaW5pdGlhbGl6ZXMg
ZW52aXJvbm1lbnQgdmFyaWFibGUK4oCYZ3J1Yl9tZW51X3RpdGxl4oCZIHdpdGggdGhlIHByZXZp
b3VzbHkgaGFyZGNvZGVkIHRleHQuIFRoZSB2YXJpYWJsZSBpcwphdXRvbWF0aWNhbGx5IGV4cG9y
dGVkLCBzbyBpdCBhcHBsaWVzIGFsc28gdG8gc3VibWVudXMuCgpTY3JpcHRzIG1heSBjaGFuZ2Ug
dGhpcyB2YXJpYWJsZSB0byBjaGFuZ2UgdGhlIHRpdGxlIG9mIHRoZSBtZW51LgotLS0KICBncnVi
LWNvcmUvbm9ybWFsL21haW4uYyB8IDE5ICsrKysrKysrKysrKysrLS0tLS0KICAxIGZpbGUgY2hh
bmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbm9ybWFsL21haW4uYyBiL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCmluZGV4IDk2YWJm
ZGEyZi4uYTJmN2JhZmZhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9ybWFsL21haW4uYworKysg
Yi9ncnViLWNvcmUvbm9ybWFsL21haW4uYwpAQCAtMjAzLDE5ICsyMDMsMTggQEAgZ3J1Yl9ub3Jt
YWxfaW5pdF9wYWdlIChzdHJ1Y3QgZ3J1Yl90ZXJtX291dHB1dCAqdGVybSwKICB7CiAgICBncnVi
X3NzaXplX3QgbXNnX2xlbjsKICAgIGludCBwb3N4OwotICBjaGFyICptc2dfZm9ybWF0dGVkOwor
ICBjb25zdCBjaGFyICptc2dfdGl0bGU7CiAgICBncnViX3VpbnQzMl90ICp1bmljb2RlX21zZzsK
ICAgIGdydWJfdWludDMyX3QgKmxhc3RfcG9zaXRpb247CgogICAgZ3J1Yl90ZXJtX2NscyAodGVy
bSk7CgotICBtc2dfZm9ybWF0dGVkID0gZ3J1Yl94YXNwcmludGYgKF8oIkdOVSBHUlVCICB2ZXJz
aW9uICVzIiksIApQQUNLQUdFX1ZFUlNJT04pOwotICBpZiAoIW1zZ19mb3JtYXR0ZWQpCisgIG1z
Z190aXRsZSA9IGdydWJfZW52X2dldCAoImdydWJfbWVudV90aXRsZSIpOworICBpZiAoIW1zZ190
aXRsZSkKICAgICAgcmV0dXJuOwoKLSAgbXNnX2xlbiA9IGdydWJfdXRmOF90b191Y3M0X2FsbG9j
IChtc2dfZm9ybWF0dGVkLAorICBtc2dfbGVuID0gZ3J1Yl91dGY4X3RvX3VjczRfYWxsb2MgKG1z
Z190aXRsZSwKICAgIAkJCQkgICAgICZ1bmljb2RlX21zZywgJmxhc3RfcG9zaXRpb24pOwotICBn
cnViX2ZyZWUgKG1zZ19mb3JtYXR0ZWQpOwoKICAgIGlmIChtc2dfbGVuIDwgMCkKICAgICAgewpA
QCAtMzE1LDYgKzMxNCwxNiBAQCBzdGF0aWMgZ3J1Yl9lcnJfdAogIGdydWJfY21kX25vcm1hbCAo
c3RydWN0IGdydWJfY29tbWFuZCAqY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAJCSBp
bnQgYXJnYywgY2hhciAqYXJndltdKQogIHsKKyAgaWYgKGdydWJfZW52X2dldCAoImdydWJfbWVu
dV90aXRsZSIpID09IE5VTEwpCisgICAgeworICAgICAgLyogSW5pdGlhbGl6ZSB0aGUgbWVudSB0
aXRsZSB3aXRoIGEgR1JVQiB2ZXJzaW9uIGluZm9ybWF0aW9uLiAqLworICAgICAgY2hhciAqdGl0
bGU7CisgICAgICB0aXRsZSA9IGdydWJfeGFzcHJpbnRmIChfKCJHTlUgR1JVQiAgdmVyc2lvbiAl
cyIpLCBQQUNLQUdFX1ZFUlNJT04pOworICAgICAgZ3J1Yl9lbnZfc2V0ICgiZ3J1Yl9tZW51X3Rp
dGxlIiwgdGl0bGUpOworICAgICAgZ3J1Yl9mcmVlICh0aXRsZSk7CisgICAgICBncnViX2Vudl9l
eHBvcnQgKCJncnViX21lbnVfdGl0bGUiKTsKKyAgICB9CisKICAgIGlmIChhcmdjID09IDApCiAg
ICAgIHsKICAgICAgICAvKiBHdWVzcyB0aGUgY29uZmlnIGZpbGVuYW1lLiBJdCBpcyBuZWNlc3Nh
cnkgdG8gbWFrZSBDT05GSUcgc3RhdGljLAotLSAKMi40NS4zCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
