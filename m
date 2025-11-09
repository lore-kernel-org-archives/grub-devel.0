Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8329ECCF9F8
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 03:21:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHvyq-0006By-2i; Sat, 08 Nov 2025 22:20:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvyg-0005tE-7A
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:31 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvye-0002OC-M3
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:29 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-b713c7096f9so279789466b.3
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 19:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762658427;
 x=1763263227; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3ZjnEfMyAq2WjK4uAqF6sqQhCADP0wD+IRUW9gywTPY=;
 b=ccZ40WozJKub7mBAzWaxAi0fCLGKLIH0u/n1cpDn7XN90b8GpkFLsssOAzTvHwQrmj
 iAp5XGJ+oyRf12vq0DLvd/zVVCWWx+A/8MtdLU+d+FmGC3pI+mYy/IM2/pmmfI4jpSHh
 Rdwi8wE+Cch6/ECDAYqP6CYFv6d6YtHhvXt/pIw3VRffPlOpOYyJNxI6f7X6Nyy1673G
 owz7GmWNyh41SfZvo5vGoGSjDFQqL8EEVViL/3nintgvSIEnxIqQENjm/kePKviXQnTY
 jhff1vJlCoHUd6wEMqgCn8rn7gpOg1XO8sQ0mF77imRm9Skhylnla4/VTlX7JmMcpSol
 Vgsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762658427; x=1763263227;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=3ZjnEfMyAq2WjK4uAqF6sqQhCADP0wD+IRUW9gywTPY=;
 b=jDph7E8CLUfZeXA8n7IbUKiqs10bqcF8tundZYZKpsD7pdK0NDL96P7ouKLVwWuwGa
 Qr18MzZe8Qfy4ZnvdkeCplEZczHpaS3okWBwANsY2iUP/zWOTGiZTdLm2jT3nP6rYdNt
 t3IVFbiR4aw7Crxb/qYCvX1ZZuFfMxKdctrYHyAKaF9jpTl9WW1H67H/g8Q/F1VAtdZA
 iFGosVM1hz5ccqsshBymRg9m3D8vTScTjIyr9QeaWhJsmgVjVm9I4HEtNZyGyLXY8xV3
 tNggMkB8yyaZz4wgLO/fSgiPupAkMyibAfeIDcT9zwmNfmNnZq3tsjcI2UkLB+Rqgde7
 bgNQ==
X-Gm-Message-State: AOJu0YzHHgRCNRpbuM/8Usr0d3DPn5Omn9uu6BOjAkAGQiO7ZQvTrzKj
 jrGnknSLoS3a1mPrkqgFM8RazESniGAhz2nNVwCfS8SCfXSVxW1eWa89VMMbu9Y2xDDKTBThdaU
 Tsx0=
X-Gm-Gg: ASbGncv/O5Zl25PvefHHY7PCt9fMa7uhXY4PsynAeULWdsAowJcaE2SOWfgtbvOoVHO
 SDAlmIEmStdBIICgYr13SW/MPaC1MScB34fi57KE2lkV1yrp3wlQ/hfWK+KBFJgevw53UJBcft5
 FIhlUCcdsbfCuZKhZqC4Hccy1f62B42tuaQ0rdRfbLmWiHuu0kYHjVu4wBjUGt48qMWJ8l5ZN0o
 QUoWvRlsTvaYHsH4ukD3J8SIAOuOln31cn5fIXfrFwhY+JJ+erPnSzB0Ozox8RMaEWOIaec0AjH
 5EenlompIB9VWuh5/H1gjI/tu6x2H6Y48jB/dueUFMV80E3393eKtQcua75KeXbjRUOS1/qpbKl
 DwbVgY6HultYLZ5n7THcKpLd9li3gG4ZzHKOenClLRA30NfFSQYSUGHbZyjRcYsq4yXFdVp0J/a
 Q4Ke46pEE0QVUAlADfONLsU2Kt5AzHrab7wvQ=
X-Google-Smtp-Source: AGHT+IHT5vXBmg1ZtjSNEodf+3s0am7+Y26J8Q5ZtAanZPxQC0nD8R0qqJWR5iQzs1Hfee5PuxuTRA==
X-Received: by 2002:a17:906:6a27:b0:b72:c1f0:8e79 with SMTP id
 a640c23a62f3a-b72e05bd678mr396012266b.58.1762658426803; 
 Sat, 08 Nov 2025 19:20:26 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bdbcea8csm688092366b.8.2025.11.08.19.20.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 19:20:26 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] tests/erofs_test: Remove root check
Date: Sat,  8 Nov 2025 21:20:08 -0600
Message-Id: <65b29ffdf72a6123ed8ef12f0703592cc3205f54.1762657969.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762657969.git.development@efficientek.com>
References: <cover.1762657969.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=development@efficientek.com; helo=mail-ej1-x62d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIGVyb2ZzIHRlc3RzIGRvIG5vdCBldmVyIG1vdW50IHRoZSBnZW5lcmF0ZWQgZXJvZnMgaW1h
Z2UuIFNvIHJvb3QgaXMKbm90IG5lZWRlZCwgYXMgd2l0aCB0aGUgc3F1YXNoZnMgYW5kIGlzbzk2
NjAgZmlsZXN5c3RlbXMuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1l
bnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL2Vyb2ZzX3Rlc3QuaW4gfCA4IC0tLS0tLS0t
CiAxIGZpbGUgY2hhbmdlZCwgOCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9lcm9m
c190ZXN0LmluIGIvdGVzdHMvZXJvZnNfdGVzdC5pbgppbmRleCA1MTExMTYyN2FjZWMuLjViNzY3
OGIxZTIzNCAxMDA2NDQKLS0tIGEvdGVzdHMvZXJvZnNfdGVzdC5pbgorKysgYi90ZXN0cy9lcm9m
c190ZXN0LmluCkBAIC0yLDE0ICsyLDYgQEAKIAogc2V0IC1lCiAKLWlmIFsgIngkRVVJRCIgPSAi
eCIgXSA7IHRoZW4KLSAgRVVJRD1gaWQgLXVgCi1maQotCi1pZiBbICIkRVVJRCIgIT0gMCBdIDsg
dGhlbgotICAgZXhpdCA5OQotZmkKLQogaWYgISB3aGljaCBta2ZzLmVyb2ZzID4vZGV2L251bGwg
Mj4mMTsgdGhlbgogICAgZWNobyAibWtmcy5lcm9mcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVz
dCBlcm9mcy4iCiAgICBleGl0IDk5Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
