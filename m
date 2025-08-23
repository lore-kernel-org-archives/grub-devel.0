Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A9F9CA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 22:17:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upwXk-0006hO-RV; Sat, 23 Aug 2025 18:17:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1upw2k-00038E-6D
 for grub-devel@gnu.org; Sat, 23 Aug 2025 17:44:58 -0400
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1upw2i-0004cJ-Ew
 for grub-devel@gnu.org; Sat, 23 Aug 2025 17:44:57 -0400
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-246151aefaaso20538405ad.1
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 14:44:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755985495; x=1756590295; darn=gnu.org;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=RzLS4+Hmqpi/Z8XfQlX2+QAJlxn2kXEaKYqWni/+vio=;
 b=cXfplJm43i2hOqjkkRk7VCqmOTzXDMK61H4yttNVnj+h+X7u1XnWSuh+4Qr15S2vR/
 34eDZpTCrdHmGNLvh0hQs4PoULhw3bqzosbgvFr89KbAvA8inTYgjzr6zwbeK7XbTwFi
 z0JEscIkiXUH6vUWvBDGK2Cnq49HtsHDIdVin1TlZ+Zg6aFXNQhlgJahuljr5/M5U9Wl
 aHrFNi+L9Fz76/LgZQYBH06CxQZN9UhwDNb3PjJV/jXay16V09sN4XFJdFn6gAHOi73l
 2XQR/0dyINk9gPGwgv39slNPBIgQo6OA2C7efOMCf50O35/2EJ7oErZgXwafF0n6b69Y
 +Jjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755985495; x=1756590295;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RzLS4+Hmqpi/Z8XfQlX2+QAJlxn2kXEaKYqWni/+vio=;
 b=kTAPue+o5TqdGfepbnr75zciimiVojAm75NmGydyW2fOdUFEUvDKkQqFuiu7aJ+7Mu
 /TD5JPyGXbv6CT2Hm94aqcmpYzh0KxjE8yh0/w0nhVSinjjR+At+5TqH26fzT8krRqQe
 IbvYUVkhk32gzYQqSe3qaXvMwdgScGUdjIM8xsdhH+TUfzYFY4dJugQ6HvurySsIwZ7F
 sy7E+LP3TWmJ5Do8n5QR7eKDCcpH7caoFX5JuDCeQ2QH3dqceCGjPiFdbkInrxVaDJ7O
 6JzklCSi3I64gPzu0qujxAanO+WcwY5PCfMqMRL6goTW5l+9rGo5TD7yeYjs2GtYysTf
 E7hg==
X-Gm-Message-State: AOJu0YxuwBjfjf3etVs8jYSUJbGaMm929hwZmotl4CXoORFRAHFWKMtS
 XR4kk72L4AOiZvSVQBqaLkhwaRcRgSONqkrp8lrqxADiZCJ0Fjn80lCU3d/6UDuB
X-Gm-Gg: ASbGncuNrtCGdf7ZzKvnaykGF3/C5UrG8AdmBvwmmlRBvllBfj+Xch5KvWWBy6i68cf
 bmBaQYQwf1uKRh6hI/GN/0ufvMrs7HdUKCq0aDvom3sJ7GlBsDSeU2WBLeC1Ob66FfQ2qO9cpGd
 emduJxSdaxpFlykE3CyuwmsbtABASeRJ9ixI+yJbG/wADTav36l2Xu2pi/t168wd8HW0L73rHnd
 dBk8KkT5yVq9FAM+04RddhpCYE7Y4g1Xfx0NtNw/607CISj5C49PTJfrd7zyS1UuIY552enRuZ+
 5TME/GGqmqJTX1g8sN34IsAVs3oByh6th/r89N8WUhI38YoPU4wlKW/dkxfeoiRB9NDBzlm7sXb
 tqc4=
X-Google-Smtp-Source: AGHT+IGZZlwQikAPYM/0VcM2BVMk9zuCwWZ5hNCVTgPQWJedq10aPfJZToKK044wAlCHEWn8TfAufg==
X-Received: by 2002:a17:903:234f:b0:246:9644:3924 with SMTP id
 d9443c01a7336-24696443cd1mr17175335ad.20.1755985494728; 
 Sat, 23 Aug 2025 14:44:54 -0700 (PDT)
Received: from fedora ([2601:646:8081:3770::cccc])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2466885ed72sm29283835ad.92.2025.08.23.14.44.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 23 Aug 2025 14:44:54 -0700 (PDT)
From: Collin Funk <collin.funk1@gmail.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org,  daniel.kiper@oracle.com,  ghetman@gmail.com
Subject: Re: [PATCH 1/1] bootstrap: Ensure shallow GNULIB clone Works on
 Newer GIT
