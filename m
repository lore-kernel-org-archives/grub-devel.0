Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21E2BD11199
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 01:09:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7lb5-0004jO-BX; Sun, 03 Nov 2024 20:09:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t7lb4-0004jG-LJ
 for grub-devel@gnu.org; Sun, 03 Nov 2024 20:09:34 -0500
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t7lb3-0007fx-3n
 for grub-devel@gnu.org; Sun, 03 Nov 2024 20:09:34 -0500
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-a9e8522c10bso206853866b.1
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 17:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730682571; x=1731287371; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=P1RQKVRLAO8XC8o570zS1Piv0i1s6/fvjRp98F3Ve24=;
 b=nrheMOL+wfkJBqX74vAvGJ2KoRC2JSWDjrqmAYiCaONCcgcyhIxZDBhpEcAiaG8yMv
 2beskXd7tkfxJUrrr83RPy2T4C5cRSHBbPBb6elQPCm7uGBaFZItQrD1M6TgQzM+vXnX
 o6dTU48prSqcGzMTlRKl/fl1ZFEKumdYQzxaJ+S/0gD2GcpteyLuBfBo6S9+A9zLFtXE
 79S2cDclU4gKhmhNZAaZS9uMqg+tfg8O9BmQ1T421BIOIa3Od+A5AVRhIhuGhXfEUT3z
 UNcy3YUglEWbtu2Sin5Lu9XPZbzSt5RnuOFGdMVeBBMgRpLCKtsWQEO6ooVBlj6dlhj+
 uijQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730682571; x=1731287371;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=P1RQKVRLAO8XC8o570zS1Piv0i1s6/fvjRp98F3Ve24=;
 b=ufrudIBbkdUppbIUzHLLPRHOp4YQP0ibFMeZrlSYDLsGcb5xXrx9058adkbIk7NUim
 vK5etpKzekghPMUpMphR3nKzKrQGua1Hu7zS3i2834SJMQcK0SUyCH2MaQqqK73zRn5r
 etjinNCcLORPRLMvHmIRAY4sEVwwY2g256Sm5MR5opvRrXbaQ9cpmEU1qs3BGleXdmLk
 w7j+92tGhwzz6Mm6JCBsDzDOtj+YXdrXi075W5w0+5ebBrze936w3Y1u0qgzqkKdU7ZV
 Ajn09MlbASe0UGLrl8Hoa97riPTtBgigCnDbYNPFe/tzqOlTSywGHH95+DYwbwlJcM80
 NM6g==
X-Gm-Message-State: AOJu0YyhoH/B7MZjLkUTM5sPl8CqbhxDGKOBkgfGpkt/nXSPC2/ZSnXE
 kVeTn+m64RVHd6K3WlsEzldO2RQ0PN9zf8YMQljoOrNg+X/8Gq5GklUFYiWVl1nJuRahstIYjg8
 aYWJhPpBPzSSs/2ooq0sVVqhPeEv6ZFI9
X-Google-Smtp-Source: AGHT+IGr2EteBg32Mt/YmtjMFFV5PuNEACrSPEqhfeGOzQX+rW9pxBLdbGX+fatGmBEFbqQmsZaqerhxZbpD9En26QA=
X-Received: by 2002:a17:907:d27:b0:a9a:f19:8c47 with SMTP id
 a640c23a62f3a-a9e55a6fc0fmr1386666766b.13.1730682570469; Sun, 03 Nov 2024
 17:09:30 -0800 (PST)
MIME-Version: 1.0
References: <20241031194258.246417-1-lsandova@redhat.com>
 <20241031194258.246417-15-lsandova@redhat.com>
