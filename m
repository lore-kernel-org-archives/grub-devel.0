Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A12C5C4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 20:55:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8RZy-0003gc-5G; Wed, 29 Nov 2023 15:54:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1r8RZx-0003gG-14
 for grub-devel@gnu.org; Wed, 29 Nov 2023 15:54:41 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1r8RZv-00075M-5r
 for grub-devel@gnu.org; Wed, 29 Nov 2023 15:54:40 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-32f831087c6so57160f8f.0
 for <grub-devel@gnu.org>; Wed, 29 Nov 2023 12:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1701291277; x=1701896077; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:references:cc
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ORPZR3NMftrJd2yrxAiadkbh+oCJ75yvVVO5mMsZr0M=;
 b=TLERID8BZ0H5C8Gdwy5m0hmvaa5Et+uvfC9WfRAA2AOGHopcwQLNh5N9l/y6xOsApc
 5MlxmJCQ3NQLCHf/Q9Gd5Q2yezhAvIKDY+jlNy8+M8lumrTtQAXER+UzpBc9k1LMU+2f
 rLFd4noNXUGijjvS5V/BUZKhv+GmxOeu9BopbPhMCY1DfQ9S+x0dRofbq9tR3291aAJn
 bHAMEJXU33ZOjdkt8B/VvP5+4aQBnnTOyBLNyKzTgy+eFzYSUKWXyNfqKkt4T5qIlmqz
 3JYPPwH8kJE7n23BGnSm10J3bW1lcUm7Ko8xtxYv5Zz6Sk1IHjzttUrTZoWLnp3Ggtn9
 us/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1701291277; x=1701896077;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:references:cc
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ORPZR3NMftrJd2yrxAiadkbh+oCJ75yvVVO5mMsZr0M=;
 b=uao9I0Xhvya+tYC0aYdANEyJ1hQcf+VI/v5C8bE/UPpZgTw8ZNj5ihL4SJM8AVe+dm
 +NqcEI+kegFcm+8TeK3WOUvRhIc3bs8FzfUzajuFmpPdtCMQGliL8dgERgorc2NkyDxF
 OzGceDuyy4f9qE1YRQYhJxL/KYVA4lgKgbiH9ghFoLxcJ1+XjmcPL3hr5Vv2Lrl4CAoi
 4n8oATGDuZbRIX7IZMK0rcKdX7zC/mHTY9kdK0eAlBa2hgoa97gynw7z4eoqfGqqrs1X
 vFxhmLW3ovCV5fbFZuydAt+vljOlLs8YNQQf7+qWAvzUlk7UwwOgBphbqgICcE9bxAQh
 YUaA==
X-Gm-Message-State: AOJu0YxNFjwam0FMEo3htExi/ABgOZvY3vM0uAQBUgCTqRY5zDq6XHJt
 zqhG0TsILqVOAjdGRjOBGE8=
X-Google-Smtp-Source: AGHT+IHgkRGD6VZPzbvn8aAOcorH9le9PIYFQVt+yf40pXhSizZO3yajWe8iGWow254nlZyLfAEAFA==
X-Received: by 2002:a5d:4612:0:b0:332:fbce:89ec with SMTP id
 t18-20020a5d4612000000b00332fbce89ecmr8032693wrq.7.1701291276998; 
 Wed, 29 Nov 2023 12:54:36 -0800 (PST)
Received: from [10.89.63.70] (p4fe0f4b7.dip0.t-ipconnect.de. [79.224.244.183])
 by smtp.gmail.com with ESMTPSA id
 j14-20020a056000124e00b00333085ceca5sm7372360wrx.64.2023.11.29.12.54.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 29 Nov 2023 12:54:36 -0800 (PST)
Message-ID: <ecb8d81c-e0a9-450a-9db7-9e1fb8899350@googlemail.com>
Date: Wed, 29 Nov 2023 21:54:34 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] Bli: fix hidden module dependency
Content-Language: en-US, de-DE
To: Daniel Kiper <dkiper@net-space.pl>, Oliver Steffen <osteffen@redhat.com>
References: <20231115200802.563564-1-osteffen@redhat.com>
 <20231116135017.2gr33mlvnp7naypg@tomti.i.net-space.pl>
 <20231121150035.z2edy5vamkwnwna2@tomti.i.net-space.pl>
 <20231129194333.7ixzh7w5bdypxwqe@tomti.i.net-space.pl>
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
In-Reply-To: <20231129194333.7ixzh7w5bdypxwqe@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
From: Tobias Powalowski via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>, grub-devel@gnu.org,
 debian-ia64@lists.debian.org, Daniel Axtens <dja@axtens.net>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW0gMjkuMTEuMjMgdW0gMjA6NDMgc2NocmllYiBEYW5pZWwgS2lwZXI6Cj4gT24gVHVlLCBOb3Yg
