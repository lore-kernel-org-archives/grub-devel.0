Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61D64C8303F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 02:05:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqj1d-0006es-K4; Mon, 25 Aug 2025 22:03:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj1S-0006ZI-Eg
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:55 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj1I-0004Mq-Vb
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:54 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-3c7ba0f6983so1103224f8f.0
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 19:02:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756173760; x=1756778560; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1fAMe41En4R66mIbmQ6JtkIGLd+QSQaXvxglhHCtzyE=;
 b=NMb3pXkDkxEu3GkOuXyVMBSbco2t3ljuw0vbU9pdXPPyAO14fEwmxlJOJecdBGzZCh
 FskGfmULQVlBLa26d4dGByR8zNrJxFZzfTHGn6ncYPzaMheA0cQN6YXCuZO9GUDDhMJp
 Ukf7gyZMRsy7g2AiR0YOSLDPX+cgQwTKC/u2WMg14gNteXVu3KLR7bzrS0eqVI1qsgEo
 WT6nzEtTGbo6b6xhRd/fwDpcNyKiBtk5yv82G6ye9Ep1Xkvh32f2p7AMYP9G2C9IihLz
 VM+Rfbn+HPY12/OH+xGlRswO6FA/P3XIC9I46lmkiFpzrzfN8gpGCWtTeGiqcRmbrKCJ
 KMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756173760; x=1756778560;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1fAMe41En4R66mIbmQ6JtkIGLd+QSQaXvxglhHCtzyE=;
 b=I8GhmXYY5FEXPZ3FWyb9N7P7QY0PWyhtMaExkta9wWV+LOfBLF7TmpDSUcz3Rx8BsN
 K5c06JqRKb4Y8RYBamgifzKBmeIGJyl41x538TU0mBxRPkGT8PRO8ab/5wzULnR5pj63
 A/khplU9F6VPkx5OWxRpSIQlnKCVn6Q3uGZQm0LGeMZddYbd4d7TCE3kYKFpryIuMvmh
 s4FScQPAMTQdt1MK08Yr7LHdMfp5T/GpWZ6jWAbSiJWnvwjqZr5ivQeeKa9DzGVa8laL
 azbp1gts7nqI5sAL7nyC6xjz5MnwBdbiS0li17+9awDRkGuIdctHamILOZ5SoS0rhGvQ
 Jm9w==
X-Gm-Message-State: AOJu0YyzUdy+7D46w3GR53ojGjGCoPOOMOuO/1G4rjXvIzUqaZmE6Rwe
 dC0cmyRcYQFRodbO97zb4YVDLokkjLZNoszhQGWQwLSfHTpZfA1+DnLC9bK3To+oaXJy/CJYAOY
 3FMp5
X-Gm-Gg: ASbGncsHweKumpWvgJnug8GVm7AObTNtux6Cj4G/Q6V3HoSgtL9EicYn07IyzKxNNhN
 JXHvRlLhUKUfA6F+5fqKjZeX3wq9HqJbrAJPN3sHQeOyz1LJcEEEDUpywf0gNSen5L9ATa67wEU
 vjfO9ZhgqP0VpRdTp9cv8Bw4JZCawKOZGvj8jvNSL11z23lA6Lb49RZrDbU0o2jfjp72a9/XDUS
 OYrb6zP9x5X3J2CGqFAmOn1/IwMZEg06ZBfbHev5g/T6YXLLFLXjgL0qLcoGoMYXOAG6/fLfIJj
 53KYgOU+TUyUUtd6WvhV3WbNZ4rGWLfvIjSsSJPr9ACkgXgoG1XvlVuv6gHVEr1yq1o0YVL8tua
 AabO7QVntlqQeR4DHuL+tl8cFj3yJED1/6lPiTcLju4hRVLQb+Peu
X-Google-Smtp-Source: AGHT+IG3ES6PEAPk3D1ayFgz0EYRYAjESYRgY/ejrg/O1ieZpUSSs/Mui4VvF+9SZTtpdtcXIWJ4mg==
X-Received: by 2002:a05:6000:1446:b0:3c8:6a4e:bfdb with SMTP id
 ffacd0b85a97d-3cb5da84b07mr360418f8f.20.1756173759938; 
 Mon, 25 Aug 2025 19:02:39 -0700 (PDT)
