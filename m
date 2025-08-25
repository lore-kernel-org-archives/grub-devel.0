Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C039CCA0EED
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:51:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqNI2-0000e3-D0; Sun, 24 Aug 2025 22:50:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHv-0000dO-Tj
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:28 -0400
Received: from mail-il1-x134.google.com ([2607:f8b0:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHt-00080c-Fh
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:27 -0400
Received: by mail-il1-x134.google.com with SMTP id
 e9e14a558f8ab-3ea25a7fff0so5351635ab.2
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:50:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756090224; x=1756695024; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=m549JcyTSgdon2omlsG+vYbtcrNuCCqpBIQkMbrfPjQ=;
 b=LBR4X3zx09pcxj20ZB872vEkhxwsp5YzL1RHX31If0Bn/Duh3Co7FJnA5Sm8BFJ/la
 UB1jsdVIwels9v3L3VdlvAP7b9piV4HTzo6Akf8c5G1ikxIVLnlCDHQfLZSP5loql5RV
 gmPApqAZckx1N2fHRccskduO4CQvgoIgs4g4U1jePVPtDK/pH9/Ky+mwOAi06mu7dk2L
 d+giP9JlfNUtWtUf0V/N+H591TrjCwbJMBF0WGJkN45BDDh4N4jCM/2eeHjlYSxAM46P
 IvYCPN/lxqmrNouSiO47At2i2YfgZ/FBzPjRZnfOX8WVVcFKQHkatOcBWKgMRveoZZfk
 n0gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756090224; x=1756695024;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=m549JcyTSgdon2omlsG+vYbtcrNuCCqpBIQkMbrfPjQ=;
 b=CRQogcl5tSrtbK2j6KwsZMpj3m5jgIzXM9KJaWsJb/tLzwA4jyab6pYYr9AKAbkiz5
 rkvwfQ2ZybIaktuFdhVLkZlWn2s5AeQOlu0bUsSShGbjifaijJSlMn+hgycsc+wPswKE
 4ugHRalWE0ntdZexe37jm6Dr1xHhbSVrtUbSH9QpC9jNicTHkG5m5aq0EZ8HtzkhHBci
 wVmTCbKPL7n5WOE+aUxJ1mN9q6RF+GsoR0XxzAFzUnw+Zwb0xARYnYA67WNkM1SfZvzc
 HiGXLhJhUKyRoPQtOJtMAEPE2LCI52G7psmk/92CPMF42mV7yhYvACyceme26Ne2PhDb
 9mOA==
X-Gm-Message-State: AOJu0Yw+Sjsg7AQ6M0YQfWuy5VMnCMIynqEt0a6CUONXdCzWtqhc8ZiW
 BQDlFeT3+qFdG0bpuJkHcU1wggfS8mB34TN9X2fz6pSAy5rq4iZq883ICfsyQE/j
X-Gm-Gg: ASbGncuL5v211oianGfLBykylXr3J5gPG4o8yhOKy4SjMQT2yLYfxH+xlVr2gKhkpiI
 B/knSGEDghY7h0Jncl4TVYwm6jn72zJQUsug7/prma3K6M9GTjJt5JK0io5WKyvL4/0zyO6gAte
 lINGTTsj2d9h3E5biUBCjBLFcHSMG0mvZKRvwSZf2126tzyNCxm5+1FpkWh78O2VCzmGz8HVRVO
 qNemwuds+s0iCmP68/I+JdZtAyHRRQFAd0NYbnm9+7HFE1O5UnDjyeqneYUvMiO8bcM5y+L6KsU
 BRSWp95tXy0dyJIKeW/MZzc/AELKRTFRdzre8dt9iHQDN0LIRLVQH3+Xnfh1TP/z7Lx0WwlQwKu
 tqMDy+aytGYmB/+OLDxJqbdYlY6DPJ+EDKdL7N0PYkTZFaqxzspea5KuPvOitYvA8b/zQM6G0xa
 j0zVr4Ce7WoQ==
X-Google-Smtp-Source: AGHT+IGiPXMpPFqL1D32V3nr/MneVU5H//JzyHcPB11FJpcvomPX/SAVPrtwk84qf38J5wFbLcGlUQ==
X-Received: by 2002:a05:6e02:1c06:b0:3e5:3ce4:6953 with SMTP id
 e9e14a558f8ab-3e922508756mr164179745ab.22.1756090223699; 
 Sun, 24 Aug 2025 19:50:23 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ecbc25c924sm10822185ab.10.2025.08.24.19.50.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:50:23 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 4/4] docs: Correct Some URLs
Date: Sun, 24 Aug 2025 21:50:14 -0500
Message-Id: <20250825025014.128526-5-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250825025014.128526-1-adhamilt@gmail.com>
References: <20250825025014.128526-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::134;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x134.google.com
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

Q29ycmVjdCBzb21lIG91dGRhdGVkIGxpbmtzIHRvIHZhcmlvdXMgd2Vic2l0ZXMgYW5kIGNoYW5n
ZQpodHRwIHRvIGh0dHBzIGluIGEgZmV3IHBsYWNlcy4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBI
YW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMTQgKysr
KysrKy0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCA0
NjJmYjIwYWMuLjU4ZDAwMTMxOSAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9j
cy9ncnViLnRleGkKQEAgLTEwNTI3LDE2ICsxMDUyNywxNiBAQCBQcmludCBlYWNoIGxpbmUgb2Yg
aW5wdXQgYWZ0ZXIgcmVhZGluZyBpdC4KIEBzdHJvbmd7Q2F1dGlvbjp9IEdSVUIgcmVxdWlyZXMg
YmludXRpbHMtMi45LjEuMC4yMyBvciBsYXRlciBiZWNhdXNlIHRoZQogR05VIGFzc2VtYmxlciBo
YXMgYmVlbiBjaGFuZ2VkIHNvIHRoYXQgaXQgY2FuIHByb2R1Y2UgcmVhbCAxNmJpdHMKIG1hY2hp
bmUgY29kZSBiZXR3ZWVuIDIuOS4xIGFuZCAyLjkuMS4wLnguIFNlZQotQHVyZWZ7aHR0cDovL3Nv
dXJjZXMucmVkaGF0LmNvbS9iaW51dGlscy99LCB0byBvYnRhaW4gaW5mb3JtYXRpb24gb24KK0B1
cmVme2h0dHBzOi8vd3d3LmdudS5vcmcvc29mdHdhcmUvYmludXRpbHMvfSwgdG8gb2J0YWluIGlu
Zm9ybWF0aW9uIG9uCiBob3cgdG8gZ2V0IHRoZSBsYXRlc3QgdmVyc2lvbi4KIEBlbmQgcXVvdGF0
aW9uCiAKIEdSVUIgaXMgYXZhaWxhYmxlIGZyb20gdGhlIEdOVSBhbHBoYSBhcmNoaXZlIHNpdGUK
LUB1cmVme2Z0cDovL2Z0cC5nbnUub3JnL2dudS9ncnVifSBvciBhbnkgb2YgaXRzIG1pcnJvcnMu
IFRoZSBmaWxlCitAdXJlZntodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL30gb3IgYW55IG9m
IGl0cyBtaXJyb3JzLiBUaGUgZmlsZQogd2lsbCBiZSBuYW1lZCBncnViLXZlcnNpb24udGFyLmd6
LiBUaGUgY3VycmVudCB2ZXJzaW9uIGlzCiBAdmFsdWV7VkVSU0lPTn0sIHNvIHRoZSBmaWxlIHlv
dSBzaG91bGQgZ3JhYiBpczoKIAotQHVyZWZ7ZnRwOi8vZnRwLmdudS5vcmcvZ251L2dydWIvZ3J1
Yi1AdmFsdWV7VkVSU0lPTn0udGFyLmd6fQorQHVyZWZ7aHR0cHM6Ly9mdHAuZ251Lm9yZy9nbnUv
Z3J1Yi9ncnViLUB2YWx1ZXtWRVJTSU9OfS50YXIuZ3p9CiAKIFRvIHVuYnVuZGxlIEdSVUIgdXNl
IHRoZSBpbnN0cnVjdGlvbjoKIApAQCAtMTA1NTgsNyArMTA1NTgsNyBAQCBqdXN0IGRvOgogQGVu
ZCBleGFtcGxlCiAKIEFsc28sIHRoZSBsYXRlc3QgdmVyc2lvbiBpcyBhdmFpbGFibGUgdXNpbmcg
R2l0LiBTZWUKLUB1cmVme2h0dHA6Ly93d3cuZ251Lm9yZy9zb2Z0d2FyZS9ncnViL2dydWItZG93
bmxvYWQuaHRtbH0gZm9yIG1vcmUKK0B1cmVme2h0dHBzOi8vd3d3LmdudS5vcmcvc29mdHdhcmUv
Z3J1Yi9ncnViLWRvd25sb2FkLmh0bWx9IGZvciBtb3JlCiBpbmZvcm1hdGlvbi4KIAogQG5vZGUg
UmVwb3J0aW5nIGJ1Z3MKQEAgLTEwNTcwLDcgKzEwNTcwLDcgQEAgbGlzdCBiZWxvdyBiZWZvcmUg
eW91IHN1Ym1pdCBidWdzOgogQGVudW1lcmF0ZQogQGl0ZW0KIEJlZm9yZSBnZXR0aW5nIHVuc2V0
dGxlZCwgcmVhZCB0aGlzIG1hbnVhbCB0aHJvdWdoIGFuZCB0aHJvdWdoLiBBbHNvLAotc2VlIHRo
ZSBAdXJlZntodHRwOi8vd3d3LmdudS5vcmcvc29mdHdhcmUvZ3J1Yi9ncnViLWZhcS5odG1sLCBH
TlUgR1JVQiBGQVF9Lgorc2VlIHRoZSBAdXJlZntodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJl
L2dydWIvZ3J1Yi1mYXEuaHRtbCwgR05VIEdSVUIgRkFRfS4KIAogQGl0ZW0KIEFsd2F5cyBtZW50
aW9uIHRoZSBpbmZvcm1hdGlvbiBvbiB5b3VyIEdSVUIuIFRoZSB2ZXJzaW9uIG51bWJlciBhbmQg
dGhlCkBAIC0xMDYyMCw3ICsxMDYyMCw3IEBAIGltcG9ydGFudC4KIEBlbmQgZW51bWVyYXRlCiAK
IElmIHlvdSBmb2xsb3cgdGhlIGd1aWRlbGluZSBhYm92ZSwgc3VibWl0IGEgcmVwb3J0IHRvIHRo
ZQotQHVyZWZ7aHR0cDovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/Z3JvdXA9Z3J1YiwgQnVnIFRy
YWNraW5nIFN5c3RlbX0uCitAdXJlZntodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/Z3Jv
dXA9Z3J1YiwgQnVnIFRyYWNraW5nIFN5c3RlbX0uCiBBbHRlcm5hdGl2ZWx5LCB5b3UgY2FuIHN1
Ym1pdCBhIHJlcG9ydCB2aWEgZWxlY3Ryb25pYyBtYWlsIHRvCiBAZW1haWx7YnVnLWdydWJAQGdu
dS5vcmd9LCBidXQgd2Ugc3Ryb25nbHkgcmVjb21tZW5kIHRoYXQgeW91IHVzZSB0aGUKIEJ1ZyBU
cmFja2luZyBTeXN0ZW0sIGJlY2F1c2UgZS1tYWlsIGNhbiBiZSBwYXNzZWQgb3ZlciBlYXNpbHku
CkBAIC0xMDYzNSw3ICsxMDYzNSw3IEBAIEdSVUIgMiBpcyBub3cgcXVpdGUgc3RhYmxlIGFuZCB1
c2VkIGluIG1hbnkgcHJvZHVjdGlvbiBzeXN0ZW1zLiAgV2UgYXJlCiBjdXJyZW50bHkgd29ya2lu
ZyBvbiB0aGUgMi54IHNlcmllcy4KIAogSWYgeW91IGFyZSBpbnRlcmVzdGVkIGluIHRoZSBkZXZl
bG9wbWVudCBvZiBHUlVCIDIsIHRha2UgYSBsb29rIGF0Ci1AdXJlZntodHRwOi8vd3d3LmdudS5v
cmcvc29mdHdhcmUvZ3J1Yi9ncnViLmh0bWwsIHRoZSBob21lcGFnZX0uCitAdXJlZntodHRwczov
L3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIvZ3J1Yi5odG1sLCB0aGUgaG9tZXBhZ2V9LgogCiAK
IAotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
