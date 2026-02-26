Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F129DFD8FC0
	for <grub-devel@archiver.kernel.org>; Thu, 26 Feb 2026 14:59:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvcpu-00075M-PY; Thu, 26 Feb 2026 09:59:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1vvWms-0001bJ-16
 for grub-devel@gnu.org; Thu, 26 Feb 2026 03:31:58 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1vvWmp-0003Wh-Tn
 for grub-devel@gnu.org; Thu, 26 Feb 2026 03:31:57 -0500
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id D10073FB62
 for <grub-devel@gnu.org>; Thu, 26 Feb 2026 08:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1772094712;
 bh=xkrdgXhOvIrZHaSb4uqsEe18ykHUKALj5ZEpFQvQ72U=;
 h=Message-ID:Date:MIME-Version:Subject:To:References:Cc:From:
 In-Reply-To:Content-Type;
 b=rRbRVgWtOxdVH7yxM/maI5zGrWiHth851VHiAjgCBceoU3oF1R/oaWdD9XVZDMq4f
 3AaFjHENeiPYIwG0UQVEMU7nHUlJ8BUMzreB081Lxr2mCGXbqxMHdEAVOigglKi8DC
 B4JvEiorNEHT6EyHk+hScgG6Nm6FDlVQMNVIQuQpZihKSwLYrSIZ7LHOs8sYjrTarw
 4rV1lvdn6/DGEMmkRB2qpFku/h8hNB4MyUvjjgSx2DNRN5rn/K80HLNrNBdfrZ7M5O
 lKqRW7pAU1sHFO2GrCAJagfbg6js42PksubcbEFiE6ZxDw0HGJXrWBihS/iFQkOzKr
 VYseCf0w2sUjGlVTf99eQLSejV7MB4QoM9WMJjpTZxhIp7iMzcyLNsyj+HOQDju3k7
 Jrlcoo6KDMdABusdUJs3aIAYq09tOB7Nf7pz+gYZnVUyRAKi3Athyo3/NMXGkbEka8
 9mFDmmz3oBberXL6wsTRpoNqNHiv9u5b6yKLrUZjsROH+JkjChl+wt9ktJZ3T7jt6j
 xE7KPVaGBx3duBJhBwNcbO0tM5fyXbFbGLaRF9xRuBGHWroRM4MAvw1+gw9QS6K4k2
 mopl7vull8gWs1vev3Dg8uScUb9ukpjqE3GAqkxq886ELg+bGGn0cqc3sz+AtXrzWb
 zuzGrlDopWhMvCfK0ZoK6UWk=
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4376ecafb7fso422571f8f.2
 for <grub-devel@gnu.org>; Thu, 26 Feb 2026 00:31:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772094712; x=1772699512;
 h=content-transfer-encoding:in-reply-to:from:cc:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xkrdgXhOvIrZHaSb4uqsEe18ykHUKALj5ZEpFQvQ72U=;
 b=WPAqhYvOO+vn9McC+gXLqsKADvKpNw1ilWPvTekAFWhqYXtrZCHui0vlvZxV2e+BeO
 OjqaO/x6xKEOi+X6t4Z10siaosKsajtLoApjkfMJdQ9Jg9ME3ch9IMr11S5c05HGEHWe
 gPJPgZjjycrk8YI7CnKTSIf42xTMW5O9mIu3lQDWcRyTNGH06W1HLSmmh+CbJ5b2xOpv
 IL/G26SUz9b8lmV7Xu7foUYSZGUUc8xlwu/eLbrmEKBRR8IBlhr7jdJgZ7rQqeLCWTyy
 Q+8kIeK5ZCmscdaFAaTilJVl+jGpqWcneafFcJ1H4hI4q2foYFfCxmJnaeDkcT9BsTye
 PR+A==
X-Gm-Message-State: AOJu0YyFQB1aPnM6boxxZcXARpCcsCjLbKS/BitrocIrXvk7d3mhwxWJ
 8zPeKHt3QCLR/PFx2THBL6hSkH7AQuzuZbfodkpdQ2LU6P9C6G0cyKNO0PMCPE1obdt3IBbiooj
 geDmytl70GrtNo4+f0ieznwEqNZezUgrQYZbEILwGGAHjz6SOabzkTAGO8tg4uA7TejHp
