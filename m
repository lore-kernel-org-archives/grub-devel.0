Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20A78C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:06:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASjd-0003Rv-JK; Fri, 24 May 2024 07:05:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASiy-000345-4M
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:05 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASiu-0001gv-FM
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:34 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 2ADBA424CC
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548654;
 bh=S7Un6hhn4v+inZVWMSchtkPPP4FPdXFWIPiqUuj8sFU=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=ebry6mU+ylz4HCr39oi53kvwZgs9OCuIEM+1BeCed6pRH3nIyOh8zoHPMdmMPAW5A
 OPN5Xj6stky/Zd8tqAbuET0nl2jt6KOyNxuEOFGv5eoMNt7uEMd0RnnaKVq8TvqkgE
 VfFYY1CmH4eJLmwiNPazehUYzDyI4FX/1Ki6Rf1/RmthdNUcrQa/n2s8jiFLj9jTz/
 1MDICowvKuNbNjc/Rz6gB0gZ1LPBWjF+DEwRvQ9H5BjH7rFw9UQHlUC+whRGzWWlQf
 qCgq0zAJLTcbQ8o/Dllr/ePbhsqrijagNCAdwCfwaibUTHO6IQH4Sh1G83kRe2aBum
 j4yBMohWtASpw==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4200ebdbf55so733365e9.1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:13 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548646; x=1717153446;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=S7Un6hhn4v+inZVWMSchtkPPP4FPdXFWIPiqUuj8sFU=;
 b=MuO4Q+PwxxBnqxB5nr5vTLwvauLuBDrtXUG7l9ClMSiom7xKpC/RAPbWTy76KA5Y/q
 PwCLpo2jvQ/I64fqs8WqtSOwOZtkImJ1Fxr1EygOtJt8D+svYjGrfMtJDe3jLJjd9FOt
 aAjQ8FdAhbkT7WroDwvy6/NqG/pyd694xiOnNFl03OeD+A8SOiD4fWI0tFTdyxU70GH2
 LvDcnBjoKp8XS9DXmT9e6eC+0g/64nTtDgp57ROn9pGJd7CZkKYH6xQ47C7fQ+KeIJ58
 L/isXq5kwwIZGM/YLx8RTCih5WLN6xMjyCBbjJYrZIfGA5ZMWq7mXLnp0ZXMsoTjvfAS
 7Thg==
X-Gm-Message-State: AOJu0YwV+qE+4sXXccaO5in3w0QU8TufkNvH+mjb6KUd8ZltHadDmYsS
 AWcIVH1LYM6Uzpj34+UOyD75n4XGJd6Q0T5idDBDRuSPZygCeJl1a8SFo7QAVx3k2SHjo7zpddP
 QVnwWmiGM1UlH1dRO1cPum4UYWZspFVMZ1z3QhCYLGBMzuDpFw8ye1fdAK/BaLsOtoiCwzZ2mMa
 o=
X-Received: by 2002:a05:600c:450e:b0:41c:3e1:9dbd with SMTP id
 5b1f17b1804b1-42108a21b32mr13727915e9.40.1716548646522; 
 Fri, 24 May 2024 04:04:06 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IF1lEnsalo2UdPOkqI++cDHLTVmdUSbj+i3wP3mGANBHLNoDxr4OL+yzYg1bt3XlpesJufnnw==
X-Received: by 2002:a05:600c:450e:b0:41c:3e1:9dbd with SMTP id
 5b1f17b1804b1-42108a21b32mr13727815e9.40.1716548646317; 
 Fri, 24 May 2024 04:04:06 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:05 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 03/15] modules: Don't allocate space for non-allocable
 sections.
Date: Fri, 24 May 2024 12:03:50 +0100
Message-Id: <20240524110402.203880-4-mate.kukri@canonical.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IHdoZW4gbG9h
ZGluZyBncnViIG1vZHVsZXMsIHdlIGFsbG9jYXRlIHNwYWNlIGZvciBhbGwgc2VjdGlvbnMsCmlu
Y2x1ZGluZyB0aG9zZSB3aXRob3V0IFNIRl9BTExPQyBzZXQuICBXZSB0aGVuIGNvcHkgdGhlIHNl
Y3Rpb25zIHRoYXQKL2RvLyBoYXZlIFNIRl9BTExPQyBzZXQgaW50byB0aGUgYWxsb2NhdGVkIG1l
bW9yeSwgbGVhdmluZyBzb21lIG9mIG91cgphbGxvY2F0aW9uIHVudG91Y2hlZCBmb3JldmVyLiAg
QWRkaXRpb25hbGx5LCBvbiBwbGF0Zm9ybXMgd2l0aCBHT1QKZml4dXBzIGFuZCB0cmFtcG9saW5l
cywgd2UgY3VycmVudGx5IGNvbXB1dGUgYWxpZ25tZW50IHJvdW5kLXVwcyBmb3IgdGhlCnNlY3Rp
b25zIGFuZCBzZWN0aW9ucyB3aXRoIHNoX3NpemUgPSAwLgoKVGhpcyBwYXRjaCByZW1vdmVzIHRo
ZSBleHRyYSBzcGFjZSBmcm9tIHRoZSBhbGxvY2F0aW9uIGNvbXB1dGF0aW9uLCBhbmQKbWFrZXMg
dGhlIGFsbG9jYXRpb24gY29tcHV0YXRpb24gbG9vcCBza2lwIGVtcHR5IHNlY3Rpb25zIGFzIHRo
ZSBsb2FkaW5nCmxvb3AgZG9lcy4KClNpZ25lZC1vZmYtYnk6IFBldGVyIEpvbmVzIDxwam9uZXNA
cmVkaGF0LmNvbT4KKGNoZXJyeSBwaWNrZWQgZnJvbSBjb21taXQgMGY3NmI1M2YyZmU4NjU0MjEy
M2M3YWExYWUzOWM5MDg1Mjk3MmE5OSkKU2lnbmVkLW9mZi1ieTogSmFuIFNldGplLUVpbGVycyA8
amFuLnNldGplZWlsZXJzQG9yYWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1h
dGUua3VrcmlAY2Fub25pY2FsLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9kbC5jIHwgMyArKysK
IDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
a2Vybi9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwppbmRleCAwYmY0MGNhYTYuLjM3ZGI5ZmFi
MCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYworKysgYi9ncnViLWNvcmUva2Vybi9k
bC5jCkBAIC0yMzcsNiArMjM3LDkgQEAgZ3J1Yl9kbF9sb2FkX3NlZ21lbnRzIChncnViX2RsX3Qg
bW9kLCBjb25zdCBFbGZfRWhkciAqZSkKICAgICAgICBpIDwgZS0+ZV9zaG51bTsKICAgICAgICBp
KyssIHMgPSAoY29uc3QgRWxmX1NoZHIgKikoKGNvbnN0IGNoYXIgKikgcyArIGUtPmVfc2hlbnRz
aXplKSkKICAgICB7CisgICAgICBpZiAocy0+c2hfc2l6ZSA9PSAwIHx8ICEocy0+c2hfZmxhZ3Mg
JiBTSEZfQUxMT0MpKQorCWNvbnRpbnVlOworCiAgICAgICB0c2l6ZSA9IEFMSUdOX1VQICh0c2l6
ZSwgcy0+c2hfYWRkcmFsaWduKSArIHMtPnNoX3NpemU7CiAgICAgICBpZiAodGFsaWduIDwgcy0+
c2hfYWRkcmFsaWduKQogCXRhbGlnbiA9IHMtPnNoX2FkZHJhbGlnbjsKLS0gCjIuMzkuMgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
