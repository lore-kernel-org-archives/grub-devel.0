Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 772FDE77197
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 08:59:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTzzl-0004AF-27; Sat, 04 Jan 2025 03:58:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzj-00049s-La
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:55 -0500
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzi-0000Cr-61
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:55 -0500
Received: by mail-qt1-x82e.google.com with SMTP id
 d75a77b69052e-467b955e288so125843531cf.1
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 00:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735981133;
 x=1736585933; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7LzR0PWHQ5FQm2kt/MJdirb4AxRCn8LUrrBlw2i4a1I=;
 b=QQV7oWScxRuSvzdZ2dPK8p6n+j/+HCjqaugWc+QwtUR2NovnvEr+fkI0Pym26zD8s5
 PXCLLDjfwcJQJY/M1lYHu+1RU8fsN8MuH7SwyQOSPMcV5E6v3RHQtLzh1KZjukNCr6v9
 SzyBhmLa0Zas1U55nB9y1RWHxGR0Ms+3yAI4Hm4tXdc9eTMPUeFjjkDJGpeiKUTIO4Qk
 GP3LI5I4+fMbIj2TZNV1pgfelJUMaT5oYMpItOP9TP6RhEPTc+iIYUa8KAvTla4iei/Q
 PCMM0avb69EjUnTacUjhFGhnxz/scPapJLg2QWv+4k6/96Z8KtAmrmnb15AICS4sBT49
 82OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735981133; x=1736585933;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7LzR0PWHQ5FQm2kt/MJdirb4AxRCn8LUrrBlw2i4a1I=;
 b=S1Bg1eX4/txrRAhZqrMU92rFjbXNuBAZLPYEBU2Rub2u+JJpIQWMgx79LFLTedg28D
 NTZoOn6OIzySAGfHIc8BUHelOATViRLvJwbJoK0vK/Lb0SSIKS6ekTedtH0ba5ZYf/jO
 lLM34EKAZiL46z3Kk8+1EtYNFp9M2tBdu+EhqrsEz4swzvAHS8DW0TDRfuh3X1fa/wh2
 BWum87OuFjQGv+9jJr6shueN94QYlhJ+DMgz/MaGXKjVQR1CADRmS9bjEoGHKtHbrb0V
 v6FxrBYQiFUGflR5F6AKZ1MtsswoBEIdnI5OlcsntqxnAFlOsvMU+tuUHUxvCNTJ0spk
 WHXw==
X-Gm-Message-State: AOJu0YwEzgQrt5HSOD7NyFla4EoOB5Jcou3GEOD87bqF9SHYRAOEaFpH
 8dcyDk4U4uNOwcLHwFGVv4QimVtnhHWoqvhe4c9OaWMTSUcGp1SVs4oHmLl0LEfob465kf/XgXk
 =
X-Gm-Gg: ASbGncu4o6iCayCmUl6LQNPdnyLKW4GYKBvHG/VkoHsvL4XwDFH4VIkkHl0yYOQGaFq
 fTfKAGXDyZ/ETx/kklrzORu0OEIrImy2SayeBFGh8UXEYaeYaDDO2kzdicxqW9ak3RkPwq67tEB
 ch/SLfGko1DjYK603tjCAJpvNjt9+G/izVrD/CxSb+Jiv4BfctRIv+Z3jku8kv7Sp+b46Qf5rPf
 7opuG40UzH9sf8q/Ds/O9GzvE90zqMKCey7csLP+Y7JVSOtaeXsaW4agl5nAztAUU5t1Inz9lmS
 fA==
X-Google-Smtp-Source: AGHT+IFq7IiDQT+Rw3bGFQzsAQocomiOje6pjZVy2Hgug+0Rj9p1iXm2/LSzQ+B/72r6jsNzzakgJQ==
X-Received: by 2002:ac8:59c5:0:b0:467:70ce:75f5 with SMTP id
 d75a77b69052e-46a4a9708f3mr760508581cf.37.1735981132931; 
 Sat, 04 Jan 2025 00:58:52 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-46a3e67e461sm153184371cf.24.2025.01.04.00.58.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Jan 2025 00:58:51 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 3/6] commands/ls: Show modification time for file paths
Date: Sat,  4 Jan 2025 02:58:25 -0600
Message-Id: <fa7adbeee4e0c53f3df953e40f3bc20b47b683ba.1735980571.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1735980571.git.development@efficientek.com>
References: <cover.1735980571.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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

