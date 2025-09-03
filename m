Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 691AACA0FF2
	for <grub-devel@archiver.kernel.org>; Wed,  3 Sep 2025 16:10:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utq4L-0008Tq-5g; Wed, 03 Sep 2025 12:10:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1utq43-0008M5-06
 for grub-devel@gnu.org; Wed, 03 Sep 2025 12:10:41 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1utq3l-0000MU-Fx
 for grub-devel@gnu.org; Wed, 03 Sep 2025 12:10:16 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-afcb78ead12so8279566b.1
 for <grub-devel@gnu.org>; Wed, 03 Sep 2025 09:10:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1756915800; x=1757520600; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=j885cXmunp3WlWmEVlsVbtAI+UUk/UooF66Jg8GuFgo=;
 b=ZbDdOTyZGj7B7a5LfAeQ3AqarQ/OwYD3nLaybYGqvYmX9oitI46ubjAd50T1xf9VUe
 hjLzcvJRW0Yp2OAK9tpkxZtlLNnVWJqZr85NjrRZMNL3shCahORWFlr46hxjpxpxIwzf
 3hmrPNVHwDSJbkYohVN80rpnr6T3fx1qQqKICySwWvUT3ZbOpwUxlR/jTsOukJafWBau
 uyfenZxWX2dLf+hW3sDgn//1TFxe66whwDhTe7Hzr0UF45wEUKvBAE/iHKZfccoTmnp4
 7uSvFXbTD2E9RHGH6bsgZpsr3J4H6an2eNqfx6j+TBHyN89EeXvZpp0Ji6H5ZcIJqPIV
 YH0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756915800; x=1757520600;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=j885cXmunp3WlWmEVlsVbtAI+UUk/UooF66Jg8GuFgo=;
 b=BBAd5nvvk3mtAhkYhoOTFYSY9nlrolYK0AzCak0yaHvMSgDqA2MDFzSl1R9yoWgJO8
 Eh2lour8XxNqM0a5EYQUwyPAnOLWc3WH4I1OS6H5ohTtV4co1ilU2mUCKqTzlJVFOsP9
 Iiazcptn8HQqg62OQjTkTjU/ghdN5WfA5rPZJOPM+OOoefey1aGcvlP+heSM0tc6JHbk
 aPvTcKxs4RSKpzTynopOtGRY37gZHPFlbbTjop0ub7CcfaejZYFrPz3PhwuEGq+2doND
 jRRHVfLxIsgHnJey7zfs40BUjXVOHHDqZ1310Ha1jCoV2f+ovliUcLNjQC8Rhyc/kY3T
 2CsQ==
X-Gm-Message-State: AOJu0YxeLvkuYih26pk83H9XAAT4QwZaUr/NVt9Jk4cFMHq5uAn79VCY
 /HQ8MGGjp5VMGIOF2m0fET9E6I6peaF3tVqPr+agpK4+NGCQZdub5T4hR2AxjGu4
X-Gm-Gg: ASbGncu2Y8FAg+d9UhIT2gwg8x2e2qWZx494hs7NpPuFPprjhgbbgvUNC0D1Jo9Rv6B
 Y2Xe9oCjnQLoxNtFaclHw9P5AMyjrQhOzhfsaq7V248xh+st32RWrd3yMGyBRwSb8cOhmAUcKzn
 80ZMhxaDq+udZlUIzg6/mdLBZs+uyRjLkL1So1ddLsO4YrRn5ympoS6O/JmWZyPXo8lLlPpNO6S
 0nN1dN9nVtxVlQD+eKcEoYTG3TvijcuBb0+2kb40buLusLpTlEcKOV/i/p/D/2NC5oUrrzffe/a
 nX2PZjUjSU+swGAO26HbCmprQBFjWtiAOWSTSKK2VhqVZNfUw1sPhgUvnSu1MFeBHPHoco00arv
 WF/3HbWQybjpkLT9uFVfY9mkpuqzPK+GsjfPnJFsOYrnOnV4lIGXmrdupCMQbnUkpIITHI6OCJw
 ==
X-Google-Smtp-Source: AGHT+IEOdSW6pVDqNlJcKlbmEWbYTAojq+6/pVw0nI7Si7caT+re0AUP75kbrHWrUWHh7QsH+tDRUA==
X-Received: by 2002:a17:907:2d9f:b0:b04:616c:d74a with SMTP id
 a640c23a62f3a-b04616d07eemr427228466b.0.1756915799973; 
 Wed, 03 Sep 2025 09:09:59 -0700 (PDT)
Received: from [10.89.63.70] (p57a1a59c.dip0.t-ipconnect.de. [87.161.165.156])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-aff032125e2sm1374696966b.77.2025.09.03.09.09.59
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 03 Sep 2025 09:09:59 -0700 (PDT)
Message-ID: <31f55386-4911-46a2-8775-90a6ea49ffb4@googlemail.com>
Date: Wed, 3 Sep 2025 18:09:58 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: BUG: Bisection finished: Re: Cannot boot from IA32 system a 64bit
 x86_64 kernel.
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
 <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
 <20250902235516.779ab31a@crass-HP-ZBook-15-G2>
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
In-Reply-To: <20250902235516.779ab31a@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-ej1-x631.google.com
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

QCBNYXRpCgpQcm9iYWJseSBkaWZmaWN1bHQgZm9yIG1lIHRvIGRlYnVnIHRoaXMsIGlzIGl0IHFl
bXUgb3IgT1ZNRiBtaXNzYmVoYXZpbmcgCmF0IHRoaXMgcG9pbnQ/CgpZb3UgYXJlIHJpZ2h0IE5Y
IGlzIGJyb2tlbiBhbmQgYm9vdCBub3QgYWxsIHRpbWVzIHdpdGggdGhlIHJldmVydGVkIHBhdGNo
LgoKTXkgd29ya2Fyb3VuZCBmb3Igbm93OgoKSSBhZGRlZCBub2V4ZWM9b2ZmIGFzIGtlcm5lbCBj
bWRsaW5lIHBhcmFtZXRlciBmb3IgVUVGSSBNSVggTU9ERSBmb3IgCmJvb3Rpbmcgb24gbXkgYXJj
aGJvb3QgcHJvamVjdC4KCkJlc3QgcmVnYXJkcwoKVG9iaWFzCgotLSAKVG9iaWFzIFBvd2Fsb3dz
a2kKQXJjaCBMaW51eCBEZXZlbG9wZXIgKHRwb3dhKQpodHRwczovL3d3dy5hcmNobGludXgub3Jn
CnRwb3dhQGFyY2hsaW51eC5vcmcKCkFyY2hib290IERldmVsb3BlcgpodHRwczovL2FyY2hib290
LmNvbQoKU3QuIE1hcnRpbi1BcG90aGVrZQpIZXJ6b2ctR2VvcmctU3RyLiAyNQo4OTQxNSBMYXVp
bmdlbgpodHRwczovL3d3dy5zdC1tYXJ0aW4tYXBvLmRlCmluZm9Ac3QtbWFydGluLWFwby5kZQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
