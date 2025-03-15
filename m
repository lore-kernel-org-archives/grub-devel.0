Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 836B8C28B28
	for <grub-devel@archiver.kernel.org>; Sat, 15 Mar 2025 12:29:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ttQdO-0000Pd-CL; Sat, 15 Mar 2025 08:28:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <b@horn.uk>) id 1ttQdL-0000Mc-2u
 for grub-devel@gnu.org; Sat, 15 Mar 2025 08:28:55 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <b@horn.uk>) id 1ttQdJ-0007q3-2e
 for grub-devel@gnu.org; Sat, 15 Mar 2025 08:28:54 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-43690d4605dso3697725e9.0
 for <grub-devel@gnu.org>; Sat, 15 Mar 2025 05:28:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=horn.uk; s=google; t=1742041730; x=1742646530; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:cc
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=2lkgREv9Kfaj3XqE+mPtTibz8o0UlrFOMxMHXcokB1M=;
 b=OPtfyby3OXjK40PiFrtP1vQbRINIHK+v+K406rJy8Ai/RtRutEYMqfWui8yk49iYHn
 sMhedtOPl0q5jTuZxTMh+d6j4zqpdDDwxf9yXdMZm1AtMIfAg/YzDRB0h1hqRzCaR4mm
 y5nlyNFIcE5L0+j0QiOux4muvhzXXSiZEk0BGfrPXrRtDBol8tnqVtf2MA52P3LNga2w
 xDIUGFB38MnFYM/pfpC4Y7bEeSVUnMSghC+Kf5c2XktwFZbtyxpBV96SDG3z8rw/GwTQ
 09oGn8zHX79ubQbVo3+9pgVNEtfO0uLcTpMh5Xjc07WSu6TT8PSs+XvKWzZl6WHQzg3t
 DuaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742041730; x=1742646530;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:cc
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=2lkgREv9Kfaj3XqE+mPtTibz8o0UlrFOMxMHXcokB1M=;
 b=h7khh2rSnXjJ/ippWcUwzOVhhubzNv1W+BrldXhpiHT6pQfIJzIK0c8o0M17dUTGH3
 QzLgoezWt42APPGxHxVL5KuJjKtlDaWHcLZE6vUOEcUX2vgX6B4xsB3AKWvfW54nwP/y
 MTiuNEN/w4Z82gqHfmep3iGJjw9buhd7XAMnhjNon1XtA4E8SQk8hfeOkAtYWSfKVSVG
 wRkIXFZDB5ed4A81ZYAkCN2ttm8U5TmkUY7TSayKXKHthH/hXAs2wNXweGVDGo3XpYNg
 dA3GWLqBiITl/b6m44sV6nH3g7qSE4S2iKiPvLOGGpudzoM9uLZ2LyWnEAXRWoDxZYdR
 tRvg==
X-Gm-Message-State: AOJu0Yz0I1i4VrbanHhtfMNZ3DiZ/dwSgFFqcjxHSvGrl42f5YLQVD+R
 IC+iR5IikFI4ogsz1wxBmvP227gzDRdUy+jet6G3n20ndbOQBaCTJnErmYh/dIl+a/4pLsY2AGY
 ZZ98=
X-Gm-Gg: ASbGncvWj8cJ4DKOkmkj6xVpnLTS5BzlSSspvb0rva92XdBKsj/Q32RWwGRNasRShu9
 0xcUzodwd0mpmMb6ionYB6issF1Skl+Fg9Dsf3N7q1GU2n+TTKLL7OTeO9ISM6hTQJS2HUVqTTF
 VGmzbvEdIQxr8Gr5MRaJE/rI9AGCajg+rc69wEbjKWt39HcMCUy6xhpU6ztiz/2TIK5PEgwESn1
 EPpUylXZtnBOBD2LmCOCDS6xFKwzgIclx6SRF/KeU69kKPnlOOvwKv4vt4g/dTAKwo0CUcdwxwi
 euS21D7URRHX9TYy2TJkbucrTyKD7lsdpjB03Ab7Tf3sg+UwcGg1m3u0L9xrJIFjqZ/ml6yjZx8
 Yp6zaVVQ1PxttHwBU5XGN
X-Google-Smtp-Source: AGHT+IGxjFlTi2Zp+1RaonAn8uR1ZVLt14yggE+Vksg0Jen/YiM6UEwnnrsns1wUdSwtVYdaWZ72Sw==
X-Received: by 2002:a05:600c:4f49:b0:43c:f61e:6ea8 with SMTP id
 5b1f17b1804b1-43d1ec90a5dmr73614065e9.2.1742041729573; 
 Sat, 15 Mar 2025 05:28:49 -0700 (PDT)
