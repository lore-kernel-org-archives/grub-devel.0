Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4039D3B9BD
	for <grub-devel@archiver.kernel.org>; Thu, 28 Nov 2024 03:50:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGVXi-0002yx-LO; Wed, 27 Nov 2024 22:50:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tGVXf-0002wb-JU
 for grub-devel@gnu.org; Wed, 27 Nov 2024 22:50:11 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tGVXd-0006ab-6y
 for grub-devel@gnu.org; Wed, 27 Nov 2024 22:50:11 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-7fbd70f79f2so359701a12.2
 for <grub-devel@gnu.org>; Wed, 27 Nov 2024 19:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1732765802; x=1733370602; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CruAKM0zowkj0ABk+IQxl3t0NMAlVZbJLt+HT6BoIZY=;
 b=RnR5Keo56VRF/HIwrQLdunYfOTaCx6awyDY7F/q4VhnPL5alpUiuaLu4dxCcZVNDeE
 +asYFIT2odE0jOEJ4d+NMCGydzi3h6aM1OErtjeVhFP+ZlrC4b1Tb/oVoQBvBbX4Ac/L
 u9OYUmDDyBO/nygPQ2HjI1MTB2NwfI/QhDrkyqfLtIoWBhzU5J4wB0Avhq/Yx5hzlu9+
 oMY8qwmbyvVzHIVfbPc4y2zAdV/1NVsdS3P91ahAEezvEjO8oCFd/UdT4Sdw5XEzVBqQ
 ScDhzI2BqT9yPWaUemhxYxU1V5bunhrmZtV/enYR4v16n54NrYM0hxcUzrmtOXSzZ7wW
 yYQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1732765802; x=1733370602;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CruAKM0zowkj0ABk+IQxl3t0NMAlVZbJLt+HT6BoIZY=;
 b=cDrRibG5wSV9TyFj+uGRnheiJ10ClIFnRjhVZE1Hhr/lzW6YeBuLhW1+WtIIYRA9yK
 R1M4jMk6i8a9tfUVka92fQ+Dm1+VlNnTcI9ByRvLFYcCvuCR9myMmoVA3sJxvy3Z1nOl
 qy8SsMnmNm59dQjflm0nJ357NyKCEB9iU5hrL4gNZwjpESFmk2jO/+mqJckJQ6D5Q47s
 bhyXSp+6l3rDqP1u41MvbQ3xacmF5KKiSzZTnJ6vsxHs1JQS9GD9zhOSIeaGt2Ahugss
 2Lazi1vhTdZCixbEF8XK+MM9b1nwkQuL1XjQUG8eNbg0RZj5yozlEJVDABKY+c1dlvnn
 McrA==
X-Gm-Message-State: AOJu0YypaH1O0CmpEu0c7eB5OgJXt+wJBPImSBRZeIwKS7BqAdumXy0h
 FY3fPj12iqJfClU0hSzgnqQ3IBn6eCuCNwIxb5BTn/IaebFOmEUjd+WuYUSmzLzwx4kxOB/lvBv
 /KqU=
X-Gm-Gg: ASbGncuJ2Ze6MUc+yC8N7mN5pScHkC8q6/C6rKdsEA89Mr56H8ulE25cY6tGoz3Xcpm
 xnkeDIi8SXdqdoclxL1l9SNG4rVVRdCXumFGPmwAzGr6BU9HNzNGtTF9v2dPehsykn4ojqYz0pC
 w2g9g/Ix5pJhK4bM9+PQTF2mDYfGbv6F+EPciOTFssSgvaYYyGafx3X0iL/LX7Lj4aFqnWkkjlP
 PExBxdGs1mSKlwE+/ctFDitGMC2QmontiMNVfrGMZWIMFIAKL3gRLrX/j2fVb/I5+stWDs3WdGr
 yg==
X-Google-Smtp-Source: AGHT+IHE418GwUJsrkyJ/swsYUduiwCuPB4Bz6AUXzkyQECaNdJTHTE3k2NvE6bONxXA9I71yoy+8Q==
X-Received: by 2002:a05:6a20:72a5:b0:1e0:dcc5:1643 with SMTP id
 adf61e73a8af0-1e0e0aada86mr8352276637.6.1732765802526; 
 Wed, 27 Nov 2024 19:50:02 -0800 (PST)
Received: from Will.bytedance.net ([139.177.225.231])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2ee2b22d396sm395790a91.28.2024.11.27.19.49.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 27 Nov 2024 19:50:01 -0800 (PST)
To: grub-devel@gnu.org,
	dkiper@net-space.pl