X-Gm-Gg: ATEYQzw8Ck0/2o/LYFRndnfT7SQpqHH3J2oEMYfAciC/lhCUDll1AwDG+LsvSg7tX5w
 pu4zzAhFOfw8Yiqt+CP6PEfuY3u/9MDy+A9Jk+72nsyR2MKSUa4MJx9GSg2fpFY+mlUSKeqFW+b
 ps8nnTwvK6ea8VTp3L4hpSBfzI1yXNXU8B/rXSA/kUlOfr70cED61tudCQo0dRX943kp3/C8a7P
 HgXc75Tc5cJkt6v1qRGnqVCsCVIOkgHmpPZBWDHQh/LeM9vApzVoxA1mo/Nt3zz8XZU39xWICvK
 jWUSNCkKYbANzIa8fveZDz/fcBYoW8WHKfBNbfRCTwiDICpp/HW06B0+dY/2go8dL/j/hC1MVx9
 1L26xBzMqdymX6anikoXSRkx6Qd6ep9k1HvB2zyHRbDu6PdDH7TXP6BJf6eBmAsLsAdJwKrWhd3
 L9BH8Hb0DTY8oI2BRr+hppOL5UvGuGwWbaYy25qpGcL9+A6yGew9g=
X-Received: by 2002:a05:6000:2f85:b0:437:6b62:4540 with SMTP id
 ffacd0b85a97d-43997ee34b9mr2569122f8f.19.1772094712399; 
 Thu, 26 Feb 2026 00:31:52 -0800 (PST)
X-Received: by 2002:a05:6000:2f85:b0:437:6b62:4540 with SMTP id
 ffacd0b85a97d-43997ee34b9mr2569063f8f.19.1772094711921; 
 Thu, 26 Feb 2026 00:31:51 -0800 (PST)
Received: from [192.168.103.130]
 (ip-005-147-080-091.um06.pools.vodafone-ip.de. [5.147.80.91])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-439927c3e01sm8528382f8f.11.2026.02.26.00.31.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 26 Feb 2026 00:31:51 -0800 (PST)
Message-ID: <50417496-9e2a-431d-a9a9-f1b65b4e97d8@canonical.com>
Date: Thu, 26 Feb 2026 09:31:50 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] loader/efi/fdt: Ensure FDT blob is 8-byte aligned
To: Mikle Lappo <miklelappo@gmail.com>
References: <20260225130657.397722-1-miklelappo@gmail.com>
 <CAEnBdDqaBMen8voCOcEKBiUtEV1KsKHVCiLUQ_rG6cUbaEtqcg@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAEnBdDqaBMen8voCOcEKBiUtEV1KsKHVCiLUQ_rG6cUbaEtqcg@mail.gmail.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.734,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.78, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 26 Feb 2026 09:59:21 -0500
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
From: Heinrich Schuchardt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, grub-devel@gnu.org,
 daniel.kiper@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMi8yNi8yNiAwOToxNCwgTWlrbGUgTGFwcG8gd3JvdGU6Cj4gQWRkIG1haW50YWluZXJzIGlu
