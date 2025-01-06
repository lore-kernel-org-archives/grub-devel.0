Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E3D0E77198
	for <grub-devel@archiver.kernel.org>; Mon,  6 Jan 2025 07:07:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUhBs-0001Uz-RP; Mon, 06 Jan 2025 02:06:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBr-0001Ul-3P
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:19 -0500
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBp-0001Yh-HA
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:18 -0500
Received: by mail-qt1-x833.google.com with SMTP id
 d75a77b69052e-467a1d43821so132054171cf.1
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 23:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736147176;
 x=1736751976; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ei5yzAdAPhXI+p6wGB+Pt8mCZTKpMZYdm/IJPso7y2k=;
 b=WJL4YBD87OKvbGdBI/0+D1nLGjwy1Dwu0JvwDNt5+kb7hutH7Fy2dKaswIqZRON2BZ
 ofu6xbVX6y0zA64g21djDZjGJCsU+xIf7Kswac6aANmBPfDj5G5dNGX8RLctIuDB8/l3
 R0hD9l2FKy2VFyaSbwpV2dB0x5AwRJqBoC2jSLbtZI737RbeY4iLWZ1wWUTDFKSYrqak
 dHR+LNiTrl1zNHnEN+zfpvnhdjqxF5M65PVHKMR6kz0+pHyd6Y+0vA23M/hUvO/vn2Eg
 JFE3fV/7NL+1Nsf471GvpOHGHfxAmaMgBKwvYGfo9FcmEqCxFsiy2CAaL6VqXcLDpea2
 ZWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736147176; x=1736751976;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ei5yzAdAPhXI+p6wGB+Pt8mCZTKpMZYdm/IJPso7y2k=;
 b=nfAwjSJCvd30PQ4y2TVibs7TjyuNbZTq+tQt1lr8uhUSAYmSXphpexr8RLyaMviKpN
 Kq+Dt7fFnaadFcJ5JYfVFwJKD2sRfU+1zIoAKaBHCvgVO/GBVU2EQCFEwFduIGrqs4El
 dfa/nq17+FVgweF66Kst2jRzEeBJHGddrGbdmVGHH/UktVJ08NCkmhOicfR39elFgprv
 UKSAJpzEi3UmccludAB1pfN5+pxS8ee1oaXvm7f0shtl7eDMEEBoi1OEzPccqiGlEhHv
 fqdY7T9HiQQ59Bs9KI7QXXv9QkaseuuYoveRihTyqT7jwznHXvA9ptN+lU2Nt67rXaEU
 +DLg==
X-Gm-Message-State: AOJu0YzGana0nG5jgQwy+DwgCwsVPe3NMm5nPUBwd8eTdy6+rjAsu8WR
 7IlZWFN7G2eMe8AZTV1ox0VcFFn6rLp+a6vxesW968CZ+R+SXf0JUGBK+gqhZkx6DNnqTo+cLXU
 =
X-Gm-Gg: ASbGncvREgvuKJLau3N0PFipXD6Ijif3EvOkObnUIGH/a+T7EuCexjCDLhm/UgmIh7X
 +cjdp2r9CFXQ97SX1YqiBFwL4UoFMv82LJ70bcLIr3PbA89GBYOPyeFfmCHvpHtdz8ewKX3n4va
 jvy0eAZ49nQn4GjvX6UrT99w3Th+mFz3vgbiBhOh2EpgsdMHSV8YOvVFDKyNz6YlwcQXm8ESA1a
 B1b4ylSX0yXgE7Abaxn7m1zjAbxNL7WiVhlWKvIA1qtBdLfkB0H9Rb5Y2Da6VtuJNdUqjb0aRIa
 NA==
X-Google-Smtp-Source: AGHT+IEmdMbUKZY5pVKEeZzArJDpmRHlmNXqfseT7T4Wf1RJD0dniskkJFfz8Ur8qUiOm2AUc20VgA==
X-Received: by 2002:a05:622a:1a23:b0:467:61c1:df38 with SMTP id
 d75a77b69052e-46a4b1135fcmr1067441571cf.12.1736147175923; 
 Sun, 05 Jan 2025 23:06:15 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd180ea960sm167856976d6.12.2025.01.05.23.06.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 23:06:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 5/6] commands/ls: Print full paths for file args
Date: Mon,  6 Jan 2025 01:02:43 -0600
Message-Id: <39adcb21e32007a4fe61f469c5ca1cef4d025b13.1736132547.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1736132547.git.development@efficientek.com>
References: <cover.1736132547.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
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
LmMKaW5kZXggZTMzYzE2MTU4ZDYzLi4zODRkM2UzY2VkZTggMTAwNjQ0Ci0tLSBhL2dydWItY29y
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
Ii8iIDogIiIpOworICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIChjdHgtPmZpbGVuYW1lKSA/IHBh
dGhuYW1lIDogZmlsZW5hbWUsCisJCQkgaW5mby0+ZGlyID8gIi8iIDogIiIpOworCisgIGdydWJf
ZnJlZSAocGF0aG5hbWUpOwogCiAgIHJldHVybiAwOwogfQotLSAKMi4zNC4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
