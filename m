Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 325CCC19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 05:17:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tobgf-0001PN-LW; Sun, 02 Mar 2025 00:16:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgY-0001Mk-Lh
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:23 -0500
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgW-000221-Ul
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:18 -0500
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-7c0ade6036aso429058485a.0
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 21:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740892573;
 x=1741497373; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ERKoM4u4zNCt5SwLlcfZl/L2OQyI8vUcho5NvHemLG4=;
 b=Pma6I95ky1Wr6YKihd0ZBZ/Zd2ldYBq8zEckoRiujooqQgasY7rg5lflTNBXHo8O2S
 ztR2omrQd6kMXotWUYILEXlINO+TV9FZNzvSnxt3WXV+MHT3VJdMax+3tUZHn1MwFBhb
 q54OPAUxNXLbxgNKIx5z/Rc0WEbD9t9Umm1nQw2WihUSxBGuqwwN+ygdQZSZpKW0H49h
 rO6j70TC9VPhf3ZhtpWwrYYwufY1wuSKGNDojLvzEe1zkJvQB/ek5rtDhe9Ox+MknCet
 M9vLjUSojRMU3ytQAif+BNDKAbTvCt60F6T6OY5RG0fIvVOPBU5Rdph3AL6E32VmRGwr
 Im2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740892573; x=1741497373;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ERKoM4u4zNCt5SwLlcfZl/L2OQyI8vUcho5NvHemLG4=;
 b=ehdjEb95k9q23X5AZU7ght4Nuo4MCkH979YBUqQGIhbjtts/GUH9GmBtM1nrV5kTJK
 E82XW3OqFLfH/oZZffyurwVpbwwRSlPo47wrJpkMzRbP3M1uCxxM7XTg2FAEwxAtXKYb
 gH1rV1NZXB9ysCRUOnd+OPPykZ4bp6dqrVE2GXtUpuqDMESg2+HsFLplGwVaM4cgw8HQ
 yOssqTuyURhgGNdqwiScexgqAsgqFCFTYM3j7QCfdNcjodT4yf9H2gbw7APqcsv5WdK2
 0JEWdCSI8XpWOlJ8gN2V2+9nqNzLULneShg24hw/+46q9/g4V5l0Wye29HSSB8tlJ/NY
 msJg==
X-Gm-Message-State: AOJu0YxQbXzboDFhV5O7onLGMHzjTSz/3uwFLvVtnRTZ9X2u78o80N2C
 /ChZaR5ejAZ5u7bN9y+FHzMsxuTDrlz298hMWmDxCzV/SAs/bmxPL+8RScUMHiWDFkOWIUo6LSU
 =
X-Gm-Gg: ASbGncu8vqg1puVbEwJsXNyAUxoYWi3YBjB/uOKxlQoJzDkUyZixnprJD9m2woysJDe
 wRMjiBteUr3d6wGPVLljwNonFPyRyymxLnVW/HrFNyqnUQU7gkaSkg1HAsZueyCeCmWHqXDhrPQ
 L++YLWe8/WSOow3qltL8x1J6r1xjJP4ztHTA0LVjnpkghGhLSuMZMcZghZuVYZ9nZx8fmPSbd+f
 UFi3vG7Dz4qVd2utgKqn2vsH5dgCFYemRd9RrcALbyCw3CCJB7czEJ5vcIii6nXspgkDJhbCO3w
 qhgnVhFfgGErQ8OoWbHdECBrZtCQL+7PamDWCqgDrvNBkXGlpgACrxzRlVRzvMfWOQ==
X-Google-Smtp-Source: AGHT+IFIvZd161LBlUOM/mc2TdyeMZLDZzMrYZ1HjTaenD1cx4Z6uXc2B8oKNrH/itBHMNZ9O7mEcA==
X-Received: by 2002:a05:620a:3951:b0:7b6:67e1:b4ff with SMTP id
 af79cd13be357-7c39bd8ebf4mr1436683685a.28.1740892572870; 
 Sat, 01 Mar 2025 21:16:12 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c395c5376bsm405813085a.37.2025.03.01.21.16.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 21:16:11 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 6/6] commands/ls: Add directory header for dir args
Date: Sat,  1 Mar 2025 23:15:37 -0600
Message-Id: <ec9120ac52b0b4e1c8b565442f5483232ae6c289.1740892196.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740892196.git.development@efficientek.com>
References: <cover.1740892196.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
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

