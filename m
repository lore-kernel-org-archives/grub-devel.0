Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D6ABBC677C4
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 20:04:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP5D3-0005pH-KT; Tue, 10 Jun 2025 16:04:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uP5Cp-0005m0-8D
 for grub-devel@gnu.org; Tue, 10 Jun 2025 16:04:26 -0400
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uP5Cj-0007WA-3I
 for grub-devel@gnu.org; Tue, 10 Jun 2025 16:04:22 -0400
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3138b2f0249so2014349a91.2
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 13:04:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749585855; x=1750190655; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :cc:to:from:subject:user-agent:mime-version:date:message-id:from:to
 :cc:subject:date:message-id:reply-to;
 bh=4OAKXxwshIwG/J3OidRHIFxwzWF22t7LSiVyZ/EKZw8=;
 b=DST2OWzBzDcg49Uen6jArfT40V6C3WpzDCkwz5X8cJS1ppcf8J71cb8+9Adynp/Eo4
 SIEELuXrWKLCTcmSRCP3qLmLim3T3LM8BzgW3onsKg1huZ0ZnVhm+t1CMzg+0N1hudqH
 O16Tz04n+nOXNbtDDgiPKU3a6HaA2PaZd/buNKf7EqSiBeFUUeGN/dcs560N/9Y4ozc1
 fi3mZ+K2HwSw+hiC0VNlUeqFk/SK6NjvBkVYCgeiDouT//FevKoHcrlEJw3UDlWiH4+a
 yTEODUOVg9WHGKxQGrX5/Bc3byDd+ThihbV98r1CSkeB5hNYR8C2g7XIRsYv00VH/uRz
 /TXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749585855; x=1750190655;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :cc:to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4OAKXxwshIwG/J3OidRHIFxwzWF22t7LSiVyZ/EKZw8=;
 b=W3ipp/pEx4wSRqLKFk7v88jQquPOVRrGGIqwJs5JSIByGlI3uIvoIj9aYTqJZeQXM2
 V5DywcVdLYYYWAMi/cf+8cJM7nqpBgspUG4Clcp1XruQ04W+dXxs0WC0hldJg4K0acax
 oc/RsPdkMiYFaEMFoQKHlaVhcRhGUeWzSY4MPLVWToOamjckswV7cPWtgWXGtddE0R88
 YagAH1LKSgJCjmF8YCmbgjfuuLI2T7mFo4+Q0EHVf2ljj3gzC1r6O+1+QR33E8awbZQ/
 6WwvKY0RTDaEZL72zMQ4cvaFskM/mI0eFSr6bLWbVcniZoD/q0zV11XByC9WmHg2/gyI
 j/ZA==
X-Gm-Message-State: AOJu0Yx2MJJfyQP4XrRTOyElpeV8lXniT6KdrBxJx/atYCnjFUpLjULV
 fFfEKO//Wa0bdX/g867P/iPuXs4g9AwzvIWJvIAqlmEB/C/8nC36jiNL
X-Gm-Gg: ASbGncuZf6ef/jM4WLeI3+YgFtqtgTeFizVl4KeqJJ/CoMbgJJl3iLVrLqtNvcCZF+K
 evpoTALZxE9BPvuLcIpfYshC2x1Few1zqLGLX4q6zTKyo+/VKOBFAnWRzlM6eYuiO3bfNFJCCYG
 xFCZbG0N37wLpYA/bkJYASLOFJav+/BRZm6SzNzvvf/14N1L2CDEHxOXf80Hnjzt4OnJaog7UaI
 2PsRgXl7GtCoiBeNOT1NPu0v/isoCXETj+oZn6+OvfgVERMET1d1NmbxY6RKtDg2zL/vQzl9FQ4
 3vO7HZo8RL7e12LpdT4q9yii9IuP3T9IDXJlX53QHOa4D4hEEiBTXbzgjTtVKpd8ZH/aUXnKat2
 EuVC6x/ctJw==
