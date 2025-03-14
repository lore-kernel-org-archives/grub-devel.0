Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 172F9C282EC
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 14:00:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tt5ZM-0005wF-4U; Fri, 14 Mar 2025 09:59:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tt5ZK-0005vO-K9
 for grub-devel@gnu.org; Fri, 14 Mar 2025 09:59:22 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tt5ZI-0001e3-Ms
 for grub-devel@gnu.org; Fri, 14 Mar 2025 09:59:22 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-43cfecdd8b2so19196115e9.2
 for <grub-devel@gnu.org>; Fri, 14 Mar 2025 06:59:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1741960759; x=1742565559; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=aY3j/+FT6xdPm1upq0d9MKEL5x/VS0yWwoWIWobA7x0=;
 b=XGKk1nPXCn/HZSvY5ZKG7asZnnrdfdWz49r9u1l6+hW2kVT2cGt92AR9P6sYWfBS8Q
 j7EWukh0uuBFM4NfBzCnsSnOQ28gOhzRjVERqScFpRqC1wvIhExaYWOh0jeIp+3lLZLu
 ng43Hv9OsfNNPbEyDq+Gl1N+09rP5FdHygy3DFDerdABJl7hnI1CQ1kTwH870/gokCoi
 pDpfcMvlu6riHAxUOYIw/ZwIVoku7Vr71AUKVwJGxXZW+EJaVsx06wwaSdK6uqv3uurB
 IDNhjG2sqLiVusl2JFb5KTLa5OUyZTrX6muCS/P0SrOCFHZsFJXdbLgmrk0bZcbEKZq8
 sEew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741960759; x=1742565559;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aY3j/+FT6xdPm1upq0d9MKEL5x/VS0yWwoWIWobA7x0=;
 b=F26UFkYVv0Ept+mkeTt2TFikSD1Ks60d9O01LClkuEQz2xehzoo3HSAE5+IMtDEQsn
 v8QWiwfdfwlAgtwSgZW20ebU0ajwVRzKjucuD0eogvdvIWEcEryt03dFr4w2D1j1QD9S
 sZB+/imKNfqYYEst4Pp63EvVh3CYEE8fWpbfvxFZ6BdKUcCyrwpLcjZG6Ycz/GU2R2cu
 ySfnGRlJ6wHUr4QbBJY0M/muVXiLuMVRSWsEnei7dkx5xN7fuIgulVBZ9EOlxtkYyycH
 n6x4BXtvhs514DfSIKBEvUd2HCIfzxR/KE62MgEUaE42ld0GlyMjbYZ6lp5zU3oNLptS
 pSgA==
X-Gm-Message-State: AOJu0Yy8TPBf3o/kL+nYlnM5KOsmgpg0BtHxC9oAYxSqOYCCVtHFIHvS
 gDmafd/VoQiyYhkKbBFJiMtkMxiVchkTHYpjMqX7OpJA2Mn0NWoik/mOHwK+
X-Gm-Gg: ASbGncsICicvNB/gi0uiphFasmarv+ycbY9x5mlmVpM1jPXsJTApuVIBHpuWzeSkt2+
 SN3udZ1Ef7M3omFiQOb3qEJ+77H82TSI6zi4mIqtXgDj4KiGzAI3AzjQIfOqP0XWSEHzNoVYcE+
 Ynho7kVPUdWz8CKt+4XclzANos/so4xgON3tmnPRZBFMpREcpaoG9fdXV9c8K+pvFeFVM0XphpC
 EVv2j8ECSmfoGmyfV4DJBpAmxK6cI3KFTJaxe7eARLxb+7/5rjxsLca4um9mt/XpV3mWUVVrx86
 EH3bcThafGIvJZnsNJZSIyZN1KYDCXmgSMh2WdMPCjD/v+XeBGai8pa37fFfrV+53bz0djcs4M+
 pfdMVkcmZj+0wGShmozXFYgQpHuYphL4ly4JhvC9OXYgv
