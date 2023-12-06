Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F10CC4167B
	for <grub-devel@archiver.kernel.org>; Wed,  6 Dec 2023 04:06:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rAjAJ-000301-WC; Tue, 05 Dec 2023 23:05:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rAjAC-0002zb-BV
 for grub-devel@gnu.org; Tue, 05 Dec 2023 23:05:33 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rAjA9-0007Xs-OT
 for grub-devel@gnu.org; Tue, 05 Dec 2023 23:05:32 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2c9f84533beso41600411fa.1
 for <grub-devel@gnu.org>; Tue, 05 Dec 2023 20:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1701835527; x=1702440327; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bwK11Bmr+U1jkY5HNgAsdp3geIkmHSdmZncVQtCJh3w=;
 b=BvcnhdhX25CNvf9VkUdOjqbX3bW4YpJAMbindUf/SW9hXqJiDHE7s9lUte99jAzb1G
 mXRDr6D1L+FPRxhJtgLhA0o09FlpW1InmwwRcgiVxUoY74RS2IG2S8J5tCJz4KHUWr0s
 QZcQZy3Ozy5h5ZpisOY7grCD6dhYIy4cIWlEwoLn5dpb32bOWiuS2Ud7uMn3TVtyNEEB
 rqIfeoPolHfL4NJJN35IpkZqPH+E4/PvYXYFbyhmD+xDa0rGsJ/sVt2Qi1jWLm0AHNyz
 J+WctK9tG8qus9PqqlR6zdFiyk/cbeXhmeIhD1+mgP/RWop/X0wtEZBTZNxqjhiHaDkt
 oKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1701835527; x=1702440327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=bwK11Bmr+U1jkY5HNgAsdp3geIkmHSdmZncVQtCJh3w=;
 b=HBnKglRgnuG8vlIcNv/baQiinHZ+5O2Fr6G7HSoUbWdPoh7LXCCrnaKdjNHwC6xyrQ
 Q0pIM2lmqWeEuZ0P7x5WPYQcV6VWVA00duLMYdn/G3y+zBBDnnDSjRltC7tBlKPGiIzQ
 pm5kRh4bcZT6OLAS6UiYCZAdNdXTq35lot97oc9TO+nQ2fyMLNusf9hKJsTi6ekgjdQR
 apYDFw8MDl5BHMGs8MPRjNEDOhL63f9spoHjp1eb1asAPpEA6SN9FDUxRgvIIY5i18uP
 OKuJmD2PHhjBCE/IedUT8vKEfyuROcXiODpNSHsmr7aoT74m3KySzhIGG8Q9E5Q/5FO2
 c5fQ==
X-Gm-Message-State: AOJu0YxGJpYIC7dMNxfFgBG4XotG95YTlNE1/sBcME1nnr/U6v7xTQPQ
 +VDe91jX5mEX2xWCTXtlAfxqWmgZIUmjHHvQT8o=
X-Google-Smtp-Source: AGHT+IHG+9cl+cYgD3zjOFKhuEgcwyVHaI6bb4pLaobV64a5zTbLEia8TTcE3VhHWWAE62ZbLNYPuw==
X-Received: by 2002:a2e:98c6:0:b0:2ca:1bef:fd2f with SMTP id
 s6-20020a2e98c6000000b002ca1beffd2fmr151711ljj.43.1701835527063; 
 Tue, 05 Dec 2023 20:05:27 -0800 (PST)
Received: from localhost (118-168-129-174.dynamic-ip.hinet.net.
 [118.168.129.174]) by smtp.gmail.com with ESMTPSA id
 by19-20020a056e02261300b0035cc242a29bsm1007566ilb.48.2023.12.05.20.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 05 Dec 2023 20:05:26 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 1/2] mkstandalone: ensure stable timestamps for generated
 images
Date: Wed,  6 Dec 2023 11:42:03 +0800
Message-ID: <20231206040517.13234-2-mchang@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231206040517.13234-1-mchang@suse.com>
References: <20231206040517.13234-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::236;
 envelope-from=mchang@suse.com; helo=mail-lj1-x236.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Bernhard Wiedemann <bwiedemann@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjaGFuZ2UgbWlycm9ycyBhIHByZXZpb3VzIGZpeCBbMV0gYnV0IGlzIHNwZWNpZmljIHRv
