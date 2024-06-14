Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5B429C27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 06:47:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI0hf-0005Mw-I6; Fri, 14 Jun 2024 02:46:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0hV-0005Hr-Sj
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:18 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0hT-0006lh-St
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:17 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2e724bc466fso20987001fa.3
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 23:46:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718347574; x=1718952374; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CyFrHdywJB27xpZitxlZmUO9oLJhtTgBr9QR12tltAM=;
 b=ONVBPuWwdP8PTRgekJIbDd5nU87w3FaepAtQXEO1nfUv03owYNPHDRStLhK4NVeI+f
 +QnTrOO7qnkijHLVUkBLR0UnR8Mk4OZQH2IP/Z4Q03IzjTM6ribwYXkNx281xYdEYEPK
 5kVA9Ant3fxolQTcfd6oTq4iXTsf7dLGesnKY6p3xBULeS4RRdDUKmAmKvc9YaQxdxJT
 QmRBNc8mAob7UZRufgMtINAQzN6ZytPFhim8SHki0OGeWuc3N4KjQ0oFOIdFtaNL/vmu
 ETBMrMaCB9aMdkYkgM2Qu/HCZx6hCrCrv0bfBu4UPCA04e//+TGSFdf1vCRH7+67loCO
 8yZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718347574; x=1718952374;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CyFrHdywJB27xpZitxlZmUO9oLJhtTgBr9QR12tltAM=;
 b=VcX+WOFkl0h2t3JPb5xqnKYASKGd/RLwwUzoboq/7fb2yeB4ez4w747Mkfg5IDZO8k
 6Ww5cTtIlbRie5hEaZy53M8Dbxbv2OR69SHPFUvTVw4BpxAf3QgoKYFKlj4itJvCeCeD
 SwGYOgtAHdDj9LTOaAKjK61nOLSRHvmSy9zHKpDR7lyePCry2hfJSMCJQJV1ko3gOgAS
 tUx4SLI7RWfwRuPniKxHGwvLFcP0A7n2jb7QkYUliuFIGJ+6mi5nrYLeCNR1mJ5MtBNN
 r1/2K55e37HYpYVMiGwTIi0E8NxTMcLBJURCz7zHoCh+7KkU4r2UCywmhP+4460mPljD
 Cu6A==
X-Gm-Message-State: AOJu0Yy8vHoZ1OvpRofjOPSU8XwsdDkDvOAgYO0dbgoJi4Myoawk9YIA
 APkbBYf2U8y0YfwJTXB8nXvR7zmNo2STsJAmhu1gzaoDZJrsigXQJrFOdhjr7sLfh97gY5bjM2u
 8
X-Google-Smtp-Source: AGHT+IHf/8OKrOI+5NpTpk9RKH/Cz68xPLXoLA0r8PL7anMSRWuOVRbk+ui+uoibp/mZsGYeQuypEA==
X-Received: by 2002:a2e:9cc8:0:b0:2ec:5e6:1c7b with SMTP id
 38308e7fff4ca-2ec0e601063mr14996921fa.34.1718347574290; 
 Thu, 13 Jun 2024 23:46:14 -0700 (PDT)
Received: from localhost (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f855ee7ce5sm24943505ad.129.2024.06.13.23.46.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jun 2024 23:46:13 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v17 06/20] libtasn1: compile into asn1 module
Date: Fri, 14 Jun 2024 14:45:39 +0800
Message-Id: <20240614064553.21614-7-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240614064553.21614-1-glin@suse.com>
References: <20240614064553.21614-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::232;
 envelope-from=glin@suse.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogYXV0b2dlbi5z
