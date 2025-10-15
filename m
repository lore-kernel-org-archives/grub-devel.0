Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 281F4CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:02:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlY-00050M-Jg; Tue, 14 Oct 2025 23:01:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlV-000505-84
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:26 -0400
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlO-00083q-JD
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:23 -0400
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-46fcf9f63b6so11209775e9.2
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:01:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497272; x=1761102072; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GjABzTMBhgtpxpCiS2LjOrbcGIEvamKTc6gPRrci2Rk=;
 b=Gk9TfeODW6vnDSL7OLjogKlEiVw8msvyMxseeRrazMctsLewY50bDMCZzhEaqc1xqt
 R0ONm4iz3Uu+hNu0kMQGPGoPOFIAfxS3HSaWtBRUoT3beXHricpWt3EtHfEaUcftofOe
 1kSPeO0dj2mzoZhSqQqf3fWGK71uo9TGiM6xNvgMjofxl3kW9/vHmH6kLYgaI2dTvehv
 ZkRmig/iwV2gSxKJPEb1GfsR0OVNHRfkEPXDKx862+z6DUWaK+vOsf0qZpQHXHHdxvaB
 t+qz60+ya9L5ZemyN6IHWwn+lXOzEDmecwI/ijZ4SQ/iV9AQJ1vOwoAQR8KOgvs1X7ru
 rJaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497272; x=1761102072;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GjABzTMBhgtpxpCiS2LjOrbcGIEvamKTc6gPRrci2Rk=;
 b=SRMQDk+MRoABy81TeedtQeNaRBiRx9Vz8u7X5w/C7BHrbk/SNjXowyGAArBOkyXRgi
 11b/jew8804Do4q21PpTOfLVH76KYG1accqWCAwocAi5Ab7kAQAO77AvEf/1/A4uOzB0
 6j1kAvh5iRNXamVcQWwFeLXLUmMilPuVQfBovPNotDTh2OyICvcAOgC+EpMf6GEnWKTD
 UJiVYJjNZ9qCrOcmE4ffPtgyZfd7ryxlwgSTvamJhndWXzYMuSDhpD5aQEwIwQ+fDRCT
 YUq65qMZ0CZSGXwz8tehM4ptJvT5qxu0xsbWHIqT24w4guFKk7rZjW+H1Zm7clnjpnjx
 s5sQ==
X-Gm-Message-State: AOJu0YzbGddPdK7vkYzJj4JLj5XxAeXc997VHVw+tvrUrnR3VLpx1GzX
 110egC4o5yxuTMJv/Zzx6Ohm7kZIsGiB6N2kun//xShbC2t+jiYGo9JwZrOheCIIeS7LAv6tCMv
 lCJyH
X-Gm-Gg: ASbGncvJok4eaYViSiyW5y0+42RaRRs/zmwvqJ2gjOE/Hex8+gl7EF6pcQcFUeQM8vz
 V+tKmABN5KToZycb7nHX1o7oe1Dmcn8ls65P0HSsJYPdjZMHMFrD37VS6zwhYdmu32M8pqqCJHz
 6iIiumKHK/63nS7xk4wotnoXFMtSwnZh0f3fYUX43l2AyVFE9m2qfinlQt+L7o+CehCKCGXl7Gm
 SYsAZFmN8IO4Vz4aTdo+6h5Gh4sBxbpplz0+R9TJU8DkxfTdk3SqzqeZQ3iNNH9gVIo/aKSTpPG
 qXcPZeXkVnq4Ucb1CaTGC8yT+cmQoopfA6+K95EykHT3+JKeMIR///TyNXlYy2qe7F5DTCORXTi
 Qr9D4wNUiRJn+ilstvfZcbUmrSl2raiqX2nu5M3UdYE1Fo45ZpwajMrbOjrtowxK+LaX+jmc=
