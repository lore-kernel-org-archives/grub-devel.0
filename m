Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A770C021B8
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 07:52:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toHdY-0002wq-1a; Sat, 01 Mar 2025 02:51:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHd3-0002sa-Kr
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:22 -0500
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHd2-00074z-32
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:21 -0500
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-4720a115d15so34901681cf.1
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 23:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740815478;
 x=1741420278; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UsSXA0qd5hJBuadDa6ix1VL9CNMcFZdJvd6peZlLJgQ=;
 b=aN/CSAuuD4HpPbwTitp2YvOkt5WlclYZn6umBpHB3Tpr8BES3luEsxVVdYJsrzgNQT
 ys6846+T9A8O5ijKuPz22BgqYPEi0iMEL0DyJCcwht0PDjL0aXwZIrKBQSCa0uTBSFef
 pPqwXtkvR/nvkw0rPmDWaBvn/U/63UcdYs0GSSYGNiWpuovypvGAGL0e4tf4grv/85Nf
 RgZjPLkn+mafhXsTXVT1WGbzxec+j2IVAQsB4rtDFAgxT8ixH35u9D5fhQOnETp5Uofp
 8p7TvmCGcBqj5Kkn53cttQdQnWcvRKDJtX5V9P81S5NRTdhQbFucEmC2Al500hb86o8h
 xRXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740815478; x=1741420278;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UsSXA0qd5hJBuadDa6ix1VL9CNMcFZdJvd6peZlLJgQ=;
 b=uBPmSAa75A+0OulV0kuuWnFxUF3ACYANnpQnpP8nUt36VNiTrLMB4qCWZvziCpdqwX
 3NxYVtAm0XHsXLZZwYccn3TVYKvcG3lYA62IxdaEl8AgkaxzYxiXH35CSe+o+8H/7tBl
 Ly4PzkBWKdfimeC9PfXWm5tLsC9oSRPvKYsS3m+DpWt3obyBMnXbI97CAFUZZ63azByU
 zqDOaS7GsZei2+6hWCMcnkw06f4OuSoONfHBzjUyLXDHEHDg9LuFnC42+jMYKOpAd/WU
 YTp7pnwYaEkCCql62OA9SY9EO+3FYgrToatX/ctgFrXDS2uPmz9OLJZvLFhyGB/11tqu
 yYAg==
X-Gm-Message-State: AOJu0YwIiOQlxEOUb5Kw2Yb6aLSZTWK9g0SBQF3qo7r4caay3xuie/2l
 y1QnjfLT2IgMU83uVwWhL2xpbQw9RObDfYyU8rIU36wcbdqoYHCHb9aOmXUdb0Axcd8PoYFVy8Q
 =
X-Gm-Gg: ASbGncv3XDudHrl026nSf5N4+3v10Aq3z57MjhZDatSaYf3Tx/4Bnp4/d45+qUYVaFs
 nYjWOhXDIriTNQKprp76kqMDZSOoi5E0nEFC3i8tqkUEJETsRS+w6uNZols5Y62gB05ob07JASe
 aFAM3whg7kHpFKQtEMfMskzcqsWlvBULKWC/e1Ju+/cf1w6oiVvX3EIV+elFCaWSMo9sNrlnEu0
 z3x9WzICY3zmhNkbnDW+m7iiIc6h27yuBWZrUQUKyRuzjFmKZFg6NCGmcztjVAxknaD3vCHOgMT
 G4hdGaFfr8WZbbdCeUv8hzGNTKoPtoOXtYLrW3Z2BFMy5Tmpox9JhCFjYCv0DOZetw==
X-Google-Smtp-Source: AGHT+IGUi77mTm8CdY81mWFGOvdPmawdPK8DQnO/c5LxrZHYSZpX5n/FpmS8VQ5iupKPGjGPBnGoMA==
X-Received: by 2002:a05:622a:1651:b0:471:f6c4:d692 with SMTP id
 d75a77b69052e-473d8fb26bbmr161844931cf.5.1740815478345; 
 Fri, 28 Feb 2025 23:51:18 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-47472409a9fsm33666181cf.56.2025.02.28.23.51.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 23:51:17 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 5/6] commands/ls: Print full paths for file args
Date: Sat,  1 Mar 2025 01:50:23 -0600
Message-Id: <3637f8bd2c1f09a60118ace27c97cabf90d743b1.1740814921.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740814921.git.development@efficientek.com>
References: <cover.1740814921.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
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

Rm9yIGFyZ3VtZW50cyB0aGF0IGFyZSBwYXRocyB0byBmaWxlcywgcHJpbnQgdGhlIGZ1bGwgcGF0
aCBvZiB0aGUgZmlsZS4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVu
dEBlZmZpY2llbnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgfCA4ICsrKysr
LS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xz
LmMKaW5kZXggODg2NDQxNTc1Y2FjLi44ZjY0NDBlODQ1ZmQgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCkBAIC05OCw2ICs5
OCw3IEBAIHN0YXRpYyBpbnQKIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25z
dCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAJCSAgdm9pZCAqZGF0YSkKIHsKKyAg
Y2hhciAqcGF0aG5hbWUgPSBOVUxMOwogICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCAq
Y3R4ID0gZGF0YTsKIAogICBpZiAoKCEgY3R4LT5hbGwpICYmIChmaWxlbmFtZVswXSA9PSAnLicp
KQpAQCAtMTE3LDcgKzExOCw2IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBj
b25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAgIGlmICghIGluZm8tPmRpcikK
ICAgICB7CiAgICAgICBncnViX2ZpbGVfdCBmaWxlOwotICAgICAgY2hhciAqcGF0aG5hbWU7CiAK
ICAgICAgIGlmIChjdHgtPmRpcm5hbWVbZ3J1Yl9zdHJsZW4gKGN0eC0+ZGlybmFtZSkgLSAxXSA9
PSAnLycpCiAJcGF0aG5hbWUgPSBncnViX3hhc3ByaW50ZiAoIiVzJXMiLCBjdHgtPmRpcm5hbWUs
IGZpbGVuYW1lKTsKQEAgLTE0Myw3ICsxNDMsNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpm
aWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogICAgICAgZWxz
ZQogCWdydWJfeHB1dHMgKCI/Pz8/Pz8/Pz8/Pz8iKTsKIAotICAgICAgZ3J1Yl9mcmVlIChwYXRo
bmFtZSk7CiAgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKICAgICB9CiAgIGVsc2UK
QEAgLTE2NSw3ICsxNjQsMTAgQEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNv
bnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKIAkJICAgICBkYXRldGltZS5kYXks
IGRhdGV0aW1lLmhvdXIsCiAJCSAgICAgZGF0ZXRpbWUubWludXRlLCBkYXRldGltZS5zZWNvbmQp
OwogICAgIH0KLSAgZ3J1Yl9wcmludGYgKCIlcyVzXG4iLCBmaWxlbmFtZSwgaW5mby0+ZGlyID8g
Ii8iIDogIiIpOworICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIChwYXRobmFtZSAhPSBOVUxMKSA/
IHBhdGhuYW1lIDogZmlsZW5hbWUsCisJCQkgaW5mby0+ZGlyID8gIi8iIDogIiIpOworCisgIGdy
dWJfZnJlZSAocGF0aG5hbWUpOwogCiAgIHJldHVybiAwOwogfQotLSAKMi4zNC4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
