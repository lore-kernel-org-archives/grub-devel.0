Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D06EC25B74
	for <grub-devel@archiver.kernel.org>; Sat, 18 May 2024 08:17:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8FFE-00089R-Ml; Sat, 18 May 2024 04:16:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1s8FFC-000890-Ne
 for grub-devel@gnu.org; Sat, 18 May 2024 04:16:42 -0400
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1s8FFA-0008HK-PK
 for grub-devel@gnu.org; Sat, 18 May 2024 04:16:42 -0400
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-1ecd9a81966so9269415ad.0
 for <grub-devel@gnu.org>; Sat, 18 May 2024 01:16:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716020198; x=1716624998; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :to:from:subject:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2aosSFn4C1AqWoS1cJREcZTplx5Q8ZoU58gmdTjcVOU=;
 b=YRZzMrubdb62cYo3p0JdxwtsUppcCJ26mc8VgvFiC6IyWMFy68gp6NV7wlI5KRRvZa
 41mHd1BpZdGIectTykjFm6kTsctxn0j/W6PZh/1l6iNu0L06JZs1Mw+Q6Ce6xvbbBJom
 c2taV+z/7d/DseL7mGoz3UEA6DFEm77F26Vt13XfLogYlPqVEYYSgymspemlsC2uXGVD
 xdUCY/T9RzSaRewIWs1OVeg0NG2aHV4Ui1eiAoI9vDId9kBA50vAmk/wDuXUdeaRN2RL
 nmVuLzhxjuPIzql6ma3OaSVrh2mz+KniX1HfC81XC4tnB7+GVbLu0WbWBY8M83uFkthT
 6kBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716020198; x=1716624998;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=2aosSFn4C1AqWoS1cJREcZTplx5Q8ZoU58gmdTjcVOU=;
 b=gJH09ObGOjZUgSMxaF4MS2XqiELK5F6XziJxO54Ei5sknSgM2wm/wCkkGncg1Wwuxr
 7T5uHIHFQ2JNe80ei+pOKCWAtsIIBPZqfWQDRXbeNxRC5a+5/FFi08NcMG+RhXysCZ5d
 o96AgIzKjzH7d0uG8PJz1Ml33S9Xp+1iEeSEiqZuOF9fa4BGTgdgDf8iCgrad0Zrc6qV
 os//0iFREkaABo5j9TPBFGWruZUla/PvAa2bZihjVTat5fscd/tnTzCTpjrNkz63ACMJ
 MXM6iYu9ikDRoV/sYDmfKI1UAjpX041Yz6dZ9pkBPcJ7xxYjFASsYMtkrmHi49MzeLRR
 DFjA==
X-Gm-Message-State: AOJu0YzCLGmQiMpBnPG4lTS4fT1e7Q7dVGD/wfoX3MI953IGQ25hDkmg
 ecgD1NWS2EVvGFkSFH4qtvYJ1S4Sw+oHZSQ3V///ZaQRFszsAh+RJPilUw==
X-Google-Smtp-Source: AGHT+IFCvs+hs9Q8MxuqVwTpdfO/VsQIOWxmWPU25bSooMCbiscubaDt1aKABIDwwzZU5zt6DTvOSg==
X-Received: by 2002:a17:903:2447:b0:1e2:a5db:30d1 with SMTP id
 d9443c01a7336-1f2ed2ca371mr19395645ad.13.1716020198119; 
 Sat, 18 May 2024 01:16:38 -0700 (PDT)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f2f02b4181sm5509975ad.120.2024.05.18.01.16.36
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 18 May 2024 01:16:37 -0700 (PDT)
Message-ID: <8f2512f9-e851-467c-bbb8-450bf0219696@gmail.com>
Date: Sat, 18 May 2024 16:16:35 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 1/3] safemath: Add ALIGN_UP_OVF() that checks for
 {over, under}flow
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
References: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
 <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
 <c1e84203-3570-473a-8a94-74728ab3fb0c@gmail.com>
