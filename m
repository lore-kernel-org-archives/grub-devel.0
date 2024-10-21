Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DFC84D0E6C8
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:09:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nTD-0006yD-A3; Mon, 21 Oct 2024 04:08:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nT9-0006av-MX
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:51 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nT8-00020v-71
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:51 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-37d4ac91d97so4159444f8f.2
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:08:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729498129; x=1730102929; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=u8SGP3HFDORu2i4WZrha2eBvI8X6nGN1JjbyxoiXB4A=;
 b=f+Mu2axjes1JLBdvlhm/KcwlhCgr9BZUxriR6RYY03RwxkgdJ9zdEW1Zm5IUmLC1FN
 aOcwpZKCKWXH986RHVteYJR6JVakFhPWFLsMuQWgSMCQpRvXXvlOiSCxR2x1RHeP6Bvj
 1XW3WOjhknF/5dJMPpL/RUGd8prCwxSpLIk7E2lpIHdgfBnC7zqHYoene+sj1/nV62Kw
 eUKWU7xfqLvdZc33i5yGjao8y99TDbGrWsd9ktHnW97PlKv8uZk4PofvfNBzDgxUCPzI
 /iYbKz3TpgHKzK7rd24qIR3urtwtlMDSfYFK++trECuoJ14ze2t5bGLVirxnxFM3gY6k
 19Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729498129; x=1730102929;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=u8SGP3HFDORu2i4WZrha2eBvI8X6nGN1JjbyxoiXB4A=;
 b=n6EPXrojPN0kSpINFSoCEz2jWD4v7Kh0IzLjgqXjnSZRCURx5Gegtsy4PIm5xIlRN+
 R5TEjlfHiZwllldXWPYNosswzW/PAwUzxO2dizZ2ocASyeDTng3F5Xij+AcYoU15uOMd
 wIaJJamaMQpq3Kbb93EzIkwkLwynYA5CBmvdrxlXJwLHVdUCMWO0heF0RNXpHQ6niCOS
 06cGwzarE3bPDk3W+tVrCIqM4rDIltvUTLgVm19Q0ELpxagVTNLpNTyhkcE9av61i9Lf
 grlctH/IFGYRIv7otAeTW8rzN95doxE/JZZ12Ary3m/wuwkiMqh2IXHQcAkg5Lwf010X
 IGJw==
X-Gm-Message-State: AOJu0YzVrp2TZtGqPDQfokHhokSMHUBhGvngnmgUL5nDzqJ0IJhqiVbJ
 5to9jx0SwxOrkdCSXi2ZfywxXG8AFRgY9ZZzMoeXAP5ixiWywjgJsqb6l6022ar1GtlcJggxDAB
 H
X-Google-Smtp-Source: AGHT+IH+Uo+LKJFzRN8YDwARcQ4oAYFddNr5vLd+shTcjNJlLYHZVIxO3Y/6BRvtGwIQF+g+q/9LJg==
X-Received: by 2002:adf:f611:0:b0:37d:4319:f8c6 with SMTP id
 ffacd0b85a97d-37ea21c3dc8mr8346641f8f.7.1729498128663; 
 Mon, 21 Oct 2024 01:08:48 -0700 (PDT)
Received: from localhost (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e5ad38424csm2982837a91.25.2024.10.21.01.08.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Oct 2024 01:08:48 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v20 29/33] cryptodisk: wipe out the cached keys from protectors
Date: Mon, 21 Oct 2024 16:07:07 +0800
Message-ID: <20241021080712.14138-30-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241021080712.14138-1-glin@suse.com>
References: <20241021080712.14138-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=glin@suse.com; helo=mail-wr1-x42c.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIEdSVUIgdG8gbW91bnQgdGhlIGZha2Ugcm9vdC4gRXZlbiB0aG91
Z2ggdGhlIGtleSBmcm9tIHRoZSBrZXkKcHJvdGVjdG9yIGZhaWxzIHRvIHVubG9jayB0aGUgZmFr
ZSByb290LCBpdCdzIG5vdCB3aXBlZCBvdXQgY2xlYW5seSBzbwp0aGUgYXR0YWNrZXIgY291bGQg
ZHVtcCB0aGUgbWVtb3J5IHRvIHJldHJpZXZlIHRoZSBzZWNyZXQga2V5LiBUbyBkZWZlbmQKc3Vj
aCBhdHRhY2ssIHdpcGUgb3V0IHRoZSBjYWNoZWQga2V5IHdoZW4gd2UgZG9uJ3QgbmVlZCBpdC4K
CkNjOiBGYWJpYW4gVm9ndCA8ZnZvZ3RAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51
eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsrKysrLQogMSBmaWxl
IGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpp
bmRleCA0MjE5ZjFmYjYuLjVmYzQxOTc5ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5
cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTQwNSw3ICsx
NDA1LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0cnVjdCBncnViX2Ny
eXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3IgKGkgPSAwOyBjYXJn
cy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9jYWNoZVtp
XS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSkKKwlncnVi
X21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5rZXlfY2FjaGVbaV0u
a2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVbaV0ua2V5KTsKKyAg
ICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0gCjIuNDMuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
