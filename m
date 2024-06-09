Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D87F3C27C5F
	for <grub-devel@archiver.kernel.org>; Sun,  9 Jun 2024 02:43:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG8WX-0002qr-NF; Sat, 08 Jun 2024 22:43:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG8WJ-0002oX-VG
 for grub-devel@gnu.org; Sat, 08 Jun 2024 22:43:00 -0400
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG8WH-00011c-1R
 for grub-devel@gnu.org; Sat, 08 Jun 2024 22:42:59 -0400
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-7955f3d4516so11182985a.1
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 19:42:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717900973;
 x=1718505773; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=koOkEnrjs1rCm0PdDjLYfBR4haRxq3fqIWnmAkPnHvo=;
 b=D67jsrO+acSPoJ6vcIuAX5kGjlFXgxEZUb+VeQNFisYeNUOoFCTS/dhxQe4wHPOAqB
 VO7wxwQlNEYK1bWKuRC9FL++PUcTmyheheo45fUh02nZy/0lKhvSZL/7kEbI4xmMvdpM
 UbM1RvwATJ/VtLwhkonGtQC21TPnlflqUxuJIPC106PfLK+CnzPAMY7GEscGj84BN2yd
 5IcOTNIIsHVSfEBPr+5FOS7ys8ZIOhE2+HMmYzfXyym2knOeR/UAgBcjEuXIaAVSkx8q
 cQvEuCuePgvltGX9mUIhTaQQIevjEd+mOXTpPSkaZha1IRGwQ3Cw93GMz5sAZx/caosD
 gpmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717900973; x=1718505773;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=koOkEnrjs1rCm0PdDjLYfBR4haRxq3fqIWnmAkPnHvo=;
 b=KMDVj8h21Xgknpsa7JLFNmhBRiZF/joGQvn1KTxt1nCPIVYKZmlT5yMhofFt56tRD8
 GTVlp48BntKoQxducM3eMxe/R/FWSHR8e/jnvsVryaIEMdbvdTpZv6GU2f8o0WTDN7e3
 1znpNCMf6bwGWx04yyaK/+HlkYOkfSyt4mgcUi7cnQf/xQYvwPgOcHxaZqmReBVIbua3
 D7BnXxk2BqqOPL4kJmZCl6mIYHF0LV0tVYucAnmoe/1mQrfTRaVG8UFzLmWMMO/sRna7
 zD7+fKlmKs1i7qyvHl261vERUq89Ea8R+qxhMhy/LX1xIUR1IXSRJLmaAHPh7g0VlMWQ
 uANg==
X-Gm-Message-State: AOJu0YwtivMqbSzYKGfJ/UtoJmNccHJNFEC/zpm8ESd2erZqoqHHs1lK
 bbdIw0JPYk/U0sYTdlaPRXq579xjSwraer8o0pv/CMzE1c72jWoUPrWSaCqsmGPM50X1GDSnUAq
 c2w==
X-Google-Smtp-Source: AGHT+IGaaUAt9SQpXI127YtvPZFl00wWeBq0KE6XaeWWX0ch1otbFNU7LMzLcrgzcZFK76HRzsEeBA==
X-Received: by 2002:a05:620a:4496:b0:795:5d6f:8bbb with SMTP id
 af79cd13be357-7955d6f8dcamr184114485a.34.1717900972903; 
 Sat, 08 Jun 2024 19:42:52 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-795331e4f86sm304499185a.123.2024.06.08.19.42.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 19:42:52 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] tests/util/grub-shell: Use pflash instead of -bios to
 load UEFI firmware
Date: Sat,  8 Jun 2024 21:42:34 -0500
Message-Id: <dbefe8f36445033f182c88041532027ef5f50444.1717900563.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1717900563.git.development@efficientek.com>
References: <cover.1717900563.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