In-Reply-To: <20241031194258.246417-15-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sun, 3 Nov 2024 20:08:54 -0500
Message-ID: <CAEg-Je-NpVoA3RMLPu6ZB2GRsnfhEvUY+oC6vmtpkB7kU_4oBw@mail.gmail.com>
Subject: Re: [PATCH v1 14/15] grub-install: install on EFI if forced
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x633.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gVGh1LCBPY3QgMzEsIDIwMjQgYXQgMzo0M+KAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBNYXJ0YSBMZXdhbmRvd3NrYSA8bWxld2FuZG9A
cmVkaGF0LmNvbT4KPgo+IFVFRkkgU2VjdXJlIEJvb3QgcmVxdWlyZXMgc2lnbmVkIGdydWIgYmlu
YXJpZXMgdG8gd29yaywgc28gZ3J1Yi0KPiBpbnN0YWxsIHNob3VsZCBub3QgYmUgdXNlZC4gSG93
ZXZlciwgdXNlcnMgd2hvIGhhdmUgU2VjdXJlIEJvb3QKPiBkaXNhYmxlZCBhbmQgd2lzaCB0byB1
c2UgdGhlIGNvbW1hbmQgc2hvdWxkIG5vdCBiZSBwcmV2ZW50ZWQgZnJvbQo+IGRvaW5nIHNvIGlm
IHRoZXkgaW52b2tlIC0tZm9yY2UuCj4KPiBmaXhlcyBieiMxOTE3MjEzIC8gYnojMjI0MDk5NAo+
Cj4gU2lnbmVkLW9mZi1ieTogTWFydGEgTGV3YW5kb3dza2EgPG1sZXdhbmRvQHJlZGhhdC5jb20+
Cj4gLS0tCj4gIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAzOCArKysrKysrKysrKysrKysrKysrLS0t
LS0tLS0tLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgMTkg
ZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwv
Z3J1Yi1pbnN0YWxsLmMKPiBpbmRleCBlZTYxYjA0MmIuLmI5MjRjMmQzNCAxMDA2NDQKPiAtLS0g
YS91dGlsL2dydWItaW5zdGFsbC5jCj4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+IEBAIC05
MTAsMjUgKzkxMCw2IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4KPiAgICBwbGF0
Zm9ybSA9IGdydWJfaW5zdGFsbF9nZXRfdGFyZ2V0IChncnViX2luc3RhbGxfc291cmNlX2RpcmVj
dG9yeSk7Cj4KPiAtICBzd2l0Y2ggKHBsYXRmb3JtKQo+IC0gICAgewo+IC0gICAgY2FzZSBHUlVC
X0lOU1RBTExfUExBVEZPUk1fQVJNX0VGSToKPiAtICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRG
T1JNX0FSTTY0X0VGSToKPiAtICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0kzODZfRUZJ
Ogo+IC0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fSUE2NF9FRkk6Cj4gLSAgICBjYXNl
IEdSVUJfSU5TVEFMTF9QTEFURk9STV9MT09OR0FSQ0g2NF9FRkk6Cj4gLSAgICBjYXNlIEdSVUJf
SU5TVEFMTF9QTEFURk9STV9SSVNDVjMyX0VGSToKPiAtICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BM
QVRGT1JNX1JJU0NWNjRfRUZJOgo+IC0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fWDg2
XzY0X0VGSToKPiAtICAgICAgaXNfZWZpID0gMTsKPiAtICAgICAgZ3J1Yl91dGlsX2Vycm9yIChf
KCJ0aGlzIHV0aWxpdHkgY2Fubm90IGJlIHVzZWQgZm9yIEVGSSBwbGF0Zm9ybXMiCj4gLSAgICAg
ICAgICAgICAgICAgICAgICAgICAiIGJlY2F1c2UgaXQgZG9lcyBub3Qgc3VwcG9ydCBVRUZJIFNl
Y3VyZSBCb290IikpOwo+IC0gICAgICBicmVhazsKPiAtICAgIGRlZmF1bHQ6Cj4gLSAgICAgIGlz
X2VmaSA9IDA7Cj4gLSAgICAgIGJyZWFrOwo+IC0gICAgfQo+IC0KPiAgICB7Cj4gICAgICBjaGFy
ICpwbGF0bmFtZSA9IGdydWJfaW5zdGFsbF9nZXRfcGxhdGZvcm1fbmFtZSAocGxhdGZvcm0pOwo+
ICAgICAgZnByaW50ZiAoc3RkZXJyLCBfKCJJbnN0YWxsaW5nIGZvciAlcyBwbGF0Zm9ybS5cbiIp
LCBwbGF0bmFtZSk7Cj4gQEAgLTEwNDUsNiArMTAyNiwyMiBAQCBtYWluIChpbnQgYXJnYywgY2hh
ciAqYXJndltdKQo+Cj4gICAgc3dpdGNoIChwbGF0Zm9ybSkKPiAgICAgIHsKPiArICAgIGNhc2Ug
R1JVQl9JTlNUQUxMX1BMQVRGT1JNX0FSTV9FRkk6Cj4gKyAgICBjYXNlIEdSVUJfSU5TVEFMTF9Q
TEFURk9STV9BUk02NF9FRkk6Cj4gKyAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9JMzg2
X0VGSToKPiArICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0lBNjRfRUZJOgo+ICsgICAg
Y2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fTE9PTkdBUkNINjRfRUZJOgo+ICsgICAgY2FzZSBH
UlVCX0lOU1RBTExfUExBVEZPUk1fUklTQ1YzMl9FRkk6Cj4gKyAgICBjYXNlIEdSVUJfSU5TVEFM
TF9QTEFURk9STV9SSVNDVjY0X0VGSToKPiArICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JN
X1g4Nl82NF9FRkk6Cj4gKyAgICAgIGlzX2VmaSA9IDE7Cj4gKyAgICAgIGlmICghZm9yY2UpCj4g
KyAgICAgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJUaGlzIHV0aWxpdHkgc2hvdWxkIG5vdCBiZSB1
c2VkIGZvciBFRkkgcGxhdGZvcm1zIgo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICIgYmVj
YXVzZSBpdCBkb2VzIG5vdCBzdXBwb3J0IFVFRkkgU2VjdXJlIEJvb3QuIgo+ICsgICAgICAgICAg
ICAgICAgICAgICAgICAgICIgSWYgeW91IHJlYWxseSB3aXNoIHRvIHByb2NlZWQsIGludm9rZSB0
aGUgLS1mb3JjZSIKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAiIG9wdGlvbi5cbk1ha2Ug
c3VyZSBTZWN1cmUgQm9vdCBpcyBkaXNhYmxlZCBiZWZvcmUiCj4gKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgIiBwcm9jZWVkaW5nIikpOwo+ICsgICAgICBicmVhazsKPiAgICAgIGNhc2UgR1JV
Ql9JTlNUQUxMX1BMQVRGT1JNX0kzODZfSUVFRTEyNzU6Cj4gICAgICBjYXNlIEdSVUJfSU5TVEFM
TF9QTEFURk9STV9QT1dFUlBDX0lFRUUxMjc1Ogo+ICAjaWZkZWYgX19saW51eF9fCj4gQEAgLTEw
NTMsNiArMTA1MCw5IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gICAgICAgICAg
dHJ5X29wZW4gKCIvZGV2L252cmFtIik7Cj4gICNlbmRpZgo+ICAgICAgICBicmVhazsKPiArICAg
ICAgLyogcGFjaWZ5IHdhcm5pbmcuICAqLwo+ICsgICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZP
Uk1fTUFYOgo+ICsgICAgICBicmVhazsKPiAgICAgIGRlZmF1bHQ6Cj4gICAgICAgIGJyZWFrOwo+
ICAgICAgfQo+IC0tCj4gMi40Ni4yCj4KClRoaXMgc2hvdWxkIGJlIG1lcmdlZCB3aXRoIHRoZSBw
YXRjaCB0aGF0IGJyZWFrcyBncnViLWluc3RhbGwgZm9yIEVGSQphbmQgcmUtc2VudCBhcyBvbmUg
Km5ldyogcGF0Y2guIEl0J3Mgbm90IG9rYXkgdG8gYnJlYWsgaXQgYW5kIHRoZW4gZml4Cml0IGlu
IHRoZSBzYW1lIHBhdGNoIHNlcmllcywgc2luY2Ugd2UgZG9uJ3Qgd2FudCBicm9rZW4gZnVuY3Rp
b25hbGl0eQppbiBhIGNvbW1pdCBhcHBsaWVkIHRvIGdpdC4KCgoKLS0gCuecn+Wun+OBr+OBhOOB
pOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkgb25lIHRydXRoIQoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
