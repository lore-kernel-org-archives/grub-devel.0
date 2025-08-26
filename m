Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 556BEC8303F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 02:05:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqj1e-0006fx-El; Mon, 25 Aug 2025 22:03:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj18-0006TS-L9
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:36 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj0q-0004HT-Oo
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:33 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3c980bd5f48so1427357f8f.0
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 19:02:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756173728; x=1756778528; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=42EuNDe+5jvkGw0WfkuWYqxM8KepQz7j9ZiFdomfpds=;
 b=Gu4Zh2pUmbC/d8KvpBcUimsNhUsGzefsk9ZALfC3Dn9uPm7UqW2JyVtFDXDGTb0fKb
 RtiRjQcLi4iznp9Y7/Vfrvvh5/8oVBNzvrBAJGOx+xZcuTFoDxR0EzT0dbPjy6+ReoAy
 OSHZdOzoRCXut3LnEKpefIZTBGue6v3u/Wed0pk66XV+2DDWORaz7pGooP5tpsaR+Ase
 hWFSyi3A8JYy2fOAJqQ9JrN9bH1H/m7h1QOm/fkLrJ9KOucmMJHzbgplJ+xCiH14OSVn
 oQEaGuoLi/pc1MwfrCLh0otC5fxDwF1Juhtsl+wjes1cZw7tE3O/DhI5GwkBBcRkZ+wu
 zpjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756173728; x=1756778528;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=42EuNDe+5jvkGw0WfkuWYqxM8KepQz7j9ZiFdomfpds=;
 b=FYIzaclEg/x3ABYl3pHLlqP3gKDg3jl9v0cEip3xxJ6M3BSJzrunIOBISy2VQCuIDf
 LT9yT1SD+amFrMK6bSUyuk4/s6tmPq3TzmF+GGj22zHQ7JOXLIuJyr/lGJ/10ZpMv1Hn
 vzRhS0EzcVunQCrwANWD23ZsSHzZX0MgJaAIbT8RjBaOw+9cfhQnlEWh/tRSVdH4aI61
 HChfOeyy42uAyPXiPfgRDjlou+QSpCQBGCCIjlRS3r+NvkIbgPhs+qelLTeHcUlat3FK
 vIa7bwf5GavQKcmdX0/JgLV50eA742vX2fIuLQphQTyADFPtmx+IddKZOKsFttD1Ew0B
 Pb8w==
X-Gm-Message-State: AOJu0YyJinwlmj3tF/IbAJbHqyALhef1mp+fhoTM9k879vD4z1xGl3HF
 taRG3QImoC4hHB+2ZwghqJudE9BGkrMk3tZ9egG2psz7Z5dlwedhdwS/lx1a21/J7flfOfIo7UL
 M9rIw
X-Gm-Gg: ASbGncv7qOwEt8+rnudbH7JQ959yxj9Vbdr15Lj86+yyJwqnq3V41lmLTyMnGE8XGSh
 918FbdXuGngJgcCuKgQEzNngKRcR0zLYA3dG+4ZLc8D9ixowzecJq1yqE3+1h13UJGeG4S5G/fT
 rTNNCd7hLC3dKvliBFeItwTnLBH61TQcXIjOo8ZJcM/IMv+ZnRmekAVEgM80gBkmGsR67f8Uo3N
 3i+F2JCLbmNpVASo5/qTRtn3mOFd0tNATYXQ76demilXgS3ER1KNpRGLialrhBiR4Nqc1vnB/sY
 T7QsO+QJudYLsqJjfF0VfWn4aWPjiKOy7pazOaw3oQnlOfnzV/UDJjhk5vqrp05fyqDhFOZvQQ1
 6pMe17ZBLG01grzgiUuw2QxZ2puCxSNMILucjN7uRns4pVPl/u4j4
X-Google-Smtp-Source: AGHT+IGiV0+JKdsorqJ932WgSCClefBgdDRYDntQGY/lnIoEN+gcY1H40QFSTbOGTAT+HUKtIs14qQ==
X-Received: by 2002:a05:6000:208a:b0:3ca:d214:2ca4 with SMTP id
 ffacd0b85a97d-3cad223787cmr1388636f8f.55.1756173728302; 
 Mon, 25 Aug 2025 19:02:08 -0700 (PDT)
Received: from localhost (111-240-141-138.dynamic-ip.hinet.net.
 [111.240.141.138]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24668781500sm80347855ad.13.2025.08.25.19.02.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 19:02:07 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 02/12] crypto: Update crypto.h for libgcrypt KDF functions
Date: Tue, 26 Aug 2025 10:01:48 +0800
Message-ID: <20250826020158.738-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250826020158.738-1-glin@suse.com>
References: <20250826020158.738-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=glin@suse.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, T_SPF_HELO_TEMPERROR=0.01,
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

