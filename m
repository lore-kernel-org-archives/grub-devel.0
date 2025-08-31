Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A127FCA0FE8
	for <grub-devel@archiver.kernel.org>; Sun, 31 Aug 2025 15:45:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uskEj-00014W-94; Sun, 31 Aug 2025 11:44:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1usjwp-0001ge-2P
 for grub-devel@gnu.org; Sun, 31 Aug 2025 11:26:27 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1usjwm-0006yg-Qs
 for grub-devel@gnu.org; Sun, 31 Aug 2025 11:26:26 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-3d1bf79d6afso829784f8f.3
 for <grub-devel@gnu.org>; Sun, 31 Aug 2025 08:26:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1756653983; x=1757258783; darn=gnu.org;
 h=content-transfer-encoding:autocrypt:subject:from:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xChsrnsT+oZht8x1hSVQo99GO7c+5f87rYQgEuCUIgo=;
 b=glLbCuVtMd1eF/mDedBy5B3wqc5o+ZVHAOCclCCOJ2sztFRgskHBKBj+dkAjkiraNA
 aKCp9txAqFBM2FHsigfFU7sIvaoJxDcRAbF7KnedrFREGQxuG0hwrQglhQ/4Lcm6PhT6
 qAngsFzDMLVf/dXGPpWG6AJHZYwUeaUrD4gciCLEImA+gGGOyHi/Pgr5QMkUUXgbXyto
 KWWyZXiIyIC1v3AUNVpJCPD8FQJocj7cN69ivIgaRjJWPUeWyeAUqX++gzLA3P4IZmLT
 MGwuBnIJ3dWxVdH7fak2QApT62LvG/hVmdPgMLNshsTUq5eMNBUQ0drjJi2fwgT3tNd1
 OsQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756653983; x=1757258783;
 h=content-transfer-encoding:autocrypt:subject:from:to
 :content-language:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xChsrnsT+oZht8x1hSVQo99GO7c+5f87rYQgEuCUIgo=;
 b=QW+PXrv6dIFeWGvIPa5E6Yx+3VsM8DI1IwDD2ewRXOdDIkKLl3o9UkKqjDPP0y1tH7
 iwbBnI6toy/Gp/I+UaSFeSO+JacbOcIN3wRwpVJ7d/9Zl8a3EpN/HYWHVklo5lR2qZg2
 UIq/epEeiUT8tU2lAF3h3vzH5YnUZvwLWSm/Fl/ZjuCOkEf5Brn1JV78OxB/nUQaQVcc
 GHGGO92zId3Pv8h8CBgeMB7Ed4YME1lYYp/31p8XvvUM7BvkUhPUFK5suWhKeKkB6Mbs
 bkF/KIaLm4epmoGOl5p1roygGn4ZYfMUAj+QYPEak1YmLYEYGpAnta3xsnYnzmY4L7uP
 1OmQ==
X-Gm-Message-State: AOJu0Yw8IPrRUa1Cj0mGJag1sFQoSgDklqezWytsCLrWohbT/Dgx4Kgq
 KNlTVGvJUhbzCu86CvzEZRMvM5U+tRvoALH5ck2fKptRXXS0YJ+b2a1VzxbtIv6i
X-Gm-Gg: ASbGncsxaXJulCMJDqQ0ra3bBjSzrhgxplwM9uUqK0L1t2FqmcOyRb/RGT8Bi1ClIGJ
 NaXK3ZDf2nJSPbPhyseNHu02KPGWkB490bkbSGBW/irKSpAEC4zGwmjTL9mNQEP1f87Ob3PVRwl
 l2nnjm7nOX1HIKyjAC7C3iiqQKJZFXsmPVodKbAksX+9TZlMkfxSweM1wr9mxTj0zF+RrBVIFne
 nIy3rq2K9UrVE5TT/3KH3xLhMdyBFKh11R7IWtpsYneoTj+yOXhe4I18+7bmfN2xqN/ZIS1U3GB
 x43bnjqSEWXUYKMufrgvUMwIjcYOogBo6tJJKOYMjeU5DaB3FXqc+UDOtwxHfaXqNG1slgzMdu8
 UYC2c7axCX3Elo1q7nBOpb9UlH5ZmJM9VEj32hFnbXr/slNGXvlV/8p/ODOaFyNAdWhPealImLe
 k0DqupWflC
X-Google-Smtp-Source: AGHT+IFEok4RIqS4Af41YkwPCOVsHbPsyAk2dwm3pvEKio/Nw609vN0f9/p/MFm5iB/h6ZIZWUkWCw==
X-Received: by 2002:a05:6000:3105:b0:3cf:2700:6819 with SMTP id
 ffacd0b85a97d-3d1e01d2bd4mr4309955f8f.45.1756653982703; 
 Sun, 31 Aug 2025 08:26:22 -0700 (PDT)
