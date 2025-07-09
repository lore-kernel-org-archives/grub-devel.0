Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EF436C83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 02:36:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZKex-0000J6-Ja; Tue, 08 Jul 2025 22:35:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZKeq-0000Ho-He
 for grub-devel@gnu.org; Tue, 08 Jul 2025 22:35:41 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZKeo-0006jC-LN
 for grub-devel@gnu.org; Tue, 08 Jul 2025 22:35:40 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3a4fd1ba177so341921f8f.0
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 19:35:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752028536; x=1752633336; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=MrwOeRnxzndXNbAp/T2QLBo3ODzlxRglFwb4wjXYO1I=;
 b=DLiAFm4+dV15DZaAA4MRzoPeJhf9DMZqJkUOskrgaZvQepdpUt0gBApoWLsnE1wI2R
 lhnafq3QFco4qSp9On65/Gu0PPdNWSFhA5EVIC6Pb5OQZtmXq6ha53CnE+l4ivLxCMeM
 J0/O2nz1682TOjc3JoS0MD45FhmFOKEMh9caDWhe3SS6RSFCyNm8zeLvRp8G83GKTA6z
 EtoanIxKekK5y0RKsRi/tS0l5fwUeFr403MxeVDbxZV2JPQ5T1Lv7vm2edunh9tMEnt1
 xG1tL6O1e3HfT0jEX6fa/TyVCfZn22fcpxuS/bfTXQzSfFzfIiL1J2fyxlIz8B0lztZq
 CoTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752028536; x=1752633336;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MrwOeRnxzndXNbAp/T2QLBo3ODzlxRglFwb4wjXYO1I=;
 b=Gj1dL4JOK6N/3gnX07EitC5elMt+ttdF+GQlb1LZKwF9lXJC074xrvnwDTl+Yq0KJL
 oktCVWOVgqPZUrti0GE/3z8lkNZ5qZevKsOSgqdP3JLuTc2ld+u2aacPs95Xok5Z/7zp
 0WZBLc/qPR+7TtWBDnkh5lZPUUcu6SG4Qv8cR7yLIqCd0jFngimPknImeHZZGVODNTzi
 z6y8bBMgU3S64vkJSAntcQYnq9marnbnR+A7M8p9/tEaE6XKmZAcd/1kPNqyvZObCSKI
 G8ZEhLL+NGwMmFbnSmVFYR9VtQF8fjDv12jzMBGuI2Fm3XANRwrLXl5CbiKgkivJsZvg
 esng==
X-Gm-Message-State: AOJu0Yz3GxtaT8CedPJB1Lw5YI1w4fpmjHOIGtt7+pfylUwA7j1217r6
 aIlH/qsonHUMrXuQYVfaRD2wztL+m38Lbkz4aluiYQvxoEIVxyPGKQpBYLt6uGIZQJs=
X-Gm-Gg: ASbGnctLGXaTa6zDTmH/fa7DKKvfkVpu+Qcu+pgqJ7b+7qy3wDYACJfUo5ex59pdhwz
 c/RUVb+fZXhZAW+IXEWD2x9fvZ+ZR6bLHNbCXcNCVKrx2Sa03+3FzcN3AYbaL26bfcYZyZy2BY+
 VXzPSZRrsEjLuFaZNYxgqGk0c7ZWDEsaiw3WIxCClnuh6pHTMUQROdqO5mrryJ0OuixJ9fL0etv
 qzZx1EOY5RLcnylvfZ5gGWtQkVIWPcFfG05HSrii8RRipzwDB6XG0FB1Q2k6IgzgRDLI3aSIJqx
 ndti/COJ2udlIXbRjcFhQR9Pb4X/B0NALfpi8g1PMzEb6yGpRW3qXuh/6TauymhJlu2kWgjkRxc
 fY32lsWvG0WIhiEhMJA==
X-Google-Smtp-Source: AGHT+IF5b0pOWCrtmYEgm/ZOt7sO8p1cxjSzymJy0fIfyWBhzwWQcJNv3H7McG0oRg2m6+TooNP/cA==
X-Received: by 2002:a05:6000:2f86:b0:3a5:2b1e:c49b with SMTP id
 ffacd0b85a97d-3b5de0359b2mr4015336f8f.29.1752028536505; 
 Tue, 08 Jul 2025 19:35:36 -0700 (PDT)
