Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4BB69E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 18:32:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tU8x6-0006HM-Gm; Sat, 04 Jan 2025 13:32:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tU8x3-0006H0-Mv
 for grub-devel@gnu.org; Sat, 04 Jan 2025 13:32:45 -0500
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tU8x0-0000S8-Fb
 for grub-devel@gnu.org; Sat, 04 Jan 2025 13:32:44 -0500
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-30167f4c1e3so71107321fa.3
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 10:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736015560; x=1736620360; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ntwXubuenTimkaWcxwBjletw+aOtxEszLO0xNXSqMxY=;
 b=OQVZnqnu0P/nygE0sGHXm91N4v6NJR6Thkbm4edPCzv7dHbrWF0s+y64up25McAnGg
 yIvrmHUandAOJ03sBYclFDT/Zwb2UmyAwIqvSTScT9w53QQPFBr9gqU0iUecqci5HlUO
 5K865HWGxoLBwqaSdA8fKsCgJzk0g/gljoLvL58P3Z4cHtdtr0Y1HRuZ1nx5FFhcTaoH
 /f1rvc8nxQlKK0IDnnFpR95DI97+Y6SsjltSTKIK3o582ZKU6/1k7IcFKC8ifEGovtkk
 HI50vVlgzW28tAH5CiZYjuAyepPKEuPbmlZa108X4VPyGU/GMWRZlSFA9UlU1K87iyEg
 5Ghw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736015560; x=1736620360;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ntwXubuenTimkaWcxwBjletw+aOtxEszLO0xNXSqMxY=;
 b=xJwXzm9u+o76pecbDQYaMTCmUFs948+o/JqEK6qkuEh/PnRr6po0CCZfVJZXFY9QY0
 Zpwp41bjM+RVWt243ODndqakjduDrGgLQ/Veg/3V+lzXQNRGU9uHRXzKqhkfrGcI6aXy
 a35LUygErG+ubTnS8Lz/wJsSE5kf0pBZ9IxLy7ZDxBCfzh5HPuVznqSniCat/obyMrVA
 ou6wxXdEwq0d1onDOKC4zCXtFnDVcppeaNDelwzP0mUya4NEGIzZ5Yobta/ExBzAGtBn
 WJAlSze7bMhPcvxwXo26gF/1H1iFU4griKGBokoI4cEd3U/CuC7if5k5+Wf8mYCHMw1z
 czmQ==
X-Gm-Message-State: AOJu0YxGhe3gGzYZM6ARYIrt39yn4o4y5SAAqXkXFPk84EBdkqwLdjRY
 FNwZPa4stLDPK9RyJF1AaZx84NBAeQAwDAVNek8xgXyQxfSq6PMqaoqMqNtYP6SBfLn/ah7lg7Z
 zNPfVu/eFbXHatUu1AryXmFT2AcJr6w==
X-Gm-Gg: ASbGncsrO5jk5R/fhLUsYPNC8N9w4DH26wwX7R0iARACTkk/pTP5aaI9gHSLPLJ5e+i
 P6lQ5bN+9A72URh1X4ulVAv2YKko1SGxh20YOIw==
X-Google-Smtp-Source: AGHT+IHy+YpnqAB62okQltlCYgJy710imNQS8RnEUxZ3eLLree8O9sYlTk1lOwbgYcy5jPewuX1s6bKU3GWEM3lufgI=
X-Received: by 2002:a2e:a7c1:0:b0:302:34d6:eeec with SMTP id
 38308e7fff4ca-3046850b6dbmr163882091fa.2.1736015559545; Sat, 04 Jan 2025
 10:32:39 -0800 (PST)