In-Reply-To: <20250823212221.61966-2-adhamilt@gmail.com>
References: <20250823212221.61966-1-adhamilt@gmail.com>
 <20250823212221.61966-2-adhamilt@gmail.com>
Date: Sat, 23 Aug 2025 14:44:53 -0700
Message-ID: <87o6s5k90q.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=collin.funk1@gmail.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 23 Aug 2025 18:16:53 -0400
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

QW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+IHdyaXRlczoKCj4gVXBkYXRlIHRo
ZSBib290c3RyYXAgc2NyaXB0IHRvIGJlIGNvbXBhdGlibGUgd2l0aCBuZXdlciB2ZXJzaW9ucwo+
IG9mIEdJVCB0aGF0IGNoYW5nZWQgdGhlIGdpdCBjbG9uZSAtaCBvdXRwdXQgZnJvbSBjb250YWlu
aW5nOgo+ICItLWRlcHRoIgo+IHRvOgo+ICItLVtuby1dZGVwdGgiCj4gVXNlIGEgcmVndWxhciBl
eHByZXNzaW9uIHRoYXQgd2lsbCBzdXBwb3J0IGVpdGhlci4KPiBJbiB0aGUgZnV0dXJlLCB3aGVu
IEdOVUxJQiB2ZXJzaW9uIGlzIGJ1bXBlZCwgdGhpcyBib290c3RyYXAKPiBjaGFuZ2UgY2FuIGJl
IHJlcGxhY2VkIGJ5IHRoZSBsYXRlc3QgR05VTElCIGJvb3RzdHJhcCBzY3JpcHQKPiBhcyBpdCBh
cHBlYXJzIEdOVUxJQiBib290c3RyYXAgbm93IGFzc3VtZXMgR0lUIHN1cHBvcnRzIHRoZQo+IGRl
cHRoIG9wdGlvbi4gVGhpcyBjaGFuZ2UgYXZvaWRzIGEgZnVsbCBjbG9uZSBvbiBHTlVMSUIsIHNh
dmluZwo+IHNvbWV0aGluZyBsaWtlIDUwIE1CLgo+Cj4gRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWgu
Z251Lm9yZy9idWdzLz82NjM1Nwo+Cj4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxh
ZGhhbWlsdEBnbWFpbC5jb20+Cj4gLS0tCj4gIGJvb3RzdHJhcCB8IDQgKystLQo+ICAxIGZpbGUg
Y2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBh
L2Jvb3RzdHJhcCBiL2Jvb3RzdHJhcAo+IGluZGV4IGRjMjIzOGY0YS4uYmU4ZDM1ODJlIDEwMDc1
NQo+IC0tLSBhL2Jvb3RzdHJhcAo+ICsrKyBiL2Jvb3RzdHJhcAo+IEBAIC03NjIsMTEgKzc2Miwx
MSBAQCBpZiAkdXNlX2dudWxpYjsgdGhlbgo+ICAKPiAgICAgICAgc2hhbGxvdz0KPiAgICAgICAg
aWYgdGVzdCAteiAiJEdOVUxJQl9SRVZJU0lPTiI7IHRoZW4KPiAtICAgICAgICBnaXQgY2xvbmUg
LWggMj4mMSB8IGdyZXAgLS0gLS1kZXB0aCA+IC9kZXYvbnVsbCAmJiBzaGFsbG93PSctLWRlcHRo
IDInCj4gKyAgICAgICAgZ2l0IGNsb25lIC1oIDI+JjEgfCBncmVwIC1FIC0tICctLShcW25vLVxd
KT9kZXB0aCcgPiAvZGV2L251bGwgJiYgc2hhbGxvdz0nLS1kZXB0aCAyJwo+ICAgICAgICAgIGdp
dCBjbG9uZSAkc2hhbGxvdyAke0dOVUxJQl9VUkw6LSRkZWZhdWx0X2dudWxpYl91cmx9ICIkZ251
bGliX3BhdGgiIFwKPiAgICAgICAgICAgIHx8IGNsZWFudXBfZ251bGliCj4gICAgICAgIGVsc2UK
PiAtICAgICAgICBnaXQgZmV0Y2ggLWggMj4mMSB8IGdyZXAgLS0gLS1kZXB0aCA+IC9kZXYvbnVs
bCAmJiBzaGFsbG93PSctLWRlcHRoIDInCj4gKyAgICAgICAgZ2l0IGZldGNoIC1oIDI+JjEgfCBn
cmVwIC1FIC0tICctLShcW25vLVxdKT9kZXB0aCcgPiAvZGV2L251bGwgJiYgc2hhbGxvdz0nLS1k
ZXB0aCAyJwo+ICAgICAgICAgIG1rZGlyIC1wICIkZ251bGliX3BhdGgiCj4gICAgICAgICAgIyBP
bmx5IHdhbnQgYSBzaGFsbG93IGNoZWNrb3V0IG9mICRHTlVMSUJfUkVWSVNJT04sIGJ1dCBnaXQg
ZG9lcyBub3QKPiAgICAgICAgICAjIHN1cHBvcnQgY2xvbmluZyBieSBjb21taXQgaGFzaC4gU28g
YXR0ZW1wdCBhIHNoYWxsb3cgZmV0Y2ggYnkgY29tbWl0CgpIaSwgdGhhbmsgZm9yIHlvdSB0aGUg
cGF0Y2guIEJ1dCBJIHRoaW5rIGl0IGlzIGJldHRlciB0byBqdXN0IHVwZGF0ZSB0aGUKZmlsZSBm
cm9tIEdudWxpYi4gVGhlIHZlcnNpb24gdXNlZCBieSBHcnViIGlzIG9sZCBhbmQgbWlzc2luZyBt
YW55CmltcHJvdmVtZW50cy9maXhlczoKCiAgICAkIGdyZXAgJ15zY3JpcHR2ZXJzaW9uPScgYm9v
dHN0cmFwCiAgICBzY3JpcHR2ZXJzaW9uPTIwMjItMDEtMjYuMDU7ICMgVVRDCgpIZXJlIGlzIHRo
ZSB1cGRhdGVkIHZlcnNpb246CgogICAgJCBjcCAkR05VTElCX1NSQ0RJUi9idWlsZC1hdXgvYm9v
dHN0cmFwIC4KICAgICQgZ3JlcCAnXnNjcmlwdHZlcnNpb249JyBib290c3RyYXAKICAgIHNjcmlw
dHZlcnNpb249MjAyNS0wNi0xMC4wMjsgIyBVVEMKClRoZSBpc3N1ZSB0aGlzIHBhdGNoIGFkZHJl
c3NlcyBpcyBmaXhlZCBpbiBHbnVsaWIgd2l0aCB0aGlzIGNvbW1pdDoKCiAgICBjb21taXQgZTMx
OWMwZmVlYTUwODhmZTc3NzRmNDQ5MTk3NTZhNTRlOTYzZDFhYwogICAgQXV0aG9yOiAgICAgQnJ1
bm8gSGFpYmxlIDxicnVub0BjbGlzcC5vcmc+CiAgICBBdXRob3JEYXRlOiBTdW4gRmViIDE2IDEz
OjQzOjQwIDIwMjUgKzAxMDAKICAgIENvbW1pdDogICAgIEJydW5vIEhhaWJsZSA8YnJ1bm9AY2xp
c3Aub3JnPgogICAgQ29tbWl0RGF0ZTogU3VuIEZlYiAxNiAxMzo0NTozNSAyMDI1ICswMTAwCiAg
ICAKICAgICAgICBib290c3RyYXA6IEZpeCByZWNvZ25pdGlvbiBvZiAtLWRlcHRoIG9wdGlvbiB3
aXRoIHJlY2VudCBnaXQgcmVsZWFzZXMuCiAgICAgICAgCiAgICAgICAgUmVwb3J0ZWQgYnkgQmVu
bm8gU2NodWxlbmJlcmcgPGJlbnNiZXJnQHRlbGZvcnQubmw+IGluCiAgICAgICAgPGh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvYnVnLWdudWxpYi8yMDI1LTAyL21zZzAwMTA2Lmh0
bWw+LgogICAgICAgIAogICAgICAgICogdG9wL2Jvb3RzdHJhcC1mdW5jbGliLnNoIChwcmVwYXJl
X0dOVUxJQl9TUkNESVIpOiBBc3N1bWUgdGhhdAogICAgICAgICdnaXQgY2xvbmUnIGFuZCAnZ2l0
IGZldGNoJyBzdXBwb3J0IHRoZSAtLWRlcHRoIG9wdGlvbi4KICAgICAgICAqIGJ1aWxkLWF1eC9i
b290c3RyYXA6IFJlZ2VuZXJhdGVkLgoKVGhhbmtzLApDb2xsaW4KCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
