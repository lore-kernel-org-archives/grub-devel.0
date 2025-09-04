Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 183B9CA1002
	for <grub-devel@archiver.kernel.org>; Thu,  4 Sep 2025 09:14:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uu62t-0005H5-LN; Thu, 04 Sep 2025 05:14:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1uu62r-0005GU-HV
 for grub-devel@gnu.org; Thu, 04 Sep 2025 05:14:17 -0400
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1uu62m-0002uR-Nl
 for grub-devel@gnu.org; Thu, 04 Sep 2025 05:14:16 -0400
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-b042cc3954fso138327066b.0
 for <grub-devel@gnu.org>; Thu, 04 Sep 2025 02:14:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1756977244; x=1757582044; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Ugj7uqr9lNqkWB38QOqAKD1WCMx5RiJgwzMl6MFhpT4=;
 b=gGFdXbTxEUuyJNqb1WKi5izB5QYvagy+zNVMq12FH9SGSy5OhyQqJl5Rjzz3JMSi8I
 ho1ey0miWfsQ6lqci9rVoirryB8nqbILEMVk/1ei6ADu3Nx4+87h50lk0uMojo82tHA5
 ZFdNEeOV9JMf3FMVLEk5A1FV+pLbHvFW28CkbogmqVcE66w4p98OKg531uGpMNzmAeVM
 RtCHEoIiMo7xJsVsZDYxuqcggGKIX5GlM5zELCkhtA0ngct+FIT3aH0ytCOJvt+5KcqA
 aHFhsjXo6AjZ82fRms3dv3uec23Dg5UvQl/1pyb19eS06ExUjYuY6EK1bwiHoGPI5WIh
 h9Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756977244; x=1757582044;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Ugj7uqr9lNqkWB38QOqAKD1WCMx5RiJgwzMl6MFhpT4=;
 b=xRcwlLIm/T+PYD43RCC7h0GndIEXGQi13PdQ7zUJ7tkiLVr1sqAVnWh2ayogQ/DtGX
 edhEMD9R94lk/N6z3JHsc3kVlesvOFAQ3HuuoKtNyLvU0UJ4qXOpfpxWqc1jEH8b50Od
 4Q3mbhrG3Sun/uCyuIMP89Iv8mn2TGwtRzB9+mEMA8tfig7pNMJImMpK+IiJYUbas7hN
 hOZKjaey5ra7IgCWPtwZ/obb7rWIeXR4Hgnp41Cjqg+kFxm/c4wyOC+YkXnWBeJWmdSz
 h9wDBkJHxxuhk+GqgIVMceu+dPrEupec7vnwwzQZtvm9lvoy0NDQyOgm3uZGLZgpxwpS
 kpmw==
X-Gm-Message-State: AOJu0Yy3U/QiedimznlmjAjlysJymI5Yn7fFzt1sDbUTq8a79ifIugyn
 7P7JW8GcRe1KMHBKKrIZlvwUfpZRzllXh51r8N877eP2bjps7THGFqHL+4V/JotG
X-Gm-Gg: ASbGncuLd7P4aiylzZcza8y2UxDx9XLk9NJIaZCC1zkYrHYIcI2Sm1CqdaE54ULxe58
 aG6d+4O1ILmJkNXuV92VLu9KNFamtkG3/e983zZOre+eFftschvIfjJSnVv5Ele/bnhYC5EEcmd
 XrWbcghPe1DV0jVzzou+hUCqltMpvKL+4rEhm1rIhAIm1NZHmvHieytFA+6k/whIo/3lznChDc8
 KuWcMYND8LIeupHveJ3sZBZZgX+LO8bngFdQoybq9NU3Q8IlnbetOFUBJlbhpn3oB5ianEd36Hu
 dTN62ElD1iPKnx0x4u/Q136w2oIso2Ilv2vF2kDDpzZiMElgVprwtCVdfyBng9da/dK5h0h1Kmh
 TxWh/K+ZFs4+Syb0tU54+JCjG5FY8zoHhIkBO6wP93u2LcRdlZBp9kQOkkgrAb6KZcgq024ChJQ
 ==
X-Google-Smtp-Source: AGHT+IHJaZKalA7PGDpQ4I12+xDo40FevoCjAGW5WGxnQPJLTMYMXPx70f47rH1N3zM4WuUozGEGjw==
X-Received: by 2002:a17:907:3d0c:b0:afe:c099:aea8 with SMTP id
 a640c23a62f3a-b01d8a266abmr1747654566b.9.1756977243742; 
 Thu, 04 Sep 2025 02:14:03 -0700 (PDT)
Received: from [10.89.63.70] (p57a1a59c.dip0.t-ipconnect.de. [87.161.165.156])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b017e4b9ed7sm1291360966b.90.2025.09.04.02.14.01
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 04 Sep 2025 02:14:02 -0700 (PDT)
Message-ID: <98b4d1c4-1927-450b-a3a8-044819fb1a34@googlemail.com>
Date: Thu, 4 Sep 2025 11:14:01 +0200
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
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-ej1-x632.google.com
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

SGksCgpPayBub2V4ZWM9b2ZmIGlzIG5vdCBhdmFpbGFibGUgYW55bW9yZSBzaW5jZSAyMDIyIGlu
IGxpbnV4IGtlcm5lbC4KCk15IHdvcmtpbmcgd29ya2Fyb3VuZCBmb3Igbm93IGlzIGFkZGluZyBt
ZW09NEcgdG8ga2VybmVsIGNvbW1hbmRsaW5lLgoKQW55IHZhbHVlIGhpZ2hlciB0aGFuIDRHIGRv
ZXMgbm90IHdvcmsgYXQgdGhlIG1vbWVudC4KClNvIHNlZW1zIGRlZmluaXRseSBtb3JlIGEgcWVt
dSBpc3N1ZSBhbmQgZ3J1YiBpcyBub3QgdG8gYmxhbWUgaGVyZS4KCkJlc3QgcmVnYXJkcwoKVG9i
aWFzCgotLSAKVG9iaWFzIFBvd2Fsb3dza2kKQXJjaCBMaW51eCBEZXZlbG9wZXIgKHRwb3dhKQpo
dHRwczovL3d3dy5hcmNobGludXgub3JnCnRwb3dhQGFyY2hsaW51eC5vcmcKCkFyY2hib290IERl
dmVsb3BlcgpodHRwczovL2FyY2hib290LmNvbQoKU3QuIE1hcnRpbi1BcG90aGVrZQpIZXJ6b2ct
R2VvcmctU3RyLiAyNQo4OTQxNSBMYXVpbmdlbgpodHRwczovL3d3dy5zdC1tYXJ0aW4tYXBvLmRl
CmluZm9Ac3QtbWFydGluLWFwby5kZQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
