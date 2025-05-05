Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF02AC369C2
	for <grub-devel@archiver.kernel.org>; Mon,  5 May 2025 04:54:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uBnpo-0002vM-MW; Mon, 05 May 2025 00:53:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1uBnpm-0002uy-Mx
 for grub-devel@gnu.org; Mon, 05 May 2025 00:53:42 -0400
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1uBnpl-0004j8-3n
 for grub-devel@gnu.org; Mon, 05 May 2025 00:53:42 -0400
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2260c91576aso34625655ad.3
 for <grub-devel@gnu.org>; Sun, 04 May 2025 21:53:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746420819; x=1747025619; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=pflGhZvcXiIg8KbA70HAP7hQ9fyTI7l8DKxKjw/CotQ=;
 b=eNBrtULVg4A3iqNJSKmTRXTLdKEZ1sAYACWXMcBg5EsY6eWxqHyg8Zeo/L0S1k8rgX
 ka7CdDQ0jNZt5a4OxEWHgh9VnUaQ9vU+13FgTYJ1uvehXCGPU5XoMpzLNE9tnD+bZVX8
 4s91jsmI63GecnM5cvP4mzLdka8wAmLVXe+qoYdsVDx+O5Bv2h9w8Q7YDSvKB/w5Jcob
 rcuKXrM1Eqv0k5wTMiwna26xQmdLYafxe1EMmyvsTWkLclOWaAe8+4h6H5Wkdv+Va0p3
 nKSn/noAZgpZJJL9mkDrTt9uH2oxxF5qoWZj1VObnAVYK2BAJUS8ZBmY5tkakhExQ12G
 Vpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746420819; x=1747025619;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=pflGhZvcXiIg8KbA70HAP7hQ9fyTI7l8DKxKjw/CotQ=;
 b=Zwj872otKDS8XjsRRSf0gsqScxAyJ+Cmc2bNN6V93IV6ZgWwsZA8Xxb9EAreKZXU6v
 pTqPh6Q/+2LFqDeKr8OqfPneg5LUixahgvZJssHdKu1vwKHoiPB1pzdsDZPLpc1Vr1wC
 sFpDO0LyWSRWtW1MrQsVtiV2eS3xHNwS3G63E+gR1GFlCAEPBbc3RFsCA1QrN4tz/leh
 vRfa2g++2C3BMXK7qPCvB4X5NEvC3dgvo/EvloxRCzd20pRZHhnb0udEV3ebgFMleo48
 DHF2Rx7hJUmrjFK7FV+QB02v/v3qxLonOd+gm4bfohuHhu1Nqni3KdE6/njr9evFH+Cp
 lZRA==
X-Gm-Message-State: AOJu0YxlJ4U6kftjBDSy1Ue/65bKOlc49Ub4tOHvtefm7GoZoCTbohMz
 9yqKmFmAr28VAb9zKn7XP3ukQ8Vsot8usDo0CDsnpw7WLNXmsMSiHN+wplDx
X-Gm-Gg: ASbGnct42p6vMxKBy0D853QNBhDhODflzKCbolUKQ1c6wAsX0wKZWiv7pStEAOprjiS
 oV2lEIG0beQ1blAI2gL0CEVytxzdBFIlMyNYeUcpj5pdcL9ww01M3GOIS0UQpAto7dqV46gSE2y
 3orjqC2ELZp3r6uWYqJ6NBs9Kb163tIahZGAAQNGZAm5c5nrClPSemrgqK6FSOye0Ph0nFks6mZ
 PLgDHVXanr8Y8VX54h0Y2eIIuGHH++Sg5YqxrB/lzU/JVnlmwvUcfrbRZwT3oVMw8OGZA+VzBo2
 HNFuSR9sBa1ZnrIcX9yL5hfDYsJkzyCGr5k=
X-Google-Smtp-Source: AGHT+IGKRVtq3Qr68hcueSIfbyJ2ifRNj4D2M2IAj7BmjAY7rtrIVq/rVJRKZ4iL7HcKGm8RlM4c5Q==
X-Received: by 2002:a17:902:d588:b0:21f:68ae:56e3 with SMTP id
 d9443c01a7336-22e1eaea49cmr90195855ad.39.1746420819350; 
 Sun, 04 May 2025 21:53:39 -0700 (PDT)
Received: from fedora.. ([2601:646:8081:3770::16aa])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-22e151e9f09sm45600545ad.89.2025.05.04.21.53.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 May 2025 21:53:39 -0700 (PDT)
From: Collin Funk <collin.funk1@gmail.com>
To: grub-devel@gnu.org
Cc: Collin Funk <collin.funk1@gmail.com>
Subject: [PATCH] ia64: Fix left shift overflow.
Date: Sun,  4 May 2025 21:53:11 -0700
Message-ID: <20250505045336.761692-1-collin.funk1@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=collin.funk1@gmail.com; helo=mail-pl1-x629.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

KiBncnViLWNvcmUva2Vybi9pYTY0L2RsX2hlbHBlci5jIChncnViX2lhNjRfc2V0X2ltbXU2NCk6
IE1ha2UgY29uc3RhbnQKdW5zaWduZWQuICBUaGlzIGNoYW5nZSB3YXMgYWxzbyBkb25lIGluIEJp
bnV0aWxzLCB3aGVyZSB0aGlzIGNvZGUKb3JpZ2luYXRlcyBmcm9tLCBpbiBjb21taXQgMTA4ZjZm
OTdiZDg2MmU5NjlmODk4YzEzNDc5MDNhZTFjZjM4ZWFkNC4KClNpZ25lZC1vZmYtYnk6IENvbGxp
biBGdW5rIDxjb2xsaW4uZnVuazFAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2lhNjQv
ZGxfaGVscGVyLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pYTY0L2RsX2hlbHBlci5jIGIv
Z3J1Yi1jb3JlL2tlcm4vaWE2NC9kbF9oZWxwZXIuYwppbmRleCAwNWEwYTY4ZGIuLmU2MDU1MmYx
YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWE2NC9kbF9oZWxwZXIuYworKysgYi9ncnVi
LWNvcmUva2Vybi9pYTY0L2RsX2hlbHBlci5jCkBAIC00Niw3ICs0Niw3IEBAIGdydWJfaWE2NF9z
ZXRfaW1tdTY0IChncnViX2FkZHJfdCBhZGRyLCBncnViX3VpbnQ2NF90IHZhbCkKICAgICAgc2xv
dCAyOiBiaXRzIDIzLi42MyBpbiB0MSAqLwogCiAgIC8qIEZpcnN0LCBjbGVhciB0aGUgYml0cyB0
aGF0IGZvcm0gdGhlIDY0IGJpdCBjb25zdGFudC4gICovCi0gIHQwICY9IH4oMHgzZmZmZkxMIDw8
IDQ2KTsKKyAgdDAgJj0gfigweDNmZmZmVUxMIDw8IDQ2KTsKICAgdDEgJj0gfigweDdmZmZmZkxM
CiAJICB8ICgoICAoMHgwN2ZMTCA8PCAxMykgfCAoMHgxZmZMTCA8PCAyNykKIAkJfCAoMHgwMWZM
TCA8PCAyMikgfCAoMHgwMDFMTCA8PCAyMSkKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
