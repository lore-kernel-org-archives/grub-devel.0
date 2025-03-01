Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E610CC282CD
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 07:52:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toHdZ-0002yQ-LI; Sat, 01 Mar 2025 02:51:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHd6-0002tK-Bn
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:28 -0500
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHd4-00075N-Qu
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:24 -0500
Received: by mail-qt1-x82e.google.com with SMTP id
 d75a77b69052e-471f4909650so25426391cf.2
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 23:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740815481;
 x=1741420281; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/FPr40oH9IOXTZlSALLUsl3rRkXX0do/S8amHeVeP7U=;
 b=z2Q6ka+SZXP7Ul6AjZkFTqXq4XcIsPjrjTaILSjzlr0QExu11XeD5sAQzCXYgMPwyY
 0CuVoUgSt06PIVuTRAvWwLdKV0fTYVSjQM30CfB58IK89FN1fs6qOB+7mFm1i1Q9n7ie
 2QRX2EOgDmCxFHPFucTtoFy81shfsodCabBuyQPW6sx+b+11PVYo/XeJ6yUm9hl7Ahd+
 4EZVE/RWeqrBtM2AZkIlj4LZQAH+3uPN2OAjrkHblkX3OMZfxeNFCrhudUiTVq8CuTmE
 8eZd2f7waXPqJ8ShazPha347/Qcidp/rPEw9gbI9/OlWBRfF7qWTuPj9ky13MJtDMR8o
 H7BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740815481; x=1741420281;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/FPr40oH9IOXTZlSALLUsl3rRkXX0do/S8amHeVeP7U=;
 b=VkaAVTuYIveg1WqqT0jVT8J3hCATQ7aO877MKTs9kRP34Y/Yyz8/+52KI0Z3sm4pzs
 n3BlhB1QKhKNZarYV2kE3uZpYAUt97T/IIYMlkIVeiD28xmAXV0ghCXdIHWIz1WNANa1
 zCUz5+4YuX7VTs6GjToPFNCUCapxbMcfXvrth1KCbzzzpTWC0luCprAqXT0wSVjcQmn8
 zd0e8wc9xiA9BIehtP4yCGEkBUVe1e9OBV7IPcMmmcsMqe8t0Z3wJfkVPYGPeFlXdX83
 BZ0TysNciqQtSbJYGj7wOHsq7m6nFdJkfbdV70oPfCngxd99dRTJxZhhEnRYJ7k4EjfF
 YEmg==
X-Gm-Message-State: AOJu0YwjeFGSpywlkzqM3TtHVQqF6gS2r82otpz9DqjaWCNHu0o8Oj8W
 ZPtIuEfDiFhuf6yrV0Oz80b5QxNkSg9cZiQCvLXMKiKZsS3iEBn5X/eKlbB3svB4c2K9sorSkXg
 =
X-Gm-Gg: ASbGnctbilDNg7mz5QTNpcE4DYJUQMjIldXVDuWC7GCCrE38mRqIBtdQjmwaRQX7v+B
 Vv4fBzXr48eGWPhPyl/1JFyrUDBrToL8CbcTw6U9tdSPq42l6AxXIu7DoX1JcbkIhvGWHD4qE70
 0wzjWSaNxPo8vhPHE1ibicTsSipm7TBo3Y76XjvTYaHxi8TwNce3aIZERzDpVGipXAUz9KCUlax
 e8oSDXeJm1WGZu6V3CumzMSTmdtb2mKzPvPX3G2nyHN7Rt82b+RaYA2u+U7f+p49I0GDS5rw6w7
 yUCe/YeNyVR9u2pgsrKTOVQo00n0NT9x+U1YfUt6K7MXQyNxz/KXTU94f9Fu6Ya3gA==
