Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73C30EB64DD
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 18:58:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVcl4-0001mO-Ui; Mon, 14 Aug 2023 14:57:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcl0-0001Hz-Hu
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:38 -0400
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcky-00009u-8j
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:37 -0400
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-4871b63e001so1405262e0c.0
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 11:57:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692039455;
 x=1692644255; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3WPRMH63mErLCBqiZb2hp15WLmsGpAPAKufw8U4QnaM=;
 b=XiLwxEHz8tFYZHb9OwzBCtM21joXvwPzjd+8n9oNKUH7DB6o/FGW8wncGppN+tH4Tv
 tGGsziilY885ji2V4QOXBMzlA81hiZVsAepD2rM+84dTIlk/XC57ADFtGTTL6/2ncaDj
 i4zGTnpMRUVRYX4qMsSdKu+hh/8s3CsGeGmVqqZ5xLSdOIRr+IszCgwJq/cvh1ttuvw/
 SbCej/jlO002quorkyy4792ezuc3AsVXf45WKIqyufcVqm0q+wK79vFq+69v/0t6yFeH
 LPIe+Gw4vx+FNK/Vi7MbN//mj2qvyF4KoKevBpU/O+DUsA+eyICEhLo5tqDFc6bsMfN8
 lKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692039455; x=1692644255;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3WPRMH63mErLCBqiZb2hp15WLmsGpAPAKufw8U4QnaM=;
 b=hVNbvXc4u//tPsX29b1UlmgtIAN20Ik6OeNsQVBLqoHppiexiZc0S3NL38zsnnqd01
 BhBivrTy0eH5DtU/Es2j+ceCXJMCfC2jPQPPUH1dJK+JLaYwJ6IfnOzoiI0J/2bxN1ll
 cJM4p2WmW84LHNv7eQ2ftG6kJbK/Ez0dGPoVOby0XqGIlLbXF3THOOWd289u6SWFCt0L
 vylkIB0X2m4TvAXgrEKwGft/Uk1lRfnKZfrQDLIO6ANCRKJiVIH6aThZxqdB7fDKc5aR
 1mceZ1rW6ywL91Bkn51Q9FekrCK2kqEYZRZIx6euuyWiRvF791iZe4RFPzd0bgAVZBa4
 3JPA==
X-Gm-Message-State: AOJu0Yxzc2ZbvNKT56PwIgKBynGmr34tTSoN+reVT/Q7R3AmCO10X3tR
 s+z70/4NQpApCNb0Fkme1zGsw3yVVrsVz2XZSOI=
X-Google-Smtp-Source: AGHT+IFuDp+p8nVQVRZIY5dR/D6Sg+B9zuqwIxL4/ugT5AdYYmux9cRczFb+HvGijyHfjchcGp+0NQ==
X-Received: by 2002:a1f:3f8a:0:b0:486:484d:3053 with SMTP id
 m132-20020a1f3f8a000000b00486484d3053mr12525971vka.5.1692039454836; 
 Mon, 14 Aug 2023 11:57:34 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 f18-20020ac5c5b2000000b00486051dc660sm1610524vkl.3.2023.08.14.11.57.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 11:57:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/4] commands/ls: Add directory header for dir args and print
 full paths for file args
Date: Mon, 14 Aug 2023 13:57:09 -0500
Message-Id: <dec362753d00626af7a6f100ff3dcb01d324e2b3.1692039025.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692039025.git.development@efficientek.com>
References: <cover.1692039025.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2e;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2e.google.com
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

