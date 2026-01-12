Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27572C9EC93
	for <grub-devel@archiver.kernel.org>; Mon, 12 Jan 2026 14:22:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfIo7-0005kg-GZ; Mon, 12 Jan 2026 09:22:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vfIo5-0005k8-5z
 for grub-devel@gnu.org; Mon, 12 Jan 2026 09:22:09 -0500
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vfIo2-0005OU-St
 for grub-devel@gnu.org; Mon, 12 Jan 2026 09:22:08 -0500
Received: by mail-qk1-x736.google.com with SMTP id
 af79cd13be357-8b31a665ba5so790879285a.2
 for <grub-devel@gnu.org>; Mon, 12 Jan 2026 06:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1768227724; x=1768832524; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=OCHscyttvVlGqrrH6LZ8R2dl9YjxO1RtpjL/F4GvsRU=;
 b=CCglnN0Lq+z3lcxwBrLyQ4IJtocroxqOjmOqBTTsoDR4gM6GSzFw+WR+UyZOYEhpoB
 AR9HSE4c2iu8NpMbXv/H5GAjt49qJloqwNEwx1bnMRPTfVeyhH4PdhRVkFTVaJ2SB9xU
 wuo6YVmjvYiR57tajqqGitqRqrIdqj45r2PaW8UpM0mZTCCyXw3sT1cEtxIl5AY6DrVj
 POkIefInwqPYyiZKPB9HYxa6+cj09PgeoNF8HerotVPVypWJ6nAA6wBU0o6ZX5lcHO5d
 GUtKIU9M8XE+EerpXYLck93ukjkSMngNFRvG9dul4wQPYNLM2446cnL/GzhWBvvkShTz
 3uQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768227724; x=1768832524;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=OCHscyttvVlGqrrH6LZ8R2dl9YjxO1RtpjL/F4GvsRU=;
 b=sA6M4ZWyvLx0KJeTC5jrvpNqRaWvYnmkemKEHRjLNa3gkfHw4W4XieKJ3os7V4f9rP
 eeP8BzYCdm86x8Kh32ArjeIOxopZT6h5fW9xzDz4jlvUxQrCqbs+hznxKInmEGj3ABsu
 417wDeJ22IvYumNmmt3l13LYa+D6uyuuxdaJyeF+sRvF0dUDVeV+m4qafNaVzMT6jmEe
 qqRMzwHv6XQFuRK0VG/qoNcfPbrEBpX2NwawowR+IlgT4riHXTV2Jd80Qxh2iSG7I6NH
 Bdwc4MCAqYCsfVTStuDf2hn6zl11AiFzgIAQhJyXEduvbT8/r8uEpVDA/lvKuNsp0ZrN
 0Eqg==
X-Gm-Message-State: AOJu0YzgtXQQGSdMmiYzrZevh9RP639+OsfipPLGTbSERQ0NNBOsgPtF
 McFcoy/bS7ssHSgTsGxHG03d/uhHI/QpS5NI+X1F/WDQnFBu+AEloihc+aAwcA==
X-Gm-Gg: AY/fxX4CLNTgFQKMoMovNv1iee5vyxzb69bXmhn44blcyXQYPSTT+QeWz0AywOYzuJi
 nj48NaugAkeAD8cJs8xK664k6c9qHcCUHPNzrw8ahAV10+ppN97G6C519SDeXVhpvJctZl/2wl4
 EIuA8vPvoDPzmQq7iKsNveOfkG0daU1Avn06/YqVltolc8cnATTU/2u+nxycaFW0HOCrJMGHQwy
 5UHHAek+rWdK0oxQKM7bMYEsSWADB+oXemH6XV7ljSKx9Xz8D64dfflibE3ow3m9E4l19W6uj7T
 arolLvVfkWsm2cKpxbJXiS+DzXxTyl89fj4fvqxM21DOUY7cAdOfebTx1PtVQ+1zswbnuY/Fzd7
 VVzxFt3FvmFZpa4ORGKJftJVWsG7dgxFoEuN2FiOwcXHeq3XYaZxlUqwpW+inWxFa1xZ1Ei37md
 553COQxGPHxggPYzlRYQOF8kSV7C1fM+Jn2lwbvoqmOB/UfIy96y3VZb4=
X-Google-Smtp-Source: AGHT+IHNhIxzOV/quE4ZfTF7fv1dc7zeh9AQn/M8O/U3CGqY/a/HpeXq0474x1ymrQPHt27kHHs4KQ==
X-Received: by 2002:a05:620a:4510:b0:8c3:6f20:2ed3 with SMTP id
 af79cd13be357-8c389368934mr2487483485a.1.1768227723724; 
 Mon, 12 Jan 2026 06:22:03 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:77c6:7a9a:2b05:79ef?
 ([2602:47:d950:ab00:77c6:7a9a:2b05:79ef])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8c37f4b9373sm1487663285a.15.2026.01.12.06.22.03
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 12 Jan 2026 06:22:03 -0800 (PST)
Message-ID: <d39848f4-705e-447f-a72b-d8205e91c70d@gmail.com>
Date: Mon, 12 Jan 2026 09:22:02 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] ieee1275 : Add a check for invalid partition number
To: grub-devel@gnu.org
References: <20260112132900.23648-1-avnish@linux.ibm.com>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20260112132900.23648-1-avnish@linux.ibm.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::736;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x736.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