TGlrZSB0aGUgR05VIGxzLCBmaXJzdCBwcmludCBhIGxpbmUgd2l0aCB0aGUgZGlyZWN0b3J5IHBh
dGggYmVmb3JlIHByaW50aW5nCmZpbGVzIGluIHRoZSBkaXJlY3RvcnksIHdoaWNoIHdpbGwgbm90
IGhhdmUgYSBkaXJlY3RvcnkgY29tcG9uZW50LCBidXQgb25seQppZiB0aGVyZSBpcyBtb3JlIHRo
YW4gb25lIGFyZ3VtZW50LgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDE3ICsr
KysrKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNCBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCmluZGV4IDA5ZGUyM2JiMGIzYS4uMzQxNmVjOTdjODcxIDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMu
YwpAQCAtOTEsNiArOTEsNyBAQCBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eAogICBpbnQg
YWxsOwogICBpbnQgaHVtYW47CiAgIGludCBsb25nbGlzdDsKKyAgaW50IHByaW50X2RpcmhkcjsK
IH07CiAKIC8qIEhlbHBlciBmb3IgZ3J1Yl9sc19saXN0X2ZpbGVzLiAgKi8KQEAgLTEwNyw2ICsx
MDgsMTIgQEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBn
cnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKICAgaWYgKChjdHgtPmZpbGVuYW1lICE9IE5VTEwpICYm
IChncnViX3N0cmNtcCAoZmlsZW5hbWUsIGN0eC0+ZmlsZW5hbWUpICE9IDApKQogICAgIHJldHVy
biAwOwogCisgIGlmIChjdHgtPnByaW50X2RpcmhkcikKKyAgICB7CisgICAgICBncnViX3ByaW50
ZiAoIiVzOlxuIiwgY3R4LT5kaXJuYW1lKTsKKyAgICAgIGN0eC0+cHJpbnRfZGlyaGRyID0gMDsK
KyAgICB9CisKICAgaWYgKCEgY3R4LT5sb25nbGlzdCkKICAgICB7CiAgICAgICBpZiAoY3R4LT5m
aWxlbmFtZSAhPSBOVUxMKQpAQCAtMTc5LDcgKzE4Niw3IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNo
YXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiB9CiAK
IHN0YXRpYyBncnViX2Vycl90Ci1ncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGlu
dCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQorZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFy
ICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBodW1hbiwgaW50IGRpcmhkcikK
IHsKICAgY2hhciAqZGV2aWNlX25hbWU7CiAgIGdydWJfZnNfdCBmczsKQEAgLTIyNyw3ICsyMzQs
OCBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50
IGFsbCwgaW50IGh1bWFuKQogCS5maWxlbmFtZSA9IE5VTEwsCiAJLmFsbCA9IGFsbCwKIAkuaHVt
YW4gPSBodW1hbiwKLQkubG9uZ2xpc3QgPSBsb25nbGlzdAorCS5sb25nbGlzdCA9IGxvbmdsaXN0
LAorCS5wcmludF9kaXJoZHIgPSBkaXJoZHIKICAgICAgIH07CiAKICAgICAgIChmcy0+ZnNfZGly
KSAoZGV2LCBwYXRoLCBwcmludF9maWxlLCAmY3R4KTsKQEAgLTI0Miw2ICsyNTAsNyBAQCBncnVi
X2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50
IGh1bWFuKQogCSAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAKIAkgIC8qIFBBVEggbWln
aHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLworCSAgY3R4LnByaW50X2RpcmhkciA9IDA7CiAJICBj
dHguZmlsZW5hbWUgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcvJyk7CiAJICBpZiAoY3R4LmZp
bGVuYW1lID09IE5VTEwpCiAJICAgIGdvdG8gZmFpbDsKQEAgLTI4MSw4ICsyOTAsOCBAQCBncnVi
X2NtZF9scyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJn
cykKICAgICBncnViX2xzX2xpc3RfZGV2aWNlcyAoc3RhdGVbMF0uc2V0KTsKICAgZWxzZQogICAg
IGZvciAoaSA9IDA7IGkgPCBhcmdjOyBpKyspCi0gICAgICBncnViX2xzX2xpc3RfZmlsZXMgKGFy
Z3NbaV0sIHN0YXRlWzBdLnNldCwgc3RhdGVbMl0uc2V0LAotCQkJICBzdGF0ZVsxXS5zZXQpOwor
ICAgICAgZ3J1Yl9sc19saXN0X2ZpbGVzIChhcmdzW2ldLCBzdGF0ZVswXS5zZXQsIHN0YXRlWzJd
LnNldCwgc3RhdGVbMV0uc2V0LAorCQkJICBhcmdjID4gMSk7CiAKICAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7CiB9Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