X-Google-Smtp-Source: AGHT+IGJlJ5IYf47jWu2ZfbgqIitcqlSSxoveLhQoVKfLIEFBzgR2lhuWm9qo+jG4xHNk+F6SqnxgA==
X-Received: by 2002:a5d:5f08:0:b0:426:d56f:18db with SMTP id
 ffacd0b85a97d-426d56f1b19mr9152877f8f.50.1760497271662; 
 Tue, 14 Oct 2025 20:01:11 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-33b529f51b5sm9218883a91.7.2025.10.14.20.01.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:01:11 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 13/13] kern/misc: Implement faster grub_memcpy() for
 aligned buffers
Date: Wed, 15 Oct 2025 11:00:28 +0800
Message-ID: <20251015030028.22451-14-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=glin@suse.com; helo=mail-wm1-x329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBib3RoICJkZXN0IiBhbmQgInNyYyIgYXJlIGFsaWduZWQsIGNvcHlpbmcgdGhlIGRhdGEg
aW4gY2h1bmtzCihncnViX2FkZHJfdCkgaXMgbW9yZSBlZmZpY2llbnQgdGhhbiBhIGJ5dGUtYnkt
Ynl0ZSBjb3B5LgoKQWxzbyB0d2VhayAnX19hZWFiaV9tZW1jcHkoKScsICdfX2FlYWJpX21lbWNw
eTQoKScsIGFuZAonX19hZWFiaV9tZW1jcHk4KCknLCBzaW5jZSAnZ3J1Yl9tZW1jcHkoKScgaXMg
bm90IGlubGluZSBhbnltb3JlLgoKT3B0aW1pemF0aW9uIGZvciB1bmFsaWduZWQgYnVmZmVycyB3
YXMgb21pdHRlZCB0byBtYWludGFpbiBjb2RlCnNpbXBsaWNpdHkgYW5kIHJlYWRhYmlsaXR5LiBU
aGUgY3VycmVudCBjaHVuay1jb3B5IG9wdGltaXphdGlvbgpmb3IgYWxpZ25lZCBidWZmZXJzIGFs
cmVhZHkgcHJvdmlkZXMgYSBub3RpY2VhYmxlIHBlcmZvcm1hbmNlCmltcHJvdmVtZW50KCopIGZv
ciBBcmdvbjIga2V5c2xvdCBkZWNyeXB0aW9uLgoKKCopIE9uIG15IHN5c3RlbSwgZm9yIGEgTFVL
UzIga2V5c2xvdCBjb25maWd1cmVkIHdpdGggYSAxIEdCIEFyZ29uMgogICAgbWVtb3J5IHJlcXVp
cmVtZW50LCB0aGlzIHBhdGNoIHJlZHVjZXMgdGhlIGRlY3J5cHRpb24gdGltZSBmcm9tIDIyCiAg
ICBzZWNvbmRzIHRvIDEyIHNlY29uZHMuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBz
dXNlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIHwgIDggKysrKy0tLS0K
IGdydWItY29yZS9rZXJuL21pc2MuYyAgICAgICAgfCAzMSArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrCiBpbmNsdWRlL2dydWIvbWlzYy5oICAgICAgICAgIHwgIDggKy0tLS0tLS0KIDMg
ZmlsZXMgY2hhbmdlZCwgMzYgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2tlcm4vY29tcGlsZXItcnQuYyBiL2dydWItY29yZS9rZXJuL2NvbXBp
bGVyLXJ0LmMKaW5kZXggZWRhNjg5YTBjLi44ZjM4NjVlOTUgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9rZXJuL2NvbXBpbGVyLXJ0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vY29tcGlsZXItcnQuYwpA
QCAtMjQsNyArMjQsNyBAQAogdm9pZCAqIEdSVUJfQlVJTFRJTl9BVFRSCiBtZW1jcHkgKHZvaWQg
KmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKIHsKLQlyZXR1cm4gZ3J1Yl9t
ZW1tb3ZlIChkZXN0LCBzcmMsIG4pOworCXJldHVybiBncnViX21lbWNweSAoZGVzdCwgc3JjLCBu
KTsKIH0KIHZvaWQgKiBHUlVCX0JVSUxUSU5fQVRUUgogbWVtbW92ZSAodm9pZCAqZGVzdCwgY29u
c3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQpAQCAtMzcyLDExICszNzIsMTEgQEAgZ3J1Yl9p
bnQzMl90CiBfX2FlYWJpX2lkaXYgKGdydWJfaW50MzJfdCBhLCBncnViX2ludDMyX3QgYikKICAg
X19hdHRyaWJ1dGVfXyAoKGFsaWFzICgiX19kaXZzaTMiKSkpOwogdm9pZCAqX19hZWFiaV9tZW1j
cHkgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKLSAgX19hdHRy
aWJ1dGVfXyAoKGFsaWFzICgiZ3J1Yl9tZW1jcHkiKSkpOworICBfX2F0dHJpYnV0ZV9fICgoYWxp
YXMgKCJtZW1jcHkiKSkpOwogdm9pZCAqX19hZWFiaV9tZW1jcHk0ICh2b2lkICpkZXN0LCBjb25z
dCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCi0gIF9fYXR0cmlidXRlX18gKChhbGlhcyAoImdy
dWJfbWVtY3B5IikpKTsKKyAgX19hdHRyaWJ1dGVfXyAoKGFsaWFzICgibWVtY3B5IikpKTsKIHZv
aWQgKl9fYWVhYmlfbWVtY3B5OCAodm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3Np
emVfdCBuKQotICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJncnViX21lbWNweSIpKSk7CisgIF9f
YXR0cmlidXRlX18gKChhbGlhcyAoIm1lbWNweSIpKSk7CiB2b2lkICpfX2FlYWJpX21lbXNldCAo
dm9pZCAqcywgaW50IGMsIGdydWJfc2l6ZV90IG4pCiAgIF9fYXR0cmlidXRlX18gKChhbGlhcyAo
Im1lbXNldCIpKSk7CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21pc2MuYyBiL2dydWIt
Y29yZS9rZXJuL21pc2MuYwppbmRleCBiOWFjODZjMTguLmRiOTYyMzIyNCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vbWlzYy5jCisrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpAQCAtOTks
NiArOTksMzcgQEAgZ3J1Yl9tZW1tb3ZlICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdy
dWJfc2l6ZV90IG4pCiAgIHJldHVybiBkZXN0OwogfQogCitzdGF0aWMgdm9pZCAqCitfX21lbWNw
eV9hbGlnbmVkICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCit7
CisgIGdydWJfYWRkcl90ICpkdyA9IChncnViX2FkZHJfdCAqKSBkZXN0OworICBjb25zdCBncnVi
X2FkZHJfdCAqc3cgPSAoY29uc3QgZ3J1Yl9hZGRyX3QgKikgc3JjOworICBncnViX3VpbnQ4X3Qg
KmQ7CisgIGNvbnN0IGdydWJfdWludDhfdCAqczsKKworICBmb3IgKDsgbiA+PSBzaXplb2YgKGdy
dWJfYWRkcl90KTsgbiAtPSBzaXplb2YgKGdydWJfYWRkcl90KSkKKyAgICAqZHcrKyA9ICpzdysr
OworCisgIGQgPSAoZ3J1Yl91aW50OF90ICopIGR3OworICBzID0gKGNvbnN0IGdydWJfdWludDhf
dCAqKSBzdzsKKyAgZm9yICg7IG4gPiAwOyBuLS0pCisgICAgKmQrKyA9ICpzKys7CisKKyAgcmV0
dXJuIGRlc3Q7Cit9CisKK3ZvaWQgKgorZ3J1Yl9tZW1jcHkgKHZvaWQgKmRlc3QsIGNvbnN0IHZv
aWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKK3sKKyAgLyogQ2hlY2sgaWYgJ2Rlc3QnIGFuZCAnc3Jj
JyBhcmUgYWxpZ25lZCAqLworICBpZiAoKChncnViX2FkZHJfdCkgZGVzdCAmIChzaXplb2YgKGdy
dWJfYWRkcl90KSAtIDEpKSA9PSAwICYmCisgICAgICAoKGdydWJfYWRkcl90KSBzcmMgJiAoc2l6
ZW9mIChncnViX2FkZHJfdCkgLSAxKSkgPT0gMCAmJgorICAgICAgbiA+PSBzaXplb2YgKGdydWJf
YWRkcl90KSkKKyAgICByZXR1cm4gX19tZW1jcHlfYWxpZ25lZCAoZGVzdCwgc3JjLCBuKTsKKwor
ICByZXR1cm4gZ3J1Yl9tZW1tb3ZlIChkZXN0LCBzcmMsIG4pOworfQorCiBjaGFyICoKIGdydWJf
c3RyY3B5IChjaGFyICpkZXN0LCBjb25zdCBjaGFyICpzcmMpCiB7CmRpZmYgLS1naXQgYS9pbmNs
dWRlL2dydWIvbWlzYy5oIGIvaW5jbHVkZS9ncnViL21pc2MuaAppbmRleCAwZDJiYWI3ZGQuLjFi
YjYzMjMxYSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL21pc2MuaAorKysgYi9pbmNsdWRlL2dy
dWIvbWlzYy5oCkBAIC0zOCw2ICszOCw3IEBACiAjZGVmaW5lIGdydWJfZHByaW50Zihjb25kaXRp
b24sIC4uLikgZ3J1Yl9yZWFsX2RwcmludGYoR1JVQl9GSUxFLCBfX0ZVTkNUSU9OX18sIF9fTElO
RV9fLCBjb25kaXRpb24sIF9fVkFfQVJHU19fKQogCiB2b2lkICpFWFBPUlRfRlVOQyhncnViX21l
bW1vdmUpICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pOwordm9p
ZCAqRVhQT1JUX0ZVTkMoZ3J1Yl9tZW1jcHkpICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMs
IGdydWJfc2l6ZV90IG4pOwogY2hhciAqRVhQT1JUX0ZVTkMoZ3J1Yl9zdHJjcHkpIChjaGFyICpk
ZXN0LCBjb25zdCBjaGFyICpzcmMpOwogCiBzdGF0aWMgaW5saW5lIGNoYXIgKgpAQCAtMTAzLDEz
ICsxMDQsNiBAQCBncnViX3N0cmxjcHkgKGNoYXIgKmRlc3QsIGNvbnN0IGNoYXIgKnNyYywgZ3J1
Yl9zaXplX3Qgc2l6ZSkKICAgcmV0dXJuIHJlczsKIH0KIAotLyogWFhYOiBJZiBncnViX21lbW1v
dmUgaXMgdG9vIHNsb3csIHdlIG11c3QgaW1wbGVtZW50IGdydWJfbWVtY3B5LiAgKi8KLXN0YXRp
YyBpbmxpbmUgdm9pZCAqCi1ncnViX21lbWNweSAodm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3Jj
LCBncnViX3NpemVfdCBuKQotewotICByZXR1cm4gZ3J1Yl9tZW1tb3ZlIChkZXN0LCBzcmMsIG4p
OwotfQotCiAjaWYgZGVmaW5lZChfX3g4Nl82NF9fKSAmJiAhZGVmaW5lZCAoR1JVQl9VVElMKQog
I2lmIGRlZmluZWQgKF9fTUlOR1czMl9fKSB8fCBkZWZpbmVkIChfX0NZR1dJTl9fKSB8fCBkZWZp
bmVkIChfX01JTkdXNjRfXykKICNkZWZpbmUgR1JVQl9BU01fQVRUUiBfX2F0dHJpYnV0ZV9fICgo
c3lzdl9hYmkpKQotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