X-Google-Smtp-Source: AGHT+IEkp8/AE7BFR1W9nWXGn6r4ZP+FLnmalbuya83HaxwncqwiEOF5ZbJGxYoOSwWVXhqXBR+0Ug==
X-Received: by 2002:a17:90b:3944:b0:311:b5ac:6f5d with SMTP id
 98e67ed59e1d1-313af204368mr1148539a91.29.1749585854776; 
 Tue, 10 Jun 2025 13:04:14 -0700 (PDT)
Received: from [192.168.1.5] ([223.185.132.204])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-31349fc3e72sm7711917a91.31.2025.06.10.13.04.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 10 Jun 2025 13:04:14 -0700 (PDT)
Message-ID: <d2b0b85f-8208-497c-98c4-5f6d7e10977d@gmail.com>
Date: Wed, 11 Jun 2025 01:34:10 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] cmdline: fix command line parsing in grub
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alexey.makhalov@broadcom.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
References: <20250519181955.94588-1-yesshedi@gmail.com>
 <20250519181955.94588-3-yesshedi@gmail.com>
 <aCyHlZJrEx7AmpEP@tomti.i.net-space.pl>
 <81a3f16e-1750-4443-ab21-f49429ff9864@gmail.com>
Content-Language: en-US
In-Reply-To: <81a3f16e-1750-4443-ab21-f49429ff9864@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=yesshedi@gmail.com; helo=mail-pj1-x102e.google.com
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

