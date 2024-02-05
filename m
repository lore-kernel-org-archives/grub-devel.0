Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE01CC48291
	for <grub-devel@archiver.kernel.org>; Mon,  5 Feb 2024 07:42:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rWtbG-0004db-3N; Mon, 05 Feb 2024 02:41:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtbA-0004P1-3I
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:41:00 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtb8-0004QL-F0
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:40:59 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2d066b532f0so65380721fa.1
 for <grub-devel@gnu.org>; Sun, 04 Feb 2024 23:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1707118857; x=1707723657; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tI1iazcu15I6/WX/+o7GgXhIHbXne2ayLy+q3phpl4Q=;
 b=ebasV2GpwtRCNBb7i4qh3Wm1lktUuv/LvrFLrp63TQC10pDPbOYr2y9VtJ3sRxCfnn
 IphsoZeDsEAZ8+FVQY4RUjcmvJKcNJBZ+VZl9lDWkd951L+0MxyQkPUoubJ2rBLAOhyd
 QC52CyIUemTbA1zNvCP3nULEwbLk+x4+JePpxE9xNYBSsT5TEKSnoS2xedjk4spkQkhV
 849qY0Fbw2NYK/VXwdL7LMg8IFSsMlINvm/mcsftLb0lmoJMRrGApaTg68RmOltj4g94
 D78sHwCwh43EobTAsoqLfRnHzC/WtzjtrKPF052QF8CCxhPeGC8Olxq9YL213sgPLS0n
 I1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707118857; x=1707723657;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tI1iazcu15I6/WX/+o7GgXhIHbXne2ayLy+q3phpl4Q=;
 b=Kmo3A/GV9gcDpbxewL70rpO0cVtVcrwv8n+JX4cXOhhTd2BDwrL4ejGxSUGosfPw+5
 QlE3qPGmO6J/2+I/GJynBBS14e+miPAKE0BzN+uhyhzYrlTh8n59CAxREW12w6LpN7ye
 GRaZCrl90MnY+voTlcuL/45HvHGFh2cGiFa0u8wy2AX0YmwwXLIwvhZJ1BuLImv5hnoQ
 PjVyt29/NQxU3ZKGuuAFC15EcMOGTupmCXqRpcxGgEVwhF1jtYUCPTiB0KnjaJyWyR+B
 7jz4L1UhVEvuBota7ynMK7WvQdzdrnOrn1MAcynLFttIJXHBocxHtJ9vhloLqZMMFROr
 Vcww==
X-Gm-Message-State: AOJu0YzBxx0H34hGS9CBxajCF8GY4CiDWkXhYyCs1kEw5hQVWiVFfHk2
 plJQa73K/u+/O1LJKQXI9in/Z/LMn3jEHJ9GXmrVBtNC3xVbwhnhF/UU/C3Vmo0+S/uVEcWKIji
 z
X-Google-Smtp-Source: AGHT+IFr9pASlshUF3zYXY/MegiDsMljEUZgnG2YdkAdnupbt0HO3imvlpZoilXtaOn3bsacE99/mQ==
X-Received: by 2002:a2e:9691:0:b0:2d0:a47e:2590 with SMTP id
 q17-20020a2e9691000000b002d0a47e2590mr2343316lji.41.1707118856975; 
 Sun, 04 Feb 2024 23:40:56 -0800 (PST)
X-Forwarded-Encrypted: i=0;
 AJvYcCWsiyss0BzWuzhTq59AI2SbGkAVlGQPyoeqkAn2kak3Wa/tLKs6aZnJnfP/xPa3OSFNHIjs9D2bmnu+fHz72TjjwrQoxoiOUj6+OXI6iQg3/2QhFrh1Fy2hbpuBDKtoClD8B5p12gS+Ec5N8Unp9L2RGYx/K85rcv1l8Q+nY+bTcGstkx1JVt5EGFkCMP9RBFeBDDN4H5EB96bggTqMjL/qtx3kML7dIwmYlwHct2o+gomBewMVxISRwOCJvOD08zPwA/aJasvmhDHUJ6usgbR7FAfpC1E3tVgYxoeKUAsqr5+X4bX5nxPguFMby1rMKUX7mMBUJB2+PE1I+6p3rwLHl61kDU31Z/9D6bhxfqp5LlfwaSAKEhBMHCJHQ3zXgyHT+N0075Hero3u50anUQ==
Received: from localhost (111-240-133-12.dynamic-ip.hinet.net.
 [111.240.133.12]) by smtp.gmail.com with ESMTPSA id
 o10-20020a17090aeb8a00b0029618868629sm4731684pjy.1.2024.02.04.23.40.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Feb 2024 23:40:56 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v9 19/22] cryptodisk: wipe out the cached keys from protectors
Date: Mon,  5 Feb 2024 15:39:52 +0800
Message-Id: <20240205073955.1171-20-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240205073955.1171-1-glin@suse.com>
References: <20240205073955.1171-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=glin@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 Fabian Vogt <fvogt@suse.com>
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
