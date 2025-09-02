Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92554CA1007
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 21:04:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utYAS-0004U2-2a; Tue, 02 Sep 2025 17:03:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1utYAP-0004SH-5J
 for grub-devel@gnu.org; Tue, 02 Sep 2025 17:03:49 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1utYAL-00045j-92
 for grub-devel@gnu.org; Tue, 02 Sep 2025 17:03:48 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-61e4254271dso4706429a12.2
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 14:03:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1756847021; x=1757451821; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:from:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=obwcNM96nbH6mdyoOZAY/Khk01KcXr0uquqRhx4IPo4=;
 b=Zgx8SrBndz1hzySlsxfqf3yUSE7bdhV2VuwIRnsIhlYj3iTcZSUM8Inc7gog8HppUK
 mFfaWE3KGSU9RTa2R/1o7j2/1KmJ4/vW+bgorF0DlQ3mzz4U6bE84BFLulE8bSvbpm0C
 9wuuNjRdnJMPzWkqE+GuvnG5HSz2pr7wtNpUM71KASIz5vcVRPns8yAmuBj3PlNO38cJ
 65bkluBLd3bI4DzRc3Xd3XF22eUeRGh6i3hIhzx8mfAGxOJWKGPLD5KMWOhoBpnD4aAv
 1qtYy/zIXs0EQXyGa2a/ru80lhIkrsm+jgLW0pvks8jS0tLtLGzxtaCDlP9LF+N1snGx
 3eFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756847021; x=1757451821;
 h=content-transfer-encoding:in-reply-to:autocrypt:content-language
 :references:to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=obwcNM96nbH6mdyoOZAY/Khk01KcXr0uquqRhx4IPo4=;
 b=ppUp8G+1+orEI/mLxuaAo3tnNl0c8SOBGqMF25QZyPbDp2za1AAnyRsWWL+OsqDEeS
 aZOs3BUTLhIHSGekkC2fwsImxdvScoj5IUXy9GQ/Pr79J/kOvo4QchuhOQuODCpliG4n
 vQ34bD/brZ+8btJrC4fwrsYu6+4tQS29ZFPZ6wOH6eqqK+/2SNsv4UDG7uupCsJcaGe9
 Ip3XCvEqZ+oIZZnIhPEBm9WAAC+XdjUJ+UIoqFKO447s9Wee/49l8hZLX3pWuokfE13m
 5e1eSUqH5kAm4VqMon/qMc1zwXjPPR/H9mQAQnCOa71WOeTobG99JCNT9fzFApbQdhqC
 yA1A==
X-Gm-Message-State: AOJu0Yzom9wtxerKAZyW7wU143NfZ2QKqDM9TWTxv4mfQ5CRflxnWp2y
 5zPzzqVuIn5OE8vln1iJBQ5idLMDzwROSLTRiv9yp3PzEWANx2MaUnRl+aFXNjc1
X-Gm-Gg: ASbGncvu+aEDaHlIdiyqdWlQN7Wojf6jJfrYBVX4ZIWFhKH6+AfzrpQFU9n2R2ph/5O
 xWN2Na9KiOdhVhv97W/B3m3RnkebdbyfcJ//maCQr1SvN7zNWfQPJnz+GammLB7ypjyLku4KBuY
 9HDeX9VrVkikVTlrh4T5yI348F0yS6Za82MLXawH+pki8mF69e3ehOBi443f/Gom+u3CN/AyTBE
 hL5JfWCr7WdBd0WRxbOs5ag+j/ndsCZIizl9Sav8IpBHfeO5yz8IapA6utS0N/tmkn64m2uNd/1
 i30BDas1usbFeedYcHsIXue1ZlfsriB+nTXA0S4ZkeHjmbKeZwP2j/9yKNsCs4B1IIX9paqDUcF
 Jqmnm/XvkBAUaSIBAAToXQficQzC0M+njihtaBppgOo25ciWcAZMF8TNu1AmeAvI9N3Ak7appt8
 iadLuOGKOH
X-Google-Smtp-Source: AGHT+IFjMdkd0HLWOZAkAMY9Y8Ut0f1Ek7jr2mP6zq322LfG8fXhF4CNZwwkioOqHQab1U6UHlpDOQ==
X-Received: by 2002:a05:6402:1941:b0:615:a7f4:da26 with SMTP id
 4fb4d7f45d1cf-61d26891d8bmr10842864a12.12.1756847021184; 
 Tue, 02 Sep 2025 14:03:41 -0700 (PDT)
Received: from [10.89.63.70] (p57a1a59c.dip0.t-ipconnect.de. [87.161.165.156])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-61cfc4bbc07sm10773531a12.30.2025.09.02.14.03.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 02 Sep 2025 14:03:40 -0700 (PDT)
Message-ID: <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
Date: Tue, 2 Sep 2025 23:03:39 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: BUG: Bisection finished: Re: Cannot boot from IA32 system a 64bit
 x86_64 kernel.
To: The development of GNU GRUB <grub-devel@gnu.org>, b@horn.uk,
 Daniel Kiper <dkiper@net-space.pl>
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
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
In-Reply-To: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-ed1-x52b.google.com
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