IGltYWdlcwpnZW5lcmF0ZWQgYnkgZ3J1Yi1ta3N0YW5kYWxvbmUuCgpUaGUgZm9ybWVyIGZpeCAo
ODVhN2JlMjQxKSBmb2N1c2VkIG9uIHV0aWxpemluZyBhIHN0YWJsZSB0aW1lc3RhbXAKZHVyaW5n
IGJpbmFyeSBnZW5lcmF0aW9uIGluIHRoZSB1dGlsL21raW1hZ2UgY29udGV4dC4gVGhpcyBjb21t
aXQKZXh0ZW5kcyB0aGF0IGFwcHJvYWNoIHRvIHRoZSBpbWFnZXMgcHJvZHVjZWQgYnkgZ3J1Yi1t
a3N0YW5kYWxvbmUsCmVuc3VyaW5nIGNvbnNpc3RlbmN5IGFuZCBzdGFiaWxpdHkgaW4gdGltZXN0
YW1wcyBhY3Jvc3MgYWxsIGdlbmVyYXRlZApiaW5hcmllcy4KClsxXSA4NWE3YmUyNDEgdXRpbC9t
a2ltYWdlOiBVc2Ugc3RhYmxlIHRpbWVzdGFtcCB3aGVuIGdlbmVyYXRpbmcKYmluYXJpZXMuCgpT
aWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClNpZ25lZC1vZmYt
Ynk6IEJlcm5oYXJkIFdpZWRlbWFubiA8YndpZWRlbWFubkBzdXNlLmNvbT4KLS0tCiB1dGlsL2dy
dWItbWtzdGFuZGFsb25lLmMgfCAxMCArKysrKy0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNl
cnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3N0YW5k
YWxvbmUuYyBiL3V0aWwvZ3J1Yi1ta3N0YW5kYWxvbmUuYwppbmRleCBiZGJlZWE2YTYuLjhlMTIy
OTkyNSAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5jCisrKyBiL3V0aWwvZ3J1
Yi1ta3N0YW5kYWxvbmUuYwpAQCAtMzAsNiArMzAsOSBAQAogI3ByYWdtYSBHQ0MgZGlhZ25vc3Rp
YyBlcnJvciAiLVdtaXNzaW5nLXByb3RvdHlwZXMiCiAjcHJhZ21hIEdDQyBkaWFnbm9zdGljIGVy
cm9yICItV21pc3NpbmctZGVjbGFyYXRpb25zIgogCisvKiB1c2UgMjAxNS0wMS0wMVQwMDowMDow
MCswMDAwIGFzIGEgc3RvY2sgdGltZXN0YW1wICovCisjZGVmaW5lIFNUQUJMRV9FTUJFRERJTkdf
VElNRVNUQU1QIDE0MjAwNzA0MDAKKwogc3RhdGljIGNoYXIgKm91dHB1dF9pbWFnZTsKIHN0YXRp
YyBjaGFyICoqZmlsZXM7CiBzdGF0aWMgaW50IG5maWxlczsKQEAgLTE4NCw3ICsxODcsNiBAQCBh
ZGRfdGFyX2ZpbGUgKGNvbnN0IGNoYXIgKmZyb20sCiAgIHN0cnVjdCBoZWFkIGhkOwogICBncnVi
X3V0aWxfZmRfdCBpbjsKICAgc3NpemVfdCByOwotICBncnViX3VpbnQzMl90IG10aW1lID0gMDsK
ICAgZ3J1Yl91aW50MzJfdCBzaXplOwogCiAgIENPTVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAo
aGQpID09IDUxMik7CkBAIC0xOTIsOCArMTk0LDYgQEAgYWRkX3Rhcl9maWxlIChjb25zdCBjaGFy
ICpmcm9tLAogICBpZiAoZ3J1Yl91dGlsX2lzX3NwZWNpYWxfZmlsZSAoZnJvbSkpCiAgICAgcmV0
dXJuOwogCi0gIG10aW1lID0gZ3J1Yl91dGlsX2dldF9tdGltZSAoZnJvbSk7Ci0KICAgb3B0ciA9
IHRjbiA9IHhtYWxsb2MgKHN0cmxlbiAodG8pICsgMSk7CiAgIGZvciAoaXB0ciA9IHRvOyAqaXB0
ciA9PSAnLyc7IGlwdHIrKyk7CiAgIGZvciAoOyAqaXB0cjsgaXB0cisrKQpAQCAtMjM0LDcgKzIz
NCw3IEBAIGFkZF90YXJfZmlsZSAoY29uc3QgY2hhciAqZnJvbSwKICAgICAgIG1lbWNweSAoaGQu
Z2lkLCAiMDAwMTc1MCIsIDcpOwogCiAgICAgICBzZXRfdGFyX3ZhbHVlIChoZC5zaXplLCBvcHRy
IC0gdGNuLCAxMik7Ci0gICAgICBzZXRfdGFyX3ZhbHVlIChoZC5tdGltZSwgbXRpbWUsIDEyKTsK
KyAgICAgIHNldF90YXJfdmFsdWUgKGhkLm10aW1lLCBTVEFCTEVfRU1CRURESU5HX1RJTUVTVEFN
UCwgMTIpOwogICAgICAgaGQudHlwZWZsYWcgPSAnTCc7CiAgICAgICBtZW1jcHkgKGhkLm1hZ2lj
LCBNQUdJQywgc2l6ZW9mIChoZC5tYWdpYykpOwogICAgICAgbWVtY3B5IChoZC51bmFtZSwgImdy
dWIiLCA0KTsKQEAgLTI2NCw3ICsyNjQsNyBAQCBhZGRfdGFyX2ZpbGUgKGNvbnN0IGNoYXIgKmZy
b20sCiAgIG1lbWNweSAoaGQuZ2lkLCAiMDAwMTc1MCIsIDcpOwogCiAgIHNldF90YXJfdmFsdWUg
KGhkLnNpemUsIHNpemUsIDEyKTsKLSAgc2V0X3Rhcl92YWx1ZSAoaGQubXRpbWUsIG10aW1lLCAx
Mik7CisgIHNldF90YXJfdmFsdWUgKGhkLm10aW1lLCBTVEFCTEVfRU1CRURESU5HX1RJTUVTVEFN
UCwgMTIpOwogICBoZC50eXBlZmxhZyA9ICcwJzsKICAgbWVtY3B5IChoZC5tYWdpYywgTUFHSUMs
IHNpemVvZiAoaGQubWFnaWMpKTsKICAgbWVtY3B5IChoZC51bmFtZSwgImdydWIiLCA0KTsKLS0g
CjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
