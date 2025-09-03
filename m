Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 372ECCA100B
	for <grub-devel@archiver.kernel.org>; Wed,  3 Sep 2025 06:06:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utgdS-0006Sn-8C; Wed, 03 Sep 2025 02:06:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1utgdJ-0006Rb-P2
 for grub-devel@gnu.org; Wed, 03 Sep 2025 02:06:17 -0400
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1utgdD-0001ZP-Mj
 for grub-devel@gnu.org; Wed, 03 Sep 2025 02:06:10 -0400
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-b0428b537e5so490252066b.3
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 23:06:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1756879565; x=1757484365; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=x6sDzckU7HSiXxcwlca6JH+pUtHiMAvaskJMnKbGY5I=;
 b=DiKJ9L/FrtHXhF2B7e1pIdOOp2gjrfqFygp4yrhsT2U7bSdmvUFo5vzlQJWDUW0XC2
 u21SXN/xC/Tphz4zLxCTs+Mki9jBasEvzOT5+ezsKjXgQdkrhO4DdVui6j7iOWIyXqYx
 QbuSRDfQ1g6xA0dIXuExmwJFUlPmCRvlP8+RcRLvtvr6U6gOwLmnO2CH1xIi/XNwuNo0
 2xZDh8bTipPCEBgzPPOTrDkJN1KxT3DYX0RG6izJbRRNVzJpjn1S15z/RN8Wvg0NiC94
 uxGZvyMC70VGqpQ4FG1RMe1fDKPtkTf19PsVyh73PKrtnOjGwJTdprc2aBwzlSrREsZh
 eE2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756879565; x=1757484365;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:subject:from:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=x6sDzckU7HSiXxcwlca6JH+pUtHiMAvaskJMnKbGY5I=;
 b=VWskjnAC9FNDUPPt4+eSPxjpDzcDvfIHluxN2YpshOpcXLeF7/Dae91UAkcl5CW7DT
 i147Qif8+QbbT7vpBB1/78uYlGhj3hvy345+i9fnpiApWjJANdasEsfUCt+crDowmo7E
 LL+6tztZh3buPTEXsFp1wyJu+o49uYVMw/jzfRmnySXRZYQPTS7NWBZW55wJdgqYfeAz
 JRYytgPmbnt85JlojLwVUXZGwOSozhKtmJURHeprBCa/0Nmy5kZUyz1IVyEF2QxNqlMw
 OWLwlAumzh33MCodJuHfSm+LeTC34aKD+mM7GeU9pp9frWWubJ1aXaP3aF/Fjunv5tmB
 JKwQ==
X-Gm-Message-State: AOJu0Yxranu8EX6Z1mKE1iP/ZTJuvSJy7kHBlOuPG9lEGbszmKmz2aS1
 J1NwKBHIB5SInV/9X1wbif6FCz6cpbqKZsvkjds8y2AsVU5Wz2/cQA8AN9ulPfwT
X-Gm-Gg: ASbGncvHs1Qj+NDy5pXGrOHlm7I4xqZKBV7WxuaI0MhN+GL0sSQhsSGxdSxRq9F9gL8
 cXapePJKQmt/NT2doLXE59usAikPwgrIl3dbWaCda1owCA2Nbu5/tNihw/CZJt5O9JJqW2QJveW
 4bahh+e1txpznwTqgwBHITBVIK6vOHf6/Ns37J8zGiiNDmXiBVFFC9NOudv+D5fCuWUNQIsRbA1
 g/i+lu4erzdZjb6pwSpmABlXP6NMoZM7pBK+76Pu4LcBNEzf6LSXfWzrADo0tV6DhNJyAuNKheP
 uPasRN+XSDBCc/MgX4q9vrPu/7uW6++bYCLJIbFNF/gHA9Q/RdMHt+60EyjIJe8poAM6/VGxBZB
 vesRJrDYJl10S1gMNar7dQmkor95fqB/BrJxZMPrRqLlyjiaMnVHYsl6IElfhGfPYzA4GydHV1w
 ==
X-Google-Smtp-Source: AGHT+IER+5LP/jNmnHtc2G0FpEnZYre9BhrBsZZamQEovFhJjZTVzKNfSciXAKDqXQPe+/hi5JSs5g==
X-Received: by 2002:a17:906:48a:b0:b04:1a1c:cb5f with SMTP id
 a640c23a62f3a-b041a1ccc48mr1071835366b.33.1756879564786; 
 Tue, 02 Sep 2025 23:06:04 -0700 (PDT)