MjEsIDIwMjMgYXQgMDQ6MDA6MzVQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+PiBPbiBU
aHUsIE5vdiAxNiwgMjAyMyBhdCAwMjo1MDoxN1BNICswMTAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6
Cj4+PiBBZGRpbmcgYSBmZXcgZm9sa3Mgd2hvIGNhbiBiZSBpbnRlcmVzdGVkIGluIHRoaXMgcGF0
Y2ggc2V0Li4uCj4+Pgo+Pj4gT24gV2VkLCBOb3YgMTUsIDIwMjMgYXQgMDk6MDc6NTlQTSArMDEw
MCwgT2xpdmVyIFN0ZWZmZW4gd3JvdGU6Cj4+Pj4gVGhlIGJsaSBtb2R1bGUgaGFzIGEgaGlkZGVu
L2ltcGxpY2l0IGRlcGVuZGVuY3kgb24gdGhlIHBhcnRfZ3B0IG1vZHVsZS4KPj4+PiBUaGUgcGFy
dF9ncHQgbW9kdWxlIGhhcyB0byBiZSBsb2FkZWQgYmVmb3JlIHRoZSBibGkgbW9kdWxlLgo+Pj4+
IFRoaXMgZGVwZW5kZW5jeSBpcyBub3QgcGlja2VkIHVwIGF1dG9tYXRpY2FsbHkgYnkgdGhlIGJ1
aWxkIHN5c3RlbQo+Pj4+IGJlY2F1c2UgdGhlIGJsaSBtb2R1bGUgZG9lcyBub3QgdXNlIGFueSBm
dW5jdGlvbiBvZiBwYXJ0X2dwdC4gSXQganVzdAo+Pj4+IGV4cGVjdHMgR3J1YiB0byBiZSBhYmxl
IHRvIHBhcnNlIEdQVCBmb3JtYXR0ZWQgZGlza3MuCj4+PiBQbGVhc2UgYmUgbW9yZSBjb25zaXN0
ZW50IGFuZCB1c2UgR1JVQiBpbnN0ZWFkIG9mIEdydWIgb3Igb3RoZXIgZm9ybXMKPj4+IGV2ZXJ5
d2hlcmUuCj4+Pgo+Pj4gQWRkaXRpb25hbGx5LCB3ZSBhcmUgbWlzc2luZyBleHRyYV9kZXBzLmxz
dCBleGNlcHRpb24gZW50cnkgaW4gLmdpdGlnbm9yZS4KPj4+IENvdWxkIHlvdSBhZGQgaXQ/Cj4+
Pgo+Pj4+IFRoaXMgc2VyaWVzIGludHJvZHVjZXMgYSBtZWNoYW5pc20gdGhhdCBhbGxvd3Mgc3Bl
Y2lmeWluZyBtb2R1bGUKPj4+PiBkZXBlbmRlbmNpZXMgZXhwbGljaXRseSBpbiBhIG5ldyBmaWxl
IGNhbGxlZCBleHRyYV9kZXBzLmxzdC4KPj4+Pgo+Pj4+IEFuIGV4cGxpY2l0IGRlcGVuZGVuY3kg
aXMgdGhlbiBhZGRlZCBmb3IgdGhlIGJsaSBtb2R1bGUgb24gdGhlIHBhcnRfZ3B0Cj4+Pj4gbW9k
dWxlIGFuZCB0aGUgZG9jdW1lbnRhdGlvbiBpcyBpbXByb3ZlZC4KPj4+Pgo+Pj4+IENoYW5nZXMg
c2luY2UgdjEgWzFdOgo+Pj4+IC0gcmVuYW1lIGV4cGxpY2l0X2RlcGVuZGVuY2llcy5sc3QgLT4g
ZXh0cmFfZGVwcy5sc3QKPj4+PiAtIGV4cGxhaW4gd2hhdCBibGkgZG9lcy93aHkgaXQgbmVlZHMg
cGFydF9ncHQgaW4gdGhlIGNvbW1pdCBtZXNzYWdlCj4+Pj4gLSBhbmQgaW4gdGhlIG1vZHVsZSBk
b2N1bWVudGF0aW9uIGFzIHdlbGwuCj4+Pj4KPj4+PiBbMV0gaHR0cHM6Ly9tYWlsLmdudS5vcmcv
YXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0xMS9tc2cwMDA3Ny5odG1sCj4+Pj4KPj4+PiBP
bGl2ZXIgU3RlZmZlbiAoMyk6Cj4+Pj4gICAgQWxsb3cgZXhwbGljaXQgbW9kdWxlIGRlcGVuZGVu
Y2llcwo+Pj4+ICAgIGJsaTogQWRkIGV4cGxpY2l0IGRlcGVuZGVuY3kgb24gdGhlIHBhcnRfZ3B0
IG1vZHVsZQo+Pj4+ICAgIGJsaTogSW1wcm92ZSBkb2N1bWVudGF0aW9uCj4+PiBPdGhlcndpc2Ug
cGF0Y2ggc2V0IExHVE0uLi4KPj4+Cj4+PiBBIGZldyBkYXlzIGFnbyBWbGFkaW1pciBwdXNoZWQg
Zml4ZXMgZm9yIEdVSUQgdHlwZXMuIEkgaG9wZSB0b2dldGhlcgo+Pj4gd2l0aCB0aGlzIHBhdGNo
IHNldCBhbGwga25vd24geDg2XzY0LCBhYXJjaDY0IGFuZCBJQS02NCBFRkkgaXNzdWVzIGFyZQo+
Pj4gZml4ZWQuIFNvLCBmb2xrcywgaW4gcGFydGljdWxhciBUb2JpYXMsIHBsZWFzZSB0ZXN0IHRo
ZSBsYXRlc3QgR1JVQgo+Pj4gdXBzdHJlYW0gbWFzdGVyIGJyYW5jaCB3aXRoIHRoZXNlIHBhdGNo
ZXMgb24gdG9wLiBFdmVuIGlmIHRoZXkgcmVxdWlyZQo+Pj4gc29tZSBtaW5vciBwb2xpc2hpbmcu
IFdoZW4gZXZlcnl0aGluZyBpcyBPSyB3ZSBjYW4gYXNzdW1lIGF0IGxlYXN0IHRoaXMKPj4+IHJl
bGVhc2Ugcm9hZGJsb2NrIGhhcyBiZWVuIGxpZnRlZC4uLgo+PiBUb2JpYXMgYW5kIG90aGVyIGZv
bGtzLCBwaW5nPyBJIHdvdWxkIHJlYWxseSBsb3ZlIHRvIGhlYXIgc29tZXRoaW5nIGZyb20KPj4g
eW91IHNvb24uLi4KPiBQaW5nPyBJZiBJIGRvIG5vdCBoZWFyIGFueXRoaW5nIGZyb20geW91IGd1
eXMgc29vbiBJIHdpbGwgYXNzdW1lCj4gZXZlcnl0aGluZyB3b3JrcyBhcyBleHBlY3RlZCwgbWVy
Z2UgdGhlc2UgcGF0Y2hlcyBhbmQgY3V0IHRoZSByZWxlYXNlCj4gYnkgdGhlIGVuZCBvZiBuZXh0
IHdlZWsgb3Igc28uLi4gV2UgYXJlIGxvbmcgYmVoaW5kIHRoZSBzY2hlZHVsZS4uLgo+Cj4gRGFu
aWVsCgpIaSwKCnNvcnJ5IG15IHVzZSBjYXNlIGNoYW5nZWQsIHNvIEkgZG9uJ3QgdXNlIGJsaSBh
cyBtb2R1bGUgaW4gdGhlIGluY2x1ZGVkIAphcnJheSBhbnltb3JlLgoKQmVzdCByZWdhcmRzCgp0
cG93YQoKLS0gClRvYmlhcyBQb3dhbG93c2tpCkFyY2ggTGludXggRGV2ZWxvcGVyICh0cG93YSkK
aHR0cHM6Ly93d3cuYXJjaGxpbnV4Lm9yZwp0cG93YUBhcmNobGludXgub3JnCgpBcmNoYm9vdCBE
ZXZlbG9wZXIKaHR0cHM6Ly9hcmNoYm9vdC5jb20KClN0LiBNYXJ0aW4tQXBvdGhla2UKSGVyem9n
LUdlb3JnLVN0ci4gMjUKODk0MTUgTGF1aW5nZW4KaHR0cHM6Ly93d3cuc3QtbWFydGluLWFwby5k
ZQppbmZvQHN0LW1hcnRpbi1hcG8uZGUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
