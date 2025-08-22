Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7BF5FCA0EFA
	for <grub-devel@archiver.kernel.org>; Fri, 22 Aug 2025 01:33:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upGf1-0002L6-SW; Thu, 21 Aug 2025 21:33:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1upGf0-0002KN-6z
 for grub-devel@gnu.org; Thu, 21 Aug 2025 21:33:42 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1upGey-0006HV-Av
 for grub-devel@gnu.org; Thu, 21 Aug 2025 21:33:41 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3b9dc5c2f0eso848873f8f.1
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 18:33:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755826419; x=1756431219; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=4y/8TpUsB3oTRoQt1qhruKXzwYwkpkeawMVE0dfcK0M=;
 b=bUJaTWKSuJKJof92TsIC505U13MDMo2JMinmyxLaoFx4eljhpS/F6CdWMe7cQZdxvS
 vBefOy0fkQqrb7HNKCKZ6BmVQa6j/YguSEPVmuHXX7P4Ae6uYkdqcsV/9TURXQA5/OIm
 Xt1FTLW4YEwkmj7+vL6wgE4z43P3LhVaUptEfxXJJBB3Yeda5MDYx8fDa0lm9N9uON4M
 7M8TTnxfJRZ6csX4So3GgXEWbklestpPGw3JspqUVJIuDeVYTZ5NXRVMqIO7Y3mJ1EsN
 xIT9ZWjZgzXf14ufxj1ueRVgQs3uD+8jB8NPwvJ11e46aqoJAJVYvRlX+PdFMFlLHKvG
 P9Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755826419; x=1756431219;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4y/8TpUsB3oTRoQt1qhruKXzwYwkpkeawMVE0dfcK0M=;
 b=d6g33Izk7D1XReLeL4QzK+bTbdQPpLcug3PVQyEKup/0WB9qlNfjSmyHB5W95PKCxX
 nzjgvVN4azBa9c8Rgygih9JQDmFcHZruHrTuec35IHuptDIe9G3qzZZcbwZjfgsDkfk4
 6Uwr0KHnf0zT+fMRWL16LmP4By/dvOpT/a+9sa1z7PBwlcutVZ/Vja9tih2nmgPreX8F
 50SAkEoveGW90k/QiTqZ+i5RYVXy2U0AKGw9k6Mq/ysK6UVxHZ87z3UmI/ow/Yj3a6xo
 dqhP8qICf7FI8QAQ03at1w9SIDYQI1O4Hbn781NOirYS7eKkKGbPOG8Ce3FUyxtajUdh
 3Omg==
X-Gm-Message-State: AOJu0YxcJCTWcBwWX1CzXmGFkPSRFEZz4kjpPo7KPSUqMBB9JmfKifcy
 pvxGCsxWPOh+M+QgD4FhHHYJeJzH6sYkpdzRf8MabLqjk0yF4fmDl/X4D6cJRW1tj0k=
X-Gm-Gg: ASbGncuEx14SQxvKaRdlhgHRablurEQS9zHBKsThasoCmSiQaibzKqIP64FRbmKHAH5
 6XcTr8UOUQ/x+EkHHsRl2Rxg3wW9XFJDsOGdqcXOE990USdqG+oGgBcd5NPhy89P294ncJ1kEva
 uUSHAaUcRaipIUoxtXscewc3bs/jVlSRoeEF+vKxKT3GvFnskM3OSH5pRxNyQdZyyRG5RW6L9/C
 m8Q6mJtrqVbrTYGyDrd5frbgRapjsxYu430hSrupdZZfW63u2CqWouHz14DbLUjef3T6u3c8yHO
 eY5El/P8jY/UVSasUzZQVVxm0IagTwTLgJvkGNj9Msv8E4yPx+y/QBAFuPbCuJDfkQPhDAzPXQu
 la59DWEJ483iCrzHtggylXfNVHNw95BR8UUh1/eXPAoWbPCR+ejwyR1zGBWGrKvYS
X-Google-Smtp-Source: AGHT+IE5XDzj3tDo0LRcJRy/J2UfSTgeHcw/eA4I4wFUjBA+ljkty6kr3IV+CHjdQgVbv7iaSRP2KA==
X-Received: by 2002:a5d:64e1:0:b0:3c4:497f:ecd0 with SMTP id
 ffacd0b85a97d-3c5dc736499mr564578f8f.31.1755826418592; 
 Thu, 21 Aug 2025 18:33:38 -0700 (PDT)
