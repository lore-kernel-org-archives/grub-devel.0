Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AEB1EE7719E
	for <grub-devel@archiver.kernel.org>; Mon, 13 Jan 2025 03:07:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tXAnc-0002U4-GL; Sun, 12 Jan 2025 22:07:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tXAnb-0002Tk-1V
 for grub-devel@gnu.org; Sun, 12 Jan 2025 22:07:31 -0500
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tXAnZ-0004Dv-GU
 for grub-devel@gnu.org; Sun, 12 Jan 2025 22:07:30 -0500
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-5d3e9a88793so6463942a12.1
 for <grub-devel@gnu.org>; Sun, 12 Jan 2025 19:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1736737648; x=1737342448; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RsoiJeXTR0PIuYbwaCcAU+aZOdTN7uOZ4WfMO85WAkQ=;
 b=fkJZS0jJyFoLQy7bwm8rFNPTOZEf9oeboYcsJFhoFvvKgtSUaykxGJgDCI1RTsC+Wz
 l8Ad4gCiWdra8q05w7slJvJ8jfYIHpP1ouLDVnHZsguUfKR+JkeTYO+enyq12RRMhwmi
 3QWj/D7NCfNv80SDC/CTLgQIjgIW7S3Fvh7q9JuldyU7aYr757neKI3/jhj0AlBt6LPR
 78XenGAQOBwp7OyLuEnVdF+gnoyT/Ok+2A+5pAKS6Y9x2/1r8nhmy0J6ofTsXX5x/o3H
 CaO8KfWhGGdMp0PpuQznM2nBCp+2lM5jYvCioeP7kmHNKeLBHVnpFBSHTTkkUs7F+BW2
 m4Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736737648; x=1737342448;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RsoiJeXTR0PIuYbwaCcAU+aZOdTN7uOZ4WfMO85WAkQ=;
 b=uWMUr+egoCbPWgMW8dxvpvWQPAbQxL2IdM+8DJjVoH6/NbAqSRR42KLwp5rsbaeq9I
 HUx9SGVF8HYHTIP8mQt38S8OdlGLFcuzjppH+PcMrKZhXIkmjLsejqJpj3SwBzHyX8NZ
 JMGNpPjcktpiZcrMCzaKtTNIvxYjhm61SOFJnKeH7s2hFukITT6Td5u3m2l28b+PVIz4
 4brpMFgfQI/4QCWhwkRr/QSHvp5rlOm7Y+4v5KABQqNPgwJOBMo/r9Xxni3WBEZQRMNA
 OOG/7Yrso7BICOuXsjRe4LSZPWuHicyTR0cuvxkKAQ9VT9JQXPaN5Ot6WJBlSAgRU7sN
 xOKw==
X-Gm-Message-State: AOJu0Yxu/LeJi/JWXic773qw/HG4GT7CFApO+9wGwbeY7HRc7ZWq39q6
 J6RLdbK8b0evfOjLflNeD+iX7XT1pgrkicTemdsLx9qpwk99Ou2CN5NTYfq0V1Vq2/kxxIt8f2J
 Q
X-Gm-Gg: ASbGncuOMNiLVxMaP+duArvCAWGo/kOHnvWuJSDNXjrpN4PUfUBuARqnBEp8KeJygJH
 6Vh7YTLF9IEyhApPP+Q9Cbm7I3DUTgtdOIG9GShMB6udQ19s5wXRb6B7aIdbIjVyEeSP183ofhz
 Dz+sWc08IUoGlyiNtbrmjnn9CbYjpmkMoOiLkDYCGkS7KT9Af39aDck3Ig9+kD8/DigrFqDCKI2
 RUNDcfFe51qYym6fi0VB19+s9GASlnjJRN/Q0NcGRnuKq2C8qzrhR8syh1af51OVDGNxwvx6B6H
 usXZ3F7YI+k=
X-Google-Smtp-Source: AGHT+IHbe4Y4oX8+Vvz4Z1PRMP+3homSyEgk3sTPdK8HALD8ZKnh/Tu/T5z9jvvV3GtuYG6jb/I1LA==
X-Received: by 2002:a05:6402:5243:b0:5d3:ce7f:ac05 with SMTP id
 4fb4d7f45d1cf-5d972e6e675mr16817800a12.31.1736737647750; 
 Sun, 12 Jan 2025 19:07:27 -0800 (PST)
