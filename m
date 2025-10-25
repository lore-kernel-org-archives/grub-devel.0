Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C25C6CCD1BF
	for <grub-devel@archiver.kernel.org>; Sat, 25 Oct 2025 15:55:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCgaf-0006hS-Jv; Sat, 25 Oct 2025 11:54:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgad-0006fV-Hx
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:59 -0400
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgab-00018H-QX
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:59 -0400
Received: by mail-qv1-xf2f.google.com with SMTP id
 6a1803df08f44-87c237eca60so25462466d6.1
 for <grub-devel@gnu.org>; Sat, 25 Oct 2025 08:53:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761407636; x=1762012436; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=X2llMy+AsxgnRoHhe1OOZaSVJRp/sDa7p1fKes3+Uyg=;
 b=czghbxIpxRezC/sDIa0vw6bZ4p6U2DAtPkCNxxZMrBhNBe0NynWEsAOLaqhqlPr88r
 R9PAZ2SZ+mozLHzAzYlMOb0Sr6f+7hQZgKGT1XN2Sk2y3/2s4AQm5HCuxSo/GHYSkcUg
 2PXL43kYc0eUSLAM+nrZkpqlcKtVCF9Ze0Ga3qzdiHUupGixbMntyIyz7C6EAdh/KLZc
 P7utLKL3txIDCqOupaH2Jl0yItzUaw2REVPql8Qm4XX+4mqi9UlqtpvufncrDF5Ewgaq
 EWiKw0jLQ91NGF7la2Vgeadwl4uDrXcLCblL6ZpEHi4ohuZD6niYyjdiGUloyhKSJgIm
 aV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761407636; x=1762012436;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=X2llMy+AsxgnRoHhe1OOZaSVJRp/sDa7p1fKes3+Uyg=;
 b=Sfm0MNX+sqNLzkxEgb3luHriYrIHh0QvZcYECI9jnRgNxBJYkpjBHl3wQnE6+keXrg
 tCZHvQXxS/9isEan4XMjpbliMlmjCpcD9LxptQ7FCy8Mm65fJYqihslJJcAvwtiZRwuj
 AGCXnAK0wyA7O2jToq4famzl6DENSWX4kJA5E2KnGUz2b0MfqO+st4OoHjF1Bp9ia3Oq
 4sxtoWMnfgc0HW9USaQkxJ5e6LwM3hihb2nUhf/gYmNi3/O973l3LpVpXIchoNFAZIg6
 urIlXZKcasKkqegX2Dv00T0eWdawYybHv/Uy4zVa77lDGdyGVUKljB+FqrMl+6LuFWtF
 CWMg==
X-Gm-Message-State: AOJu0YwkhUzv5beiKOIWm13QX0lhfC+9kZkVvg0T9AJ49XAVUS0397Hv
 GUU044lcd5KwYQ/I1zABJpVm7hewEQqW+usLgMHXflb/zhqQSfknLQsDe24PJiKb
X-Gm-Gg: ASbGncvJUKtEZAGurFuLrBfYBgXSvgmbP8QVPKEZ38SAmFDlQllNh9f7sHAUkDrPxC6
 2BeRnYsFMNd0Lw+qc8c9Fu0z1duDD5IorErwOMIfdxF3NpgoCvXm/8rXvTmxcbfPF++JSBqcout
 1cTZLoPH+UaH4fG5egpVJGnhaRdmkDMCONWDZe/JW2UTHY3zldR0Jej4Mh0f7NkLk50LOZW1CU5
 N3YGMwKXDGNozwHK1lUkAJxF4GalJAMRh4Vy1lSnCrSh8k/K7Pkkd44748OfEVG5uYjn46nY38W
 U0jWFMaiuOokYlyuboU/x15G3JS2QiYOFXS0zX159HW1a3IoSRawYS332yeW6rf5NbfcrYFQolM
 pPwfyUEoVGwHJx6aVPRYikCJ2JA3zdwP6tpoHN9Hc18CFQ8vjEtx3wAbRD7BZiCBUOiXTPB0+MI
 t74AeZYocZyMs9JMeRkbkwZ3SgBovjtglIoKyNGI6WgaF1iMoTxzTOdjcTHHfEhc4XaTNay4MWz
 wtxhw3zqoTrdGw536Tat0pY/y8vZIY=
X-Google-Smtp-Source: AGHT+IFEal8vOK2NjV+sQmJ/cTOGsAuigUihjGtnr5fjETm70u+Odc5bHCd+3+g2kEAe91/o8xHHUg==
X-Received: by 2002:a05:6214:cce:b0:7c6:bbaf:11b4 with SMTP id
 6a1803df08f44-87fb6472adbmr107163056d6.54.1761407636212; 
 Sat, 25 Oct 2025 08:53:56 -0700 (PDT)
Received: from andrew-HP-EliteBook-845-G8-Notebook-PC.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-87fc48f7323sm15796926d6.29.2025.10.25.08.53.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 25 Oct 2025 08:53:55 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 3/4] build: Add tpm2asn file for reference to dist archive
Date: Sat, 25 Oct 2025 10:53:39 -0500
Message-ID: <20251025155340.578883-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251025155340.578883-1-adhamilt@gmail.com>
References: <20251025155340.578883-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf2f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIHRoZSB0cG0yYXNuIGZpbGUgdG8gdGhlIGRpc3QgYXJjaGl2ZSBmb3IgcmVmZXJlbmNlIGJ5
CmVuZCB1c2Vycy4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21h
aWwuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCB8IDEgKwogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0
IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CmluZGV4IDZiMjc2YjE4Ny4uMjg4YmExZjg3IDEw
MDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5l
eHRyYS1kaXN0CkBAIC03NSw2ICs3NSw3IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2VmaWVt
dS9ydW50aW1lL2NvbmZpZy5oCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS90ZXN0cy9hc24xL2Fz
bjFfdGVzdC5oCiBFWFRSQV9ESVNUICs9ICQoc2hlbGwgZmluZCAkKHRvcF9zcmNkaXIpL2dydWIt
Y29yZS90ZXN0cy9hc24xL3Rlc3RzIC1uYW1lICcqLmgnKQogRVhUUkFfRElTVCArPSAkKHNoZWxs
IGZpbmQgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9y
IC1uYW1lICcqLmgnKQorRVhUUkFfRElTVCArPSBncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlf
cHJvdGVjdG9yL3RwbTJrZXkuYXNuCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2NvbW1hbmRz
L2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmgKIAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