Received: from localhost (111-240-141-138.dynamic-ip.hinet.net.
 [111.240.141.138]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b49cb8af649sm7617919a12.22.2025.08.25.19.02.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 19:02:39 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 11/12] tests/util/grub-fs-tester: Use Argon2id for LUKS2
 test
Date: Tue, 26 Aug 2025 10:01:57 +0800
Message-ID: <20250826020158.738-12-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250826020158.738-1-glin@suse.com>
References: <20250826020158.738-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R2l2ZW4gdGhhdCB0aGUgTFVLUzEgdGVzdCBhbHJlYWR5IGNvdmVycyBQQktERjIsIHRoZSBkZWZh
dWx0IEtERiBmb3IgdGhlCkxVS1MyIHRlc3QgaGFzIGJlZW4gc3dpdGNoZWQgdG8gQXJnb24yaWQg
dG8gZW5zdXJlIGJvdGggYWxnb3JpdGhtcyBhcmUKdmFsaWRhdGVkLgoKU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClRlc3RlZC1CeTogV2FsZGVtYXIgQnJvZGtvcmIgPHdi
eEBvcGVuYWRrLm9yZz4KUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua288cGhjb2RlckBn
bWFpbC5jb20+Ci0tLQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8IDEwICsrKysrKysr
LS0KIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1m
cy10ZXN0ZXIuaW4KaW5kZXggY2FjNThkYWZhLi4xMjZmMTlhN2UgMTAwNjQ0Ci0tLSBhL3Rlc3Rz
L3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5p
bgpAQCAtODYwLDggKzg2MCwxNCBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIkTUlOTE9H
U0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJICAgIE1PVU5UREVWSUNFPSIvZGV2
L21hcHBlci9ncnViX3Rlc3QtdGVzdHZvbCIKIAkJICAgIE1PVU5URlM9ZXh0MgogCQkgICAgIm1r
ZnMuZXh0MiIgLUwgIiRGU0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0iICA7OwotCQl4Imx1a3Mi
KikKLQkJICAgIGVjaG8gLW4gIiRQQVNTIiB8IGNyeXB0c2V0dXAgbHVrc0Zvcm1hdCAtLXR5cGUg
IiRmcyIgLS1zZWN0b3Itc2l6ZSAkU0VDU0laRSAtLXBia2RmIHBia2RmMiAtLWZvcmNlLXBhc3N3
b3JkIC0tZGlzYWJsZS1sb2NrcyAkTE9ERVZJQ0UKKwkJeGx1a3MxKQorCQkgICAgZWNobyAtbiAi
JFBBU1MiIHwgY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC0tdHlwZSBsdWtzMSAtLXNlY3Rvci1zaXpl
ICRTRUNTSVpFIC0tcGJrZGYgcGJrZGYyIC0tZm9yY2UtcGFzc3dvcmQgLS1kaXNhYmxlLWxvY2tz
ICRMT0RFVklDRQorCQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBvcGVuIC0tZGlz
YWJsZS1sb2NrcyAkTE9ERVZJQ0UgIiRETU5BTUUiCisJCSAgICBNT1VOVERFVklDRT0iL2Rldi9t
YXBwZXIvJHtETU5BTUV9IgorCQkgICAgTU9VTlRGUz1leHQyCisJCSAgICAibWtmcy5leHQyIiAt
TCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIgIDs7CisJCXhsdWtzMikKKwkJICAgIGVj
aG8gLW4gIiRQQVNTIiB8IGNyeXB0c2V0dXAgbHVrc0Zvcm1hdCAtLXR5cGUgbHVrczIgLS1zZWN0
b3Itc2l6ZSAkU0VDU0laRSAtLXBia2RmIGFyZ29uMmlkIC0tZm9yY2UtcGFzc3dvcmQgLS1kaXNh
YmxlLWxvY2tzICRMT0RFVklDRQogCQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBv
cGVuIC0tZGlzYWJsZS1sb2NrcyAkTE9ERVZJQ0UgIiRETU5BTUUiCiAJCSAgICBNT1VOVERFVklD
RT0iL2Rldi9tYXBwZXIvJHtETU5BTUV9IgogCQkgICAgTU9VTlRGUz1leHQyCi0tIAoyLjQzLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
