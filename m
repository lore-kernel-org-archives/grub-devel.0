Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6CFFE77198
	for <grub-devel@archiver.kernel.org>; Mon,  6 Jan 2025 07:06:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUhBo-0001TV-4i; Mon, 06 Jan 2025 02:06:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBl-0001TD-8b
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:13 -0500
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBj-0001YA-Ir
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:13 -0500
Received: by mail-qt1-x834.google.com with SMTP id
 d75a77b69052e-46b1d40ac6bso14962931cf.0
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 23:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736147170;
 x=1736751970; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RdsoPQSoXh/UcF8zW90odZcXkxaJXOFrwl24ezy5tj8=;
 b=lOU7NBSz6KiatD/4+6vfH55l1GtXw9B/BNXSYRKl1hxD4CMb0T5l7494BZDvSVLNfq
 n8VWMr0QQ0c7Y7j3EBuTqLoMjfQ728OJGvn+kBE64GtOcVFtpH7eDwYbrhV2GyS0JU6H
 OtklZriyQfC/3zg3DhbFcnYieTTlI15Uf6CTHT/Bfp//rONzMjCGRWstQC1PeL09p66O
 AOuWBNi3ikrWa2G8srF7vL3TO5EB8r0Gzs/6uG2AyVZt5y5kJnK7l8JdqDYMb2C35bEe
 Ptmc4zXOOivt7It6y9trUH6knjfbX1+aT8jBeODlcuYsYvc4216PGfp/nQTFI+VfDTkq
 xkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736147170; x=1736751970;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RdsoPQSoXh/UcF8zW90odZcXkxaJXOFrwl24ezy5tj8=;
 b=PQLD4e5P4qBiF4BK6DZEocfLIr/EtQZwf49rCWoYRq/lIKXuFnZ7CWXU3rc75+L/7n
 jSZ3F6AHCnDa2pFgG9Mre4q6Lrl3qQvcsIV9LS6uEtEAxK8DvASkE3wi23GvIOdFbv35
 kVinlYDu/824/ztdEMVodbhXMPIXJB5UgEvkGKTiPCJObSsN8qBtMipeDdTAY56m/AU3
 uVGLUh+tg249rV56fMUaitb3U5CuTkR17waPosZiI6+UPR0NRXSxYGLDT5eINrVcC3zS
 RgsYnFHUiD930aUSIaqqo89wTjfN/g0vh1/8BIrdjdqW5dimxpuDTUhGH6EH/PssfTe5
 pwzQ==
X-Gm-Message-State: AOJu0YxspbGIj+NQmIfT9d8mwNpFiBjtrp4wWOAfIIiZxXzuUCfwKPl8
 tFmftNyTfkArhkC3R59iA0MzfKQkeuAuTGQ6r0DQsRaqWQj1vJs7/qtc6dPfJTFJWmGoRNvBcPE
 =
X-Gm-Gg: ASbGncuTjlQSuNzsmRZy1UxaHukcNB+u+RNjyLBs+VBspuX/dzE49ZToZ4N+NTxNl58
 Y4/Qms/5YvaKtEaYR7njuE6HMhOWvWibPdjm6xVdLakT/Hhodt9xsOv/lMBMYBN212hLyiqySHW
 L8MwhFuId+Bs9hGEAQLxgH1cmFT54UneBSnglPY6BCoLFP0b9m6t1zKTOr6U5pC1lsx5/3HiTsW
 JEWJA2Nfp00gVQAXKmLRF77dAgSzF1fBsq2C8M/Zte8/pFy49zyokUPCb62rLyQ/CwEZBoWMpy4
 Ow==
X-Google-Smtp-Source: AGHT+IGs0pPRW++sGEB0jlqAZNXJdxGm/G0jRHFH67V+OzBq/lqqjDBeBU8+wSlNve+E/eqUSl4OOw==
X-Received: by 2002:a05:622a:50:b0:467:6703:d469 with SMTP id
 d75a77b69052e-46a4b0d7b82mr1022752501cf.2.1736147170375; 
 Sun, 05 Jan 2025 23:06:10 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd180ea960sm167856976d6.12.2025.01.05.23.06.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 23:06:09 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 3/6] commands/ls: Show modification time for file paths