QWNjb3JkaW5nIHRvIHRoZSBPVk1GIHdoaXRlcGFwZXJbMV06CgogIElNUE9SVEFOVDogTmV2ZXIg
cGFzcyBPVk1GLmZkIHRvIHFlbXUgd2l0aCB0aGUgLWJpb3Mgb3B0aW9uLiBUaGF0IG9wdGlvbgog
IG1hcHMgdGhlIGZpcm13YXJlIGltYWdlIGFzIFJPTSBpbnRvIHRoZSBndWVzdCdzIGFkZHJlc3Mg
c3BhY2UsIGFuZCBmb3JjZXMKICBPVk1GIHRvIGVtdWxhdGUgbm9uLXZvbGF0aWxlIHZhcmlhYmxl
cyB3aXRoIGEgZmFsbGJhY2sgZHJpdmVyIHRoYXQgaXMKICBib3VuZCB0byBoYXZlIGluc3VmZmlj
aWVudCBhbmQgY29uZnVzaW5nIHNlbWFudGljcy4KClVzZSB0aGUgcGZsYXNoIGludGVyZmFjZSBp
bnN0ZWFkLiBDdXJyZW50bHkgdGhlIHVuaWZpZWQgZmlybXdhcmUgZmlsZSBpcwp1c2VkLCB3aGlj
aCBjb250YWlucyBib3RoIGZpcm13YXJlIGNvZGUgYW5kIHZhcmlhYmxlIHNlY3Rpb25zLiBCeSBl
bmFibGluZwpzbmFwc2hvdCBvbiB0aGUgcGZsYXNoIGRldmljZSwgdGhlIGZpcm13YXJlIGNhbiBi
ZSBsb2FkZWQgaW4gc3VjaCBhIHdheQp0aGF0IHZhcmlhYmxlcyBjYW4gYmUgd3JpdHRlbiB0byB3
aXRob3V0IHdyaXRpbmcgdG8gdGhlIGJhY2tpbmcgZmlsZS4KClNpbmNlIHBmbGFzaCBkb2VzIG5v
IHNlYXJjaGluZyBmb3IgZmlybXdhcmUgcGF0aHMgdGhhdCBhcmUgbm90IGFic29sdXRlLAp1bmxp
a2UgdGhlIC1iaW9zIG9wdGlvbiwgYWxzbyBtYWtlIGZpcm13YXJlIHBhdGhzIGFic29sdXRlLiBB
ZGRpdGlvbmFsbHksCnVwZGF0ZSB0aGUgcHJldmlvdXMgZmlybXdhcmUgcGF0aHMgb3IgZmlsZSBu
YW1lcyB0aGF0IGRpZCBub3QgY29ycmVzcG9uZCB0bwpvbmVzIGluc3RhbGxlZCBieSBEZWJpYW4u
CgpVc2UgdGhlIHEzNSBtYWNoaW5lLCBpbnN0ZWFkIG9mIHRoZSBkZWZhdWx0IGk0NDBmeCwgZm9y
IGkzODYtZWZpIGJlY2F1c2UKdGhlIGRlZmF1bHQgbWFjaGluZSB0eXBlIGRvZXMgbm90IGVtdWxh
dGUgYSBmbGFzaCBkZXZpY2UsIHdoaWNoIGlzIG5vdwpuZWVkZWQgdG8gbG9hZCB0aGUgZmlybXdh
cmUuCgpbMV0gaHR0cDovL3d3dy5saW51eC1rdm0ub3JnL2Rvd25sb2Fkcy9sZXJzZWsvb3ZtZi13
aGl0ZXBhcGVyLWM3NzBmOGMudHh0CgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2
ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiB8
IDE1ICsrKysrKysrKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDQg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIGIvdGVz
dHMvdXRpbC9ncnViLXNoZWxsLmluCmluZGV4IDQ5NmUxYmFiMzNjOC4uYjBmYmM2OTY5NjM3IDEw
MDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnVi
LXNoZWxsLmluCkBAIC0xODEsMjEgKzE4MSwyNiBAQCBjYXNlICIke2dydWJfbW9kaW5mb190YXJn
ZXRfY3B1fS0ke2dydWJfbW9kaW5mb19wbGF0Zm9ybX0iIGluCiAJYm9vdD1jZAogCWNvbnNvbGU9
Y29uc29sZQogCXRyaW09MQotCXFlbXVvcHRzPSItYmlvcyBPVk1GLWlhMzIuZmQgJHFlbXVvcHRz
IgorCXBmbGFzaD0vdXNyL3NoYXJlL3FlbXUvT1ZNRjMyLmZkCisJcWVtdW9wdHM9Ii1kcml2ZSBp
Zj1wZmxhc2gsZm9ybWF0PXJhdyx1bml0PTAsc25hcHNob3Q9b24sZmlsZT0kcGZsYXNoICRxZW11
b3B0cyIKKwlxZW11b3B0cz0iLW1hY2hpbmUgcTM1ICRxZW11b3B0cyIKIAk7OwogICAgIHg4Nl82
NC1lZmkpCiAJcWVtdT1xZW11LXN5c3RlbS14ODZfNjQKIAlib290PWNkCiAJY29uc29sZT1jb25z
b2xlCiAJdHJpbT0xCi0JcWVtdW9wdHM9Ii1iaW9zIE9WTUYuZmQgJHFlbXVvcHRzIgorCXBmbGFz
aD0vdXNyL3NoYXJlL3FlbXUvT1ZNRi5mZAorCXFlbXVvcHRzPSItZHJpdmUgaWY9cGZsYXNoLGZv
cm1hdD1yYXcsdW5pdD0wLHNuYXBzaG90PW9uLGZpbGU9JHBmbGFzaCAkcWVtdW9wdHMiCiAJOzsK
ICAgICBhcm02NC1lZmkpCiAJcWVtdT1xZW11LXN5c3RlbS1hYXJjaDY0CiAJYm9vdD1oZAogCWNv
bnNvbGU9Y29uc29sZQogCXRyaW09MQotCXFlbXVvcHRzPSItbWFjaGluZSB2aXJ0IC1jcHUgY29y
dGV4LWE1NyAtYmlvcyAvdXNyL3NoYXJlL3FlbXUtZWZpL1FFTVVfRUZJLmZkICRxZW11b3B0cyIK
KwlwZmxhc2g9L3Vzci9zaGFyZS9xZW11LWVmaS1hYXJjaDY0L1FFTVVfRUZJLmZkCisJcWVtdW9w
dHM9Ii1kcml2ZSBpZj1wZmxhc2gsZm9ybWF0PXJhdyx1bml0PTAsc25hcHNob3Q9b24sZmlsZT0k
cGZsYXNoICRxZW11b3B0cyIKKwlxZW11b3B0cz0iLW1hY2hpbmUgdmlydCAtY3B1IGNvcnRleC1h
NTcgJHFlbXVvcHRzIgogCWRpc2s9ImRldmljZSB2aXJ0aW8tYmxrLWRldmljZSxkcml2ZT1oZDEg
LWRyaXZlIGlmPW5vbmUsaWQ9aGQxLGZpbGU9IgogCXNlcmlhbF9wb3J0PQogCTs7CkBAIC0yMDQs
NyArMjA5LDkgQEAgY2FzZSAiJHtncnViX21vZGluZm9fdGFyZ2V0X2NwdX0tJHtncnViX21vZGlu
Zm9fcGxhdGZvcm19IiBpbgogCWJvb3Q9aGQKIAljb25zb2xlPWNvbnNvbGUKIAl0cmltPTEKLQlx
ZW11b3B0cz0iLW1hY2hpbmUgdmlydCAtYmlvcyAvdXNyL3NoYXJlL292bWYtYXJtL1FFTVVfRUZJ
LmZkICRxZW11b3B0cyIKKwlwZmxhc2g9L3Vzci9zaGFyZS9BQVZNRi9BQVZNRjMyLmZkCisJcWVt
dW9wdHM9Ii1kcml2ZSBpZj1wZmxhc2gsZm9ybWF0PXJhdyx1bml0PTAsc25hcHNob3Q9b24sZmls
ZT0kcGZsYXNoICRxZW11b3B0cyIKKwlxZW11b3B0cz0iLW1hY2hpbmUgdmlydCAkcWVtdW9wdHMi
CiAJZGlzaz0iZGV2aWNlIHZpcnRpby1ibGstZGV2aWNlLGRyaXZlPWhkMSAtZHJpdmUgaWY9bm9u
ZSxpZD1oZDEsZmlsZT0iCiAJc2VyaWFsX3BvcnQ9ZWZpMAogCTs7Ci0tIAoyLjM0LjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
