Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B4BCEE0213
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 15:46:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soPY2-0005jW-RB; Wed, 11 Sep 2024 11:46:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1soPXy-0005UB-9A
 for grub-devel@gnu.org; Wed, 11 Sep 2024 11:46:22 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1soPXv-0004h8-9e
 for grub-devel@gnu.org; Wed, 11 Sep 2024 11:46:20 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-374c4c6cb29so6194419f8f.3
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 08:46:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1726069577; x=1726674377; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=x292m5HCFf2DmV8xP1aLmXwMEIKaUjzOQxJCHPdQ6PA=;
 b=VmyF+dMrS4fZ/T4rLJ/bI8aYPMrHBnftum4UiSZi1FEWkXVYpN+1jgWi23ijiAG3ua
 hKmFXM4ggN8IM8LIvKovEd/Ddsk/ZK5bU1zNZxatvtS/jUXjRHC+g74hQioXW/Eqmybl
 ApLVcJpBBHFv4Koy5IEAE7o/5RsmmLfCW7cITxM1zl5fu12d/5j9JJXbGBDvefjg2wYy
 ldq/e5tYStz5Kl5JI3skZRmDj6vdkMr2/5AuWG/LwLAsae73LX+TeDs+FXnesZnES7zv
 w/HpSXjOZhCLciLMMsN10D9ecz2OwczFoYu5sN64LkZ1lZA2wnfGWaMcYaPzsPFFPNsf
 Fgtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726069577; x=1726674377;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=x292m5HCFf2DmV8xP1aLmXwMEIKaUjzOQxJCHPdQ6PA=;
 b=WJfXaSR8nWIBVR4FJKrTfI3v/XJ3FJxKKqVDJRAckKlbhqjZmpoFpmfTYU+o+3ovwN
 +c9slrzDHNra/s32sZU7BLVmvhqhg0AbBAKkybwFYcwhx+j7M42RTDXsuU3A5DCnwWLz
 m3d5dcDEz5d4bAXUOvtb7pgeZtxNPvFdGn2Rnq5zk3PU0qFwAx5VXNclMDwlWhb0RdIL
 hSXjN4VE/n+kBtDIanpryVt1fEMnvdwfEGCyuLWR8LVjDq2TD0qXO6ruwYdVFZYvGFfC
 cg+XrYBkhT/O4XQykF3VzczJWNn5Zr+CZwtkFOR9f+QFjGFT2AmsKH+HPE2CncJh/10v
 4GXA==
X-Forwarded-Encrypted: i=1;
 AJvYcCXrHQ76MRkoi39tm1QNZj2GOxvu1aEilPkD06c2GLs0zaNnliHDf/x8KyMj69yPvNuixAXJovdlLpSe@gnu.org
X-Gm-Message-State: AOJu0YzZkeT1bLrHG9jZkRG/oS7h01wTIvHjbHgRwlXKwKi7AdvsvAyO
 Gin7lz5WIxpj1nMhTO4P7Y8oiSU6DjaKdQqyS9sBadNTWJz0QXep