Received: from [192.168.1.70] (host81-135-239-0.range81-135.btcentralplus.com.
 [81.135.239.0]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43d21d67819sm42629705e9.21.2025.03.15.05.28.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 15 Mar 2025 05:28:49 -0700 (PDT)
Message-ID: <ee6cc700-abca-4607-88d7-56cfe8ff8723@horn.uk>
Date: Sat, 15 Mar 2025 12:28:48 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Segfault with NTFS CVE fixes
To: grub-devel@gnu.org
References: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
Content-Language: en-GB
Cc: Felix Zielcke <fzielcke@z-51.de>, 1100486@bugs.debian.org
From: B Horn <b@horn.uk>
Autocrypt: addr=b@horn.uk; keydata=
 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
In-Reply-To: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::332; envelope-from=b@horn.uk;
 helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTUvMDMvMjAyNSAwNzo1NCwgRmVsaXggWmllbGNrZSB3cm90ZToKPiBIaSwKPiAKPiBvbiBE
ZWJpYW4gd2UgZ290IGEgYnVnIHJlcG9ydCB3aXRoIGEgc2VnZmF1bHQgaW4gZ3J1Yi1tb3VudCB3
aGVuIHdlCj4gYWRkZWQgdGhlIENWRSBmaXhlcyB0byBpdDoKPiAKPiBodHRwczovL2J1Z3MuZGVi
aWFuLm9yZy9jZ2ktYmluL2J1Z3JlcG9ydC5jZ2k/YnVnPTExMDA0NzAKPiAKPiBJdCBjcmFzaGVz
IG9uIGFsbCAzIFdpbmRvd3MgTlRGUyBQYXJ0aXRpb25zIHdpdGggdGhpczoKPiAKPiBQcm9ncmFt
IHJlY2VpdmVkIHNpZ25hbCBTSUdTRUdWLCBTZWdtZW50YXRpb24gZmF1bHQuCj4gRG93bmxvYWQg
ZmFpbGVkOiBJbnZhbGlkIGFyZ3VtZW50LiAgQ29udGludWluZyB3aXRob3V0IHNvdXJjZSBmaWxl
Cj4gLi9vYmovZ3J1Yi1wYy8uLi8uLi9ncnViLWNvcmUvZnMvbnRmcy5jLgo+IDB4MDAwMDU1NTU1
NTU3ZGUzNCBpbiBmaW5kX2F0dHIgKGF0PWF0QGVudHJ5PTB4NTU1NTU1Njk0ZWEwLAo+ICAgICAg
IGF0dHI9YXR0ckBlbnRyeT0xMjggJ1wyMDAnKSBhdCAuLi8uLi9ncnViLWNvcmUvZnMvbnRmcy5j
OjM5MAo+IHdhcm5pbmc6IDM5MCAgICAuLi8uLi9ncnViLWNvcmUvZnMvbnRmcy5jOiBObyBzdWNo
IGZpbGUgb3IgZGlyZWN0b3J5Cj4gCj4gTGluZSAzOTAgaXMgdGhlIHNhbWUgQUZBSUNTIG9uIHVw
c3RyZWFtIGdydWIuZ2l0IGFuZCBEZWJpYW4gcGFja2FnaW5nOgo+IAo+IHdoaWxlIChhdC0+YXR0
cl9jdXIgPCBtZnRfZW5kICYmICphdC0+YXR0cl9jdXIgIT0gMHhGRikKCkkgcG9zdGVkIGEgcGF0
Y2ggZm9yIHRoaXMgaXNzdWUgYSBiaXQgYWdvOgoKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hp
dmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDIvbXNnMDAxNzkuaHRtbAoKPiAKPiBJIGRvbid0IGtu
b3cgd2hhdCBpcyBzcGVjaWFsIG9uIHRoZWlyIE5URlMgcGFydGl0aW9ucy4gSSBjYW4ndAo+IHJl
cHJvZHVjZSB0aGlzIHdpdGggbXkgb3duIGR1YWwtYm9vdCBzeXN0ZW0uCgpJcyB5b3VyIHNldHVw
IHVzaW5nIHNlY3VyZSBib290PyBBbm90aGVyIG9uZSBvZiB0aGUgcmVjZW50IHBhdGNoZXMgCmRp
c2FibGVkIG50ZnMgaWYgc2VjdXJlIGJvb3QgaXMgYWN0aXZlOgoKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDIvbXNnMDAwNzMuaHRtbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