X-Google-Smtp-Source: AGHT+IGcPEyYOePtSZfhRkvG/GgSBuw+xy1Xwy3GhGhzxez245aBux9uwqesfulQETrwK3j+bT5bIg==
X-Received: by 2002:a05:6000:4010:b0:391:2dea:c9a5 with SMTP id
 ffacd0b85a97d-3971d9f0d3bmr2670626f8f.20.1741960759115; 
 Fri, 14 Mar 2025 06:59:19 -0700 (PDT)
Received: from localhost.localdomain
 (aclermont-ferrand-653-1-142-147.w90-9.abo.wanadoo.fr. [90.9.29.147])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-395c7df342fsm5775514f8f.14.2025.03.14.06.59.18
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Mar 2025 06:59:18 -0700 (PDT)
From: Yann Diorcet <diorcet.yann@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 6/7] tpm2_key_protector/grub_protect: add noDA parameter in
 grub_srk_type struct
Date: Fri, 14 Mar 2025 14:58:53 +0100
Message-Id: <20250314135854.905559-6-diorcet.yann@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250314135854.905559-1-diorcet.yann@gmail.com>
References: <20250314135854.905559-1-diorcet.yann@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=diorcet.yann@gmail.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

U2lnbmVkLW9mZi1ieTogWWFubiBEaW9yY2V0IDxkaW9yY2V0Lnlhbm5AZ21haWwuY29tPgotLS0K
IGdydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMgIHwgNCArKysr
CiBncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL3RwbTIuaCAgICB8IDEgKwog
Z3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci90cG0yc3JrLmMgfCAyICstCiB1
dGlsL2dydWItcHJvdGVjdC5jICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8IDEgKwogNCBm
aWxlcyBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwppbmRleCA2MThjYzRkMzIu
LjRmN2I2ZTk1ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3Rl
Y3Rvci9tb2R1bGUuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9y
L21vZHVsZS5jCkBAIC00MTMsMTAgKzQxMywxMiBAQCB0cG0yX3Byb3RlY3Rvcl9sb2FkX2tleSAo
Y29uc3QgdHBtMl9wcm90ZWN0b3JfY29udGV4dF90ICpjdHgsCiAgICAgewogICAgICAgLnR5cGUg
PSBUUE1fQUxHX0VDQywKICAgICAgIC5kZXRhaWwuZWNjX2N1cnZlID0gVFBNX0VDQ19OSVNUX1Ay
NTYsCisgICAgICAubm9EQSA9IHRydWUsCiAgICAgfSwKICAgICB7CiAgICAgICAudHlwZSA9IFRQ
TV9BTEdfUlNBLAogICAgICAgLmRldGFpbC5yc2FfYml0cyA9IDIwNDgsCisgICAgICAubm9EQSA9
IHRydWUsCiAgICAgfSwKICAgICB7CiAgICAgICAudHlwZSA9IFRQTV9BTEdfRVJST1IsCkBAIC04
NTgsNiArODYwLDcgQEAgdHBtMl9wcm90ZWN0b3Jfa2V5X2Zyb21fYnVmZmVyIChjb25zdCB0cG0y
X3Byb3RlY3Rvcl9jb250ZXh0X3QgKmN0eCwKIAkgIGN0eF93ID0gKHRwbTJfcHJvdGVjdG9yX2Nv
bnRleHRfdCAqKWN0eDsKIAkgIGN0eF93LT5zcmtfdHlwZS50eXBlID0gVFBNX0FMR19SU0E7CiAJ
ICBjdHhfdy0+c3JrX3R5cGUuZGV0YWlsLnJzYV9iaXRzID0gMjA0ODsKKwkgIGN0eF93LT5zcmtf
dHlwZS5ub0RBID0gdHJ1ZTsKIAl9CiAgICAgfQogICBlbHNlCkBAIC0xMTI1LDYgKzExMjgsNyBA
QCB0cG0yX3Byb3RlY3Rvcl9jaGVja19hcmdzICh0cG0yX3Byb3RlY3Rvcl9jb250ZXh0X3QgKmN0
eCkKICAgICB7CiAgICAgICBjdHgtPnNya190eXBlLnR5cGUgPSBUUE1fQUxHX0VDQzsKICAgICAg
IGN0eC0+c3JrX3R5cGUuZGV0YWlsLmVjY19jdXJ2ZSA9IFRQTV9FQ0NfTklTVF9QMjU2OworICAg
ICAgY3R4LT5zcmtfdHlwZS5ub0RBID0gdHJ1ZTsKICAgICB9CiAKICAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9y
L3RwbTIuaCBiL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvdHBtMi5oCmlu
ZGV4IGJiODZiMmUyMC4uMWUyNWE5YmRkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMv
dHBtMl9rZXlfcHJvdGVjdG9yL3RwbTIuaAorKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9r
ZXlfcHJvdGVjdG9yL3RwbTIuaApAQCAtNDAsNiArNDAsNyBAQCBzdHJ1Y3QgZ3J1Yl9zcmtfdHlw
ZQogICAgIFRQTV9LRVlfQklUU190IHJzYV9iaXRzOwogICAgIFRQTV9FQ0NfQ1VSVkVfdCBlY2Nf
Y3VydmU7CiAgIH0gZGV0YWlsOworICBib29sIG5vREE7CiB9OwogdHlwZWRlZiBzdHJ1Y3QgZ3J1
Yl9zcmtfdHlwZSBncnViX3Nya190eXBlX3Q7CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy90cG0yX2tleV9wcm90ZWN0b3IvdHBtMnNyay5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3Rw
bTJfa2V5X3Byb3RlY3Rvci90cG0yc3JrLmMKaW5kZXggOGVhZTA5MWNlLi43MzkyYWRkZGEgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvdHBtMnNyay5j
CisrKyBiL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvdHBtMnNyay5jCkBA
IC02OSw3ICs2OSw3IEBAIHRwbTJfcHJvdGVjdG9yX3Nya19nZXQgKGNvbnN0IGdydWJfc3JrX3R5
cGVfdCBzcmtfdHlwZSwKICAgaW5QdWJsaWMucHVibGljQXJlYS5vYmplY3RBdHRyaWJ1dGVzLmZp
eGVkVFBNID0gMTsKICAgaW5QdWJsaWMucHVibGljQXJlYS5vYmplY3RBdHRyaWJ1dGVzLmZpeGVk
UGFyZW50ID0gMTsKICAgaW5QdWJsaWMucHVibGljQXJlYS5vYmplY3RBdHRyaWJ1dGVzLnNlbnNp
dGl2ZURhdGFPcmlnaW4gPSAxOwotICBpblB1YmxpYy5wdWJsaWNBcmVhLm9iamVjdEF0dHJpYnV0
ZXMubm9EQSA9IDE7CisgIGluUHVibGljLnB1YmxpY0FyZWEub2JqZWN0QXR0cmlidXRlcy5ub0RB
ID0gc3JrX3R5cGUubm9EQTsKIAogICBpZiAoc3JrX3R5cGUudHlwZSA9PSBUUE1fQUxHX1JTQSkK
ICAgICB7CmRpZmYgLS1naXQgYS91dGlsL2dydWItcHJvdGVjdC5jIGIvdXRpbC9ncnViLXByb3Rl
Y3QuYwppbmRleCBiZGE3ZWMyMzkuLmQ1NDMyYWRmOCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLXBy
b3RlY3QuYworKysgYi91dGlsL2dydWItcHJvdGVjdC5jCkBAIC0xMjI3LDYgKzEyMjcsNyBAQCBw
cm90ZWN0X3RwbTJfYXJnc192ZXJpZnkgKHByb3RlY3RfYXJnc190ICphcmdzKQogCXsKIAkgIGFy
Z3MtPnNya190eXBlLnR5cGUgPSBUUE1fQUxHX0VDQzsKIAkgIGFyZ3MtPnNya190eXBlLmRldGFp
bC5lY2NfY3VydmUgPSBUUE1fRUNDX05JU1RfUDI1NjsKKwkgIGFyZ3MtPnNya190eXBlLm5vREEg
PSB0cnVlOwogCX0KIAogICAgICAgaWYgKGFyZ3MtPnRwbTJfYmFuayA9PSBUUE1fQUxHX0VSUk9S
KQotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
