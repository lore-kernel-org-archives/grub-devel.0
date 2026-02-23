Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7579EC1112
	for <grub-devel@archiver.kernel.org>; Mon, 23 Feb 2026 17:46:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vua0f-00084D-Ct; Mon, 23 Feb 2026 12:46:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vua0X-00083j-A3
 for grub-devel@gnu.org; Mon, 23 Feb 2026 12:46:09 -0500
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vua0U-0000zW-Ld
 for grub-devel@gnu.org; Mon, 23 Feb 2026 12:46:08 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id
 6a1803df08f44-897023602b1so52249476d6.0
 for <grub-devel@gnu.org>; Mon, 23 Feb 2026 09:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771868765; x=1772473565; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Eh/sorTSiCfNbW3u6NBJouHMJ96tirehN9P/Rc5DfNI=;
 b=hbn+2d+jFgqA9dLozM7aezw7CjFH9r5DgFYHaYBF8kJEkdswya0B0MBkdVzdSXkJaM
 bmYMibr5mi7hwERIJxJjAdw5Q9GVQN0PSV0MLRm1K0nix0q3MO0twt1vlfwRZTEDLzfU
 8ylC0Gel7hmncPWl/YDnTJUQwPCXSQidXLE9kpAebrWueo/PFv3oKSQDg13tet9GSQzm
 CHi/yj9v1ln1kW3ZVLWoXytZ+f4cBXCYpitXZX05umTZkLYZ034p3kc9puIFcWCiVNlb
 O8tsHFcY+Nenw/hsF533gJbpHylIsF7ECpKLtZeJGjzEQbis2eWbPRmo3L7VnFNabMej
 xZEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771868765; x=1772473565;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Eh/sorTSiCfNbW3u6NBJouHMJ96tirehN9P/Rc5DfNI=;
 b=erH090BF7p46CEJynWi43eB+3ciPPt/i3jpgH/VGU5V/bK1DHGZhzBOfKB9yKw61Lb
 gFMbHpsvKvcXetV20PPOqlbejqVyJyot/5QeThrzvxnAzTvPkTUxSjjUQxAeZe958Z6q
 kmvVVabr3WN3bRhWG62LKpqV5wxvOTxzygpUdh3q1RyA+QXmuHgcOihHEaEBNVJALj7i
 8yMubDT9Ats7DzrwfaFmCwLWMdmRzkPsG2AEgTB6q5r/hm7iBDMEKKtHdWhjCxr1iYcQ
 eE6SsbSbk9VmnnQzkimbKppKEQuNuU13d86T4IsxubRkira2jUIGHnvkqqQ8DWXWJ3CB
 C3DQ==
X-Gm-Message-State: AOJu0Yy8c/MRtYVJae0Pa2DrOrYuJwWqP5irpaeXEVBKtuJzuJMh+4zi
 khyO5A0OF+gxY81gm31j93xXfQS8jv/x/ozDmFrpS0Nr/uZTGnpIly+ejr6iaA==
X-Gm-Gg: ATEYQzxkQhLd14UKYOVAITn7LQJNSTJjYmbwiLyQycm+39e75BvFZiTwoURh9tUUv86
 AE7k2BkbaCdXPuj0Cnl+19325HtZf3DD1s0m8VrXWTyWdSKa5ccOfOs8FgC25AyEgEnpyzlt5nV
 MESpUIUy2Z71ueFdKXZSQ/e8HfnN7PrkTbgfWFa4H/8TC9RFOc9RBP/gUv6ThmzpA7cQR9Bx7p0
 uCuLezu5mpgUyFNLU/2RiGtxchlIUN8/OPz5pG6TbQUFyxiHhLzqH9yErSiIKt6h+8STGs+EOaR
 U/boY++Z6/mLIl87fEIZ5WHcb21JE+g/Vu4V05RpiIGtksi4v5xyak2QG0cQ9CZLDfHrm0TQXcv
 /LEgbshH6oQHKuXTP+uv75OMh8gpLJpR7X2r5ofisDb4AJ72Iqk56aOx3IFJFTCf18Ch0wZMLX6
 0LQ91YqFSOpJJNcn9IgojrH/QMlV/fhCT0+2edXjznvtz17MrQeqwOrrpE3sSRpJZllhzn
X-Received: by 2002:ad4:594e:0:b0:87c:765:dc6 with SMTP id
 6a1803df08f44-89979c4141cmr129657586d6.8.1771868765259; 
 Mon, 23 Feb 2026 09:46:05 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:17a0:2f72:e164:6073?
 ([2602:47:d950:ab00:17a0:2f72:e164:6073])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-8997c6bc975sm73206466d6.19.2026.02.23.09.46.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 23 Feb 2026 09:46:04 -0800 (PST)