Received: from [10.89.63.70] (p57a1a59c.dip0.t-ipconnect.de. [87.161.165.156])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b046e6c630fsm28090266b.55.2025.09.02.23.06.03
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 02 Sep 2025 23:06:04 -0700 (PDT)
Message-ID: <becca327-606b-4b8e-bab8-be9f9e5076ec@googlemail.com>
Date: Wed, 3 Sep 2025 08:06:03 +0200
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

QW0gMDMuMDkuMjUgdW0gMDY6NTUgc2NocmllYiBHbGVubiBXYXNoYnVybjoKPiBPbiBUdWUsIDIg
U2VwIDIwMjUgMjM6MDM6MzkgKzAyMDAKPiBUb2JpYXMgUG93YWxvd3NraSB2aWEgR3J1Yi1kZXZl
bCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+PiBBbSAzMS4wOC4yNSB1bSAxNzoyNiBz
Y2hyaWViIFRvYmlhcyBQb3dhbG93c2tpOgo+Pj4gSGksCj4+Pgo+Pj4gSSBqdXN0IHN0dW1ibGVk
IG92ZXIgdGhpcyBlcnJvciBpbiBteSBhcmNoYm9vdCBwcm9qZWN0Ogo+Pj4KPj4+IE91dHB1dCBm
cm9tIHFlbXUgc2VyaWFsIGNvbnNvbGU6Cj4+Pgo+Pj4gISEhISBJQTMyIEV4Y2VwdGlvbiBUeXBl
IC0gMEUoI1BGIC0gUGFnZS1GYXVsdCnCoCBDUFUgQXBpYyBJRCAtCj4+PiAwMDAwMDAwMCAhISEh
Cj4+PiBFeGNlcHRpb25EYXRhIC0gMDAwMDAwMDPCoCBJOjAgUjowIFU6MCBXOjEgUDoxIFBLOjAg
U1M6MCBTR1g6MAo+Pj4gRUlQwqAgLSBCQjBFMDIwOSwgQ1PCoCAtIDAwMDAwMDEwLCBFRkxBR1Mg
LSAwMDIxMDA0Ngo+Pj4gRUFYwqAgLSAwMDAwMDAwMSwgRUNYIC0gQkI2NzgzMTAsIEVEWCAtIEJG
RTlGNDZDLCBFQlggLSAwMDAwMDAwMAo+Pj4gRVNQwqAgLSBCRkU5RjQ2MCwgRUJQIC0gQkZFOUY0
ODgsIEVTSSAtIEJCQjIzRUUwLCBFREkgLSAwMDAwMDBEMAo+Pj4gRFPCoCDCoC0gMDAwMDAwMDgs
IEVTwqAgLSAwMDAwMDAwOCwgRlPCoCAtIDAwMDAwMDA4LCBHU8KgIC0gMDAwMDAwMDgsIFNTIC0K
Pj4+IDAwMDAwMDA4Cj4+PiBDUjDCoCAtIDgwMDEwMDMzLCBDUjIgLSBCQjBFMDcwQSwgQ1IzIC0g
QkZDMDEwMDAsIENSNCAtIDAwMDAwNjYwCj4+PiBEUjDCoCAtIDAwMDAwMDAwLCBEUjEgLSAwMDAw
MDAwMCwgRFIyIC0gMDAwMDAwMDAsIERSMyAtIDAwMDAwMDAwCj4+PiBEUjbCoCAtIEZGRkYwRkYw
LCBEUjcgLSAwMDAwMDQwMAo+Pj4gR0RUUiAtIEJGOURDMDAwIDAwMDAwMDQ3LCBJRFRSIC0gQkY1
MzgwMTAgMDAwMDA3RkYKPj4+IExEVFIgLSAwMDAwMDAwMCwgVFIgLSAwMDAwMDAwMAo+Pj4gRlhT
QVZFX1NUQVRFIC0gQkZFOUYxQTAKPj4+ICEhISEgRmluZCBpbWFnZSBiYXNlZCBvbiBJUCgweEJC
MEUwMjA5KSAoTm8gUERCKQo+Pj4gKEltYWdlQmFzZT0wMDAwMDAwMEJCMEM2RkUwLCBFbnRyeVBv
aW50PTAwMDAwMDAwQkJGRTlBMzUpICEhISEKPj4+Cj4+PiBJIGFtIG5vIGxvbmdlciBhYmxlIHRv
IHN1cHBvcnQgVUVGSSBNSVhFRCBNT0RFLgo+Pj4KPj4+IEFueSBpZGVhIGhvdyB0byBmdXJ0aGVy
IGRlYnVnLiBTZWVtcyBub3QgbWFueSBwZW9wbGUgZG8gTUlYIE1PREUKPj4+IGJvb3RpbmcgYW55
bW9yZS4KPiBXaGF0IGlzIHRoZSBHUlVCIHRhcmdldCBhbmQgcGxhdGZvcm0gdGhhdCB5b3UncmUg
YnVpbGRpbmcgZm9yIGFuZCB3aGF0Cj4gYXJlIHRoZSBxZW11IG9wdGlvbnMgYXJlIHlvdSB1c2lu
ZyB0byBnZXQgdGhlIGFib3ZlPyBEb2VzIHRoaXMKPiBleGNlcHRpb24gaGFwcGVuIHZlcnkgZWFy
bHkgaW4gdGhlIGJvb3QsIGxpa2UgYmVmb3JlIGFueSBvdGhlciBvdXRwdXQKPiBieSBHUlVCPyBJ
IGFzayB0aGlzIGJlY2F1c2UsIGlmIHZhbGlkLCB0aGlzIHNob3VsZCBpZGVhbGx5IGhhdmUgYmVl
bgo+IGNhdWdodCBieSB0aGUgQ0kuCj4KPiBHbGVubgo+CkhpLAoKZ3J1YiBtZW51IGlzIHNob3du
LCBhZnRlciBtZW51IHBvaW50IHNlbGVjdGVkIHRvIGJvb3Qgbm8gb3V0cHV0IGlzIHNob3duIApv
biBub3JtYWwgc2NyZWVuIG9ubHkgc2VyaWFsIGNvbnNvbGUgc2hvd3MgdGhlIG1lc3NhZ2UuCgpx
ZW11LXN5c3RlbS14ODZfNjQgLWRyaXZlIApmaWxlPWFyY2hib290LTIwMjUuMDkuMDItMjIuNTYt
Ni4xNi40LWFyY2gxLTEteDg2XzY0LmlzbyxpZj12aXJ0aW8sZm9ybWF0PXJhdyAKLWRyaXZlIGZp
bGU9L2hvbWUvdG9iaWFzL3FlbXUvYXJjaC5yYXcsaWY9dmlydGlvLGZvcm1hdD1yYXcgLWRyaXZl
IApmaWxlPS9ob21lL3RvYmlhcy9xZW11L2FyY2gyLnJhdyxpZj12aXJ0aW8sZm9ybWF0PXJhdyAt
dXNiIC11c2JkZXZpY2UgCnRhYmxldCAtZGV2aWNlIHZpcnRpby1uZXQsbmV0ZGV2PWV0aDAgLW5l
dGRldiAKdGFwLGlkPWV0aDAsaWZuYW1lPXRhcDAsc2NyaXB0PW5vLGRvd25zY3JpcHQ9bm8gLWRl
dmljZSAKdmlydGlvLXZnYSx4cmVzPTgwMCx5cmVzPTYwMCAtZHJpdmUgCmlmPXBmbGFzaCxmb3Jt
YXQ9cmF3LHJlYWRvbmx5PW9uLGZpbGU9L3Vzci9zaGFyZS9lZGsyL2lhMzIvT1ZNRl9DT0RFLjRt
LmZkIAotbSA0RyAtbWFjaGluZSB0eXBlPXEzNSxhY2NlbD1rdm0KCkJ1aWxkIG9wdGlvbnM6Cgp0
YXJnZXQ9aTM4Ni1lZmkgYW5kwqAgLXdpdGgtcGxhdGZvcm09ImVmaSIKCkJlc3QgcmVnYXJkcwoK
dHBvd2EKCi0tIApUb2JpYXMgUG93YWxvd3NraQpBcmNoIExpbnV4IERldmVsb3BlciAodHBvd2Ep
Cmh0dHBzOi8vd3d3LmFyY2hsaW51eC5vcmcKdHBvd2FAYXJjaGxpbnV4Lm9yZwoKQXJjaGJvb3Qg
RGV2ZWxvcGVyCmh0dHBzOi8vYXJjaGJvb3QuY29tCgpTdC4gTWFydGluLUFwb3RoZWtlCkhlcnpv
Zy1HZW9yZy1TdHIuIDI1Cjg5NDE1IExhdWluZ2VuCmh0dHBzOi8vd3d3LnN0LW1hcnRpbi1hcG8u
ZGUKaW5mb0BzdC1tYXJ0aW4tYXBvLmRlCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