Subject: [PATCH] Bugfix: grub menu gets stuck
Date: Thu, 28 Nov 2024 11:48:26 +0800
Message-Id: <20241128034825.86394-1-duanyayong@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
References: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=duanyayong@bytedance.com; helo=mail-pg1-x533.google.com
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
From: Duan Yayong via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Duan Yayong <duanyayong@bytedance.com>, shekairui@bytedance.com,
 jinke.fan@bytedance.com, huchunhua.435@bytedance.com,
 likunkun.123@bytedance.com, Li Yongqiang <liyongqiang@huaqin.com>,
 Sun Ming <simon.sun@huaqin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nICJpZiAoZ3J1Yl90c2NfcmF0ZSA9PSAwKSIganVkZ2VtZW50IGp1c3QgaW4gY2FzZSBv
dGhlciB1bmtub3duCmluc3RydWN0aW9uIGV4Y2VwdGlvbiwgc28gdGhhdAoiZ3J1Yl90c2NfY2Fs
aWJyYXRlX2Zyb21fcGl0fHxncnViX3RzY19jYWxpYnJhdGVfZnJvbV9lZmkiIGdldHRpbmcKImdy
dWJfdHNjX3JhdGUiIG1ldGhvZHMgaGF2ZSBhIG9wcG9ydHVuaXR5IHRvIGJlIHBlcmZvcm1lZCBi
dXQKY2F1c2luZyBncnViIG1lbnUgc3R1Y2tpbmcuCgpTaWduZWQtb2ZmLWJ5OiBEdWFuIFlheW9u
ZyA8ZHVhbnlheW9uZ0BieXRlZGFuY2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBMaSBZb25ncWlhbmcg
PGxpeW9uZ3FpYW5nQGh1YXFpbi5jb20+ClNpZ25lZC1vZmYtYnk6IFN1biBNaW5nIDxzaW1vbi5z
dW5AaHVhcWluLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pMzg2L3RzY19wbXRpbWVyLmMgfCAx
MCArKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9rZXJuL2kzODYvdHNjX3BtdGltZXIuYyBiL2dydWItY29yZS9rZXJuL2kz
ODYvdHNjX3BtdGltZXIuYwppbmRleCA1YzAzYzUxMGEuLjkwZGI0OTUxNCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vaTM4Ni90c2NfcG10aW1lci5jCisrKyBiL2dydWItY29yZS9rZXJuL2kz
ODYvdHNjX3BtdGltZXIuYwpAQCAtMTQzLDUgKzE0MywxNSBAQCBncnViX3RzY19jYWxpYnJhdGVf
ZnJvbV9wbXRpbWVyICh2b2lkKQogICBpZiAodHNjX2RpZmYgPT0gMCkKICAgICByZXR1cm4gMDsK
ICAgZ3J1Yl90c2NfcmF0ZSA9IGdydWJfZGl2bW9kNjQgKCgxVUxMIDw8IDMyKSwgdHNjX2RpZmYs
IDApOworICAvKgorICAgKiBTcGVjaWZpY2FsbHksIHdoZW4gdGhlIHRzY19kaWZmIChlbmRfdHNj
IC0gc3RhcnRfdHNjKSBpcyBncmVhdGVyIHRoYW4gKDFVTEwgPDwgMzIpLAorICAgKiB0aGUgcmVz
dWx0IG9mIGdydWJfZGl2bW9kNjQoKSBiZWNvbWVzIHplcm8sIGNhdXNpbmcgZ3J1Yl90c2NfcmF0
ZSB0byBhbHdheXMgYmUgemVyby4KKyAgICogQXMgYSByZXN1bHQsIGdydWJfdHNjX2dldF90aW1l
X21zKCkgY29uc2lzdGVudGx5IHJldHVybnMgemVybywgYW5kIHRoZSBncnViIG1lbnUKKyAgICog
Y291bnRkb3duIGdldHMgc3R1Y2suIFRvIHJlc29sdmUgdGhpcywgd2UgcmV0dXJuIDAgdG8gcHJv
Y2VlZCB0byB0aGUgbmV4dCBjYWxpYnJhdGlvbgorICAgKiBmdW5jdGlvbiB3aGVuIGdydWJfdHNj
X3JhdGUgaXMgemVyby4KKyAgICovCisgIGlmIChncnViX3RzY19yYXRlID09IDApCisgICAgcmV0
dXJuIDA7CisKICAgcmV0dXJuIDE7CiB9Ci0tIAoyLjIwLjEKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