VGhlIG1vZGlmaWNhdGlvbiB0aW1lIGZvciBwYXRocyB0byBmaWxlcyB3YXMgbm90IGJlaW5nIHBy
aW50ZWQgYmVjYXVzZQp0aGUgZ3J1Yl9kaXJob29rX2luZm8sIHdoaWNoIGNvbnRhaW5zIHRoZSBt
dGltZSwgd2FzIGluaXRpYWxpemVkIHRvIE5VTEwuCkluc3RlYWQgb2YgY2FsbGluZyBwcmludF9m
aWxlKCkgZGlyZWN0bHksIHVzZSBmcy0+ZnNfZGlyKCkgdG8gY2FsbApwcmludF9maWxlKCkgd2l0
aCBhIHByb3Blcmx5IGZpbGxlZCBpbiBncnViX2Rpcmhvb2tfaW5mby4gVGhpcyBoYXMgdGhlCmFk
ZGVkIGJlbmVmaXQgb2YgcmVkdWNpbmcgY29kZSBjb21wbGV4aXR5LgoKU2lnbmVkLW9mZi1ieTog
R2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNv
cmUvY29tbWFuZHMvbHMuYyB8IDMwICsrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKaW5k
ZXggNDNlZTZhY2EwODVhLi5iMGYxMzljZjEzM2EgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21t
YW5kcy9scy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCkBAIC04Nyw2ICs4Nyw3IEBA
IGdydWJfbHNfbGlzdF9kZXZpY2VzIChpbnQgbG9uZ2xpc3QpCiBzdHJ1Y3QgZ3J1Yl9sc19saXN0
X2ZpbGVzX2N0eAogewogICBjaGFyICpkaXJuYW1lOworICBjaGFyICpmaWxlbmFtZTsKICAgaW50
IGFsbDsKICAgaW50IGh1bWFuOwogICBpbnQgbG9uZ2xpc3Q7CkBAIC0xMDIsNiArMTAzLDkgQEAg
cHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhv
b2tfaW5mbyAqaW5mbywKICAgaWYgKCghIGN0eC0+YWxsKSAmJiAoZmlsZW5hbWVbMF0gPT0gJy4n
KSkKICAgICByZXR1cm4gMDsKIAorICBpZiAoY3R4LT5maWxlbmFtZSAhPSBOVUxMKSAmJiAoZ3J1
Yl9zdHJjbXAgKGZpbGVuYW1lLCBjdHgtPmZpbGVuYW1lKSAhPSAwKQorICAgIHJldHVybiAwOwor
CiAgIGlmICghIGN0eC0+bG9uZ2xpc3QpCiAgICAgewogICAgICAgZ3J1Yl9wcmludGYgKCIlcyVz
ICIsIGZpbGVuYW1lLCBpbmZvLT5kaXIgPyAiLyIgOiAiIik7CkBAIC0yMTAsNiArMjE0LDcgQEAg
Z3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGws
IGludCBodW1hbikKICAgICB7CiAgICAgICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCBj
dHggPSB7CiAJLmRpcm5hbWUgPSBkaXJuYW1lLAorCS5maWxlbmFtZSA9IE5VTEwsCiAJLmFsbCA9
IGFsbCwKIAkuaHVtYW4gPSBodW1hbiwKIAkubG9uZ2xpc3QgPSBsb25nbGlzdApAQCAtMjIwLDI2
ICsyMjUsMTkgQEAgZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xp
c3QsIGludCBhbGwsIGludCBodW1hbikKICAgICAgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJS
X0JBRF9GSUxFX1RZUEUKIAkgICYmIHBhdGhbZ3J1Yl9zdHJsZW4gKHBhdGgpIC0gMV0gIT0gJy8n
KQogCXsKLQkgIC8qIFBBVEggbWlnaHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLwotCSAgY2hhciAq
cDsKLQkgIGdydWJfZmlsZV90IGZpbGU7Ci0JICBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gaW5m
bzsKLQkgIGdydWJfZXJybm8gPSAwOwotCi0JICBmaWxlID0gZ3J1Yl9maWxlX29wZW4gKGRpcm5h
bWUsIEdSVUJfRklMRV9UWVBFX0dFVF9TSVpFCi0JCQkJIHwgR1JVQl9GSUxFX1RZUEVfTk9fREVD
T01QUkVTUyk7Ci0JICBpZiAoISBmaWxlKQotCSAgICBnb3RvIGZhaWw7CisJICAvKgorCSAgICog
UmVzZXQgZXJybm8gYXMgaXQgaXMgY3VycmVudGx5IHNldCwgYnV0IHdpbGwgY2F1c2Ugc3Vic2Vx
dWVudCBjb2RlCisJICAgKiB0byB0aGluayB0aGVyZSBpcyBhbiBlcnJvci4KKwkgICAqLworCSAg
Z3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAKLQkgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7
Ci0KLQkgIHAgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcvJykgKyAxOwotCSAgY3R4LmRpcm5h
bWUgPSBncnViX3N0cm5kdXAgKGRpcm5hbWUsIHAgLSBkaXJuYW1lKTsKKwkgIC8qIFBBVEggbWln
aHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLworCSAgY3R4LmZpbGVuYW1lID0gZ3J1Yl9zdHJyY2hy
IChkaXJuYW1lLCAnLycpICsgMTsKKwkgIGN0eC5kaXJuYW1lID0gZ3J1Yl9zdHJuZHVwIChkaXJu
YW1lLCBjdHguZmlsZW5hbWUgLSBkaXJuYW1lKTsKIAkgIGlmIChjdHguZGlybmFtZSA9PSBOVUxM
KQogCSAgICBnb3RvIGZhaWw7CiAKLQkgIGdydWJfbWVtc2V0ICgmaW5mbywgMCwgc2l6ZW9mIChp
bmZvKSk7Ci0JICBwcmludF9maWxlIChwLCAmaW5mbywgJmN0eCk7CisJICAoZnMtPmZzX2Rpcikg
KGRldiwgY3R4LmRpcm5hbWUgKyAocGF0aCAtIGRpcm5hbWUpLCBwcmludF9maWxlLCAmY3R4KTsK
IAogCSAgZ3J1Yl9mcmVlIChjdHguZGlybmFtZSk7CiAJfQotLSAKMi4zNC4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