TGlrZSB0aGUgR05VIGxzIGZpcnN0IHByaW50IGEgbGluZSB3aXRoIHRoZSBkaXJlY3RvcnkgcGF0
aCBiZWZvcmUgcHJpbnRpbmcKZmlsZXMgaW4gdGhlIGRpcmVjdG9yeSwgd2hpY2ggd2lsbCBub3Qg
aGF2ZSBhIGRpcmVjdG9yeSBjb21wb25lbnQsIGJ1dCBvbmx5CmlmIHRoZXJlIGlzIG1vcmUgdGhh
biBvbmUgYXJndW1lbnQuIEFsc28sIGZvciBhcmd1bWVudHMgdGhhdCBhcmUgcGF0aHMgdG8KZmls
ZXMsIHByaW50IHRoZSBmdWxsIHBhdGggb2YgdGhlIGZpbGUuCgpTaWduZWQtb2ZmLWJ5OiBHbGVu
biBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGdydWItY29yZS9j
b21tYW5kcy9scy5jIHwgMjUgKysrKysrKysrKysrKysrKysrLS0tLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDE4IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwppbmRleCBiYzg0YzY2
YjMwNjAuLmZjMWVlMzI4MTg0MSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMK
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKQEAgLTkxLDYgKzkxLDcgQEAgc3RydWN0IGdy
dWJfbHNfbGlzdF9maWxlc19jdHgKICAgaW50IGFsbDsKICAgaW50IGh1bWFuOwogICBpbnQgbG9u
Z2xpc3Q7CisgIGludCBwcmludF9kaXJoZHI7CiB9OwogCiAvKiBIZWxwZXIgZm9yIGdydWJfbHNf
bGlzdF9maWxlcy4gICovCkBAIC05OCwxMSArOTksMTggQEAgc3RhdGljIGludAogcHJpbnRfZmls
ZXMgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8g
KmluZm8sCiAJICAgICB2b2lkICpkYXRhKQogeworICBjaGFyICpwYXRobmFtZSA9IE5VTEw7CiAg
IHN0cnVjdCBncnViX2xzX2xpc3RfZmlsZXNfY3R4ICpjdHggPSBkYXRhOwogCiAgIGlmICgoISBj
dHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09ICcuJykpCiAgICAgcmV0dXJuIDA7CiAKKyAgaWYg
KGN0eC0+cHJpbnRfZGlyaGRyKQorICAgIHsKKyAgICAgIGdydWJfcHJpbnRmICgiJXM6XG4iLCBj
dHgtPmRpcm5hbWUpOworICAgICAgY3R4LT5wcmludF9kaXJoZHIgPSAwOworICAgIH0KKwogICBp
ZiAoISBjdHgtPmxvbmdsaXN0KQogICAgIHsKICAgICAgIGlmIChjdHgtPmZpbGVuYW1lICE9IE5V
TEwpCkBAIC0xMTQsNyArMTIyLDYgQEAgcHJpbnRfZmlsZXMgKGNvbnN0IGNoYXIgKmZpbGVuYW1l
LCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAgIGlmICghIGluZm8tPmRp
cikKICAgICB7CiAgICAgICBncnViX2ZpbGVfdCBmaWxlOwotICAgICAgY2hhciAqcGF0aG5hbWU7
CiAKICAgICAgIGlmIChjdHgtPmRpcm5hbWVbZ3J1Yl9zdHJsZW4gKGN0eC0+ZGlybmFtZSkgLSAx
XSA9PSAnLycpCiAJcGF0aG5hbWUgPSBncnViX3hhc3ByaW50ZiAoIiVzJXMiLCBjdHgtPmRpcm5h
bWUsIGZpbGVuYW1lKTsKQEAgLTE0MCw3ICsxNDcsNiBAQCBwcmludF9maWxlcyAoY29uc3QgY2hh
ciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKICAgICAg
IGVsc2UKIAlncnViX3hwdXRzICgiPz8/Pz8/Pz8/Pz8/Iik7CiAKLSAgICAgIGdydWJfZnJlZSAo
cGF0aG5hbWUpOwogICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAgICAgfQogICBl
bHNlCkBAIC0xNjIsNyArMTY4LDEwIEBAIHByaW50X2ZpbGVzIChjb25zdCBjaGFyICpmaWxlbmFt
ZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogCQkgICAgIGRhdGV0aW1l
LmRheSwgZGF0ZXRpbWUuaG91ciwKIAkJICAgICBkYXRldGltZS5taW51dGUsIGRhdGV0aW1lLnNl
Y29uZCk7CiAgICAgfQotICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIGZpbGVuYW1lLCBpbmZvLT5k
aXIgPyAiLyIgOiAiIik7CisgIGdydWJfcHJpbnRmICgiJXMlc1xuIiwgKGN0eC0+ZmlsZW5hbWUp
ID8gcGF0aG5hbWUgOiBmaWxlbmFtZSwKKwkJCSBpbmZvLT5kaXIgPyAiLyIgOiAiIik7CisKKyAg
Z3J1Yl9mcmVlIChwYXRobmFtZSk7CiAKICAgcmV0dXJuIDA7CiB9CkBAIC0xODEsNyArMTkwLDcg
QEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rp
cmhvb2tfaW5mbyAqaW5mbywKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLWdydWJfbHNfbGlzdF9m
aWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4pCitn
cnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwg
aW50IGh1bWFuLCBpbnQgZGlyaGRyKQogewogICBjaGFyICpkZXZpY2VfbmFtZTsKICAgZ3J1Yl9m
c190IGZzOwpAQCAtMjI5LDcgKzIzOCw4IEBAIGdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAqZGly
bmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4pCiAJLmZpbGVuYW1lID0gTlVM
TCwKIAkuYWxsID0gYWxsLAogCS5odW1hbiA9IGh1bWFuLAotCS5sb25nbGlzdCA9IGxvbmdsaXN0
CisJLmxvbmdsaXN0ID0gbG9uZ2xpc3QsCisJLnByaW50X2RpcmhkciA9IGRpcmhkcgogICAgICAg
fTsKIAogICAgICAgKGZzLT5mc19kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGVzLCAmY3R4KTsK
QEAgLTIzOCw2ICsyNDgsNyBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGlu
dCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQogCSAgJiYgcGF0aFtncnViX3N0cmxlbiAo
cGF0aCkgLSAxXSAhPSAnLycpCiAJewogCSAgLyogUEFUSCBtaWdodCBiZSBhIHJlZ3VsYXIgZmls
ZS4gICovCisJICBjdHgucHJpbnRfZGlyaGRyID0gMDsKIAkgIGN0eC5maWxlbmFtZSA9IGdydWJf
c3RycmNociAoZGlybmFtZSwgJy8nKSArIDE7CiAJICBjdHguZGlybmFtZSA9IGdydWJfc3RybmR1
cCAoZGlybmFtZSwgY3R4LmZpbGVuYW1lIC0gZGlybmFtZSk7CiAJICBpZiAoY3R4LmRpcm5hbWUg
PT0gTlVMTCkKQEAgLTI3Myw4ICsyODQsOCBAQCBncnViX2NtZF9scyAoZ3J1Yl9leHRjbWRfY29u
dGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJncykKICAgICBncnViX2xzX2xpc3RfZGV2
aWNlcyAoc3RhdGVbMF0uc2V0KTsKICAgZWxzZQogICAgIGZvciAoaSA9IDA7IGkgPCBhcmdjOyBp
KyspCi0gICAgICBncnViX2xzX2xpc3RfZmlsZXMgKGFyZ3NbaV0sIHN0YXRlWzBdLnNldCwgc3Rh
dGVbMl0uc2V0LAotCQkJICBzdGF0ZVsxXS5zZXQpOworICAgICAgZ3J1Yl9sc19saXN0X2ZpbGVz
IChhcmdzW2ldLCBzdGF0ZVswXS5zZXQsIHN0YXRlWzJdLnNldCwgc3RhdGVbMV0uc2V0LAorCQkJ
ICBhcmdjID4gMSk7CiAKICAgcmV0dXJuIDA7CiB9Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