QW0gMzEuMDguMjUgdW0gMTc6MjYgc2NocmllYiBUb2JpYXMgUG93YWxvd3NraToKPiBIaSwKPgo+
IEkganVzdCBzdHVtYmxlZCBvdmVyIHRoaXMgZXJyb3IgaW4gbXkgYXJjaGJvb3QgcHJvamVjdDoK
Pgo+IE91dHB1dCBmcm9tIHFlbXUgc2VyaWFsIGNvbnNvbGU6Cj4KPiAhISEhIElBMzIgRXhjZXB0
aW9uIFR5cGUgLSAwRSgjUEYgLSBQYWdlLUZhdWx0KcKgIENQVSBBcGljIElEIC0gCj4gMDAwMDAw
MDAgISEhIQo+IEV4Y2VwdGlvbkRhdGEgLSAwMDAwMDAwM8KgIEk6MCBSOjAgVTowIFc6MSBQOjEg
UEs6MCBTUzowIFNHWDowCj4gRUlQwqAgLSBCQjBFMDIwOSwgQ1PCoCAtIDAwMDAwMDEwLCBFRkxB
R1MgLSAwMDIxMDA0Ngo+IEVBWMKgIC0gMDAwMDAwMDEsIEVDWCAtIEJCNjc4MzEwLCBFRFggLSBC
RkU5RjQ2QywgRUJYIC0gMDAwMDAwMDAKPiBFU1DCoCAtIEJGRTlGNDYwLCBFQlAgLSBCRkU5RjQ4
OCwgRVNJIC0gQkJCMjNFRTAsIEVESSAtIDAwMDAwMEQwCj4gRFPCoCDCoC0gMDAwMDAwMDgsIEVT
wqAgLSAwMDAwMDAwOCwgRlPCoCAtIDAwMDAwMDA4LCBHU8KgIC0gMDAwMDAwMDgsIFNTIC0gCj4g
MDAwMDAwMDgKPiBDUjDCoCAtIDgwMDEwMDMzLCBDUjIgLSBCQjBFMDcwQSwgQ1IzIC0gQkZDMDEw
MDAsIENSNCAtIDAwMDAwNjYwCj4gRFIwwqAgLSAwMDAwMDAwMCwgRFIxIC0gMDAwMDAwMDAsIERS
MiAtIDAwMDAwMDAwLCBEUjMgLSAwMDAwMDAwMAo+IERSNsKgIC0gRkZGRjBGRjAsIERSNyAtIDAw
MDAwNDAwCj4gR0RUUiAtIEJGOURDMDAwIDAwMDAwMDQ3LCBJRFRSIC0gQkY1MzgwMTAgMDAwMDA3
RkYKPiBMRFRSIC0gMDAwMDAwMDAsIFRSIC0gMDAwMDAwMDAKPiBGWFNBVkVfU1RBVEUgLSBCRkU5
RjFBMAo+ICEhISEgRmluZCBpbWFnZSBiYXNlZCBvbiBJUCgweEJCMEUwMjA5KSAoTm8gUERCKSAK
PiAoSW1hZ2VCYXNlPTAwMDAwMDAwQkIwQzZGRTAsIEVudHJ5UG9pbnQ9MDAwMDAwMDBCQkZFOUEz
NSkgISEhIQo+Cj4gSSBhbSBubyBsb25nZXIgYWJsZSB0byBzdXBwb3J0IFVFRkkgTUlYRUQgTU9E
RS4KPgo+IEFueSBpZGVhIGhvdyB0byBmdXJ0aGVyIGRlYnVnLiBTZWVtcyBub3QgbWFueSBwZW9w
bGUgZG8gTUlYIE1PREUgCj4gYm9vdGluZyBhbnltb3JlLgo+Cj4gR3J1YiBWZXJzaW9uIGlzIHN0
YW5kYXJkIEFyY2ggTGludXg6IDIuMTIucjI5Mi5nNzNkMWM5NTktMQo+Cj4gMi4xMi0zIGZyb20g
SmFudWFyeSBkaWRuJ3Qgc3VmZmVyIGZyb20gdGhpcyBidWcuCj4KPiBUaGFua3MgaW4gYWR2YW5j
ZS4KPgo+IEJlc3QgcmVnYXJkcwo+Cj4gdHBvd2EKPgpPayBiaXNlY3Rpbmcgc2hvd3MgdGhpcyBj
b21taXQgYXMgZXJyb3Igc291cmNlOgoKaHR0cHM6Ly9jZ2l0LmdpdC5zYXZhbm5haC5nbnUub3Jn
L2NnaXQvZ3J1Yi5naXQvY29tbWl0Lz9pZD1kNzIyMDg0MjNkY2FiZjllYjRhM2JjYjE3YjZiMzE4
ODgzOTZiZDQ5CgpCeSByZXZlcnRpbmcgdGhpcyBjb21taXQgb24gbGF0ZXN0IG1hc3RlciBpdCBk
b2VzIG5vdCBzaG93IHRoZSBhYm92ZSAKZXJyb3IgYW5kIGl0IGJvb3RzIGFnYWluLgoKQmVzdCBy
ZWdhcmRzCgp0cG93YQoKLS0gClRvYmlhcyBQb3dhbG93c2tpCkFyY2ggTGludXggRGV2ZWxvcGVy
ICh0cG93YSkKaHR0cHM6Ly93d3cuYXJjaGxpbnV4Lm9yZwp0cG93YUBhcmNobGludXgub3JnCgpB
cmNoYm9vdCBEZXZlbG9wZXIKaHR0cHM6Ly9hcmNoYm9vdC5jb20KClN0LiBNYXJ0aW4tQXBvdGhl
a2UKSGVyem9nLUdlb3JnLVN0ci4gMjUKODk0MTUgTGF1aW5nZW4KaHR0cHM6Ly93d3cuc3QtbWFy
dGluLWFwby5kZQppbmZvQHN0LW1hcnRpbi1hcG8uZGUKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