MIME-Version: 1.0
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-4-sudhakar@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-4-sudhakar@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 4 Jan 2025 21:32:28 +0300
Message-ID: <CAEaD8JMKrLC8sVacQ312gX=S-oV3=n=SFo+_em6T43QBU6ObPg@mail.gmail.com>
Subject: Re: [PATCH v1 03/21] docs/grub: Document signing grub with an
 appended signature
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TWF5IHdlIGluc3RlYWQgaW52b2tlIHNpZ24tZmlsZSBmcm9tIGdydWItbWtpbWFnZSBhcyB0byBz
cGFyZSB0aGUgdXNlcgp0aGUgaGFzc2xlPwoKT24gV2VkLCBEZWMgMTgsIDIwMjQgYXQgNTo1OOKA
r1BNIFN1ZGhha2FyIEt1cHB1c2FteQo8c3VkaGFrYXJAbGludXguaWJtLmNvbT4gd3JvdGU6Cj4K
PiBGcm9tOiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPgo+IFNpZ25pbmcgZ3J1YiBm
b3IgZmlybXdhcmUgdGhhdCB2ZXJpZmllcyBhbiBhcHBlbmRlZCBzaWduYXR1cmUgaXMgYQo+IGJp
dCBmaWRkbHkuIEkgZG9uJ3Qgd2FudCBwZW9wbGUgdG8gaGF2ZSB0byBmaWd1cmUgaXQgb3V0IGZy
b20gc2NyYXRjaAo+IHNvIGRvY3VtZW50IGl0IGhlcmUuCj4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5p
ZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGRvY3MvZ3J1Yi50ZXhpIHwg
NDIgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBj
aGFuZ2VkLCA0MiBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkg
Yi9kb2NzL2dydWIudGV4aQo+IGluZGV4IGMwN2Q1ZDBkYy4uNmU0ODMyOThkIDEwMDY0NAo+IC0t
LSBhL2RvY3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLnRleGkKPiBAQCAtOTEzNSw2ICs5
MTM1LDQ4IEBAIGltYWdlIHdvcmtzIHVuZGVyIFVFRkkgc2VjdXJlIGJvb3QgYW5kIGNhbiBtYWlu
dGFpbiB0aGUgc2VjdXJlLWJvb3QgY2hhaW4uIEl0Cj4gIHdpbGwgYWxzbyBiZSBuZWNlc3Nhcnkg
dG8gZW5yb2wgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKPiAg
a2V5IGRhdGFiYXNlLgo+Cj4gK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiB3aXRoIGFuIGFwcGVuZGVk
IHNpZ25hdHVyZQo+ICsKPiArVGhlIEBmaWxle2NvcmUuaW1nfSBpdHNlbGYgY2FuIGJlIHNpZ25l
ZCB3aXRoIGEgTGludXgga2VybmVsIG1vZHVsZS1zdHlsZQo+ICthcHBlbmRlZCBzaWduYXR1cmUu
Cj4gKwo+ICtUbyBzdXBwb3J0IElFRUUxMjc1IHBsYXRmb3JtcyB3aGVyZSB0aGUgYm9vdCBpbWFn
ZSBpcyBvZnRlbiBsb2FkZWQgZGlyZWN0bHkKPiArZnJvbSBhIGRpc2sgcGFydGl0aW9uIHJhdGhl
ciB0aGFuIGZyb20gYSBmaWxlIHN5c3RlbSwgdGhlIEBmaWxle2NvcmUuaW1nfQo+ICtjYW4gc3Bl
Y2lmeSB0aGUgc2l6ZSBhbmQgbG9jYXRpb24gb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZSB3aXRo
IGFuIEVMRgo+ICtub3RlIGFkZGVkIGJ5IEBjb21tYW5ke2dydWItaW5zdGFsbH0uCj4gKwo+ICtB
biBpbWFnZSBjYW4gYmUgc2lnbmVkIHRoaXMgd2F5IHVzaW5nIHRoZSBAY29tbWFuZHtzaWduLWZp
bGV9IGNvbW1hbmQgZnJvbQo+ICt0aGUgTGludXgga2VybmVsOgo+ICsKPiArQGV4YW1wbGUKPiAr
QGdyb3VwCj4gKyMgZ3J1Yi5rZXkgaXMgeW91ciBwcml2YXRlIGtleSBhbmQgY2VydGlmaWNhdGUu
ZGVyIGlzIHlvdXIgcHVibGljIGtleQo+ICsKPiArIyBEZXRlcm1pbmUgdGhlIHNpemUgb2YgdGhl
IGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVwZW5kcyBvbiB0aGUgc2lnbmluZwo+ICsjIGNlcnRp
ZmljYXRlIGFuZCB0aGUgaGFzaCBhbGdvcml0aG0KPiArdG91Y2ggZW1wdHkKPiArc2lnbi1maWxl
IFNIQTI1NiBncnViLmtleSBjZXJ0aWZpY2F0ZS5kZXIgZW1wdHkgZW1wdHkuc2lnCj4gK1NJR19T
SVpFPWBzdGF0IC1jICclcycgZW1wdHkuc2lnYAo+ICtybSBlbXB0eSBlbXB0eS5zaWcKPiArCj4g
KyMgQnVpbGQgYSBncnViIGltYWdlIHdpdGggJFNJR19TSVpFIHJlc2VydmVkIGZvciB0aGUgc2ln
bmF0dXJlCj4gK2dydWItaW5zdGFsbCAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRTSUdfU0la
RSAtLW1vZHVsZXM9Ii4uLiIgLi4uCj4gKwo+ICsjIFJlcGxhY2UgdGhlIHJlc2VydmVkIHNpemUg
d2l0aCBhIHNpZ25hdHVyZToKPiArIyBjdXQgb2ZmIHRoZSBsYXN0ICRTSUdfU0laRSBieXRlcyB3
aXRoIHRydW5jYXRlJ3MgbWludXMgbW9kaWZpZXIKPiArdHJ1bmNhdGUgLXMgLSRTSUdfU0laRSAv
Ym9vdC9ncnViL3Bvd2VycGMtaWVlZTEyNzUvY29yZS5lbGYgY29yZS5lbGYudW5zaWduZWQKPiAr
IyBzaWduIHRoZSB0cmltbWVkIGZpbGUgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUsIHJlc3Rv
cmluZyB0aGUgY29ycmVjdCBzaXplCj4gK3NpZ24tZmlsZSBTSEEyNTYgZ3J1Yi5rZXkgY2VydGlm
aWNhdGUuZGVyIGNvcmUuZWxmLnVuc2lnbmVkIGNvcmUuZWxmLnNpZ25lZAo+ICsKPiArIyBEb24n
dCBmb3JnZXQgdG8gaW5zdGFsbCB0aGUgc2lnbmVkIGltYWdlIGFzIHJlcXVpcmVkCj4gKyMgKGUu
Zy4gb24gcG93ZXJwYy1pZWVlMTI3NSwgdG8gdGhlIFBSZVAgcGFydGl0aW9uKQo+ICtAZW5kIGdy
b3VwCj4gK0BlbmQgZXhhbXBsZQo+ICsKPiArQXMgd2l0aCBVRUZJIHNlY3VyZSBib290LCBpdCBp
cyBuZWNlc3NhcnkgdG8gYnVpbGQgaW4gdGhlIHJlcXVpcmVkIG1vZHVsZXMsCj4gK29yIHNpZ24g
dGhlbSBzZXBhcmF0ZWx5Lgo+ICsKPiArCj4gIEBub2RlIFBsYXRmb3JtIGxpbWl0YXRpb25zCj4g
IEBjaGFwdGVyIFBsYXRmb3JtIGxpbWl0YXRpb25zCj4KPiAtLQo+IDIuNDMuNQo+Cj4KPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCgotLSAKUmVnYXJkcwpWbGFkaW1pciAncGhj
b2RlcicgU2VyYmluZW5rbwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
