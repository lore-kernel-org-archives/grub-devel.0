Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1E45C87FC9
	for <grub-devel@archiver.kernel.org>; Mon, 28 Jul 2025 13:34:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ugNzg-0002aJ-CI; Mon, 28 Jul 2025 09:34:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ugNnp-0000fu-Bx
 for grub-devel@gnu.org; Mon, 28 Jul 2025 09:22:05 -0400
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ugNnn-0001uQ-FP
 for grub-devel@gnu.org; Mon, 28 Jul 2025 09:22:05 -0400
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-73e586fcc28so2799891a34.0
 for <grub-devel@gnu.org>; Mon, 28 Jul 2025 06:22:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1753708921; x=1754313721; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GWvCEaK/YkeCj03QgS77G8HeazGB8wi4G5WbNEAKlxw=;
 b=AtkXT19n/wrLwfhkuqHVf2l4XB4/w5DqOTape8IeYQwqLUc5eKhPxhY8LtAZg00s89
 m3cbMM9XW9mP+O4UmEJo/xW0QwzezvJa8rwtMwpIG41OyjU+nAh0lMPPaJYxA1FDBuZK
 OPNsIagNLoRrTwag7B3tTyVGZxdBQ9zQDoW5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753708921; x=1754313721;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GWvCEaK/YkeCj03QgS77G8HeazGB8wi4G5WbNEAKlxw=;
 b=sgsT+DysWWn8MHiMWkQ4phR23t2bs+lCxAMBtYIFxU9U4PEz7+R2bzxNHIWjlNp9L5
 gJ+G2cD8LVF337t0yvyG01wHuW37fcRyQdp/GZxK14XNZ0/KG+0bXr8aaCIPi+XwtWIW
 yeSDcqtmFOHodYZVI9uRpjar1Ph5+USZJQfs211JN9VuKCfOC+paFZ/2VTkO2QvtO9Ew
 8a4UB8kFFl1VTzIz7odSgMTfxw+rFDKN++QZgA9fo8wty4+c0bGS3t5hccd/FnSwLYCJ
 Sl0RPhlsKHZ1fpG3zROf5uXvkuU3q65+YLEEvriKUSJzIrEAP3YHTB29o82zXYrx7GNU
 +sig==
X-Gm-Message-State: AOJu0Yx2zpX4ihRCMTszfUddL1w1PahdEQD4MnW1l09W9g7tzXAugON/
 1zlPrHCgCP/Zb62lSkeFeg5UGsz1wt6GnyTo1HS0iX5PInpoECyaWr7Fb6VUaaqZeM5g3W0v4sz
 rsom7XeogJr6sFEZ3/sXizRVcii2jtiM7EYN/DpUnWtqWedOcUZUlFeA=
X-Gm-Gg: ASbGncvL8HJewX22yIWpS4mzAxzGt8Vl2rUCX7zqmwxzu/3rqsw5ahvH+N/kqXLUQhh
 n3wVsZxJYDzCfAiW4w+10v5o2tgCvl4fax/s/ZWOY4/XyzxrHRUGIde/bRATklvHGxFQyeLZVa8
 k8TfxcYOu4TvuUQ93LcJGJYtOTHiOtiH0z0knPZIe4wnBHvhYktQ7qWx29oBdWqNriVmADYigQM
 VahB1WDvnPoWNN/iQ==
X-Google-Smtp-Source: AGHT+IH/WMOdir/oHdNdaSsSfJKGWKprjnuOJDI+/yYgP3aS778bak/ib1iNqb5A2cIaPU7SSqXX+j9zFgJtTMAYK3c=
X-Received: by 2002:a05:6808:150b:b0:407:9d24:af03 with SMTP id
 5614622812f47-42b9f4831e2mr7157107b6e.14.1753708921140; Mon, 28 Jul 2025
 06:22:01 -0700 (PDT)
MIME-Version: 1.0
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
 <20250727015436.250101-2-alec.r.brown@oracle.com>
