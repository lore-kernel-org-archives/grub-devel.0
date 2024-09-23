Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71748CF9C69
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 12:53:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssiYv-0001z1-NN; Mon, 23 Sep 2024 08:53:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ssiYt-0001xc-9o
 for grub-devel@gnu.org; Mon, 23 Sep 2024 08:53:07 -0400
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ssiYr-0000bk-Cs
 for grub-devel@gnu.org; Mon, 23 Sep 2024 08:53:07 -0400
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-5dfaccba946so2424025eaf.1
 for <grub-devel@gnu.org>; Mon, 23 Sep 2024 05:53:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1727095983; x=1727700783; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=D7bv+awRHL0HCAFQ5tdbrW9jGYHaP5gZIbB9BSPJeSE=;
 b=UX/iAbpKFSBWPU/Bzh8cbO8YXqw62owdFcP1CO0gmMat87WYgo7dan+wybFow+393u
 6y0ZDq2JIO82N5k/4xmSWLbdO3srRpmLt94tqUloQ2HuvdxlfQ3OfR5B0O3Cg3tUWkkr
 eqZ2Me2Zg0YC7HA8BXyHllaM1nlk73MLXUkHs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727095983; x=1727700783;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=D7bv+awRHL0HCAFQ5tdbrW9jGYHaP5gZIbB9BSPJeSE=;
 b=cIUuUV1boJo2b/DSAyiwfIALtTnhLd0otwdjodu1rH+NSB1368G55JwWD/gAMkXBQ0
 jqGHz8nSdQy9LKEg1B8pGtzhEqb+t7b0mP8Gix39V4ZDPXgArLRjKSIWFayzMR+o1LWj
 JG9fuT5XhtKUjVc+mwkc0AIjoxBRlMytACCw5CacLieXIJjNyXXZuJKWCeSNQVnBoUO3
 lz/idZZMcjDHRPPTY1POLY5As1cZjw7Uy8PxuDF5nR3q7Xz8YZ9wtbrGtA+B0ffG3mPJ
 OTqu9WB0L9z7LRPhG3j2WAQRPaICKuYBD8958OX7n8DM5sx2fgW1arYEGZCr86Y8u3B1
 VoDg==
X-Gm-Message-State: AOJu0YxPgDUpdSYLrHoTCjdLjgOIqKxEzYmQl9F92kuW/a/RSr5WHIWr
 OKtO7f1/ThIO1REp5mXIbOzCFGEYPfA4OrX6toiQeqhAK2U4ASqxKwHeeyfw9faUZodULabWeYN
 vldRGxmeJQWgSFSodBzyTmXXlXrePOQoCmvV5kEioE5aJNj8R
X-Google-Smtp-Source: AGHT+IHqsczxAne3yVqLHkwrAU+g3VhrnRAyuVbaUcS9SOsulELZ5NAtQBb50ICcnzzOm4zHV3Cyhs9o3M3kGLgVxqk=
X-Received: by 2002:a05:6820:22a6:b0:5e1:ba38:86e7 with SMTP id
 006d021491bc7-5e58d1a45edmr5569167eaf.5.1727095982912; Mon, 23 Sep 2024
 05:53:02 -0700 (PDT)
MIME-Version: 1.0
References: <20240919163204.210016-1-mate.kukri@canonical.com>
 <20240919163204.210016-11-mate.kukri@canonical.com>
In-Reply-To: <20240919163204.210016-11-mate.kukri@canonical.com>
Date: Mon, 23 Sep 2024 13:52:52 +0100
Message-ID: <CACHz=Zj+ge4tNRCpvjv1KuD+Og0PENoWzjmnq2hxCJVOM07zeA@mail.gmail.com>
Subject: Re: [PATCH v6 10/10] efi: Disallow fallback to legacy Linux loader
 when shim says NX is required.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::c29;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oo1-xc29.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Mate Kukri <mate.kukri@canonical.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBTZXAgMTksIDIwMjQgYXQgNTozM+KAr1BNIE1hdGUgS3VrcmkgPG1hdGUua3VrcmlA