Message-ID: <8a155048-7859-40fd-bc5f-80630de2cc3b@gmail.com>
Date: Mon, 23 Feb 2026 12:46:04 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] grub-core/osdep/linux/ofpath.c: Update strstr() calls
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <cover.1771026876.git.nvinson234@gmail.com>
 <490edb8c04047df325b2667087f67bcb10592b1d.1771026876.git.nvinson234@gmail.com>
 <20260216165459.hfdtsrptfdx5kc2y@tomti.i.net-space.pl>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20260216165459.hfdtsrptfdx5kc2y@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2c.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gMi8xNi8yNiAxMTo1NCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9uIEZyaSwgRmViIDEzLCAy
MDI2IGF0IDA3OjE4OjM1UE0gLTA1MDAsIE5pY2hvbGFzIFZpbnNvbiB3cm90ZToKPj4gV2l0aCBD
MjMsIHN0cnN0cigpIHJldHVybnMgYSAnY29uc3QgY2hhciAqJyBpZiBpdHMgZmlyc3QgYWdydW1l
bnQgaXMKPj4gJ2NvbnN0IGNoYXIgKicsIGFuZCB0aGVzZSBjaGFuZ2VzIGFyZSBpbXBsZW1lbnRl
ZCBpbiBnbGliYy0yLjQzLgo+Pgo+PiBBcyBhIHJlc3VsdCwgdGhlIGZpcnN0IHN0cnN0cigpIGNh
bGwgaW4gY2hlY2tfc2FzKCkgbm93IHJldHVybnMgYSAnY29uc3QKPj4gY2hhciAqJyBpbnN0ZWFk
IG9mICdjaGFyIConIGJlY2F1c2Ugc3lzZnNfcGF0aCBpcyBhICdjb25zdCBjaGFyIConLiBUaGlz
Cj4+IHRyaWdnZXJzIGEgImRpc2NhcmRzIHF1YWxpZmllcnMiIHdhcm5pbmcsIHRoYXQgaXMgbGF0
ZXIgcHJvbW90ZWQgdG8gYW4KPj4gZXJyb3IgYW5kIHVsdGltYXRlbHkgY2F1c2VzIHRoZSBidWls
ZCB0byBmYWlsLgo+Pgo+PiBUbyBmaXggdGhlIGlzc3VlLCB0aGlzIHBhdGNoIGNvbnZlcnRzICdl
ZCcsIHRoZSBwb2ludGVyIHRoYXQgc3RvcmVzCj4+IHN0cnN0cigpJ3MgcmV0dXJuIHZhbHVlLCB0
byBhICdjb25zdCBjaGFyIConLiBSZW1vdmVzIHRoZSB4c3RyZHVwKCkKPj4gY2FsbCBhbmQgY2xl
YW5zIHVwIHRoZSByZXN0IG9mIHRoZSBmdW5jdGlvbiBieSB1cGRhdGluZyB0aGUgKnByaW50Zigp
Cj4+IGNhbGxzIGFuZCB1c2luZyBwb2ludGVyIGFydGhpbWV0aWMgdG8gY29tcHV0ZSBsZW5ndGhz
IGluc3RlYWQgb2YKPj4gc3RybGVuKCkuCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZp
bnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+Cj4+IC0tLQo+PiAgIGdydWItY29yZS9vc2RlcC9s
aW51eC9vZnBhdGguYyB8IDI1ICsrKysrKysrKysrKy0tLS0tLS0tLS0tLS0KPj4gICAxIGZpbGUg
Y2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgMTMgZGVsZXRpb25zKC0pCj4+Cj4+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgYi9ncnViLWNvcmUvb3NkZXAvbGlu
dXgvb2ZwYXRoLmMKPj4gaW5kZXggMjRhNGQ1YzhkLi44ZGQzMTE2NTEgMTAwNjQ0Cj4+IC0tLSBh
L2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+PiArKysgYi9ncnViLWNvcmUvb3NkZXAv
bGludXgvb2ZwYXRoLmMKPj4gQEAgLTQ4OCw4ICs0ODgsMTEgQEAgY2hlY2tfaGJhX2lkZW50aWZp
ZXJzIChjb25zdCBjaGFyICpzeXNmc19wYXRoLCBpbnQgKnZlbmRvciwgaW50ICpkZXZpY2VfaWQp
Cj4+ICAgc3RhdGljIHZvaWQKPj4gICBjaGVja19zYXMgKGNvbnN0IGNoYXIgKnN5c2ZzX3BhdGgs
IGludCAqdGd0LCB1bnNpZ25lZCBsb25nIGludCAqc2FzX2FkZHJlc3MpCj4+ICAgewo+PiAtICBj
aGFyICplZCA9IHN0cnN0ciAoc3lzZnNfcGF0aCwgImVuZF9kZXZpY2UiKTsKPj4gLSAgY2hhciAq
cCwgKnEsICpwYXRoOwo+PiArICBjb25zdCBjaGFyICplZCA9IHN0cnN0ciAoc3lzZnNfcGF0aCwg
ImVuZF9kZXZpY2UiKTsKPj4gKyAgaW50IHBfbGVuOwo+PiArICBpbnQgZWRfbGVuOwo+PiArICBj
b25zdCBjaGFyICpxOwo+PiArICBjaGFyICpwYXRoOwo+PiAgICAgY2hhciBwaHlbMjFdOwo+PiAg
ICAgaW50IGZkOwo+PiAgICAgc2l6ZV90IHBhdGhfc2l6ZTsKPj4gQEAgLTQ5OCwyMCArNTAxLDE2
IEBAIGNoZWNrX3NhcyAoY29uc3QgY2hhciAqc3lzZnNfcGF0aCwgaW50ICp0Z3QsIHVuc2lnbmVk
IGxvbmcgaW50ICpzYXNfYWRkcmVzcykKPj4gICAgICAgcmV0dXJuOwo+Pgo+PiAgICAgLyogU0FT
IGRldmljZXMgYXJlIGlkZW50aWZpZWQgdXNpbmcgZGlza0AkUEhZX0lEICovCj4+IC0gIHAgPSB4
c3RyZHVwIChzeXNmc19wYXRoKTsKPj4gLSAgZWQgPSBzdHJzdHIocCwgImVuZF9kZXZpY2UiKTsK
Pj4gLSAgaWYgKCFlZCkKPj4gLSAgICByZXR1cm47Cj4+IC0KPj4gICAgIHEgPSBlZDsKPiAKPiBZ
b3UgYmxpbmRseSBhc3N1bWUgdGhlICJlZCIgaXMgbm90IE5VTEwgaGVyZS4gSXQgaXMgbm90IHRy
dWUgYWZ0ZXIKPiAiaWYiIHJlbW92YWwgYWJvdmUuCgpUaGVyZSBpcyBhICJpZiAoIWVkKSIgY2hl
Y2sgYmV0d2VlbiB0aGUgInNpemVfdCBwYXRoX3NpemU7IiBhbmQgdGhlIFNBUyAKZGV2aWNlcyBj
b21tZW50LiBUaGUgY2hlY2sgaXMgbW9yZSB0aGFuIDMgbGluZXMgYXdheSBmcm9tIGVpdGhlciBo
dW5rIHNvIAppdCBkb2Vzbid0IGFwcGVhciBpbiB0aGUgZGlmZi4KCj4gCj4+ICAgICB3aGlsZSAo
KnEgJiYgKnEgIT0gJy8nKQo+PiAgICAgICBxKys7Cj4+IC0gICpxID0gJ1wwJzsKPj4gKyAgcF9s
ZW4gPSAoaW50KShxIC0gc3lzZnNfcGF0aCk7Cj4+ICsgIGVkX2xlbiA9IChpbnQpKHEgLSBlZCk7
Cj4gCj4gTWlzc2luZyBzcGFjZXMgYWZ0ZXIgKGludCkuLi4KCmZpeGVkLgoKPiAKPj4gLSAgcGF0
aF9zaXplID0gKHN0cmxlbiAocCkgKyBzdHJsZW4gKGVkKQo+PiAtCSAgICAgICArIHNpemVvZiAo
IiVzL3Nhc19kZXZpY2UvJXMvcGh5X2lkZW50aWZpZXIiKSk7Cj4+ICsgIHBhdGhfc2l6ZSA9IChw
X2xlbiArIGVkX2xlbiArIHNpemVvZiAoIi9zYXNfZGV2aWNlLy9waHlfaWRlbnRpZmllciIpKTsK
PiAKPiBUaGlzIHNpem9mKCkgY2hhbmdlIG1ha2VzIHNlbnMgZm9yIG1lIGJ1dCBpdCBoYXMgdG8g
YmUgcmVmbGVjdGVkIGluIHRoZQo+IGNvbW1pdCBtZXNzYWdlLgoKSSBzcGxpdCB0aGlzIG91dCBp
bnRvIGl0cyBvd24gY29tbWl0LgoKSSdsbCBzZW5kIGFuIHVwZGF0ZWQgcGF0Y2ggc2VyaWVzIHdp
dGhpbiB0aGUgbmV4dCBkYXkgb3IgdHdvLgoKVGhhbmtzLApOaWNob2xhcyBWaW5zb24KCj4gCj4g
RGFuaWVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