Received: from GaryLaptop (111-240-155-114.dynamic-ip.hinet.net.
 [111.240.155.114]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-23c8457e6cdsm122737665ad.173.2025.07.08.19.35.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 19:35:36 -0700 (PDT)
Date: Wed, 9 Jul 2025 10:35:31 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH 5/7] tss2: Implement grub_tcg2_cap_pcr() for EMU
Message-ID: <ux5dvixuolksrquo4rsssobombp4ql7r2pwjjzfb2m4uys75l6@55a4iqqtwrqo>
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-6-glin@suse.com>
 <1ee3b85f-991b-4770-a0ec-008dd90de712@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1ee3b85f-991b-4770-a0ec-008dd90de712@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=glin@suse.com; helo=mail-wr1-x429.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdWwgMDgsIDIwMjUgYXQgMTI6MTk6MThQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA3LzgvMjUgNDozMSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gPiBTaW5j
ZSB0aGVyZSBpcyBubyBzeXN0ZW0gZmltd2FyZSBmb3IgZ3J1Yi1lbXUsIHRoZSBUUE0yX1BDUl9F
dmVudAo+IAo+IHMvZmltd2FyZS9maXJtd2FyZQpXaWxsIGZpeCB0aGUgdHlwbyBpbiB2Mi4KCj4g
Cj4gPiBjb21tYW5kIGJlY29tZXMgdGhlIG9ubHkgY2hvaWNlIHRvIGltcGxlbWVudCBncnViX3Rj
ZzJfY2FwX3BjcigpLgo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNl
LmNvbT4KPiA+IC0tLQo+ID4gICBncnViLWNvcmUvbGliL3RzczIvdGNnMl9lbXUuYyB8IDE5ICsr
KysrKysrKysrKysrKysrKysKPiA+ICAgMSBmaWxlIGNoYW5nZWQsIDE5IGluc2VydGlvbnMoKykK
PiA+IAo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jIGIvZ3J1
Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMKPiA+IGluZGV4IGNhYjkzMGQyYi4uZjQ2MTUxNWRl
IDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMKPiA+ICsrKyBi
L2dydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jCj4gPiBAQCAtMjIsNiArMjIsNyBAQAo+ID4g
ICAjaW5jbHVkZSA8dHNzMl9idWZmZXIuaD4KPiA+ICAgI2luY2x1ZGUgPHRzczJfc3RydWN0cy5o
Pgo+ID4gKyNpbmNsdWRlIDx0cG0yX2NtZC5oPgo+ID4gICAjaW5jbHVkZSA8dGNnMi5oPgo+ID4g
ICBncnViX2Vycl90Cj4gPiBAQCAtNDcsMyArNDgsMjEgQEAgZ3J1Yl90Y2cyX3N1Ym1pdF9jb21t
YW5kIChncnViX3NpemVfdCBpbnB1dF9zaXplLCBncnViX3VpbnQ4X3QgKmlucHV0LAo+ID4gICAg
IHJldHVybiBHUlVCX0VSUl9OT05FOwo+ID4gICB9Cj4gPiArCj4gPiArZ3J1Yl9lcnJfdAo+ID4g
K2dydWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4X3QgcGNyKQo+ID4gK3sKPiA+ICsgIFRQTVNf
QVVUSF9DT01NQU5EX3QgYXV0aENtZCA9IHswfTsKPiAKPiBUUE1TX0FVVEhfQ09NTUFORF90IGF1
dGhDbWQgPSB7Cj4gICAgIC5zZXNzaW9uSGFuZGxlID0gVFBNX1JTX1BXLAo+IH07Cj4gVFBNMkJf
RVZFTlRfdCBkYXRhID0gewo+ICAgICAuc2l6ZSA9IDQsCj4gfTsKPiAKV2lsbCB1cGRhdGUgdGhl
IGluaXRpYWxpemF0aW9uIG9mIHRoZSB2YXJpYWJsZXMgaW4gdjIuCgo+IAo+ID4gKyAgVFBNMkJf
RVZFTlRfdCBkYXRhID0gezB9Owo+ID4gKyAgVFBNX1JDX3QgcmM7Cj4gPiArCj4gPiArICAvKiBB
IFNFUEFSQVRPUiBldmVudCBpcyBhbiBldmVudCB3aXRoIDQgMC1ieXRlcy4gKi8KPiA+ICsgIGRh
dGEuc2l6ZSA9IDQ7Cj4gPiArICBhdXRoQ21kLnNlc3Npb25IYW5kbGUgPSBUUE1fUlNfUFc7Cj4g
PiArCj4gPiArICByYyA9IGdydWJfdHBtMl9wY3JfZXZlbnQgKHBjciwgJmF1dGhDbWQsICZkYXRh
LCBOVUxMLCBOVUxMKTsKPiA+ICsgIGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKPiA+ICsgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsIE5fKCJjYW5ub3QgY2FwIFBD
UiAldSIpLCBwY3IpOwo+ID4gKz4gKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gPiArfQo+IAo+
IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gClRo
YW5rcywKCkdhcnkgTGluCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