QWRkIHRoZSBmb2xsb3dpbmcgaXRlbXMgdG8gY3J5cHRvLmgKLSBtb3JlIEdQRyBlcnJvciB0eXBl
cwotIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyIGZvciBBcmdvbjIKLSBLREYgYWxnb3Jp
dGhtIElEcyBmb3IgQXJnb24yCi0gcHJvdG90eXBlcyBvZiAnX2djcnlfa2RmXyonIGZ1bmN0aW9u
cwoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBW
bGFkaW1pciBTZXJiaW5lbmtvPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9j
cnlwdG8uaCB8IDQwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCA0MCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2NyeXB0by5oIGIvaW5jbHVkZS9ncnViL2NyeXB0by5oCmluZGV4IGIwZDdhZGQxZC4uZDMyM2Yw
MGNlIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvY3J5cHRvLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2NyeXB0by5oCkBAIC0zNCw2ICszNCw3IEBAIHR5cGVkZWYgZW51bQogICAgIEdQR19FUlJfQkFE
X01QSSwKICAgICBHUEdfRVJSX0JBRF9TRUNLRVksCiAgICAgR1BHX0VSUl9CQURfU0lHTkFUVVJF
LAorICAgIEdQR19FUlJfQ0FOQ0VMRUQsCiAgICAgR1BHX0VSUl9DSVBIRVJfQUxHTywKICAgICBH
UEdfRVJSX0NPTkZMSUNULAogICAgIEdQR19FUlJfREVDUllQVF9GQUlMRUQsCkBAIC00OCw2ICs0
OSw3IEBAIHR5cGVkZWYgZW51bQogICAgIEdQR19FUlJfSU5WX09QLAogICAgIEdQR19FUlJfSU5W
X1NFWFAsCiAgICAgR1BHX0VSUl9JTlZfVkFMVUUsCisgICAgR1BHX0VSUl9NQUNfQUxHTywKICAg
ICBHUEdfRVJSX01JU1NJTkdfVkFMVUUsCiAgICAgR1BHX0VSUl9OT19FTkNSWVBUSU9OX1NDSEVN
RSwKICAgICBHUEdfRVJSX05PX09CSiwKQEAgLTU5LDcgKzYxLDkgQEAgdHlwZWRlZiBlbnVtCiAg
ICAgR1BHX0VSUl9QVUJLRVlfQUxHTywKICAgICBHUEdfRVJSX1NFTEZURVNUX0ZBSUxFRCwKICAg
ICBHUEdfRVJSX1RPT19TSE9SVCwKKyAgICBHUEdfRVJSX1VOS05PV05fQUxHT1JJVEhNLAogICAg
IEdQR19FUlJfVU5TVVBQT1JURUQsCisgICAgR1BHX0VSUl9VTlNVUFBPUlRFRF9BTEdPUklUSE0s
CiAgICAgR1BHX0VSUl9XRUFLX0tFWSwKICAgICBHUEdfRVJSX1dST05HX0tFWV9VU0FHRSwKICAg
ICBHUEdfRVJSX1dST05HX1BVQktFWV9BTEdPLApAQCAtNTEyLDYgKzUxNiw3IEBAIGV4dGVybiBn
Y3J5X21kX3NwZWNfdCBfZ2NyeV9kaWdlc3Rfc3BlY19zaGExOwogZXh0ZXJuIGdjcnlfbWRfc3Bl
Y190IF9nY3J5X2RpZ2VzdF9zcGVjX3NoYTI1NjsKIGV4dGVybiBnY3J5X21kX3NwZWNfdCBfZ2Ny
eV9kaWdlc3Rfc3BlY19zaGE1MTI7CiBleHRlcm4gZ2NyeV9tZF9zcGVjX3QgX2djcnlfZGlnZXN0
X3NwZWNfY3JjMzI7CitleHRlcm4gZ2NyeV9tZF9zcGVjX3QgX2djcnlfZGlnZXN0X3NwZWNfYmxh
a2UyYl81MTI7CiBleHRlcm4gZ2NyeV9jaXBoZXJfc3BlY190IF9nY3J5X2NpcGhlcl9zcGVjX2Fl
czsKICNkZWZpbmUgR1JVQl9NRF9NRDUgKChjb25zdCBnY3J5X21kX3NwZWNfdCAqKSAmX2djcnlf
ZGlnZXN0X3NwZWNfbWQ1KQogI2RlZmluZSBHUlVCX01EX1NIQTEgKChjb25zdCBnY3J5X21kX3Nw
ZWNfdCAqKSAmX2djcnlfZGlnZXN0X3NwZWNfc2hhMSkKQEAgLTUyMCw2ICs1MjUsNDEgQEAgZXh0
ZXJuIGdjcnlfY2lwaGVyX3NwZWNfdCBfZ2NyeV9jaXBoZXJfc3BlY19hZXM7CiAjZGVmaW5lIEdS
VUJfTURfQ1JDMzIgKChjb25zdCBnY3J5X21kX3NwZWNfdCAqKSAmX2djcnlfZGlnZXN0X3NwZWNf
Y3JjMzIpCiAjZGVmaW5lIEdSVUJfQ0lQSEVSX0FFUyAoKGNvbnN0IGdjcnlfY2lwaGVyX3NwZWNf
dCAqKSAmX2djcnlfY2lwaGVyX3NwZWNfYWVzKQogCisvKiBBbGdvcml0aG0gSURzIGZvciB0aGUg
S0RGcy4gICovCitlbnVtIGdydWJfZ2NyeV9rZGZfYWxnb3MKKyAgeworICAgIEdSVUJfR0NSWV9L
REZfTk9ORSA9IDAsCisgICAgR1JVQl9HQ1JZX0tERl9BUkdPTjIgPSA2NCwKKyAgfTsKKworZW51
bSBncnViX2djcnlfa2RmX3N1YmFsZ29fYXJnb24yCisgIHsKKyAgICBHUlVCX0dDUllfS0RGX0FS
R09OMkQgID0gMCwKKyAgICBHUlVCX0dDUllfS0RGX0FSR09OMkkgID0gMSwKKyAgICBHUlVCX0dD
UllfS0RGX0FSR09OMklEID0gMgorICB9OworCit0eXBlZGVmIHN0cnVjdCBnY3J5X2tkZl9oYW5k
bGUgKmdjcnlfa2RmX2hkX3Q7CitzdHJ1Y3QgZ2NyeV9rZGZfaGFuZGxlOworc3RydWN0IGdjcnlf
a2RmX3RocmVhZF9vcHM7CisKK2dwZ19lcnJfY29kZV90CitfZ2NyeV9rZGZfb3BlbiAoZ2NyeV9r
ZGZfaGRfdCAqaGQsIGludCBhbGdvLCBpbnQgc3ViYWxnbywKKyAgICAgICAgICAgICAgICBjb25z
dCB1bnNpZ25lZCBsb25nICpwYXJhbSwgdW5zaWduZWQgaW50IHBhcmFtbGVuLAorICAgICAgICAg
ICAgICAgIGNvbnN0IHZvaWQgKmlucHV0LCBncnViX3NpemVfdCBpbnB1dGxlbiwKKyAgICAgICAg
ICAgICAgICBjb25zdCB2b2lkICpzYWx0LCBncnViX3NpemVfdCBzYWx0bGVuLAorICAgICAgICAg
ICAgICAgIGNvbnN0IHZvaWQgKmtleSwgZ3J1Yl9zaXplX3Qga2V5bGVuLAorICAgICAgICAgICAg
ICAgIGNvbnN0IHZvaWQgKmFkLCBncnViX3NpemVfdCBhZGxlbik7CisKK2dwZ19lcnJfY29kZV90
CitfZ2NyeV9rZGZfY29tcHV0ZSAoZ2NyeV9rZGZfaGRfdCBoLCBjb25zdCBzdHJ1Y3QgZ2NyeV9r
ZGZfdGhyZWFkX29wcyAqb3BzKTsKKworZ3BnX2Vycl9jb2RlX3QKK19nY3J5X2tkZl9maW5hbCAo
Z2NyeV9rZGZfaGRfdCBoLCBncnViX3NpemVfdCByZXN1bHRsZW4sIHZvaWQgKnJlc3VsdCk7CisK
K3ZvaWQKK19nY3J5X2tkZl9jbG9zZSAoZ2NyeV9rZGZfaGRfdCBoKTsKKwogLyogSW1wbGVtZW50
IFBLQ1MjNSBQQktERjIgYXMgcGVyIFJGQyAyODk4LiAgVGhlIFBSRiB0byB1c2UgaXMgSE1BQyB2
YXJpYW50CiAgICBvZiBkaWdlc3Qgc3VwcGxpZWQgYnkgTUQuICBJbnB1dHMgYXJlIHRoZSBwYXNz
d29yZCBQIG9mIGxlbmd0aCBQTEVOLAogICAgdGhlIHNhbHQgUyBvZiBsZW5ndGggU0xFTiwgdGhl
IGl0ZXJhdGlvbiBjb3VudGVyIEMgKD4gMCksIGFuZCB0aGUKLS0gCjIuNDMuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
