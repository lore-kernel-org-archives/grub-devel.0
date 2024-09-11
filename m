Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 711F5EE498F
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 10:39:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soKk9-0005mk-NT; Wed, 11 Sep 2024 06:38:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1soKk8-0005mX-Hy
 for grub-devel@gnu.org; Wed, 11 Sep 2024 06:38:36 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1soKk6-0003XV-KD
 for grub-devel@gnu.org; Wed, 11 Sep 2024 06:38:36 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-374c7d14191so463964f8f.0
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 03:38:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1726051113; x=1726655913; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=K67TMd3xHX17sog+32SAr2vTUx1Hc4trLXieLZKTcDs=;
 b=DGweJg+IGOcqmJSNHSKFi/93hPQLswobQ7uiFyrCWYUvU5E+6o/4a6kzRh0E3sfqKd
 SI0B1Cer3qfUpjpeNIk43p0uqg/mcXMjTY4UZMEhX4Uwof+X48j3kG16sG4qlW9rA6Y8
 U5KyYMTnAAEwjmgXbZnCf8XtpwFmb+2NRqG1anUEkVbZDqOFw34DC/FSWh3WKr4s35wL
 OCpLaGLNPgz0V+VdAeW++rCHRtw9xMVKPkiEthg8OOj7LMVCQQBauRajgO0KlSXtMowN
 gJRsuITcNCEYqMItbz5h4Vl2H+kkS0FuZ928134iOjQqnGinQJGlftnDy138h4aM6Fjp
 J28w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726051113; x=1726655913;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=K67TMd3xHX17sog+32SAr2vTUx1Hc4trLXieLZKTcDs=;
 b=VnStCtwX1QXYP+D5CZ8qCqCuSmFyJ8dKssZ0/wcAGWQIRCgm56+wivyiPGPoBeIejX
 dIW0ecUaTxCVVcHReXtKfgvYkU6Ae6hE0ZDho0RyhEmI23+pRPxHuD/ZpvwkxzFLS44g
 pq5nLQCXfy/MIE0cJf+4XPEu3J0lkr1BCKpGr8YUs5bH23Fk2+OeClYarGso2HtCWYrA
 H+wfi82rNX9nx+IDAHnmdQWx4GuyPoKaMndMZR+h/X08ScJvKjxYB9ojlAs4ld9cXzqa
 5nL27qqJDzbxREb1iZtcX/UXKolkMrI+Q8Fy7/RDL72zeJl1YoYga1Myuxv5VZj5OWO/
 kbeg==
X-Gm-Message-State: AOJu0Yw7Ygh6ziBxGvR+C2MbitDDuLUwbAhXIfGPvoSySipiNM/337Zp
 egTRkfcqL1HgRGgUktBPjlIcn/OpGzlAQS7b/nQWr6HwlTIfF87UtnwPCg==
