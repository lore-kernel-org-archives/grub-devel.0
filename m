Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D419CD1284
	for <grub-devel@archiver.kernel.org>; Tue,  9 Apr 2024 08:32:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ru6tX-0007iL-Ai; Tue, 09 Apr 2024 04:31:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6tS-0007gk-OG
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:50 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6tP-0003Dj-VC
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:50 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2d8743ecebdso33486051fa.1
 for <grub-devel@gnu.org>; Tue, 09 Apr 2024 01:31:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712651506; x=1713256306; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tI1iazcu15I6/WX/+o7GgXhIHbXne2ayLy+q3phpl4Q=;
 b=eZhYInMrmviO8lVYc49ns0S5oDSiMIVuOftB3JdemlwvW8LfoIbVbbYEVABCoXf2Q6
 XR44kKsvKLnq5awJfT3mi4u5vWGE/W0HHdxQrwhWrtZ2D0LQrLE7cLO4RWFWvmC8F6cW
 tJ/WBE2TFyZEXmAOKV/8IQ/hd6LE/3jWpgaLu36OZL7y2Ioo6ZSTKIygLPuNUWil3WDh
 NtxGwnON1LaD5zwmtAcJ7S9kujtoxvq560GKARWjgHONrbEZ/x4vp1YEaEepCFt23Xzc
 I7AXFyjvdiBJjeGw3daOa5LGM4ycgAVxPEy6sMLLhY/4wr4AAb+GvJ3Iz8heUx/1P0qU
 RqrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712651506; x=1713256306;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tI1iazcu15I6/WX/+o7GgXhIHbXne2ayLy+q3phpl4Q=;
 b=HF5LQpkFNAspci1bCg9wWOk659lQEazeYgLPKAaG1GHjdKy68NenaBPsBRqCIRd2gF
 6zwILoC/xQGrG4SaL4+XzD7XwVju4jtbl5ISIBRgrpJLZMAUFHBc1szVlJaZ0u4+m17+
 4UkZ4DQDkQrxzxp3WKBFQRNZ+wT2j4YSybRnztlQEm+s7fLucHZl7hJiU0rgjFlXlSfs
 tOpttznU1Y2b9PEw2OX8mDIxw8QqpBFqHQGgek0Uk0iv0R9dYGhHcB0IeredyCceh4R5
 THDEqLb7mFpDfYw1p7z0DF3DWxKFADbKm/iJZwMPSfRdayqH0l62vOb77iY0+b3XaLJc
 QU1w==
X-Gm-Message-State: AOJu0YztsG1LXPkrTXZeBEzZ5ZRVFsXh4b03ccvKC3wnYs6Gqg92c78I
 g3oLZqnXdAK9owtXg0JdyJLw/75vIqZgmdZx6WabAT9wKsSRFuQhy53xvvC4qN0k7HN33G9tdL/
 t
X-Google-Smtp-Source: AGHT+IEO0j/HWnIsKKwRVywz5NrV13LUKTEwHh/tmWv+c3SagkrYF37QFvcFHqPX4ZXPJZmc35Z5Ow==
X-Received: by 2002:a2e:9118:0:b0:2d8:2761:a90f with SMTP id
 m24-20020a2e9118000000b002d82761a90fmr9467441ljg.33.1712651506014; 
 Tue, 09 Apr 2024 01:31:46 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 z13-20020a170903408d00b001e3e0aa9776sm5884725plc.27.2024.04.09.01.31.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Apr 2024 01:31:45 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v10 17/20] cryptodisk: wipe out the cached keys from protectors
Date: Tue,  9 Apr 2024 16:30:49 +0800
Message-Id: <20240409083052.27390-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240409083052.27390-1-glin@suse.com>
References: <20240409083052.27390-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22c;
 envelope-from=glin@suse.com; helo=mail-lj1-x22c.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KQ2M6IEZhYmlhbiBWb2d0
IDxmdm9ndEBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2Ny
eXB0b2Rpc2suYwppbmRleCAwZGJmNjAxYzQuLjk0NTA3ZWM2NSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpA
QCAtMTM0OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0
cnVjdCBncnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3Ig
KGkgPSAwOyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3Mt
PmtleV9jYWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ld
LmtleSkKKwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5r
ZXlfY2FjaGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVb
aV0ua2V5KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0g
CjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
