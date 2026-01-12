Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92BE0CF45C8
	for <grub-devel@archiver.kernel.org>; Mon, 12 Jan 2026 21:01:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfP2W-00078o-6z; Mon, 12 Jan 2026 16:01:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mitchell.augustin@canonical.com>)
 id 1vfOfl-0006Nf-Sw
 for grub-devel@gnu.org; Mon, 12 Jan 2026 15:37:57 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mitchell.augustin@canonical.com>)
 id 1vfOfk-0000B5-4d
 for grub-devel@gnu.org; Mon, 12 Jan 2026 15:37:57 -0500
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com
 [209.85.210.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 961D73F71B
 for <grub-devel@gnu.org>; Mon, 12 Jan 2026 20:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1768250272;
 bh=EUvzJs3iBFYpld2cC82gbx0/cgTFlBm34P5HTUuJtmk=;
 h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type;
 b=c7XsUWYTywm7ikn2gkxnFTuHg1r5z8y0G2DbdFK1HpiECHjmP/foKCnX0GICl+Nxt
 zSshngLgTAvrfPZPWr47qHA6HP+F4NPqZvgol3ukXmbZPEJqIQNeQu4jpfm3itexrb
 ZZ+pXdzn6rSu+in7TMAF7q/QCc38sM2010V2VWSEfKhL1g82eGW5GD8+9zcAiesYSk
 Ag4ueCxj9glfCsbfiiz+SnJ0vEh9CklBgO4Ev3UHISSG0UD2V85fVyzqCPWdkscix6
 CtINUmZn6PaTWow0J7t3Jca7EkDLquYpOdZLpiouuaRa82ajo43WD82hy0AoFz9QaJ
 4ZyAO6HW2KsFNJZ/kXh7UdNQo+raqvIu4ALdMftSJFzsKg4nrztLrwt/lBNYp4OWNP
 r0X1TyMYs6wUa2WbkdIHG8XG3DZfLMa8HE23VmaYsvpYLIXj5f88CsSm7e93XrzcFf
 RG7TzPOEyBFDH4kGBq5dbEq9tCKeQ197VvrM4XN3X9ToC5UX9udH9jssZnwm93xMEu
 r+sozHNhNnRICwJz4A7aOZqX63KTD4snh2X2+V+j22jqWsI0qFxbXfgROX6iy8S1qX
 pV9DpoZFjxxme3/K+Q1ZM4N/JaaqnRB979ZaqTgXS2x0noA9rixiOjc66dfLmmAkNB
 HWPavLMdPI+b7FmM2HzL8uBw=
Received: by mail-ot1-f71.google.com with SMTP id
 46e09a7af769-7ce5218a735so17201338a34.3
 for <grub-devel@gnu.org>; Mon, 12 Jan 2026 12:37:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768250271; x=1768855071;
 h=to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=EUvzJs3iBFYpld2cC82gbx0/cgTFlBm34P5HTUuJtmk=;
 b=CT/Z56oeVb4dDE8JAhXji9+B1rjDjLIT+NrpPcbOxYKYKS70ZROPqStdy0xcb0JCxv
 IykvTDYljrEoOFVL1G69i7L/GFlIh7BfByzdOPQIBZmjxjd0yTAxS2botZbxetpeMAxj
 R6iuyrpmQOKqT6azUww+YU5wu+kPm2bkz0el2NpLBre87IYpZJZBRT5oxTkLhwU4Xnvt
 Dfnq4bbo0o4pAwILMWzg7eeBNEch+VUpJofjDJZVNZ/fqtHDyiYybroXkkp8D5dzRDUn
 4rQ6Kuzzo1TttjLWYObgsV0nthFhwNwbgLAZFHNaVnFCQCV0dSn88VJy/eZ56y5rzaSq
 QiSQ==
X-Gm-Message-State: AOJu0YyWL3NY2pFmBGSHP5rWIjQigD91RPDEC35wAj9nLl9DEwy8c8GZ
 c0EceXDiO/3d19QV9o5NvQitApwuITtzYi/Jg3jAczDAPZAwLAhjIKqVv6zaZH6V1l+xQM+R7N7
 e0mqvpiLoEqf7W3Ii+67DMOO2yajxMDb8Qa9TaUoIuAlHfiUoENOBgnk0uTMXw0J636hikUmNYU
 MaC/lBMQoYKd2M3UIAm8BIxN8zHg3PjG7rtEDJCgO1uB/q66FIGlqE0Q==
X-Gm-Gg: AY/fxX6n/qNTM+5LRby4AvGGFz+g5ZysDq80IltX/gyQuQSCIBKIWl9g4VOuJ9hIyvO
 d/Y0zWqtSQTaTQM6nYHNBm8PL1r8WXYM2MnJBPGB59eu8t9hABIgSC20n/UPFiGxoU/+OAVGi/8
 FYkXFa/XB/E49Ki3Vm3IwuBiSO5lZ9mYqYRdtd51hl7rpN3n+rC5rZMwUV6OBO715x1/4zP2hFq
 sPdnPZkb6+g1NupKRR6OktUpcfm
X-Received: by 2002:a05:6820:2289:b0:65f:6c31:8dd6 with SMTP id
 006d021491bc7-65f6c318f57mr4601675eaf.21.1768250271282; 
 Mon, 12 Jan 2026 12:37:51 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGlNDQZyqsbJ4NhXata9AhYvgqrWuzDQ4YgstKNFscEUWuMpftHUM5ZZysk9PmOEiuk7INhCQvFIEeI3S1UUnQ=
X-Received: by 2002:a05:6820:2289:b0:65f:6c31:8dd6 with SMTP id
 006d021491bc7-65f6c318f57mr4601669eaf.21.1768250270945; Mon, 12 Jan 2026
 12:37:50 -0800 (PST)
MIME-Version: 1.0
Date: Mon, 12 Jan 2026 14:37:39 -0600
X-Gm-Features: AZwV_QiZX7E7DWCD7Hus7I8lH3J_fXdX4DWGNaT3D4zpPL0eduZb8OmV_MawfPk
Message-ID: <CAHTA-ub75ievKUUbVNOjsfRrf_+b-M0Bne+wEDT+CU25iL66Uw@mail.gmail.com>
Subject: [RFC] Feature proposal: EFI variable check to enter grub menu
To: grub-devel@gnu.org
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mitchell.augustin@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 12 Jan 2026 16:01:25 -0500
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
From: Mitchell Augustin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mitchell Augustin <mitchell.augustin@canonical.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgYWxsIQoKV2UncmUgaW50ZXJlc3RlZCBpbiBpbXBsZW1lbnRpbmcgYSBzbWFsbCBmZWF0dXJl
IHRoYXQgd291bGQgZHJvcCBpbnRvCnRoZSBncnViIG1lbnUgKHNhbWUgYXMgd2hlbiB3ZSBwcmVz
cyBzaGlmdCBvciBmNCkgaWYgc29tZSBuZXcgRUZJCnZhcmlhYmxlIGlzIHNldCBieSB0aGUgZmly
bXdhcmUuIFRoZSBtb3RpdmF0aW9uIGhlcmUgaXMgdG8gZW5hYmxlCmZpcm13YXJlIHZlbmRvcnMg
dG8gYWRkIG1lbnUgZW50cmllcyB0aGF0IHdpbGwgc2V0IHRoaXMgbmV3IEVGSQp2YXJpYWJsZSBi
ZWZvcmUgYm9vdGluZyBpbnRvIHRoZSBkZXZpY2Ugd2l0aCBHUlVCLCBlbmFibGluZyBhbm90aGVy
Cm1ldGhvZCB0aHJvdWdoIHdoaWNoIHdlIGNhbiBhY2Nlc3MgdGhlIGdydWIgbWVudSBvbiBzeXN0
ZW1zIHdoZXJlIGl0CmlzIGhpZGRlbiAvIHNraXBwZWQgYnkgZGVmYXVsdC4KCkkgaGF2ZSBub3Qg
cHJldmlvdXNseSBkb25lIGFueSB1cHN0cmVhbSBncnViIGRldmVsb3BtZW50LCBzbyBJJ20KaW50
ZXJlc3RlZCBpbiBoZWFyaW5nIHdoZXRoZXIgdGhpcyBpcyBzb21ldGhpbmcgdGhlIGdydWIgdGVh
bSB3b3VsZApjb25zaWRlciwgb3IgaWYgdGhlcmUgYXJlIGFueSB0ZWNobmljYWwgY29uY2VybnMu
CgpNeSB0aG91Z2h0IGlzIHRoYXQgdGhpcyBjb3VsZCBiZSBpbXBsZW1lbnRlZCB3aXRoaW4gbm9y
bWFsL21lbnUuYyBpZgp5b3UnZCBiZSB3aWxsaW5nIHRvIGFkZCBFRkktc3BlY2lmaWMgY29kZSB0
aGVyZSwgcGVyaGFwcyBhbG9uZyB0aGVzZQpsaW5lcyAoanVzdCBhbiBleGFtcGxlLCBoYXZlbid0
IGJlZW4gYWJsZSB0byB0ZXN0IHlldCBzaW5jZSBubwpmaXJtd2FyZSBpbXBsZW1lbnRzIHRoaXMg
ZmVhdHVyZSk6CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMgYi9ncnViLWNv
cmUvbm9ybWFsL21lbnUuYwppbmRleCBiOTQ2YzgzNGQuLjdmNDZkNzUxNCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL25vcm1hbC9tZW51LmMKKysrIGIvZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMKQEAg
LTMzLDYgKzMzLDkgQEAKICNpbmNsdWRlIDxncnViL2dmeHRlcm0uaD4KICNpbmNsdWRlIDxncnVi
L2RsLmg+CiAjaW5jbHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgorI2lmZGVmIEdSVUJfTUFDSElORV9F
RkkKKyNpbmNsdWRlIDxncnViL2VmaS9lZmkuaD4KKyNlbmRpZgoKIC8qIFRpbWUgdG8gZGVsYXkg
YWZ0ZXIgZGlzcGxheWluZyBhbiBlcnJvciBtZXNzYWdlIGFib3V0IGEgZGVmYXVsdC9mYWxsYmFj
awogICAgZW50cnkgZmFpbGluZyB0byBib290LiAgKi8KQEAgLTYxNSw2ICs2MTgsMTQgQEAgcnVu
X21lbnUgKGdydWJfbWVudV90IG1lbnUsIGludCBuZXN0ZWQsIGludAoqYXV0b19ib290LCBpbnQg
Km5vdGlmeV9ib290KQogICAgICAgLyogRW50ZXIgaW50ZXJydXB0aWJsZSBzbGVlcCB1bnRpbCBF
c2NhcGUgb3IgYSBtZW51IGhvdGtleSBpcyBwcmVzc2VkLAogICAgICAgICAgb3IgdGhlIHRpbWVv
dXQgZXhwaXJlcy4gICovCiAgICAgICBzYXZlZF90aW1lID0gZ3J1Yl9nZXRfdGltZV9tcyAoKTsK
KyNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCisgICAgICBzdGF0aWMgZ3J1Yl9ndWlkX3QgZWZpX3Zh
cmlhYmxlX2d1aWQgPSBHUlVCX0VGSV9HTE9CQUxfVkFSSUFCTEVfR1VJRDsKKyAgICAgIGdydWJf
c2l6ZV90IHNpemUgPSAwOworICAgICAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOworICAgICAg
Z3J1Yl91aW50OF90ICplbnRlcl9ncnViX21lbnUgPSBOVUxMOworICAgICAgc3RhdHVzID0gZ3J1
Yl9lZmlfZ2V0X3ZhcmlhYmxlICgiRW50ZXJHcnViTWVudSIsICZlZmlfdmFyaWFibGVfZ3VpZCwK
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmc2l6ZSwgKHZvaWQgKiopICZlbnRl
cl9ncnViX21lbnUpOworI2VuZGlmCiAgICAgICB3aGlsZSAoMSkKICB7CiAgICBpbnQga2V5OwpA
QCAtNjMyLDYgKzY0MywxNCBAQCBydW5fbWVudSAoZ3J1Yl9tZW51X3QgbWVudSwgaW50IG5lc3Rl
ZCwgaW50CiphdXRvX2Jvb3QsIGludCAqbm90aWZ5X2Jvb3QpCiAgICAgICAgYnJlYWs7CiAgICAg
IH0KCisjaWZkZWYgR1JVQl9NQUNISU5FX0VGSQorICAgaWYgKGVudGVyX2dydWJfbWVudSkKKyAg
ICAgeworICAgICAgIHRpbWVvdXQgPSAtMTsKKyAgICAgICBicmVhazsKKyAgICAgfQorI2VuZGlm
CisKICAgIGlmICh0aW1lb3V0ID4gMCAmJiBoYXNfc2Vjb25kX2VsYXBzZWQgKCZzYXZlZF90aW1l
KSkKICAgICAgewogICAgICAgIHRpbWVvdXQtLTsKLS0gCjIuNDMuMAoKVGhhbmtzIGluIGFkdmFu
Y2UgZm9yIHlvdXIgY29tbWVudHMsCi0tIApNaXRjaGVsbCBBdWd1c3RpbgpTb2Z0d2FyZSBFbmdp
bmVlciAtIFVidW50dSBQYXJ0bmVyIEVuZ2luZWVyaW5nCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