T24gMjMvMDUvMjUgMjI6MjIsIFNocmVlbmlkaGkgU2hlZGkgd3JvdGU6Cj4gT24gMjAvMDUvMjUg
MTk6MTUsIERhbmllbCBLaXBlciB3cm90ZToKPj4gT24gTW9uLCBNYXkgMTksIDIwMjUgYXQgMTE6
NDk6NTVQTSArMDUzMCwgU2hyZWVuaWRoaSBTaGVkaSB3cm90ZToKPj4+IEZyb206IFNocmVlbmlk
aGkgU2hlZGkgPHNocmVlbmlkaGkuc2hlZGlAYnJvYWRjb20uY29tPgo+Pj4KPj4+IFByZXZpb3Vz
bHksIHRoZSBjb21tYW5kIGxpbmUgY29uc3RydWN0aW9uIGZ1bmN0aW9uCj4+PiAoZ3J1Yl9jcmVh
dGVfbG9hZGVyX2NtZGxpbmUpIGVzY2FwZWQgc2luZ2xlIGFuZCBkb3VibGUgcXVvdGVzLCB3aGlj
aCBpcwo+Pj4gdW5uZWNlc3NhcnkgYW5kIHBvdGVudGlhbGx5IHByb2JsZW1hdGljIHNpbmNlIHRo
ZSBrZXJuZWwgY29tbWFuZCBsaW5lCj4+PiBoYW5kbGVyIGRvZXMgbm90IHN1cHBvcnQgZXNjYXBl
ZCBxdW90ZXMuIFRoaXMgcGF0Y2ggcmVtb3ZlcyB0aGUgZXNjYXBpbmcKPj4+IG9mIHRoZXNlIGNo
YXJhY3RlcnMsIGVuc3VyaW5nIHRoYXQgdGhlIGNvbnN0cnVjdGVkIGNvbW1hbmQgbGluZSBpcwo+
Pj4gcGFzc2VkIHRvIHRoZSBrZXJuZWwgYXMgaW50ZW5kZWQuCj4+Pgo+Pj4gRm9yIGV4YW1wbGU6
Cj4+Pgo+Pj4gSW4gL2Jvb3QvZ3J1Yi9ncnViLmNmZwo+Pj4gLi4uCj4+PiBzZXQgdXNlcl9jbWRs
aW5lPSJkeW5kYmc9JytwOyBmdW5jIHNtcF9jYWxsaW4gLXAnIgo+Pj4gLi4uCj4+PiBtZW51ZW50
cnkgIlBob3RvbiIgewo+Pj4gwqDCoCBsaW51eCAvYm9vdC8kcGhvdG9uX2xpbnV4IHJvb3Q9JHJv
b3RwYXJ0aXRpb24gJHBob3Rvbl9jbWRsaW5lIAo+Pj4gJHN5c3RlbWRfY21kbGluZSAkdXNlcl9j
bWRsaW5lCj4+PiDCoMKgIGlmIFsgLWYgL2Jvb3QvJHBob3Rvbl9pbml0cmQgXTsgdGhlbgo+Pj4g
wqDCoMKgwqAgaW5pdHJkIC9ib290LyRwaG90b25faW5pdHJkCj4+PiDCoMKgIGZpCj4+PiB9Cj4+
PiAuLi4KPj4+Cj4+PiBQb3N0IHJlYm9vdCwKPj4+Cj4+PiAkIGNhdCAvcHJvYy9jbWRsaW5lCj4+
PiAuLi4gZHluZGJnPVwnK3A7IGZ1bmMgc21wX2NhbGxpbiAtcFwnCj4+Cj4+IEFGSUFDVCBWbGFk
aW1pciBoYXMgbW9yZSBjb21wbGV0ZSBmaXggZm9yIHRoaXMgaXNzdWUuIEkgYXNrZWQgaGltIHRv
Cj4+IHBvc3QgaXQgb25jZSBhZ2Fpbi4uLgo+Pgo+PiBEYW5pZWwKPiAKPiBIaSBEYW5pZWwsCj4g
Cj4gQ2FuIHlvdSBwbGVhc2UgYWRkIFZsYWRpbWlyIHRvIHRoaXMgdGhyZWFkPyBUaGlzIGlzIGEg
cmVncmVzc2lvbiBhbmQgaWYgCj4gd2UgY2FuIGdldCBhIGJldHRlciBmaXgsIEkgY2FuIHRlc3Qg
aXQgYW5kIHByb3ZpZGUgYW4gdXBkYXRlLgo+IAoKSGkgRGFuaWVsIGFuZCBWbGFkaW1pciwKCkkg
dGVzdGVkIHRoZSBWbGFkaW1pcidzIHBhdGNoIHdoaWNoIGhlIGdhdmUgYXQKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDUvbXNnMDAxODIuaHRtbAoK
SSBtYW5hZ2VkIHRvIGdldCBpdCB3b3JraW5nIHdpdGggZmV3IHR3ZWFrcy4gSSBpbnRyb2R1Y2Vk
IGEgc3BlY2lhbCBhcmcgCidub2VzY2FwZScgdG8gc2V0IG5vZXNjYXBlIGFyZ3VtZW50IHRvIDEg
d2hpbGUgY2FsbGluZyAKJ2dydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lJyBmdW5jdGlvbi4gSW4g
dGhlIGdpdmVuIHBhdGNoIGl0IGlzIGhhcmQgCmNvZGVkIHRvIDAuIElzIHRoZXJlIGFueSBvdGhl
ciB3YXkgdG8gc2V0IGl0IHRvIDE/CgpJIGhhdmUgYSBxdWVzdGlvbiwgd2hhdCBpcyB0aGUgc2ln
bmlmaWNhbmNlIG9mIGVzY2FwaW5nIHRoZSBxdW90ZXMgd2hpbGUgCmNyZWF0aW5nIGtlcm5lbCBj
b21tYW5kIGxpbmUgYXJncyB3aGlsZSBMaW51eCBrZXJuZWwgZG9lc24ndCBzdXBwb3J0IAplc2Nh
cGUgc2VxdWVuY2VzIGluIGNvbW1hbmQgbGluZSBhcmdzPwoKLS0gClNoZWRpCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