Date: Mon,  6 Jan 2025 01:02:41 -0600
Message-Id: <889e1e05a35562f75a96ed2bc74d32ec3748bd31.1736132547.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1736132547.git.development@efficientek.com>
References: <cover.1736132547.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::834;
 envelope-from=development@efficientek.com; helo=mail-qt1-x834.google.com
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
ZXggNDNlZTZhY2EwODVhLi5lZDI5NmE1MzY1NTQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21t
YW5kcy9scy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCkBAIC04Nyw2ICs4Nyw3IEBA
IGdydWJfbHNfbGlzdF9kZXZpY2VzIChpbnQgbG9uZ2xpc3QpCiBzdHJ1Y3QgZ3J1Yl9sc19saXN0
X2ZpbGVzX2N0eAogewogICBjaGFyICpkaXJuYW1lOworICBjaGFyICpmaWxlbmFtZTsKICAgaW50
IGFsbDsKICAgaW50IGh1bWFuOwogICBpbnQgbG9uZ2xpc3Q7CkBAIC0xMDIsNiArMTAzLDkgQEAg
cHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhv
b2tfaW5mbyAqaW5mbywKICAgaWYgKCghIGN0eC0+YWxsKSAmJiAoZmlsZW5hbWVbMF0gPT0gJy4n
KSkKICAgICByZXR1cm4gMDsKIAorICBpZiAoKGN0eC0+ZmlsZW5hbWUgIT0gTlVMTCkgJiYgKGdy
dWJfc3RyY21wIChmaWxlbmFtZSwgY3R4LT5maWxlbmFtZSkgIT0gMCkpCisgICAgcmV0dXJuIDA7
CisKICAgaWYgKCEgY3R4LT5sb25nbGlzdCkKICAgICB7CiAgICAgICBncnViX3ByaW50ZiAoIiVz
JXMgIiwgZmlsZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKQEAgLTIxMCw2ICsyMTQsNyBA
QCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFs
bCwgaW50IGh1bWFuKQogICAgIHsKICAgICAgIHN0cnVjdCBncnViX2xzX2xpc3RfZmlsZXNfY3R4
IGN0eCA9IHsKIAkuZGlybmFtZSA9IGRpcm5hbWUsCisJLmZpbGVuYW1lID0gTlVMTCwKIAkuYWxs
ID0gYWxsLAogCS5odW1hbiA9IGh1bWFuLAogCS5sb25nbGlzdCA9IGxvbmdsaXN0CkBAIC0yMjAs
MjYgKzIyNSwxOSBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25n
bGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQogICAgICAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9F
UlJfQkFEX0ZJTEVfVFlQRQogCSAgJiYgcGF0aFtncnViX3N0cmxlbiAocGF0aCkgLSAxXSAhPSAn
LycpCiAJewotCSAgLyogUEFUSCBtaWdodCBiZSBhIHJlZ3VsYXIgZmlsZS4gICovCi0JICBjaGFy
ICpwOwotCSAgZ3J1Yl9maWxlX3QgZmlsZTsKLQkgIHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyBp
bmZvOwotCSAgZ3J1Yl9lcnJubyA9IDA7Ci0KLQkgIGZpbGUgPSBncnViX2ZpbGVfb3BlbiAoZGly
bmFtZSwgR1JVQl9GSUxFX1RZUEVfR0VUX1NJWkUKLQkJCQkgfCBHUlVCX0ZJTEVfVFlQRV9OT19E
RUNPTVBSRVNTKTsKLQkgIGlmICghIGZpbGUpCi0JICAgIGdvdG8gZmFpbDsKKwkgIC8qCisJICAg
KiBSZXNldCBlcnJubyBhcyBpdCBpcyBjdXJyZW50bHkgc2V0LCBidXQgd2lsbCBjYXVzZSBzdWJz
ZXF1ZW50IGNvZGUKKwkgICAqIHRvIHRoaW5rIHRoZXJlIGlzIGFuIGVycm9yLgorCSAgICovCisJ
ICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKIAotCSAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxl
KTsKLQotCSAgcCA9IGdydWJfc3RycmNociAoZGlybmFtZSwgJy8nKSArIDE7Ci0JICBjdHguZGly
bmFtZSA9IGdydWJfc3RybmR1cCAoZGlybmFtZSwgcCAtIGRpcm5hbWUpOworCSAgLyogUEFUSCBt
aWdodCBiZSBhIHJlZ3VsYXIgZmlsZS4gICovCisJICBjdHguZmlsZW5hbWUgPSBncnViX3N0cnJj
aHIgKGRpcm5hbWUsICcvJykgKyAxOworCSAgY3R4LmRpcm5hbWUgPSBncnViX3N0cm5kdXAgKGRp
cm5hbWUsIGN0eC5maWxlbmFtZSAtIGRpcm5hbWUpOwogCSAgaWYgKGN0eC5kaXJuYW1lID09IE5V
TEwpCiAJICAgIGdvdG8gZmFpbDsKIAotCSAgZ3J1Yl9tZW1zZXQgKCZpbmZvLCAwLCBzaXplb2Yg
KGluZm8pKTsKLQkgIHByaW50X2ZpbGUgKHAsICZpbmZvLCAmY3R4KTsKKwkgIChmcy0+ZnNfZGly
KSAoZGV2LCBjdHguZGlybmFtZSArIChwYXRoIC0gZGlybmFtZSksIHByaW50X2ZpbGUsICZjdHgp
OwogCiAJICBncnViX2ZyZWUgKGN0eC5kaXJuYW1lKTsKIAl9Ci0tIAoyLjM0LjEKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