X-Google-Smtp-Source: AGHT+IF2z8xwgHz7xWGwFEi/KyRD2oXtyOZH/zBp4dtMMl9XzpHpSgDCdt4c6c7pSsXZQ7DlPptPfw==
X-Received: by 2002:adf:f247:0:b0:374:c8b7:63ec with SMTP id
 ffacd0b85a97d-378922a6c62mr13142425f8f.21.1726069577145; 
 Wed, 11 Sep 2024 08:46:17 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0fd0f.dip0.t-ipconnect.de. [79.224.253.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-378956654e8sm11921038f8f.41.2024.09.11.08.46.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Sep 2024 08:46:15 -0700 (PDT)
Message-ID: <52144f27-f91d-4250-971c-734313b0fa8c@googlemail.com>
Date: Wed, 11 Sep 2024 17:46:14 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
To: adrian15sgd <adrian15sgd@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
 <3c3625cd-b2c9-4152-96df-ba23975113f2@googlemail.com>
 <409120d1-be87-4008-1504-bac3ba02a328@gmail.com>
Content-Language: en-US, de-DE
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
In-Reply-To: <409120d1-be87-4008-1504-bac3ba02a328@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-wr1-x430.google.com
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
From: Tobias Powalowski via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cj4gVGhpcyBpcyB3aGF0IGl0IHVzdWFsbHkgaGFwcGVucyBpbiBhIFNlY3VyZSBCb290IHNjZW5h
cmlvOgo+Cj4gLSBVRUZJIEZpcm13YXJlIGxvYWRzIHVwIC9CT09UL0JPT1RYNjQuRUZJCj4gLSBC
T09UWDY0LkVGSSAoc2hpbSkgaXMgbG9hZGVkLiAoU2lnbmVkIGJ5IE1pY3Jvc29mdCkKPiAtIEdS
VUJYNjQuRUZJIChHcnViKSBpcyBsb2FkZWQuIChTaWduZWQgYnkgRGViaWFuKQo+IC0gS2VybmVs
IGlzIGxvYWRlZC4gKFNpZ25lZCBieSBEZWJpYW4pCj4KPiAuLi4gaWYgYW55IG9mIHRoZSBwcmV2
aW91cyBzaWduYXR1cmVzIGFyZSBub3QgdmFsaWQuLi4gU2VjdXJlIEJvb3QgCj4gcmVmdXNlcyB0
byBib290IGV2ZXJ5dGhpbmcuCj4KPiBTbyB3aGVuIEkgc2F5IHRoYXQgU3VwZXJHcnViIFNlY3Vy
ZUJvb3Qgc3VwcG9ydCBpcyBiYXNlZCBvbiBEZWJpYW4gCj4gYmluYXJpZXMgSSdtIGFjdHVhbGx5
IHNheWluZyB0aGF0IEknbSB1c2luZyB0aGVpciBzaWduZWQgYmluYXJpZXMgZm9yIAo+IHNoaW0g
YW5kIGdydWIuCj4gSSdtIGFsc28gdXNpbmcgdGhlIFVidW50dSBvbmVzLiBTby4uLiB3aXRoIFNH
MkQgeW91IGNhbiBib290IAo+IFNlY3VyZUJvb3Qgc2lnbmVkIERlYmlhbiBrZXJuZWxzIGFuZCBT
ZWN1cmVCb290IHNpZ25lZCBVYnVudHUga2VybmVscyAKPiBvbiBhCj4gU2VjdXJlQm9vdCBlbmFi
bGVkIFVFRkkgRmlybXdhcmUuIChBcyBsb25nIGFzIHRob3NlIHNoaW0gYW5kIGdydWIgCj4gYmlu
YXJpZXMgc2lnbmF0dXJlcyBhcmUgbm90IHJldm9rZWQgYWNjb3JkaW5nIHRvIHRoZSBVRUZJJ3Mg
U0JBVCkKPgpZb3UgY2FuIGJvb3QgYW55IHN5c3RlbSB3aXRoIGEgTU9LIE1hY2hpbmUgT3duZXIg
S2V5IHRoYXQgaXMgYWRkZWQgdG8gCnRoZSBFRkkgdmFyaWFibGVzIGJ5IG1vayBtYW5hZ2VyIHRv
b2wuCgpJbiB5b3VyIHNjZW5hcmlvLCBzaGltIGxhdW5jaGVzIG1va21hbmFnZXIgaW4gd2hpY2gg
eW91IGNhbiBhZGQgYW55IAprZXJuZWwgYW5kIGFueSBib290IG1hbmFnZXIgdG8gZWZpIHZhcmlh
Ymxlcy4KCkF0IGxlYXN0IGZvciBteSBBcmNoIExpbnV4IHNldHVwIHRoaXMgd29ya3MgZmluZSB3
aXRoIGZlZG9yYSdzIHNoaW0uIEkgCnRoaW5rIFZlbnRveSBhbHNvIHVzZXMgdGhpcyBtZXRob2Qg
Zm9yIGJvb3RpbmcgYW55dGhpbmcuCgpCZXN0IHJlZ2FyZHMKCnRwb3dhCgotLSAKVG9iaWFzIFBv
d2Fsb3dza2kKQXJjaCBMaW51eCBEZXZlbG9wZXIgKHRwb3dhKQpodHRwczovL3d3dy5hcmNobGlu
dXgub3JnCnRwb3dhQGFyY2hsaW51eC5vcmcKCkFyY2hib290IERldmVsb3BlcgpodHRwczovL2Fy
Y2hib290LmNvbQoKU3QuIE1hcnRpbi1BcG90aGVrZQpIZXJ6b2ctR2VvcmctU3RyLiAyNQo4OTQx
NSBMYXVpbmdlbgpodHRwczovL3d3dy5zdC1tYXJ0aW4tYXBvLmRlCmluZm9Ac3QtbWFydGluLWFw
by5kZQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