CgpPbiAxLzEyLzI2IDA4OjI5LCBBdm5pc2ggQ2hvdWhhbiB3cm90ZToKPiBBZGRpbmcgYSBjaGVj
ayBmb3IgaW52YWxpZCBwYXJ0aXRpb24gbnVtYmVyLiBncnViX3N0cnRvdWwoKSBjYW4gZmFpbAo+
IGluIHNldmVyYWwgc2NlbmFyaW9zIGxpa2UgaW52YWxpZCBpbnB1dCwgb3ZlcmZsb3csIGV0YyB3
aWxsIHJlc3VsdCBpbgo+IGFuIGludmFsaWQgcGFydGl0aW9uIG51bWJlciB3aGljaCBjb3VsZCBs
ZWFkIHRvIGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBBdm5pc2gg
Q2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9vcGVuZncuYyB8IDE3ICsrKysrKysrKysrKysrKy0tCj4gICAxIGZpbGUgY2hhbmdl
ZCwgMTUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9v
cGVuZncuYwo+IGluZGV4IDNiNDkyZGQuLmY4YWU1MTUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9v
cGVuZncuYwo+IEBAIC01MTIsNyArNTEyLDIwIEBAIGdydWJfaWVlZTEyNzVfZW5jb2RlX2Rldm5h
bWUgKGNvbnN0IGNoYXIgKnBhdGgpCj4gICAgICAgfQo+ICAgICBpZiAocGFydGl0aW9uICYmIHBh
cnRpdGlvblswXSkKPiAgICAgICB7Cj4gLSAgICAgIHVuc2lnbmVkIGludCBwYXJ0bm8gPSBncnVi
X3N0cnRvdWwgKHBhcnRpdGlvbiwgMCwgMCk7Cj4gKyAgICAgIGNoYXIgKmVuZHB0cjsKPiArCj4g
KyAgICAgIHVuc2lnbmVkIGxvbmcgcGFydG5vID0gZ3J1Yl9zdHJ0b3VsIChwYXJ0aXRpb24sICZl
bmRwdHIsIDApOwoKSSByZWNvbW1lbmQgc2V0dGluZyB0aGUgYmFzZSBpbnN0ZWFkIG9mIGxldHRp
bmcgaXQgYmUgMC4gQW4gaW5wdXQgc3RyaW5nIApvZiAiWyIgd291bGQgYmUgYWNjZXB0ZWQgYXMg
dGhlIG51bWJlciA0My4KCj4gKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwoKSSBi
ZWxpZXZlIGdydWJfZXJybm8gc2hvdWxkIGJlIHNldCBiZWZvcmUgdGhlIGNhbGwgdG8gc3RydG91
bCgpIGluc3RlYWQgCm9mIGFmdGVyIGl0LiBTZXR0aW5nIGdydWJfZXJybm8gYmVmb3JlIHdvdWxk
IGFsbG93IHlvdSB0byB1c2UgaXQgYXMgcGFydCAKb2YgeW91ciBlcnJvciBjaGVja2luZyBiZWxv
dy4KClJlZ2FyZHMsCk5pY2hvbGFzIFZpbnNvbgoKPiArCj4gKyAgICAgIGlmICgqZW5kcHRyICE9
ICdcMCcgfHwgcGFydG5vID4gNjU1MzUgfHwKPiArICAgICAgICAgIChwYXJ0bm8gPT0gMCAmJiAh
IGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfMF9CQVNFRF9QQVJU
SVRJT05TKSkpCj4gKyAgICAgICAgewo+ICsgICAgICAgICAgZ3J1Yl9mcmVlIChwYXJ0aXRpb24p
Owo+ICsgICAgICAgICAgZ3J1Yl9mcmVlIChkZXZpY2UpOwo+ICsgICAgICAgICAgZ3J1Yl9mcmVl
IChlbmNvZGluZyk7Cj4gKyAgICAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1F
TlQsIE5fKCJpbnZhbGlkIHBhcnRpdGlvbiBudW1iZXIiKSk7Cj4gKyAgICAgICAgICByZXR1cm4g
TlVMTDsKPiArICAgICAgICB9Cj4gICAKPiAgICAgICAgICpvcHRyKysgPSAnLCc7Cj4gICAKPiBA
QCAtNTIwLDcgKzUzMyw3IEBAIGdydWJfaWVlZTEyNzVfZW5jb2RlX2Rldm5hbWUgKGNvbnN0IGNo
YXIgKnBhdGgpCj4gICAJLyogR1JVQiBwYXJ0aXRpb24gMSBpcyBPRiBwYXJ0aXRpb24gMC4gICov
Cj4gICAJcGFydG5vKys7Cj4gICAKPiAtICAgICAgZ3J1Yl9zbnByaW50ZiAob3B0ciwgc2l6ZW9m
ICgiWFhYWFhYWFhYWFhYIiksICIlZCIsIHBhcnRubyk7Cj4gKyAgICAgIGdydWJfc25wcmludGYg
KG9wdHIsIHNpemVvZiAoIlhYWFhYWFhYWFhYWCIpLCAiJWx1IiwgcGFydG5vKTsKPiAgICAgICB9
Cj4gICAgIGVsc2UKPiAgICAgICAqb3B0ciA9ICdcMCc7CgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