X-Google-Smtp-Source: AGHT+IGqgB6wcOvqJWUhKe6P/IuiIJALZ6dpxhp1RmHlHow6BZ7dSITa7a77gYCKr9DgdnHwAuZGDw==
X-Received: by 2002:a05:622a:1195:b0:471:f1c6:54a6 with SMTP id
 d75a77b69052e-474bbf8989cmr76621001cf.0.1740815481222; 
 Fri, 28 Feb 2025 23:51:21 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-47472409a9fsm33666181cf.56.2025.02.28.23.51.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 23:51:20 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 6/6] commands/ls: Add directory header for dir args
Date: Sat,  1 Mar 2025 01:50:24 -0600
Message-Id: <44bbd467b4249fa41447fdc44584f0a405369a83.1740814921.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740814921.git.development@efficientek.com>
References: <cover.1740814921.git.development@efficientek.com>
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

TGlrZSB0aGUgR05VIGxzLCBmaXJzdCBwcmludCBhIGxpbmUgd2l0aCB0aGUgZGlyZWN0b3J5IHBh
dGggYmVmb3JlIHByaW50aW5nCmZpbGVzIGluIHRoZSBkaXJlY3RvcnksIHdoaWNoIHdpbGwgbm90
IGhhdmUgYSBkaXJlY3RvcnkgY29tcG9uZW50LCBidXQgb25seQppZiB0aGVyZSBpcyBtb3JlIHRo
YW4gb25lIGFyZ3VtZW50LgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDE3ICsr
KysrKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNCBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCmluZGV4IDhmNjQ0MGU4NDVmZC4uMmU3ZTUxM2U5YjMwIDEwMDY0NAot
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
aWxlbmFtZSAhPSBOVUxMKQpAQCAtMTczLDcgKzE4MCw3IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNo
YXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiB9CiAK
IHN0YXRpYyBncnViX2Vycl90Ci1ncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGlu
dCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQorZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFy
ICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBodW1hbiwgaW50IGRpcmhkcikK
IHsKICAgY2hhciAqZGV2aWNlX25hbWU7CiAgIGdydWJfZnNfdCBmczsKQEAgLTIyMSw3ICsyMjgs
OCBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50
IGFsbCwgaW50IGh1bWFuKQogCS5maWxlbmFtZSA9IE5VTEwsCiAJLmFsbCA9IGFsbCwKIAkuaHVt
YW4gPSBodW1hbiwKLQkubG9uZ2xpc3QgPSBsb25nbGlzdAorCS5sb25nbGlzdCA9IGxvbmdsaXN0
LAorCS5wcmludF9kaXJoZHIgPSBkaXJoZHIKICAgICAgIH07CiAKICAgICAgIChmcy0+ZnNfZGly
KSAoZGV2LCBwYXRoLCBwcmludF9maWxlLCAmY3R4KTsKQEAgLTIzNiw2ICsyNDQsNyBAQCBncnVi
X2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50
IGh1bWFuKQogCSAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAKIAkgIC8qIFBBVEggbWln
aHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLworCSAgY3R4LnByaW50X2RpcmhkciA9IDA7CiAJICBj
dHguZmlsZW5hbWUgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcvJyk7CiAJICBpZiAoY3R4LmZp
bGVuYW1lID09IE5VTEwpCiAJICAgIGdvdG8gZmFpbDsKQEAgLTI3NSw4ICsyODQsOCBAQCBncnVi
X2NtZF9scyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJn
cykKICAgICBncnViX2xzX2xpc3RfZGV2aWNlcyAoc3RhdGVbMF0uc2V0KTsKICAgZWxzZQogICAg
IGZvciAoaSA9IDA7IGkgPCBhcmdjOyBpKyspCi0gICAgICBncnViX2xzX2xpc3RfZmlsZXMgKGFy
Z3NbaV0sIHN0YXRlWzBdLnNldCwgc3RhdGVbMl0uc2V0LAotCQkJICBzdGF0ZVsxXS5zZXQpOwor
ICAgICAgZ3J1Yl9sc19saXN0X2ZpbGVzIChhcmdzW2ldLCBzdGF0ZVswXS5zZXQsIHN0YXRlWzJd
LnNldCwgc3RhdGVbMV0uc2V0LAorCQkJICBhcmdjID4gMSk7CiAKICAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7CiB9Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