Received: from localhost (111-240-128-227.dynamic-ip.hinet.net.
 [111.240.128.227]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2f54a28723esm9049950a91.19.2025.01.12.19.07.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 12 Jan 2025 19:07:27 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 03/10] docs: Document tpm2_dump_pcr
Date: Mon, 13 Jan 2025 11:07:06 +0800
Message-ID: <20250113030713.2119-4-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250113030713.2119-1-glin@suse.com>
References: <20250113030713.2119-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=glin@suse.com; helo=mail-ed1-x532.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIHRoZSBkb2N1bWVudGF0aW9uIHRvIGFkZHJlc3MgdHBtMl9kdW1wX3Bjci4KClNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJl
cmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMTMgKysr
KysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDIwMGU3NDdhZi4uYWJhNDNl
MzVlIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAt
NjQzMyw2ICs2NDMzLDcgQEAgeW91IGZvcmdldCBhIGNvbW1hbmQsIHlvdSBjYW4gcnVuIHRoZSBj
b21tYW5kIEBjb21tYW5ke2hlbHB9CiAqIHRlc3Q6OiAgICAgICAgICAgICAgICAgICAgICAgIENo
ZWNrIGZpbGUgdHlwZXMgYW5kIGNvbXBhcmUgdmFsdWVzCiAqIHRwbTJfa2V5X3Byb3RlY3Rvcl9p
bml0OjogICAgIEluaXRpYWxpemUgdGhlIFRQTTIga2V5IHByb3RlY3RvcgogKiB0cG0yX2tleV9w
cm90ZWN0b3JfY2xlYXI6OiAgICBDbGVhciB0aGUgVFBNMiBrZXkgcHJvdGVjdG9yCisqIHRwbTJf
ZHVtcF9wY3I6OiAgICAgICAgICAgICAgIER1bXAgVFBNMiBQQ1JzCiAqIHRydWU6OiAgICAgICAg
ICAgICAgICAgICAgICAgIERvIG5vdGhpbmcsIHN1Y2Nlc3NmdWxseQogKiB0cnVzdDo6ICAgICAg
ICAgICAgICAgICAgICAgICBBZGQgcHVibGljIGtleSB0byBsaXN0IG9mIHRydXN0ZWQga2V5cwog
KiB1bnNldDo6ICAgICAgICAgICAgICAgICAgICAgICBVbnNldCBhbiBlbnZpcm9ubWVudCB2YXJp
YWJsZQpAQCAtODA0NCw2ICs4MDQ1LDE4IEBAIGtleSBhbmQgdW5zZWFsIGl0IHdpdGggdGhlIGdp
dmVuIFBDUiBsaXN0IGFuZCBiYW5rLgogQ2xlYXIgdGhlIFRQTTIga2V5IHByb3RlY3RvciBpZiBw
cmV2aW91c2x5IGluaXRpYWxpemVkLgogQGVuZCBkZWZmbgogCitAbm9kZSB0cG0yX2R1bXBfcGNy
CitAc3Vic2VjdGlvbiB0cG0yX2R1bXBfcGNyCisKK0BkZWZmbiBDb21tYW5kIHRwbTJfZHVtcF9w
Y3IgW0B2YXJ7YmFua31dCitQcmludCBhbGwgUENScyBvZiB0aGUgc3BlY2lmaWVkIFRQTSAyLjAg
QHZhcntiYW5rfS4gVGhlIHN1cHBvcnRlZCBiYW5rcyBhcmUKK0BzYW1we3NoYTF9LCBAc2FtcHtz
aGEyNTZ9LCBAc2FtcHtzaGEzODR9LCBhbmQgQHNhbXB7c2hhNTEyfS4gSWYgQHZhcntiYW5rfQor
aXMgbm90IHNwZWNpZmllZCwgQHNhbXB7c2hhMjU2fSBpcyBjaG9zZW4gYnkgZGVmYXVsdC4KKwor
U2luY2UgR1JVQiBtZWFzdXJlcyBldmVyeSBjb21tYW5kIGludG8gUENSIDgsIGludm9raW5nIEBj
b21tYW5ke3RwbTJfZHVtcF9wY3J9CithbHNvIGV4dGVuZHMgUENSIDgsIHNvIFBDUiA4IHdpbGwg
bm90IGJlIGEgc3RhYmxlIHZhbHVlIGluIEdSVUIgc2hlbGwuCitAZW5kIGRlZmZuCisKIEBub2Rl
IHRydWUKIEBzdWJzZWN0aW9uIHRydWUKIAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