X-Google-Smtp-Source: AGHT+IE8A3kVyAnTPdJxdTLjwb8EV+CNnuFWQEOXHG+C4RjYe5KoQrY+rw14ihyuoJm2398MxFlimQ==
X-Received: by 2002:adf:a11d:0:b0:376:3a98:739 with SMTP id
 ffacd0b85a97d-378a8a27097mr4048966f8f.17.1726051112383; 
 Wed, 11 Sep 2024 03:38:32 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0fd0f.dip0.t-ipconnect.de. [79.224.253.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-378956d2ec2sm11222729f8f.75.2024.09.11.03.38.31
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Sep 2024 03:38:32 -0700 (PDT)
Message-ID: <3c3625cd-b2c9-4152-96df-ba23975113f2@googlemail.com>
Date: Wed, 11 Sep 2024 12:38:31 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
To: grub-devel@gnu.org
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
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
In-Reply-To: <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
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

Cj4gQmFjayBpbiB0aGUgZGF5IEkgYWRkZWQgdGhhdCBjb21taXQgb24gdGhlIHN1cGVyZ3J1YiBo
aXN0b3J5IGJlY2F1c2UgSSAKPiB3YXNuJ3QgcHJvdWQgZW5vdWdoIG9mIHRoZSBTZWN1cmVCb290
IGltcGxlbWVudGF0aW9uIG9yIEkgbWVzc2VkIHVwIGluIAo+IHdoaWNoIGJyYW5jaCBJIHdhcyBw
dXNoaW5nIHRob3NlIGNoYW5nZXMuCj4gUmlnaHQgbm93IHRoZSBTZWN1cmVCb290IGJ1aWxkIGlz
IHR1cm5lZCBvbiBvbiB0aGUgbWFpbiBzdXBlcmdydWIgCj4gY29kZWJhc2UuCj4KPiBJdCBpcyBi
YXNlZCBvbiB0aGUgRGViaWFuIGJpbmFyaWVzIGFuZCwgaWYgSSdtIGJlaW5nIGhvbmVzdCwgSSBt
aWdodCAKPiByZW1vdmUgaXQgKGFuZCBzdWdnZXN0IHBlb3BsZSB0byBib290IFN1cGVyIEdydWIy
IERpc2sgd2hpbGUgCj4gU2VjdXJlQm9vdCBpcyBkaXNhYmxlZCkgaW4gdGhlIGZ1dHVyZSBiZWNh
dXNlIG9mIHR3byBtYWluIHJlYXNvbnM6Cj4KPiAtIE5vdCBiZWluZyBhYmxlIHRvIGtlZXAgdXAg
d2l0aCBEZWJpYW4gdXBkYXRlcyBpbiBvcmRlciB0byBhdm9pZCAKPiBwcm9ibGVtcyB3aXRoIHJl
dm9rZWQgU2VjdXJlQm9vdC1lbmFibGVkIHNoaW1zL2dydWJzIC4KPiAtIE5vYm9keSBzZWVtIHRv
IGJlIGFza2luZyBmb3IgYW55IEZlZG9yYSAvIFJlZEhhdCAvIFN1c0UsIHlvdS1uYW1lLWl0IAo+
IFNlY3VyZUJvb3Qgc3VwcG9ydCBmb3IgU3VwZXIgR3J1YjIgRGlzay4KPgo+IEFsdGVybmF0aXZl
bHkgSSBjb3VsZCB0cnkgdG8gZW1iZWQgc3VwZXJncnViIHNjcmlwdHMgb250byBhbiBvZmZpY2lh
bCAKPiBEZWJpYW4gZ3J1Yi1yZWxhdGVkIHBhY2thZ2UgYW5kLi4uIGp1c3QgcmVjb21tZW5kIHRo
YXQgd2hlbiB5b3UgY2Fubm90IAo+IHR1cm4gb2ZmIFNlY3VyZUJvb3Qgb24geW91ciBVRUZJIEZp
cm13YXJlLgo+IFlvdSB3YW50IFNlY3VyZUJvb3QncyBTdXBlckdydWIgaW4gU3VzRSA/IEp1c3Qg
cG9ydCB0aGF0IHBhY2thZ2Ugb250byAKPiBTdXNFIHlvdXJzZWxmLgo+Cj4gTm90ZTogSW4gdGhp
cyBtZXNzYWdlOiBTdXBlckdydWIgPSBTdXBlciBHcnViIERpc2sgPSBTdXBlciBHcnViMiBEaXNr
IC4KPgo+IGFkcmlhbjE1Cj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5v
cmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpT
b3JyeSB0byBjaGltZSBpbiwgYnV0IGl0IGRvZXMgbm90IG1hdHRlciB3aGljaCBkaXN0cm8geW91
IGhhdmUgYXMgYmFzZS4KClRoZSBzaGltIG5lZWRzIHRvIGJlIHNpZ25lZCBieSBNaWNyb3NvZnQs
IGFueSBidWlsdCBncnViIGNhbiB0aGVuIGJlIAp1c2VkIGFmdGVyd2FyZHMuCgpXaXRoIGEgTU9L
IHNldHVwIHlvdSBjYW4gcHJldHR5IGJvb3QgYW55dGhpbmcgdGhlbi4KClRoZSBtYXR0ZXIgd2l0
aCBncnViLW1rcmVzY3VlIG5vdCBwZXJmb3JtaW5nIGNvcnJlY3QgbWlnaHQgYmUgdGhlIGNhc2Ug
CmZvciBtZSB0b28uCgpJIHdhcyBub3QgYWJsZSB0byB1c2UgdmlydHVhbGJveCBvbiBteSBwcm9q
ZWN0IHVudGlsIEkgcHV0IHRoZSBrZXJuZWwgCmFsc28gdG8gdGhlIElTTyBmcyBJIHRoaW5rLAoK
Y2F1c2UgZWZpIGZzIHdhcyBub3QgYWNjZXB0YWJsZSBieSB2aXJ0dWFsYm94LiAoTWF5YmUgdmly
dHVhbGJveCBlZmkgCmltcGxlbWVudGF0aW9uIGlzIGp1c3QgdG9vIGxpbWl0ZWQsIEkgZG9uJ3Qg
a25vdyB0aGUgZXhhY3QgcmVhc29uLikKCkJlc3QgcmVnYXJkcwoKdHBvd2EKCi0tIAoKVG9iaWFz
IFBvd2Fsb3dza2kKQXJjaCBMaW51eCBEZXZlbG9wZXIgKHRwb3dhKQpodHRwczovL3d3dy5hcmNo
bGludXgub3JnCnRwb3dhQGFyY2hsaW51eC5vcmcKCkFyY2hib290IERldmVsb3BlcgpodHRwczov
L2FyY2hib290LmNvbQoKU3QuIE1hcnRpbi1BcG90aGVrZQpIZXJ6b2ctR2VvcmctU3RyLiAyNQo4
OTQxNSBMYXVpbmdlbgpodHRwczovL3d3dy5zdC1tYXJ0aW4tYXBvLmRlCmluZm9Ac3QtbWFydGlu
LWFwby5kZQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
