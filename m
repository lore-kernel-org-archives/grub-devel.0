Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F83CCD8CAC
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 18:24:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqHOt-0004p1-79; Tue, 10 Oct 2023 14:24:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqHOr-0004oa-3m
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:24:09 -0400
Received: from mail-ua1-x934.google.com ([2607:f8b0:4864:20::934])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqHOi-00019K-2A
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:24:07 -0400
Received: by mail-ua1-x934.google.com with SMTP id
 a1e0cc1a2514c-7afc13d58c6so2530454241.1
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 11:23:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696962234;
 x=1697567034; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=1ulmSeEkQGdqPCoJqCY0FSk1BN7QbR+R+/+oo8XM24I=;
 b=hZbH8Q51jnJORufSe9ryO5LftjteDWQm587wRm8k44qKZ2QtiUD413bRc45dQ12k2S
 wSOFlhgoydcCDyw4TC3ayUyz0QYHCQmgNtJbCGG15tnIIzFH9xfYEa9YdyOm3f7S/hXT
 vTtbFgmYmKODBOA4cgZOwiXLEWfk3dtHzJHRrPIbE9iUlOZfvsEK50lhiahb6cFCKbdB
 Zg8SXR/smI1cfm0dXass0nYzH/IWIeW6tHijd2eKyWgCt1cvQDRHOFKXkX7l5ZezMTQm
 c3GGcyuZOdP5amAWM9lRP3qVsKgBP83o2Swd6XKwgfpjFFFqy3f/m3a6JwOoOP3UQu8J
 4jiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696962234; x=1697567034;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1ulmSeEkQGdqPCoJqCY0FSk1BN7QbR+R+/+oo8XM24I=;
 b=ZnXClHfpGC+vecuxD3Yo2rnXqF8WBpPAOXsiYPES9micL6cICegKDVq8gs8tt2kN+j
 A012YSS9Zfo7KK840gHKPl2vKtYWLskmJNbVCwE55c+6d2kzMXovzxwvKkDeF5WExdYw
 2M80bxWVYV5bUrpWDKSctjM/q9n2Fiaff1tLhhwNhzib4KS/lhy4gZGPYOU8qXzZNQ7u
 RHoRmUAwJyZnCYVreIzKI7BwC6MGeXYJJ7e3yiT0K1+F9Wy6Dedg9omBoHS5Z4FBA1Gv
 qnj90GsBA7PyGSfwbnIP59UWcWQnlkF7driJolS2hHOjNmn4rtFiljrqsyA+Yk1IVtXs
 x86w==
X-Gm-Message-State: AOJu0YxyRdMf3crJQR1lLDSAA0EY5X+UsQi83vlBUAlEAIOE2QNhJB+a
 XZVZV+26q8wQHTGdhcrnJtkqRZ9G3wzAAT5IwTs=
X-Google-Smtp-Source: AGHT+IGYJZ9z3wbqwuEkvamU+Ul06eQTmVYK4L5/WhU5YUxn8VxEiJvUJm/61AVSe8ifcGoCmkZ0yA==
X-Received: by 2002:a05:6102:148b:b0:457:60df:a30a with SMTP id
 d11-20020a056102148b00b0045760dfa30amr10065308vsv.30.1696962234190; 
 Tue, 10 Oct 2023 11:23:54 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 u9-20020ab05549000000b007b0fe35afb3sm2340470uaa.35.2023.10.10.11.23.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Oct 2023 11:23:53 -0700 (PDT)
Date: Tue, 10 Oct 2023 13:23:46 -0500
From: Glenn Washburn <development@efficientek.com>
To: Jason Andryuk <jandryuk@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] gzio: Avoid spurious failures
Message-ID: <20231010132346.192392f9@crass-HP-ZBook-15-G2>
In-Reply-To: <20231010162424.35854-1-jandryuk@gmail.com>
References: <20231010162424.35854-1-jandryuk@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::934;
 envelope-from=development@efficientek.com; helo=mail-ua1-x934.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gVHVlLCAxMCBPY3QgMjAyMyAxMjoyNDoyNCAtMDQwMApKYXNvbiBBbmRyeXVrIDxqYW5kcnl1