dG8gQ0MKPiAKPiBPbiBXZWQsIEZlYiAyNSwgMjAyNiBhdCAyOjA34oCvUE0gPG1pa2xlbGFwcG9A
Z21haWwuY29tIAo+IDxtYWlsdG86bWlrbGVsYXBwb0BnbWFpbC5jb20+PiB3cm90ZToKPiAKPiAg
ICAgRnJvbTogTWlraGFpbCBMYXBwbyA8bWlrbGVsYXBwb0BnbWFpbC5jb20gPG1haWx0bzptaWts
ZWxhcHBvQGdtYWlsLmNvbT4+Cj4gCj4gICAgIGxpYmZkdCByZXF1aXJlcyB0aGUgRkRUIGJsb2Ig
dG8gYmUgOC1ieXRlIGFsaWduZWQuIFRoZSBhbGlnbm1lbnQgaXMKPiAgICAgdmFsaWRhdGVkIGlu
IGZkdF9jaGVja19oZWFkZXIoKSwgYW5kIG1pc2FsaWduZWQgYmxvYnMgbWF5IGJlIHJlamVjdGVk
Cj4gICAgIG9yIGNhdXNlIGZhaWx1cmVzIG9uIGFyY2hpdGVjdHVyZXMgdGhhdCBlbmZvcmNlIHN0
cmljdCBhbGlnbm1lbnQuCj4gCj4gICAgIEN1cnJlbnRseSB0aGUgYmxvYiBpcyBhbGxvY2F0ZWQg
d2l0aCBncnViX21hbGxvYygpLCB3aGljaCBkb2VzIG5vdAo+ICAgICBndWFyYW50ZWUgOC1ieXRl
IGFsaWdubWVudC4gUmVwbGFjZSBpdCB3aXRoIGdydWJfbWVtYWxpZ24oOCwgc2l6ZSkKPiAgICAg
dG8gZW5zdXJlIHRoZSByZXF1aXJlZCBhbGlnbm1lbnQuCj4gCj4gICAgIFNpZ25lZC1vZmYtYnk6
IE1pa2hhaWwgTGFwcG8gPG1pa2xlbGFwcG9AZ21haWwuY29tCj4gICAgIDxtYWlsdG86bWlrbGVs
YXBwb0BnbWFpbC5jb20+Pgo+ICAgICAtLS0KPiAgICAgIMKgZ3J1Yi1jb3JlL2xvYWRlci9lZmkv
ZmR0LmMgfCAzICsrLQo+ICAgICAgwqAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCj4gCj4gICAgIGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9m
ZHQuYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jCj4gICAgIGluZGV4IGU1MTBiMzQ5MS4u
ZjI1ZDM2MmQzIDEwMDY0NAo+ICAgICAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYwo+
ICAgICArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYwo+ICAgICBAQCAtMzgsNiArMzgs
NyBAQCBzdGF0aWMgdm9pZCAqZmR0Owo+ICAgICAgwqAjZGVmaW5lIEZEVF9BRERSX1NJWkVfRVhU
UkEgKCgyICogZ3J1Yl9mZHRfcHJvcF9lbnRyeV9zaXplCj4gICAgIChzaXplb2YoZ3J1Yl91aW50
MzJfdCkpKSArIFwKPiAgICAgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIHNpemVvZiAoRkRUX0FERFJfQ0VMTFNfU1RSSU5HKSArIFwKPiAgICAgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIHNpemVvZiAoRkRUX1NJWkVfQ0VM
TFNfU1RSSU5HKSkKPiAgICAgKyNkZWZpbmUgRkRUX0JMT0JfQUxJR05NRU5UIDgKPiAKPiAgICAg
IMKgc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19vcHRpb24gb3B0aW9uc19mZHRkdW1wW10g
PSB7Cj4gICAgICDCoCDCoHsicHJvcCIswqAgwqAgwqAncCcsIDAsIE5fKCJHZXQgcHJvcGVydHku
IiksIE5fKCJwcm9wIiksCj4gICAgIEFSR19UWVBFX1NUUklOR30sCj4gICAgIEBAIC0xNDUsNyAr
MTQ2LDcgQEAgZ3J1Yl9jbWRfZGV2aWNldHJlZSAoZ3J1Yl9jb21tYW5kX3QgY21kCj4gICAgIF9f
YXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgICAgIMKgIMKgIMKgZ290byBvdXQ7Cj4gCj4gICAg
ICDCoCDCoHNpemUgPSBncnViX2ZpbGVfc2l6ZSAoZHRiKTsKPiAgICAgLcKgIGJsb2IgPSBncnVi
X21hbGxvYyAoc2l6ZSk7Cj4gICAgICvCoCBibG9iID0gZ3J1Yl9tZW1hbGlnbiAoRkRUX0JMT0Jf
QUxJR05NRU5ULCBzaXplKTsKPiAgICAgIMKgIMKgaWYgKCFibG9iKQo+ICAgICAgwqAgwqAgwqBn
b3RvIG91dDsKPiAKPiAgICAgLS0gCj4gICAgIDIuNDQuMAo+IAoKSXNuJ3QgI2RlZmluZSBHUlVC
X01NX0FMSUdOX0xPRzIgc2V0dGluZyBhIG1pbmltdW0gYWxpZ25tZW50IG9mIDE2IGJ5dGVzIApv
biAzMi1iaXQgYW5kIDMyIGJ5dGVzIG9uIDY0LWJpdCBzeXN0ZW1zPwoKUGxlYXNlLCBoYXZlIGEg
bG9vayBhdCB0aGUgY29kZSBzdGFydGluZyBoZXJlOgoKZ3J1Yi1jb3JlL2tlcm4vbW0uYzo0Nzg6
ICBhbGlnbiA9IChhbGlnbiA+PiBHUlVCX01NX0FMSUdOX0xPRzIpOwoKQmVzdCByZWdhcmRzCgpI
ZWlucmljaAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