In-Reply-To: <20250727015436.250101-2-alec.r.brown@oracle.com>
Date: Mon, 28 Jul 2025 14:21:50 +0100
X-Gm-Features: Ac12FXx-5NsyL4fG4diy-A_7R4yb6a8FUxTBrSZ6V_CPjVuQhT0fk5F89d9kKto
Message-ID: <CACHz=Zh1_w+yNecFPFL-8nnVXKjBXkbRxB=YS0zXLQYdTTpurw@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] kern/misc: Implement grub_strtok()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::32a;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ot1-x32a.google.com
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
 Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com,
 pjones@redhat.com, lsandova@redhat.com, mlewando@redhat.com,
 ross.philipson@oracle.com, 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBKdWwgMjcsIDIwMjUgYXQgMjo1N+KAr0FNIEFsZWMgQnJvd24gdmlhIEdydWItZGV2
ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4KPiBBZGQgdGhlIGZ1bmN0aW9ucyBncnVi
X3N0cnRvaygpIGFuZCBncnViX3N0cnRva19yKCkgdG8gaGVscCBwYXJzZSBzdHJpbmdzIGludG8K
PiB0b2tlbnMgc2VwYXJhdGVkIGJ5IGNoYXJhY3RlcnMgaW4gdGhlICdkZWxpbScgcGFyYW1ldGVy
LiBUaGVzZSBmdW5jdGlvbnMgYXJlCj4gcHJlc2VudCBpbiBnbnVsaWIgYnV0IGNhbGxpbmcgdGhl
bSBkaXJlY3RseSBmcm9tIHRoZSBnbnVsaWIgY29kZSBpcyBxdWl0ZQo+IGNoYWxsZW5naW5nIHNp
bmNlIHRoZSBjYWxsICIjaW5jbHVkZSA8c3RyaW5nLmg+IiB3b3VsZCBpbmNsdWRlIHRoZSBoZWFk
ZXIgZmlsZQo+IGdydWItY29yZS9saWIvcG9zaXhfd3JhcC9zdHJpbmcuaCBpbnN0ZWFkIG9mIGdy
dWItY29yZS9saWIvZ251bGliL3N0cmluZy5oLAo+IHdoZXJlIHN0cnRvaygpIGFuZCBzdHJ0b2tf
cigpIGFyZSBkZWNsYXJlZC4gU2luY2UgdGhpcyBvdmVybGFwIGlzIHF1aXRlCj4gcHJvYmxlbWF0
aWMsIHRoZSBzaW1wbGVyIHNvbHV0aW9uIHdhcyB0byBpbXBsZW1lbnQgdGhlIGNvZGUgaW4gdGhl
IEdSVUIgYmFzZWQKPiBvbiBnbnVsaWIncyBpbXBsZW1lbnRhdGlvbi4gRm9yIG1vcmUgaW5mb3Jt
YXRpb24gb24gdGhlc2UgZnVuY3Rpb25zLCB2aXNpdCB0aGUKPiBMaW51eCBQcm9ncmFtbWVyJ3Mg
TWFudWFsKCJtYW4gc3RydG9rIikuCj4KPiBTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVj
LnIuYnJvd25Ab3JhY2xlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgNjIg
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICBpbmNsdWRlL2dy
dWIvbWlzYy5oICAgfCAgMyArKysKPiAgMiBmaWxlcyBjaGFuZ2VkLCA2NSBpbnNlcnRpb25zKCsp
Cj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4v
bWlzYy5jCj4gaW5kZXggMmI3OTIyMzkzLi4yNThmOTE4OTMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL2tlcm4vbWlzYy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gQEAgLTQwMSw2
ICs0MDEsNjggQEAgZ3J1Yl9zdHJ3b3JkIChjb25zdCBjaGFyICpoYXlzdGFjaywgY29uc3QgY2hh
ciAqbmVlZGxlKQo+ICAgIHJldHVybiAwOwo+ICB9Cj4KPiArY2hhciAqCj4gK2dydWJfc3RydG9r
X3IgKGNoYXIgKnMsIGNvbnN0IGNoYXIgKmRlbGltLCBjaGFyICoqc2F2ZV9wdHIpCj4gK3sKPiAr
ICBjaGFyICp0b2tlbjsKPiArICBjb25zdCBjaGFyICpjOwo+ICsgIGJvb2wgaXNfZGVsaW07Cj4g
Kwo+ICsgIGlmIChzID09IE5VTEwpCj4gKyAgICBzID0gKnNhdmVfcHRyOwo+ICsKPiArICAvKiBT
Y2FuIGxlYWRpbmcgZGVsaW1pdGVycy4gKi8KPiArICB3aGlsZSAoKnMgIT0gJ1wwJykKPiArICAg
IHsKPiArICAgICAgaXNfZGVsaW0gPSBmYWxzZTsKPiArICAgICAgZm9yIChjID0gZGVsaW07ICpj
ICE9ICdcMCc7IGMrKykKPiArICAgICAgIHsKPiArICAgICAgICAgaWYgKCpzID09ICpjKQo+ICsg
ICAgICAgICAgIHsKPiArICAgICAgICAgICAgIGlzX2RlbGltID0gdHJ1ZTsKPiArICAgICAgICAg
ICAgIGJyZWFrOwo+ICsgICAgICAgICAgIH0KPiArICAgICAgIH0KPiArICAgICAgaWYgKGlzX2Rl
bGltID09IHRydWUpCj4gKyAgICAgICBzKys7Cj4gKyAgICAgIGVsc2UKPiArICAgICAgIGJyZWFr
OwoKV291bGQgaXQgYmUgc2Vuc2libGUgdG8gcmVwbGFjZSB0aGUgYWJvdmUgbG9vcCB3aXRoIGEK
CiAgZm9yICggOyAqcyAhPSAnXDAnOyArK3MgKQogICAgaWYgKCBncnViX3N0cmNocihkZWxpbSwg
KnMpID09IE5VTEwgKQogICAgICAgIGJyZWFrOwoKPiArICAgIH0KPiArCj4gKyAgaWYgKCpzID09
ICdcMCcpCj4gKyAgICB7Cj4gKyAgICAgICpzYXZlX3B0ciA9IHM7Cj4gKyAgICAgIHJldHVybiBO
VUxMOwo+ICsgICAgfQo+ICsKPiArICAvKiBGaW5kIHRoZSBlbmQgb2YgdGhlIHRva2VuLiAqLwo+
ICsgIHRva2VuID0gczsKPiArICB3aGlsZSAoKnMgIT0gJ1wwJykKPiArICAgIHsKPiArICAgICAg
Zm9yIChjID0gZGVsaW07ICpjICE9ICdcMCc7IGMrKykKPiArICAgICAgIHsKPiArICAgICAgICAg
aWYgKCpzID09ICpjKQo+ICsgICAgICAgICAgIHsKPiArICAgICAgICAgICAgICpzID0gJ1wwJzsK
PiArICAgICAgICAgICAgICpzYXZlX3B0ciA9IHMgKyAxOwo+ICsgICAgICAgICAgICAgcmV0dXJu
IHRva2VuOwo+ICsgICAgICAgICAgIH0KPiArICAgICAgIH0KPiArICAgICAgcysrOwo+ICsgICAg
fQo+ICsKPiArICAqc2F2ZV9wdHIgPSBzOwo+ICsgIHJldHVybiB0b2tlbjsKPiArfQo+ICsKPiAr
Y2hhciAqCj4gK2dydWJfc3RydG9rIChjaGFyICpzLCBjb25zdCBjaGFyICpkZWxpbSkKPiArewo+
ICsgIHN0YXRpYyBjaGFyICpsYXN0Owo+ICsKPiArICByZXR1cm4gZ3J1Yl9zdHJ0b2tfciAocywg
ZGVsaW0sICZsYXN0KTsKPiArfQo+ICsKPiAgaW50Cj4gIGdydWJfaXNzcGFjZSAoaW50IGMpCj4g
IHsKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21pc2MuaCBiL2luY2x1ZGUvZ3J1Yi9taXNj
LmgKPiBpbmRleCBlMDg3ZTdiM2UuLjk1MjJkNzMwNSAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dy
dWIvbWlzYy5oCj4gKysrIGIvaW5jbHVkZS9ncnViL21pc2MuaAo+IEBAIC0xMjYsNiArMTI2LDkg
QEAgY2hhciAqRVhQT1JUX0ZVTkMoZ3J1Yl9zdHJjaHIpIChjb25zdCBjaGFyICpzLCBpbnQgYyk7
Cj4gIGNoYXIgKkVYUE9SVF9GVU5DKGdydWJfc3RycmNocikgKGNvbnN0IGNoYXIgKnMsIGludCBj
KTsKPiAgaW50IEVYUE9SVF9GVU5DKGdydWJfc3Ryd29yZCkgKGNvbnN0IGNoYXIgKnMsIGNvbnN0
IGNoYXIgKncpOwo+Cj4gK2NoYXIgKkVYUE9SVF9GVU5DKGdydWJfc3RydG9rX3IpIChjaGFyICpz
LCBjb25zdCBjaGFyICpkZWxpbSwgY2hhciAqKnNhdmVfcHRyKTsKPiArY2hhciAqRVhQT1JUX0ZV
TkMoZ3J1Yl9zdHJ0b2spIChjaGFyICpzLCBjb25zdCBjaGFyICpkZWxpbSk7Cj4gKwo+ICAvKiBD
b3BpZWQgZnJvbSBnbnVsaWIuCj4gICAgIFdyaXR0ZW4gYnkgQnJ1bm8gSGFpYmxlIDxicnVub0Bj
bGlzcC5vcmc+LCAyMDA1LiAqLwo+ICBzdGF0aWMgaW5saW5lIGNoYXIgKgoKT3RoZXJ3aXNlIHRo
ZSBwYXRjaCBsb29rcyBnb29kIHRvIG1lLgoKRnJlZGlhbm8KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
