Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04BD5C3ABDD
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 17:45:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHR14-0001xp-Ny; Tue, 20 May 2025 13:44:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHR12-0001xS-KS
 for grub-devel@gnu.org; Tue, 20 May 2025 13:44:36 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHR10-00011M-Qv
 for grub-devel@gnu.org; Tue, 20 May 2025 13:44:36 -0400
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-600210e4219so8958255a12.0
 for <grub-devel@gnu.org>; Tue, 20 May 2025 10:44:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747763072; x=1748367872; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=PKGWpliqOvWKyE9P7DceElhYkOpyP3a6kRHeyljPgsY=;
 b=G+fOXGW/6itKC5XE/Jnjx6yaq8IqhJFsCFcgxaFCu/j2Hbfpu2jtfFjZdCg71gT6WV
 IkaS1Ebh+DOAh6MsS2U6rvxy1rFAkDQ4oPiVTXz8x3cV9lPFeTJsutle6MF3O0q5sVE9
 +RW1XnQ2TwCjhYR+c1pvq1sP3ng4l7RDim0x7xTplu20QIlaGtyyubrKtOKC5Itxu923
 ebu8vR9qrGX0GtZrQ206jf40lhEEM2Uf8UB5smmvcB3ijkCRQAO8JIGs1Y9gVwcjrxbm
 ByIoCwf3q2S+Q8KonbD2FIbA/EK0rL5A4qY3a/adXvjSu1VpBPdaNBezYgx48+RXyqBV
 +69A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747763072; x=1748367872;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=PKGWpliqOvWKyE9P7DceElhYkOpyP3a6kRHeyljPgsY=;
 b=RqC9j6NvxAxQ94ckfFNsvwmwHI74l7rSoO2aazqKhHlfoETww4v9fOxwC3s6IIN/jo
 aKqjyrGkv/pz43nzKRvxka+hp+musluY9iqO54g/A2ga0TwnJZOsChPGSsAMoel/ymzI
 gZPOW38mrEU/S2ei7gQkY8HMS8chDDTGdTxPmGcESvUfjHNNtHygjZ2/zXfjHlhfqjEr
 bCo/RN4Zqha9p24/tbq/VYAqYF3BWs4FbUqXVO5kFLtXM1nXY7uXj5mvJvFhvie5zzv1
 fbzChWcZWoW+44P7oEe/gY3lOdwd0r62e8TbvlTKA0G+NaezEjgB391UdB3FOyCQtmC4
 4ZgQ==
X-Gm-Message-State: AOJu0Yw7g2ewWAobT4ZzaQKcaJjwfPsTBmVJZuSnmqallvzZ4pb3a3zL
 tnX1cDaTbaKkjIjrN7nV58eaTslUFZj2wMU/v+5F4zn12lx7LsVOMIVb/ytsYg==
X-Gm-Gg: ASbGncu9G1x/qXTn3OUEqE831hDZCBoB1Sjfptddbbs8VU3RbJ2D/GBI6NgA18tVnM6
 mTiBA/bsUARoxchgkhVUsxiGvqbwQuhkcIVeBsvUN8IKw+YsZ8gYqUxp3iM8gSjkbP9Sc6CREsc
 9LVTyoUSUf4zxUrzCzb+AyqQh+ZqNGI1Leey+KJccIixcyJtKlQgEqEZwYMROirQaBKgUF3RztH
 e1WLQ+DnyEpyGVdl1jAOLdgkR4qaRNW+09CLbMWjXsbVd4391Gx9uzEBLNAiWWUiuh7eFCccbX1
 XKDFfqYbjeCx/nsD2OcPdsrRFtyc2WnUZaIy61cFETupJ0UoapkyPz9WW/I1RCCFlw==
X-Google-Smtp-Source: AGHT+IFE2kuzizNAG0Wvor9Cq5BhqeZwVtW+SInCRBHtUn5ASFiZUfqQaAN5QXGpKBWNW+ODr5TKmQ==
X-Received: by 2002:a17:907:7252:b0:ad5:112:490b with SMTP id
 a640c23a62f3a-ad52f321980mr1349730766b.9.1747763072107; 
 Tue, 20 May 2025 10:44:32 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ad52d4ea8aesm763002066b.179.2025.05.20.10.44.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 May 2025 10:44:31 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [PATCH 2/2 ] loader/efi/linux: Fix memory leak
Date: Tue, 20 May 2025 17:43:33 +0000
Message-ID: <20250520174351.1271-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ed1-x531.google.com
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

RnJlZSBtZW1wYXRoIGluIGNhc2Ugb2YgZmFpbHVyZXMuCgpTaWduZWQtb2ZmLWJ5OiBLaGFsaWQg
QWxpIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMgfCA1ICsrKystCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKaW5kZXggNzhlYTA3Y2E4Li5lMWYzZDVmNDggMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYwpAQCAtMjEyLDcgKzIxMiwxMCBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jv
b3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3Mp
CiAJCQkgIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICopIG1lbXBhdGgsCiAJCQkgICh2b2lkICop
IGFkZHIsIHNpemUsICZpbWFnZV9oYW5kbGUpOwogICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NV
Q0NFU1MpCisgIHsKKyAgICBncnViX2ZyZWUgKG1lbXBhdGgpOwogICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFnZSIpOworICB9CiAKICAgZ3J1
Yl9kcHJpbnRmICgibGludXgiLCAibGludXggY29tbWFuZCBsaW5lOiAnJXMnXG4iLCBhcmdzKTsK
IApAQCAtMjQ0LDcgKzI0Nyw3IEBAIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1
Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKICAgbG9hZGVkX2lt
YWdlLT5sb2FkX29wdGlvbnMgPSBOVUxMOwogdW5sb2FkOgogICBiLT51bmxvYWRfaW1hZ2UgKGlt
YWdlX2hhbmRsZSk7Ci0KKyAgZ3J1Yl9mcmVlIChtZW1wYXRoKTsKICAgcmV0dXJuIGdydWJfZXJy
bm87CiB9CiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