Received: from GaryLaptop (111-240-144-117.dynamic-ip.hinet.net.
 [111.240.144.117]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-245f1954456sm59765905ad.121.2025.08.21.18.33.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Aug 2025 18:33:38 -0700 (PDT)
Date: Fri, 22 Aug 2025 09:33:34 +0800
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2 7/9] disk/luks2: Add Argon2 support
Message-ID: <nok4drxp5yc7mcxauqqqegpfueawaesmmjfc6gcv2fd6dghxx4@ltlgeo5gxscu>
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-8-glin@suse.com>
 <CAEaD8JOEai5Xg2yTieb3SLQZjgJnA4Zxb12tozaj41Jjai_htg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JOEai5Xg2yTieb3SLQZjgJnA4Zxb12tozaj41Jjai_htg@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=glin@suse.com; helo=mail-wr1-x434.google.com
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
 Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMjEsIDIwMjUgYXQgMTE6Mzc6MTNQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gU21hbGwgY29tbWVudCwgb3RoZXJ3aXNlIGxvb2tzIGdv
b2QKPiAKPiBMZSBtZXIuIDYgYW/Du3QgMjAyNSwgMTA6MTYsIEdhcnkgTGluIDxnbGluQHN1c2Uu
Y29tPiBhIMOpY3JpdCA6Cj4gCj4gPiBMZXZlcmFnZSB0aGUgbmV3IGdydWJfY3J5cHRvX2FyZ29u
MigpIGZ1bmN0aW9uIHRvIGFkZCBzdXBwb3J0IGZvciB0aGUKPiA+IEFyZ29uMmkgYW5kIEFyZ29u
MmlkIEtERnMgaW4gTFVLUzIKPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBz
dXNlLmNvbT4KPiA+IFRlc3RlZC1CeTogV2FsZGVtYXIgQnJvZGtvcmIgPHdieEBvcGVuYWRrLm9y
Zz4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9kaXNrL2x1a3MyLmMgfCAzOCArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKy0tLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAzNSBpbnNlcnRp
b25zKCspLCAzIGRlbGV0aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlz
ay9sdWtzMi5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYwo+ID4gaW5kZXggYjE3Y2QyMTE1Li4x
ZmE2OGMzYTMgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvZGlzay9sdWtzMi5jCj4gPiArKysg
Yi9ncnViLWNvcmUvZGlzay9sdWtzMi5jCj4gPiBAQCAtMzksNiArMzksNyBAQCBHUlVCX01PRF9M
SUNFTlNFICgiR1BMdjMrIik7Cj4gPiAgZW51bSBncnViX2x1a3MyX2tkZl90eXBlCj4gPiAgewo+
ID4gICAgTFVLUzJfS0RGX1RZUEVfQVJHT04ySSwKPiA+ICsgIExVS1MyX0tERl9UWVBFX0FSR09O
MklELAo+ID4gICAgTFVLUzJfS0RGX1RZUEVfUEJLREYyCj4gPiAgfTsKPiA+ICB0eXBlZGVmIGVu
dW0gZ3J1Yl9sdWtzMl9rZGZfdHlwZSBncnViX2x1a3MyX2tkZl90eXBlX3Q7Cj4gPiBAQCAtMTU5
LDcgKzE2MCw3IEBAIGx1a3MyX3BhcnNlX2tleXNsb3QgKGdydWJfbHVrczJfa2V5c2xvdF90ICpv
dXQsIGNvbnN0Cj4gPiBncnViX2pzb25fdCAqa2V5c2xvdCkKPiA+ICAgICAgICBncnViX2pzb25f
Z2V0c3RyaW5nICgmdHlwZSwgJmtkZiwgInR5cGUiKSB8fAo+ID4gICAgICAgIGdydWJfanNvbl9n
ZXRzdHJpbmcgKCZvdXQtPmtkZi5zYWx0LCAma2RmLCAic2FsdCIpKQo+ID4gICAgICByZXR1cm4g
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiTWlzc2luZyBvciBpbnZhbGlkIEtE
RiIpOwo+ID4gLSAgZWxzZSBpZiAoIWdydWJfc3RyY21wICh0eXBlLCAiYXJnb24yaSIpIHx8ICFn
cnViX3N0cmNtcCAodHlwZSwKPiA+ICJhcmdvbjJpZCIpKQo+ID4gKyAgZWxzZSBpZiAoIWdydWJf
c3RyY21wICh0eXBlLCAiYXJnb24yaSIpKQo+ID4gICAgICB7Cj4gPiAgICAgICAgb3V0LT5rZGYu
dHlwZSA9IExVS1MyX0tERl9UWVBFX0FSR09OMkk7Cj4gPiAgICAgICAgaWYgKGdydWJfanNvbl9n
ZXRpbnQ2NCAoJm91dC0+a2RmLnUuYXJnb24yaS50aW1lLCAma2RmLCAidGltZSIpIHx8Cj4gPiBA
QCAtMTY3LDYgKzE2OCwxNCBAQCBsdWtzMl9wYXJzZV9rZXlzbG90IChncnViX2x1a3MyX2tleXNs
b3RfdCAqb3V0LCBjb25zdAo+ID4gZ3J1Yl9qc29uX3QgKmtleXNsb3QpCj4gPiAgICAgICAgICAg
Z3J1Yl9qc29uX2dldGludDY0ICgmb3V0LT5rZGYudS5hcmdvbjJpLmNwdXMsICZrZGYsICJjcHVz
IikpCj4gPiAgICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQs
ICJNaXNzaW5nIEFyZ29uMmkKPiA+IHBhcmFtZXRlcnMiKTsKPiA+ICAgICAgfQo+ID4gKyAgZWxz
ZSBpZiAoIWdydWJfc3RyY21wICh0eXBlLCAiYXJnb24yaWQiKSkKPiA+ICsgICAgewo+ID4gKyAg
ICAgIG91dC0+a2RmLnR5cGUgPSBMVUtTMl9LREZfVFlQRV9BUkdPTjJJRDsKPiA+ICsgICAgICBp
ZiAoZ3J1Yl9qc29uX2dldGludDY0ICgmb3V0LT5rZGYudS5hcmdvbjJpLnRpbWUsICZrZGYsICJ0
aW1lIikgfHwKPiA+ICsgICAgICAgICBncnViX2pzb25fZ2V0aW50NjQgKCZvdXQtPmtkZi51LmFy
Z29uMmkubWVtb3J5LCAma2RmLCAibWVtb3J5IikKPiA+IHx8Cj4gPiArICAgICAgICAgZ3J1Yl9q
c29uX2dldGludDY0ICgmb3V0LT5rZGYudS5hcmdvbjJpLmNwdXMsICZrZGYsICJjcHVzIikpCj4g
PiArICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJNaXNz
aW5nIEFyZ29uMmlkCj4gPiBwYXJhbWV0ZXJzIik7Cj4gPgo+IAo+IEkga25vdyB0aGF0IHlvdSBj
b3BpZWQgZnJvbSBhYm92ZSBidXQgZXJyb3IgbWVzc2FnZXMgc2hvdWxkIHN0YXJ0IHdpdGgKPiBs
b3dlcmNhc2UuCj4gCldpbGwgZml4IGl0IGluIHYzLgoKVGhhbmtzLAoKR2FyeSBMaW4KCj4gKyAg
ICB9Cj4gPiAgICBlbHNlIGlmICghZ3J1Yl9zdHJjbXAgKHR5cGUsICJwYmtkZjIiKSkKPiA+ICAg
ICAgewo+ID4gICAgICAgIG91dC0+a2RmLnR5cGUgPSBMVUtTMl9LREZfVFlQRV9QQktERjI7Cj4g
PiBAQCAtNDQ0LDYgKzQ1Myw4IEBAIGx1a3MyX2RlY3J5cHRfa2V5IChncnViX3VpbnQ4X3QgKm91
dF9rZXksCj4gPiAgICBncnViX3VpbnQ4X3Qgc2FsdFtHUlVCX0NSWVBUT0RJU0tfTUFYX0tFWUxF
Tl07Cj4gPiAgICBncnViX3VpbnQ4X3QgKnNwbGl0X2tleSA9IE5VTEw7Cj4gPiAgICBpZHhfdCBz
YWx0bGVuID0gc2l6ZW9mIChzYWx0KTsKPiA+ICsgIGludCBzdWJhbGdvOwo+ID4gKyAgdW5zaWdu
ZWQgbG9uZyBwYXJhbVs0XTsKPiA+ICAgIGNoYXIgY2lwaGVyWzMyXSwgKnA7Cj4gPiAgICBjb25z
dCBnY3J5X21kX3NwZWNfdCAqaGFzaDsKPiA+ICAgIGdjcnlfZXJyX2NvZGVfdCBnY3J5X3JldDsK
PiA+IEBAIC00NjAsOCArNDcxLDI5IEBAIGx1a3MyX2RlY3J5cHRfa2V5IChncnViX3VpbnQ4X3Qg
Km91dF9rZXksCj4gPiAgICBzd2l0Y2ggKGstPmtkZi50eXBlKQo+ID4gICAgICB7Cj4gPiAgICAg
ICAgY2FzZSBMVUtTMl9LREZfVFlQRV9BUkdPTjJJOgo+ID4gLSAgICAgICByZXQgPSBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJBcmdvbjIgbm90IHN1cHBvcnRlZCIpOwo+ID4g
LSAgICAgICBnb3RvIGVycjsKPiA+ICsgICAgICBjYXNlIExVS1MyX0tERl9UWVBFX0FSR09OMklE
Ogo+ID4gKyAgICAgICBpZiAoay0+a2RmLnR5cGUgPT0gTFVLUzJfS0RGX1RZUEVfQVJHT04ySSkK
PiA+ICsgICAgICAgICBzdWJhbGdvID0gR1JVQl9HQ1JZX0tERl9BUkdPTjJJOwo+ID4gKyAgICAg
ICBlbHNlCj4gPiArICAgICAgICAgc3ViYWxnbyA9IEdSVUJfR0NSWV9LREZfQVJHT04ySUQ7Cj4g
PiArCj4gPiArICAgICAgIHBhcmFtWzBdID0gay0+YXJlYS5rZXlfc2l6ZTsKPiA+ICsgICAgICAg
cGFyYW1bMV0gPSBrLT5rZGYudS5hcmdvbjJpLnRpbWU7Cj4gPiArICAgICAgIHBhcmFtWzJdID0g
ay0+a2RmLnUuYXJnb24yaS5tZW1vcnk7Cj4gPiArICAgICAgIHBhcmFtWzNdID0gay0+a2RmLnUu
YXJnb24yaS5jcHVzOwo+ID4gKwo+ID4gKyAgICAgICBnY3J5X3JldCA9IGdydWJfY3J5cHRvX2Fy
Z29uMiAoc3ViYWxnbywgcGFyYW0sIDQsCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBwYXNzcGhyYXNlLCBwYXNzcGhyYXNlbGVuLAo+ID4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgc2FsdCwgc2FsdGxlbiwKPiA+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIE5VTEwsIDAsIE5VTEwsIDAsCj4gPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBrLT5hcmVhLmtleV9zaXplLCBhcmVhX2tleSk7
Cj4gPiArICAgICAgIGlmIChnY3J5X3JldCkKPiA+ICsgICAgICAgICB7Cj4gPiArICAgICAgICAg
ICByZXQgPSBncnViX2NyeXB0b19nY3J5X2Vycm9yIChnY3J5X3JldCk7Cj4gPiArICAgICAgICAg
ICBnb3RvIGVycjsKPiA+ICsgICAgICAgICB9Cj4gPiArCj4gPiArICAgICAgIGJyZWFrOwo+ID4g
ICAgICAgIGNhc2UgTFVLUzJfS0RGX1RZUEVfUEJLREYyOgo+ID4gICAgICAgICBoYXNoID0gZ3J1
Yl9jcnlwdG9fbG9va3VwX21kX2J5X25hbWUgKGstPmtkZi51LnBia2RmMi5oYXNoKTsKPiA+ICAg
ICAgICAgaWYgKCFoYXNoKQo+ID4gLS0KPiA+IDIuNDMuMAo+ID4KPiA+CgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