a0BnbWFpbC5jb20+IHdyb3RlOgoKPiBncnViX2d6aW9fcmVhZF9yZWFsKCkgdXNlcyBncnViX2Vy
cm5vIHRvIGlkZW50aWZ5IGRlY29tcHJlc3Npb24gZmFpbHVyZXMKPiB3aGVuIHRoZSBmdW5jdGlv
biBjb21wbGV0ZXMuICBJdHMgY2FsbGVlcyBpbiBnemlvLmMgYXJlIHZvaWQtcmV0dXJuaW5nCj4g
ZnVuY3Rpb25zIHRoYXQgc2V0IGdydWJfZXJybm8gb24gdGhlaXIgZXhpdCBwYXRocy4KPiAKPiBB
IEZlZG9yYSAzOCBtYWNoaW5lIHdhcyBvYnNlcnZlZCB0byBmYWlsIGBtdWx0aWJvb3QyIC94ZW4u
Z3pgIHdpdGgKPiAicHJlbWF0dXJlIGVuZCBvZiBmaWxlIi4gIHhlbi5neiB3YXMgd2VsbCBmb3Jt
ZWQgYW5kIGNvdWxkIGJlCj4gc3VjY2Vzc2Z1bGx5IGd1bnppcC1lZCBpbiBMaW51eC4KPiAKPiBU
aGUgVFBNIGlzIGZsYWt5IGFuZCBwcm9kdWNlcyBlcnJvcnMgd2hlbiB0aGUgdmVyaWZpZXIgdHJp
ZXMgdG8gZXh0ZW5kCj4gUENScyB3aXRoIG1lYXN1cmVtZW50cy4gIExvZ3Mgc2hvdyAiVW5rb3du
IFRQTSBlcnJvciIgYW5kIGdydWJfZXJybm8gaXMKPiBzZXQgdG8gR1JVQl9FUlJfVU5LTk9XTl9E
RVZJQ0UuICBUaGlzIHByZS1leGlzdGluZyBncnViX2Vycm5vIGNhdXNlcyBhbgo+IG90aGVyd2lz
ZSBzdWNjZXNzZnVsIGdydWJfZ3ppb19yZWFkX3JlYWwoKSBjYWxsIHRvIHJldHVybiBlcnJvci4K
PiAKPiBDbGVhciBncnViX2Vycm5vIGF0IHRoZSBzdGFydCBvZiB0aGUgZnVuY3Rpb24gdG8gYXZv
aWQgc3VjaCBlcnJvcnMuCgpUaGlzIHNlZW1zIHRvIGJlIGEgc29tZXdoYXQgY29tbW9uIHRoZW1l
LiBUaGlzIGlzIHNpbWlsYXIgdG8gdGhlIGlzc3VlCnRoYXQgSSBoYXZlIHNlZW4gaW4gZ3J1Yl9k
aXNrX3JlYWQoKSAoc2VlIHRoZSBmaXJzdCBwYXRjaCBpbiB0aGUgIk1vcmUKbHMgaW1wcm92ZW1l
bnRzIiBzZXJpZXMpLiBJIHRoaW5rIEdSVUIgc2hvdWxkIGhhdmUgYW4gZXhwbGljaXQgcG9saWN5
CmFib3V0IGdydWJfZXJybm8gdXNhZ2UuIFZsYWRpbWlyIGhhcyBzdGF0ZWQgIldlIGdlbmVyYWxs
eSBwcmVmZXIgdG8gaGF2ZQpncnViX3ByaW50X2Vycm9yKCkgKGJldHRlcikgb3IgcmVzZXR0aW5n
IGdyaWJfZXJybm8gYWZ0ZXIgdGhlIGVycm9yIGlzCnByb2R1Y2VkIHJhdGhlciB0aGFuIGJsYW5r
ZXRseSByZXNldCBncnViX2Vycm5vIGF0IHRoZSBiZWdpbm5pbmciLiBUaGF0CnRoZW4gc3VnZ2Vz
dHMgdGhhdCBpdHMgdGhlIGNhbGxlcnMgcmVzcG9uc2liaWxpdHkgdG8gZW5zdXJlIHRoYXQKZ3J1
Yl9lcnJubyBpcyBjbGVhcmVkIGJlZm9yZSB0aGUgY2FsbC4gSSBkb24ndCBwYXJ0aWN1bGFybHkg
bGlrZSB0aGF0LAphcyBpdCBzZWVtcyBtb3JlIGVjb25vbWljYWwgZm9yIGdydWJfZXJybm8gdG8g
YmUgY2xlYXJlZCBpbiB0aGUgY2FsbGVlLgpTaW5jZSBHUlVCIHNlZW1zIHRvIHRyeSB0byBhYmlk
ZSBieSBzb21lIFBPU0lYL0dOVSBsaWJjIHNlbWFudGljcywgaXQKc2VlbXMgcmVhc29uYWJsZSB0
byBtZSB0byB0cnkgdG8gb2ZmZXIgdGhlIHNhbWUgYmVoYXZpb3IgYXMgbGliYydzCmVycm5vLiBT
byBjYWxsZXIncyBjYW4gbm90IGV4cGVjdCBncnViX2Vycm5vIHRvIGJlIHByZXNlcnZlZCBhY3Jv
c3MKbGlicmFyeSBjYWxscyAoaWUgYWxsIGV4cG9ydGVkIGZ1bmN0aW9ucykuIEFuZCB0aGUgY2Fs
bGVlIGlzIGZyZWUgdG8KbW9kaWZ5IGdydWJfZXJybm8gYXQgd2lsbC4gSWYgdGhlIGNhbGxlciB3
YW50cyB0byBwcmVzZXJ2ZSBncnViX2Vycm5vCmFjcm9zcyBleHBvcnRlZCBmdW5jdGlvbiBjYWxs
cywgdGhlbiB0aGUgY2FsbGVyIHNob3VsZCBzYXZlIGdydWJfZXJybm8KaW4gYSBsb2NhbC4KClNv
IEknbSBmb3IgdGhpcyBhcHByb2FjaCBpbiBwcmluY2lwbGUuCgo+IFNpZ25lZC1vZmYtYnk6IEph
c29uIEFuZHJ5dWsgPGphbmRyeXVrQGdtYWlsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2lvL2d6
aW8uYyB8IDggKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQo+IAo+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvaW8vZ3ppby5jIGIvZ3J1Yi1jb3JlL2lvL2d6aW8uYwo+
IGluZGV4IGNhOTM1NTc1MS4uMWUzMWE4MjU1IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9pby9n
emlvLmMKPiArKysgYi9ncnViLWNvcmUvaW8vZ3ppby5jCj4gQEAgLTEyOTQsNiArMTI5NCwxNCBA
QCBncnViX2d6aW9fcmVhZF9yZWFsIChncnViX2d6aW9fdCBnemlvLCBncnViX29mZl90IG9mZnNl
dCwKPiAgewo+ICAgIGdydWJfc3NpemVfdCByZXQgPSAwOwo+ICAKPiArICAvKiBBdm9pZCBzcHVy
aW91cyBmYWlsdXJlcyBvbiBleGl0IHdoZW4gZ3J1Yl9lcnJubyBpcyBhbHJlYWR5IHNldC4gKi8K
PiArICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FKQo+ICsgICAgewo+ICsgICAgICBn
cnViX2RwcmludGYgKCJnemlvIiwgIiVzOiBjbGVhcmluZyBwcmUtZXhpc2luZyBlcnJtc2cgJXNc
biIsCj4gKwkJICAgICBfX2Z1bmNfXywgZ3J1Yl9lcnJtc2cpOwo+ICsgICAgICBncnViX2Vycm5v
ID0gR1JVQl9FUlJfTk9ORTsKPiArICAgIH0KCkkgdGhpbmsgaXQgbWFrZXMgc2Vuc2UgdG8gbWFr
ZSB0aGlzIGFuIGlubGluZSBjYWxsZWQKImdydWJfcHJpbnRfdW5jbGVhcmVkX2Vycm9yIiBvciBz
b21ldGhpbmcgb2YgdGhlIGxpa2UgdG8gYmUgdXNlZCBpbgpvdGhlciBwbGFjZXMgd2hlcmUgdGhp
cyBpcyBhcHByb3ByaWF0ZS4gQW5kIHRoZSBkZWJ1ZyBjb25kaXRpb25hbApzaG91bGQgYmUgImVy
cm5vIiBzbyB3ZSBjYW4gc2VlIHdoZXJlIHRoaXMgaXMgaGFwcGVuaW5nIGluIG90aGVyIGFyZWFz
Cmxpa2UgZ3J1Yl9kaXNrX3JlYWQoKSB0byBoZWxwIGluIGRlYnVnZ2luZy4gSSBzdXNwZWN0IHRo
aXMgdHlwZSBvZgppc3N1ZSBoYXMgY2F1c2VkIHNvbWUgc3RyYW5nZSBiZWhhdmlvciBJJ3ZlIHNl
ZW4gaW4gdGhlIHBhc3QuIEFsc28KdXNpbmcgYSBkaWZmZXJlbnQgZGVidWcgY29uZGl0aW9uYWwg
YWxsb3dzIHRoYXQgdHlwZSBvZiBpc3N1ZSB0byBiZQppZ25vcmVkIHdpdGhvdXQgaWdub3Jpbmcg
b3RoZXIgZGVidWcgbWVzc2FnZXMgZnJvbSwgaW4gdGhpcyBjYXNlLCBnemlvLgoKQW5kLCBJIHdv
dWxkIGhhdmUgdGhlICJncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsiIG91dHNpZGUgdGhlIGlm
CmJsb2NrLCB3aGljaCBzaWduYWxzIHRoZSBleHBlY3RhdGlvbiB0aGF0IGdydWJfZXJybm8gaXMg
Y2xlYXJlZAp1bmNvbmRpdGlvbmFsbHkgbW9yZSBjbGVhcmx5IChpZiBvbmx5IHNsaWdodGx5KS4g
SSdtIGtpbmRhIGFtYml2YWxlbnQKYWJvdXQgdGhpcyB0aG91Z2guCgpEYW5pZWwsIHdoYXQgYXJl
IHlvdXIgdGhvdWdodHMgb24gdGhpcz8KCkdsZW5uCgo+ICsKPiAgICAvKiBEbyB3ZSByZXNldCBk
ZWNvbXByZXNzaW9uIHRvIHRoZSBiZWdpbm5pbmcgb2YgdGhlIGZpbGU/ICAqLwo+ICAgIGlmIChn
emlvLT5zYXZlZF9vZmZzZXQgPiBvZmZzZXQgKyBXU0laRSkKPiAgICAgIGluaXRpYWxpemVfdGFi
bGVzIChnemlvKTsKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