aCAgICAgICAgICAgICAgICAgICAgICAgICB8IDE2ICsrKysrKysrKysrKysrKysKIGdydWItY29y
ZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgfCAxNSArKysrKysrKysrKysrKysKIGdydWItY29y
ZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMgfCAyNiArKysrKysrKysrKysrKysrKysrKysrKysr
KwogMyBmaWxlcyBjaGFuZ2VkLCA1NyBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQg
Z3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYwoKZGlmZiAtLWdpdCBhL2F1dG9nZW4u
c2ggYi9hdXRvZ2VuLnNoCmluZGV4IDE5NWRhYTU0MS4uNDMyNzI3MjJmIDEwMDc1NQotLS0gYS9h
dXRvZ2VuLnNoCisrKyBiL2F1dG9nZW4uc2gKQEAgLTUxLDYgKzUxLDIyIEBAIGZvciB4IGluIG1w
aS1hc20tZGVmcy5oIG1waWgtYWRkMS5jIG1waWgtc3ViMS5jIG1waWgtbXVsMS5jIG1waWgtbXVs
Mi5jIG1waWgtbXVsCiAgICAgY3AgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvZ2Vu
ZXJpYy8iJHgiIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpLyIkeCIKIGRvbmUKIAor
ZWNobyAiSW1wb3J0aW5nIGxpYnRhc24xLi4uIgoraWYgWyAtZCBncnViLWNvcmUvbGliL2xpYnRh
c24xLWdydWIgXTsgdGhlbgorICBybSAtcmYgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViCitm
aQorCitta2RpciAtcCBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliCitjcCBncnViLWNv
cmUvbGliL2xpYnRhc24xL2xpYi8qLltjaF0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xp
YgorY3AgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWJ0YXNuMS5oIGdydWItY29yZS9saWIvbGli
dGFzbjEtZ3J1Yi8KKworZm9yIHBhdGNoIGluIFwKKwkwMDAxLWxpYnRhc24xLWRpc2FibGUtY29k
ZS1ub3QtbmVlZGVkLWluLWdydWIucGF0Y2ggXAorCTAwMDItbGlidGFzbjEtY2hhbmdlcy1mb3It
Z3J1Yi1jb21wYXRpYmlsaXR5LnBhdGNoIFwKKwkwMDAzLWxpYnRhc24xLWZpeC10aGUtcG90ZW50
aWFsLWJ1ZmZlci1vdmVycnVuLnBhdGNoIDsgZG8KKyAgcGF0Y2ggLXAxIC1pIGdydWItY29yZS9s
aWIvbGlidGFzbjEtcGF0Y2hlcy8kcGF0Y2gKK2RvbmUKKwogZWNobyAiR2VuZXJhdGluZyBBdXRv
bWFrZSBpbnB1dC4uLiIKIAogIyBBdXRvbWFrZSBkb2Vzbid0IGxpa2UgaW5jbHVkaW5nIGZpbGVz
IGZyb20gYSBwYXRoIG91dHNpZGUgdGhlIHByb2plY3QuCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggN2Zh
OTQ0NmJkLi44OTk0NDAwNGIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRl
ZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKQEAgLTI2MDUsMyArMjYwNSwxOCBA
QCBtb2R1bGUgPSB7CiAgIGVuYWJsZSA9IGVmaTsKICAgZGVwZW5kcyA9IHBhcnRfZ3B0OwogfTsK
KworbW9kdWxlID0geworICBuYW1lID0gYXNuMTsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xLWdy
dWIvbGliL2RlY29kaW5nLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS1ncnViL2xpYi9jb2Rp
bmcuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1lbnQuYzsKKyAgY29t
bW9uID0gbGliL2xpYnRhc24xLWdydWIvbGliL3N0cnVjdHVyZS5jOworICBjb21tb24gPSBsaWIv
bGlidGFzbjEtZ3J1Yi9saWIvcGFyc2VyX2F1eC5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEt
Z3J1Yi9saWIvZ3N0ci5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvZXJyb3Jz
LmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMV93cmFwL3dyYXAuYzsKKyAgY2ZsYWdzID0gJyQo
Q0ZMQUdTX1BPU0lYKSAkKENGTEFHU19HTlVMSUIpJzsKKyAgLy8gLVduby10eXBlLWxpbWl0cyBj
b21lcyBmcm9tIGxpYnRhc24xJ3MgY29uZmlndXJlLmFjCisgIGNwcGZsYWdzID0gJyQoQ1BQRkxB
R1NfUE9TSVgpICQoQ1BQRkxBR1NfR05VTElCKSAtSSQoc3JjZGlyKS9saWIvbGlidGFzbjEtZ3J1
YiAtSSQoc3JjZGlyKS9saWIvbGlidGFzbjEtZ3J1Yi9saWIgLVduby10eXBlLWxpbWl0cyc7Cit9
OwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyBiL2dydWIt
Y29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXgg
MDAwMDAwMDAwLi42MjJiYTk0MmUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xp
YnRhc24xX3dyYXAvd3JhcC5jCkBAIC0wLDAgKzEsMjYgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMCBJQk0gQ29ycG9y
YXRpb24KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0
ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChh
dCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJp
YnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9V
VCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICog
IE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNl
ZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgor
ICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRw
Oi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9kbC5oPgor
CisvKgorICogbGlidGFzbjEgaXMgcHJvdmlkZWQgdW5kZXIgTEdQTDIuMSssIHdoaWNoIGlzIGNv
bXBhdGlibGUKKyAqIHdpdGggR1BMMysuIEFzIEdydWIgYXMgYSB3aG9sZSBpcyB1bmRlciBHUEwz
KywgdGhpcyBtb2R1bGUKKyAqIGlzIHRoZXJlZm9yZSB1bmRlciBHUEwzKyBhbHNvLgorICovCitH
UlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