Received: from [10.89.63.70] (p57a1a59c.dip0.t-ipconnect.de. [87.161.165.156])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-45b6b1cdf05sm113200355e9.1.2025.08.31.08.26.22
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 31 Aug 2025 08:26:22 -0700 (PDT)
Message-ID: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
Date: Sun, 31 Aug 2025 17:26:21 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US, de-DE
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Cannot boot from IA32 system a 64bit x86_64 kernel.
Autocrypt: addr=tobias.powalowski@googlemail.com; keydata=
 xsBNBE4j2kMBCADIc5H8FTVyhxTV1ucwPYD16xFm2ksvoIxRqUU60OJSoUIN14J9aUrpa226
 P1MDnuUnnYeOq4OEP+N1I+CyfhhdldfaXMS5weEILDrWNSYof5R3y4gHc5cqTdoxqcw8VO4n
 9WDS9bYh2y8hXOutKpij+DKmdG7TD71dBIu3pIFACsTmN990LDzTdBn1gznmBHU3qEnYy6YN
 V62t9hHTh8I3i1Qty0diLfLXhHkmEP2hdZ2hAW8qkxXPSAgqzcij6bqzXaIEtPIPZq9g5yLI
 N5jq1zprSZ7rxkjYw9nRl/C0OYWzB2Fu8h4kwK9ay+Kb7uyVs8W+13kfPp/23akLKc1nABEB
 AAHNNFRvYmlhcyBQb3dhbG93c2tpIDx0b2JpYXMucG93YWxvd3NraUBnb29nbGVtYWlsLmNv
 bT7CwNIEEwEIAIYFgmLJeDkECwkIBwkQdx32Yn7faB9HFAAAAAAAHgAgc2FsdEBub3RhdGlv
 bnMuc2VxdW9pYS1wZ3Aub3Jn3lzsTJodXa4iAHOuS+AXVbfyQcYAgueL7KMTfXCdJUIDFQgK
 BBYCAwECF4ACGwMCHgEWIQRbfj+3G38QMpocA6t3HfZift9oHwAAnccH/3shtmvo0UJ6jYNM
 V3s4GCZTvtTNMt2wPWMcN+TfByFfju1Gp+JF08IlP20jSXtxe2A3tsUt30zUVa0vFRuJwcHW
 RMx3yvT9xpIHY0N6axkV8JdibCXIy2bPU7RtxgbpWlNzdzyYVrSPqROoHfZcd8n1HGb6//m3
 MHOJnGipO7gHn+pgzyLHRkcqAaSssH4vhnd7q1fIY+Nxi0Ct9xZ+ZiHPWfvKdU89IfzAGC8H
 5kou0Kqb7cW/WUaygDIom0Rhed1aG0BVK6ZpMajEb990Pe1/X0SzPtPzLQCEC70erSJ1dRLy
 bZmK9KkYvz1MG1m8lIRxw8VFoSNiIq3nD+whSJzOwE0ETiPaQwEIALiTKWbjLeBkbyfQ3Nqp
 3tTCGfGmsfAdP5YzZtI01pFq1PVYtsCO09Sitxlo37IukDBfIp1KvOpKCAOvDQvpCIYkMehq
 C8vrjmRxYVe2wjRe9QSQ3UNbVP4pEAUUe9jj3h+EDazwNkHBZUf8ps8p2CzBtezRXhDckBqp
 cacrpvOYsR1OWzV4ARu/QS/5HDzMzY75FL5ms08v4UXAM2kjV5wNMUl0silDwEB+oej5Piht
 xGrqCGTsDMHU3McLL1aNFuMKKyZixxaHnk9kPS/xwWd/KnCjLWUV8EtfGt0b1zOwSnPnMFgZ
 K5KEx2Tr9rXYGXRW/9Qt8LltwIAM8up2BbsAEQEAAcLAvgQYAQgAcgWCYsl4OQkQdx32Yn7f
 aB9HFAAAAAAAHgAgc2FsdEBub3RhdGlvbnMuc2VxdW9pYS1wZ3Aub3Jn5EnEZyR1I6mUNjYl
 r8+ud2+SBPaGL1bNdTTpNSBovKMCGwwWIQRbfj+3G38QMpocA6t3HfZift9oHwAAVggH/1cE
 NNnXQy73l3bjfpGPlPMdP7OEPOgrmHAPnSH8hKrcjm6KMFnwansP/MRmAsphHZ6eXKzuJM2t
 Xpoe42Ikp2QQC/fC6glCU3D8HTXciNXdRUYEbYoZIXxyYx+0F4GzoJqc5hpdno/8NjpbKbFj
 WCD4bjJJ/WC2d1LPuB0mz4njMaKOlLJMMJo4oAcTWGzVEiITF/nHagSoGS6bSBxF1QE36kTh
 pz0bVKfwlxgfCwLoqVHO8QMSZ8V7S1EhN2qd2PCOx1uRA95ShACh1UggbgqGGQRgGKnuRvZ2
 R+F5fiya9va1HLXsYfCbgX5HEAG3dcLteyNHLyuJuXnK4D+BuXM=
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 31 Aug 2025 11:44:56 -0400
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
From: Tobias Powalowski via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpJIGp1c3Qgc3R1bWJsZWQgb3ZlciB0aGlzIGVycm9yIGluIG15IGFyY2hib290IHByb2pl
Y3Q6CgpPdXRwdXQgZnJvbSBxZW11IHNlcmlhbCBjb25zb2xlOgoKISEhISBJQTMyIEV4Y2VwdGlv
biBUeXBlIC0gMEUoI1BGIC0gUGFnZS1GYXVsdCnCoCBDUFUgQXBpYyBJRCAtIDAwMDAwMDAwICEh
ISEKRXhjZXB0aW9uRGF0YSAtIDAwMDAwMDAzwqAgSTowIFI6MCBVOjAgVzoxIFA6MSBQSzowIFNT
OjAgU0dYOjAKRUlQwqAgLSBCQjBFMDIwOSwgQ1PCoCAtIDAwMDAwMDEwLCBFRkxBR1MgLSAwMDIx
MDA0NgpFQVjCoCAtIDAwMDAwMDAxLCBFQ1ggLSBCQjY3ODMxMCwgRURYIC0gQkZFOUY0NkMsIEVC
WCAtIDAwMDAwMDAwCkVTUMKgIC0gQkZFOUY0NjAsIEVCUCAtIEJGRTlGNDg4LCBFU0kgLSBCQkIy
M0VFMCwgRURJIC0gMDAwMDAwRDAKRFPCoCDCoC0gMDAwMDAwMDgsIEVTwqAgLSAwMDAwMDAwOCwg
RlPCoCAtIDAwMDAwMDA4LCBHU8KgIC0gMDAwMDAwMDgsIFNTIC0gCjAwMDAwMDA4CkNSMMKgIC0g
ODAwMTAwMzMsIENSMiAtIEJCMEUwNzBBLCBDUjMgLSBCRkMwMTAwMCwgQ1I0IC0gMDAwMDA2NjAK
RFIwwqAgLSAwMDAwMDAwMCwgRFIxIC0gMDAwMDAwMDAsIERSMiAtIDAwMDAwMDAwLCBEUjMgLSAw
MDAwMDAwMApEUjbCoCAtIEZGRkYwRkYwLCBEUjcgLSAwMDAwMDQwMApHRFRSIC0gQkY5REMwMDAg
MDAwMDAwNDcsIElEVFIgLSBCRjUzODAxMCAwMDAwMDdGRgpMRFRSIC0gMDAwMDAwMDAsIFRSIC0g
MDAwMDAwMDAKRlhTQVZFX1NUQVRFIC0gQkZFOUYxQTAKISEhISBGaW5kIGltYWdlIGJhc2VkIG9u
IElQKDB4QkIwRTAyMDkpIChObyBQREIpIAooSW1hZ2VCYXNlPTAwMDAwMDAwQkIwQzZGRTAsIEVu
dHJ5UG9pbnQ9MDAwMDAwMDBCQkZFOUEzNSkgISEhIQoKSSBhbSBubyBsb25nZXIgYWJsZSB0byBz
dXBwb3J0IFVFRkkgTUlYRUQgTU9ERS4KCkFueSBpZGVhIGhvdyB0byBmdXJ0aGVyIGRlYnVnLiBT
ZWVtcyBub3QgbWFueSBwZW9wbGUgZG8gTUlYIE1PREUgYm9vdGluZyAKYW55bW9yZS4KCkdydWIg
VmVyc2lvbiBpcyBzdGFuZGFyZCBBcmNoIExpbnV4OiAyLjEyLnIyOTIuZzczZDFjOTU5LTEKCjIu
MTItMyBmcm9tIEphbnVhcnkgZGlkbid0IHN1ZmZlciBmcm9tIHRoaXMgYnVnLgoKVGhhbmtzIGlu
IGFkdmFuY2UuCgpCZXN0IHJlZ2FyZHMKCnRwb3dhCgotLSAKClRvYmlhcyBQb3dhbG93c2tpCkFy
Y2ggTGludXggRGV2ZWxvcGVyICh0cG93YSkKaHR0cHM6Ly93d3cuYXJjaGxpbnV4Lm9yZwp0cG93
YUBhcmNobGludXgub3JnCgpBcmNoYm9vdCBEZXZlbG9wZXIKaHR0cHM6Ly9hcmNoYm9vdC5jb20K
ClN0LiBNYXJ0aW4tQXBvdGhla2UKSGVyem9nLUdlb3JnLVN0ci4gMjUKODk0MTUgTGF1aW5nZW4K
aHR0cHM6Ly93d3cuc3QtbWFydGluLWFwby5kZQppbmZvQHN0LW1hcnRpbi1hcG8uZGUKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