Content-Language: en-US
In-Reply-To: <c1e84203-3570-473a-8a94-74728ab3fb0c@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x634.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpPbiAyMDI0LzUvMTggMTU6NTIsIFpoYW5nIEJveWFuZyB3cm90ZToKPiBIaSwKPiAKPiBP
biAyMDI0LzUvMTcgMjA6NTYsIEdhbyBYaWFuZyB3cm90ZToKPj4gVGhlIGZvbGxvd2luZyBFUk9G
UyBwYXRjaCB3aWxsIHVzZSB0aGlzIGhlbHBlciB0byBoYW5kbGUgb3ZlcmZsb3cKPj4gQUxJR05f
VVAoKSBjYXNlcy4KPj4KPj4gU2lnbmVkLW9mZi1ieTogR2FvIFhpYW5nIDxoc2lhbmdrYW9AbGlu
dXguYWxpYmFiYS5jb20+Cj4+IC0tLQo+PiDCoCBpbmNsdWRlL2dydWIvc2FmZW1hdGguaCB8IDE2
ICsrKysrKysrKysrKysrKysKPj4gwqAgMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKykK
Pj4KPj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oIGIvaW5jbHVkZS9ncnVi
L3NhZmVtYXRoLmgKPj4gaW5kZXggZmJkOWI1OTI1Li5iYWFlYTBlZjQgMTAwNjQ0Cj4+IC0tLSBh
L2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oCj4+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5o
Cj4+IEBAIC0zMiw2ICszMiwyMiBAQAo+PiDCoCAjZGVmaW5lIGdydWJfY2FzdChhLCByZXMpwqDC
oMKgIGdydWJfYWRkICgoYSksIDAsIChyZXMpKQo+PiArI2RlZmluZSBBTElHTl9VUF9PVkYodiwg
YWxpZ24sIHJlcynCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgXAo+PiArKHvCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgXAo+PiArwqAgYm9vbCBf
X2ZhaWxlZDvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBcCj4+ICvCoCB0
eXBlb2YodikgYTvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IFwKPiAKPiBJIHRoaW5rICJhIiBzaG91bGQgYmUgY2hhbmdlZCB0byBzb21lIHVuaXF1ZSBuYW1l
IGxpa2UgIl9fYSIsIGJlY2F1c2UgCj4gdmFyaWFibGUgc2hhZG93aW5nIG1pZ2h0IG9jY3VyOgo+
IAo+IGludCBhID0gMTAsIGIgPSA0Owo+IGlmICghQUxJR05fVVBfT1ZGKGEsIGIsICZhKSkgeyAv
LyAiYSIgaXMgc2hhZG93ZWQKPiAgwqAgcHJpbnRmKCJhPSVkXG4iLCBhKTsKPiB9Cj4gCj4gVGhl
IHVuaXF1ZW5lc3Mgb2YgdmFyaWFibGUgbmFtZSBjYW4gcmVkdWNlIHRoZSBwb3NzaWJpbGl0eSBv
ZiB2YXJpYWJsZSAKPiBzaGFkb3dpbmcsIGJ1dCBpdCB3aWxsIG5vdCBlbGltaW5hdGUgdGhlIHBp
dGZhbGwuCj4gaHR0cHM6Ly9nY2MuZ251Lm9yZy9vbmxpbmVkb2NzL2djYy9TdGF0ZW1lbnQtRXhw
cnMuaHRtbAo+IAo+IFRoZSB1bHRpbWF0ZSBzb2x1dGlvbiB3b3VsZCBiZSBhIG1hY3JvLWxpa2Ug
InN0YXRpYyBpbmxpbmUiIGZ1bmN0aW9uLCAKPiBidXQgSSdtIG5vdCBzdXJlIHdoZXRoZXIgYSBp
bmxpbmUgZnVuY3Rpb24gaXMgYXBwcm9wcmlhdGUgaW4gZ3J1YiBoZWFkZXJzLgo+IAoKT2gsIHNv
cnJ5LCBJJ20gd3JvbmcuIFRoaXMgbWFyY28gY2FuJ3QgYmUgYSBpbmxpbmUgZnVuY3Rpb24gYmVj
YXVzZSAKZnVuY3Rpb24gc2lnbmF0dXJlIHJlcXVpcmVzIHNwZWNpZmljIHR5cGVzIHRvIGJlIGdp
dmVuIHRvIGEgdmFyaWFibGUsIAp3aGljaCB3aWxsIGVsaW1pbmF0ZSB0aGUgZWZmb3J0cyBvZiBv
dmVyZmxvdyBtYWNyb3MuCgpCeSB0aGUgd2F5LCBJIHRoaW5rIGl0IHdvdWxkIGJlIGJldHRlciB0
byB3cml0ZSBhIGNvbW1lbnQgYWJvdXQgImFsaWduIApzaG91bGQgbm90IGVxdWFsIHRvIDAgYW5k
IGl0IG11c3QgYmUgYSBwb3dlciBvZiAyIgoKWmhhbmcgQm95YW5nCgo+PiArwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIFwKPj4gK8KgIF9fZmFp
bGVkID0gZ3J1Yl9zdWIgKCh0eXBlb2YodikpKGFsaWduKSwgMSwgJmEpO8KgwqDCoCBcCj4gCj4g
VGhlIGNhc3QgIih0eXBlb2YodikpIiBpcyB1bm5lY2Vzc2FyeSBhbmQgaXQgd2lsbCBzaWxlbnRs
eSBpZ25vcmUgCj4gb3ZlcmZsb3cvdW5kZXJmbG93Lgo+IAo+IFpoYW5nIEJveWFuZwo+IAo+PiAr
wqAgaWYgKF9fZmFpbGVkID09IGZhbHNlKcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBc
Cj4+ICvCoMKgwqAge8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBcCj4+ICvCoMKgwqAgX19mYWlsZWQgPSBncnViX2FkZCAodiwgYSwgcmVzKTvC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgIFwKPj4gK8KgwqDCoCBpZiAoX19mYWlsZWQgPT0gZmFsc2Up
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIFwKPj4gK8KgwqDCoMKgwqAge8KgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBcCj4+ICvCoMKg
wqDCoMKgwqDCoCAqKHJlcykgJj0gfmE7wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqAgXAo+PiArwqDCoMKgwqDCoCB9wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgIFwKPj4gK8KgwqDCoCB9wqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIFwKPj4gK19fZmFpbGVkO30pCj4+ICsK
Pj4gwqAgI2Vsc2UKPj4gwqAgI2Vycm9yIGdjYyA1LjEgb3IgbmV3ZXIgb3IgY2xhbmcgOC4wIG9y
IG5ld2VyIGlzIHJlcXVpcmVkCj4+IMKgICNlbmRpZgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