Y2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRl
Lmt1a3JpQGNhbm9uaWNhbC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAg
ICAgfCAyOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIGdydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMgfCAxMiArKysrKysrLS0tLS0KPiAgaW5jbHVkZS9ncnViL2VmaS9hcGkuaCAg
ICAgICB8ICAyICsrCj4gIGluY2x1ZGUvZ3J1Yi9lZmkvc2IuaCAgICAgICAgfCAgMiArKwo+ICA0
IGZpbGVzIGNoYW5nZWQsIDM5IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCj4KPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvc2Iu
Ywo+IGluZGV4IGQzZGUzOTU5OS4uYWJlMDhkYjZmIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9r
ZXJuL2VmaS9zYi5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKPiBAQCAtMjI1LDMg
KzIyNSwzMSBAQCBncnViX3NoaW1fbG9ja192ZXJpZmllcl9zZXR1cCAodm9pZCkKPiAgICBncnVi
X2Vudl9zZXQgKCJzaGltX2xvY2siLCAieSIpOwo+ICAgIGdydWJfZW52X2V4cG9ydCAoInNoaW1f
bG9jayIpOwo+ICB9Cj4gKwo+ICtpbnQKCk1pbm9yOiB3aHkgbm90IHVzaW5nIGEgYm9vbGVhbj8K
Cj4gK2dydWJfZWZpX2NoZWNrX254X3JlcXVpcmVkICh2b2lkKQo+ICt7Cj4gKyAgaW50IG54X3Jl
cXVpcmVkID0gMTsgLyogYXNzdW1lIHJlcXVpcmVkLCB1bmxlc3Mgd2UgY2FuIHByb3ZlIG90aGVy
d2lzZSAqLwo+ICsgIGdydWJfZWZpX3N0YXR1c190IHN0YXR1czsKPiArICBncnViX3NpemVfdCBt
b2tfcG9saWN5X3N6ID0gMDsKPiArICBjaGFyICptb2tfcG9saWN5ID0gTlVMTDsKPiArICBncnVi
X3VpbnQzMl90IG1va19wb2xpY3lfYXR0cnMgPSAwOwo+ICsKPiArICBzdGF0dXMgPSBncnViX2Vm
aV9nZXRfdmFyaWFibGVfd2l0aF9hdHRyaWJ1dGVzICgiTW9rUG9saWN5IiwKPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICYoZ3J1Yl9ndWlkX3QpIEdS
VUJfRUZJX1NISU1fTE9DS19HVUlELAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgJm1va19wb2xpY3lfc3osCj4gKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAodm9pZCAqKikmbW9rX3BvbGljeSwKPiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZtb2tfcG9saWN5
X2F0dHJzKTsKPiArICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NVQ0NFU1MgfHwKPiArICAgICAg
bW9rX3BvbGljeV9zeiAhPSAxIHx8Cj4gKyAgICAgIG1va19wb2xpY3kgPT0gTlVMTCB8fAo+ICsg
ICAgICBtb2tfcG9saWN5X2F0dHJzICE9IEdSVUJfRUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FD
Q0VTUykKPiArICAgIGdvdG8gb3V0Owo+ICsKPiArICBueF9yZXF1aXJlZCA9ICEhKG1va19wb2xp
Y3lbMF0gJiBHUlVCX01PS19QT0xJQ1lfTlhfUkVRVUlSRUQpOwo+ICsKPiArIG91dDoKPiArICBn
cnViX2ZyZWUgKG1va19wb2xpY3kpOwo+ICsKPiArICByZXR1cm4gbnhfcmVxdWlyZWQ7Cj4gK30K
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dydWItY29yZS9s
b2FkZXIvZWZpL2xpbnV4LmMKPiBpbmRleCBkNjg2MGZkYmEuLjE4YTAzZDBjNiAxMDA2NDQKPiAt
LS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYwo+IEBAIC00NzMsMjEgKzQ3MywyMyBAQCBncnViX2NtZF9saW51eCAoZ3J1
Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPgo+ICAgIGtlcm5lbF9z
aXplID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUpOwo+Cj4gLSAgaWYgKGdydWJfYXJjaF9lZmlfbGlu
dXhfbG9hZF9pbWFnZV9oZWFkZXIgKGZpbGUsICZsaCkgIT0gR1JVQl9FUlJfTk9ORSkKPiAgI2lm
ICFkZWZpbmVkKF9faTM4Nl9fKSAmJiAhZGVmaW5lZChfX3g4Nl82NF9fKQo+ICsgIGlmIChncnVi
X2FyY2hfZWZpX2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9IEdSVUJfRVJS
X05PTkUpCj4gICAgICBnb3RvIGZhaWw7Cj4gICNlbHNlCj4gLSAgICBnb3RvIGZhbGxiYWNrOwo+
IC0KPiAtICBpZiAoIWluaXRyZF91c2VfbG9hZGZpbGUyKQo+ICsgIGlmIChncnViX2FyY2hfZWZp
X2xpbnV4X2xvYWRfaW1hZ2VfaGVhZGVyIChmaWxlLCAmbGgpICE9IEdSVUJfRVJSX05PTkUgfHwK
PiArICAgICAgIWluaXRyZF91c2VfbG9hZGZpbGUyKQo+ICAgICAgewo+ICsgICAgICAvKiBXZSBj
YW5ub3QgdXNlIHRoZSBsZWdhY3kgbG9hZGVyIHdoZW4gTlggaXMgcmVxdWlyZWQgKi8KPiArICAg
ICAgaWYgKGdydWJfZWZpX2NoZWNrX254X3JlcXVpcmVkKCkpCgpNaW5vciwgc3R5bGU6IHNwYWNl
IGFmdGVyIGZ1bmN0aW9uIG5hbWUuCgo+ICsgICAgICAgIGdvdG8gZmFpbDsKPiArCj4gICAgICAg
IC8qCj4gICAgICAgICAqIFRoaXMgaXMgYSBFRkkgc3R1YiBpbWFnZSBidXQgaXQgaXMgdG9vIG9s
ZCB0byBpbXBsZW1lbnQgdGhlIExvYWRGaWxlMgo+ICAgICAgICAgKiBiYXNlZCBpbml0cmQgbG9h
ZGluZyBzY2hlbWUsIGFuZCBMaW51eC94ODYgZG9lcyBub3Qgc3VwcG9ydCB0aGUgRFQKPiAgICAg
ICAgICogYmFzZWQgbWV0aG9kIGVpdGhlci4gU28gZmFsbCBiYWNrIHRvIHRoZSB4ODYtc3BlY2lm
aWMgbG9hZGVyIHRoYXQKPiAgICAgICAgICogZW50ZXJzIExpbnV4IGluIEVGSSBtb2RlIGJ1dCB3
aXRob3V0IGdvaW5nIHRocm91Z2ggaXRzIEVGSSBzdHViLgo+ICAgICAgICAgKi8KPiAtZmFsbGJh
Y2s6Cj4gICAgICAgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7Cj4gICAgICAgIHJldHVybiBncnVi
X2NtZF9saW51eF94ODZfbGVnYWN5IChjbWQsIGFyZ2MsIGFyZ3YpOwo+ICAgICAgfQouLi4KCkZy
ZWRpYW5vCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
