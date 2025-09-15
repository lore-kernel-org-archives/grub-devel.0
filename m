Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ADA59CAC592
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 16:59:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyCXe-0000MJ-FC; Mon, 15 Sep 2025 12:59:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uyCXd-0000Lg-Dt
 for grub-devel@gnu.org; Mon, 15 Sep 2025 12:59:01 -0400
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uyCXW-0003E0-0K
 for grub-devel@gnu.org; Mon, 15 Sep 2025 12:59:00 -0400
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-b54b55c6eabso2462178a12.2
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 09:58:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1757955526; x=1758560326; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vKyzMhedQz29GMfISq+T60yXx4xEudjUijIJkZoINo8=;
 b=a5VxirFlWZNCpXRwyTGOfFGvdbTAfSvW97FFQI4qMDmMUSkj2Fvnmk1RzbcHS290za
 SxofjH0W6yN5AgAR5Zo5FaQadaaNFtgso10D3uwn5iNqaOhGD8QuipF3BACleMkyNbtv
 qA2WqBosyJFQv0Hb+d6Ys85g+B3Qi030TcqeWudS8rkEEPymMQjdk8IigJpCJu65JVbK
 cseQ9FXOfVQqIEgPK5pwDtFbzRH06gxBvn8lSQFBqR9DLC5PBWLohAztR7w9Q0p2nKaW
 m2FZHhe6A9NEk1IdLDZ2ExNWxNaQlAU8baY+CoCHrYx/7v2AoxMtuiwUu2Jmla7TBDoV
 LlXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757955526; x=1758560326;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vKyzMhedQz29GMfISq+T60yXx4xEudjUijIJkZoINo8=;
 b=dgQfmLWlDnurNENTMXgZkqSzXxTzoKK7+OcMeQkSIhmt8ZBFjBF2giuOr17wukzQv4
 5TKcdvlnhuX4aueKX2qYmldVUPKERN4ftUYFOzoo+1badhkbvlIRnaHxLvCb5V/l6sU7
 3D1Gh3kUq/OFL88npPWXpTSGbZkEdkArBjmd9LEq3npF28SQ70MF4uJgkGWg49uvFgVd
 bkzJicaLwzCOqMLJc6s74jWE8AQ4Ka6cuOU6gqG4d2fuGtS/6c1AXkLRMTUymcRn79pk
 9JftqHs9L/7bPW5rbBOnJ7FaO4vQB6uHwNmYnwi7TCdhsAr+eCv/+72IhwGovG7WRRTm
 q1Rw==
X-Gm-Message-State: AOJu0YyyolP7sftvX9wjauIY/hWso42s1EK9U7jNFysV4oi3Xn7UIKE1
 bJQgnyoO8TQFo4BHME8m/21uDAYFVkASwvZYxaMIuAGVTCgowqIMQn/oY2kCDNwJfKfGtAH8iee
 Z27lQG7ZQUwTvoHYHm9IogfjNNw1W8wTXgsH+
X-Gm-Gg: ASbGncsOySNpd4MXkRoObThqIF1p3Vo3od6GFrHjgdtVq2Ms3E9DrvoqojETr776XYq
 MVDqMt9csHxbFAkIKVc6e1sZ7D+A57TZBgRS++5Glq9Ng/mTclcJpfTRHqidRcU3Tb02EbvcDiO
 6/JPTlR9yOlRP9kRE712FM03QsAESHgr7c9mzsQ0WO0ePF6tPj9z6Cc96RHhpNz8EYxzIVai/oA
 9t9Vic=
X-Google-Smtp-Source: AGHT+IGgPMDMAwpTQYyuNEbDOQYefxF2ZdU0otKjdLJ0u3O1oQaibdf1NkYHpmR0p2gbPJFH8O7sb7g1YFRr3a9k/BA=
X-Received: by 2002:a17:903:2b0d:b0:267:95ad:8cc7 with SMTP id
 d9443c01a7336-26795ad8ec0mr46149955ad.54.1757955526496; Mon, 15 Sep 2025
 09:58:46 -0700 (PDT)
MIME-Version: 1.0
References: <20250915072259.6274-1-sridharm@linux.ibm.com>
In-Reply-To: <20250915072259.6274-1-sridharm@linux.ibm.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 15 Sep 2025 11:58:32 -0500
X-Gm-Features: Ac12FXyZefT8HfihOV0v2eWjhtTmiQX5iwHq4kyWfx6JlNVP57_DK5skoypKwdw
Message-ID: <CA+04=DaRWxJQ5bfs4knb2iCy1tmBvqTOUN8rUuWyzfWGQcY2EQ@mail.gmail.com>
Subject: Re: [PATCH] docs/grub.texi: Fix build warnings in libgcrypt and
 blsuki doc
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com, 
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=adhamilt@gmail.com; helo=mail-pg1-x52a.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TG9va3MgZ29vZCB0byBtZS4KClJldmlld2VkLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0
QGdtYWlsLmNvbT4KCk9uIE1vbiwgU2VwIDE1LCAyMDI1IGF0IDEwOjEz4oCvQU0gU3JpZGhhciBN
YXJrb25kYQo8c3JpZGhhcm1AbGludXguaWJtLmNvbT4gd3JvdGU6Cj4KPiBGb2xsb3dpbmcgd2Fy
bmluZ3MgdGhyb3duIGR1cmluZyBidWlsZCBsaWJncmN5cHQgYW5kIGJsdXNraSBkb2MKPgo+IGdy
dWIudGV4aTo0NzQ0OiB3YXJuaW5nOiBub2RlIG5leHQgcG9pbnRlciBmb3IgYGdjcnlfYXJjZm91
cl9tb2R1bGUnIGlzIGBnY3J5X2JsYWtlMl9tb2R1bGUnIGJ1dCBuZXh0IGlzIGBnY3J5X2FyaWFf
bW9kdWxlJyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjQ3NDQ6IHdhcm5pbmc6IG5vZGUgcHJldiBwb2lu
dGVyIGZvciBgZ2NyeV9hcmNmb3VyX21vZHVsZScgaXMgYGdjcnlfYXJpYV9tb2R1bGUnIGJ1dCBw
cmV2IGlzIGBmdW5jdGlvbmFsX3Rlc3RfbW9kdWxlJyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjQ3NTE6
IHdhcm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBgZ2NyeV9ibGFrZTJfbW9kdWxlJyBpcyBg
Z2NyeV9hcmNmb3VyX21vZHVsZScgYnV0IHByZXYgaXMgYGdjcnlfYXJpYV9tb2R1bGUnIGluIG1l
bnUKPiBncnViLnRleGk6ODUzMjogd2FybmluZzogbm9kZSBuZXh0IHBvaW50ZXIgZm9yIGB0cnVz
dCcgaXMgYHVuc2V0JyBidXQgbmV4dCBpcyBgdWtpJyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjg1NDk6
IHdhcm5pbmc6IG5vZGUgbmV4dCBwb2ludGVyIGZvciBgdW5zZXQnIGlzIGB1a2knIGJ1dCBuZXh0
IGlzIGB2ZXJpZnlfZGV0YWNoZWQnIGluIG1lbnUKPiBncnViLnRleGk6ODU0OTogd2FybmluZzog
bm9kZSBwcmV2IHBvaW50ZXIgZm9yIGB1bnNldCcgaXMgYHRydXN0JyBidXQgcHJldiBpcyBgdWtp
JyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjg1NTc6IHdhcm5pbmc6IG5vZGUgbmV4dCBwb2ludGVyIGZv
ciBgdWtpJyBpcyBgdmVyaWZ5X2RldGFjaGVkJyBidXQgbmV4dCBpcyBgdW5zZXQnIGluIG1lbnUK
PiBncnViLnRleGk6ODU1Nzogd2FybmluZzogbm9kZSBwcmV2IHBvaW50ZXIgZm9yIGB1a2knIGlz
IGB1bnNldCcgYnV0IHByZXYgaXMgYHRydXN0JyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjg2MDA6IHdh
cm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBgdmVyaWZ5X2RldGFjaGVkJyBpcyBgdWtpJyBi
dXQgcHJldiBpcyBgdW5zZXQnIGluIG1lbnUKPgo+IEZpeCBvcmRlciBvZiBnY3J5X2FyaWFfbW9k
dWxlIGFuZCB1bnNldCBub2Rlcwo+Cj4gU2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8
c3JpZGhhcm1AbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZG9jcy9ncnViLnRleGkgfCAyNiArKysr
KysrKysrKysrLS0tLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygr
KSwgMTMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2Nz
L2dydWIudGV4aQo+IGluZGV4IGI4MWViMWQ5My4uZDY3YWViODg2IDEwMDY0NAo+IC0tLSBhL2Rv
Y3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLnRleGkKPiBAQCAtNDcxMCwxMSArNDcxMCw2
IEBAIFRoaXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZnVuY3Rpb25zIChoZWxwZXIgZnVuY3Rp
b25zKSBmb3IgZmlsZSBzeXN0ZW1zLgo+ICBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZv
ciBydW5uaW5nIHRoZSBHUlVCIGZ1bmN0aW9uYWwgdGVzdHMgdXNpbmcKPiAgY29tbWFuZHMgQGNv
bW1hbmR7ZnVuY3Rpb25hbF90ZXN0fSBhbmQgQGNvbW1hbmR7YWxsX2Z1bmN0aW9uYWxfdGVzdH0u
Cj4KPiAtQG5vZGUgZ2NyeV9hcmlhX21vZHVsZQo+IC1Ac2VjdGlvbiBnY3J5X2FyaWEKPiAtVGhp
cyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIEFSSUEgY2lwaGVyLgo+IC1UaGlzIEdS
VUIgbW9kdWxlIGlzIGJhc2VkIG9uIGxpYmdjcnlwdC4KPiAtCj4gIEBub2RlIGdjcnlfYXJjZm91
cl9tb2R1bGUKPiAgQHNlY3Rpb24gZ2NyeV9hcmNmb3VyCj4gIFRoaXMgbW9kdWxlIHByb3ZpZGVz
IHN1cHBvcnQgZm9yIHRoZSBhcmNmb3VyIHN0cmVhbSBjaXBoZXIgYWxzbyBrbm93biBhcyBSQzQu
Cj4gQEAgLTQ3MjIsNiArNDcxNywxMSBAQCBJZiBzZWN1cml0eSBpcyBhIGNvbmNlcm4sIFJDNCAv
IGFyY2ZvdXIgY2lwaGVyIGlzIGNvbnNpZGVyIGJyb2tlbiAobXVsdGlwbGUKPiAga25vd24gdnVs
bmVyYWJpbGl0aWVzIG1ha2UgdGhpcyBpbnNlY3VyZSkuCj4gIFRoaXMgR1JVQiBtb2R1bGUgaXMg
YmFzZWQgb24gbGliZ2NyeXB0Lgo+Cj4gK0Bub2RlIGdjcnlfYXJpYV9tb2R1bGUKPiArQHNlY3Rp
b24gZ2NyeV9hcmlhCj4gK1RoaXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9yIHRoZSBBUklB
IGNpcGhlci4KPiArVGhpcyBHUlVCIG1vZHVsZSBpcyBiYXNlZCBvbiBsaWJnY3J5cHQuCj4gKwo+
ICBAbm9kZSBnY3J5X2JsYWtlMl9tb2R1bGUKPiAgQHNlY3Rpb24gZ2NyeV9ibGFrZTIKPiAgVGhp
cyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIEJMQUtFMmIgYW5kIEJMQUtFMnMgbWVz
c2FnZSBkaWdlc3RzLgo+IEBAIC04MzcyLDE0ICs4MzcyLDYgQEAgaW5mb3JtYXRpb24uCj4gIEBl
bmQgZGVmZm4KPgo+Cj4gLUBub2RlIHVuc2V0Cj4gLUBzdWJzZWN0aW9uIHVuc2V0Cj4gLQo+IC1A
ZGVmZm4gQ29tbWFuZCB1bnNldCBlbnZ2YXIKPiAtVW5zZXQgdGhlIGVudmlyb25tZW50IHZhcmlh
YmxlIEB2YXJ7ZW52dmFyfS4KPiAtQGVuZCBkZWZmbgo+IC0KPiAtCj4gIEBub2RlIHVraQo+ICBA
c3Vic2VjdGlvbiB1a2kKPgo+IEBAIC04NDEyLDYgKzg0MDQsMTQgQEAgd2lsbCBiZSBhZGRlZCB0
byB0aGUgR1JVQiBtZW51Lgo+ICBGb3IgbW9yZSBpbmZvcm1hdGlvbiBvbiBVS0ksIHNlZTogQHVy
ZWZ7aHR0cHM6Ly91YXBpLWdyb3VwLm9yZy9zcGVjaWZpY2F0aW9ucy9zcGVjcy91bmlmaWVkX2tl
cm5lbF9pbWFnZS8sIFRoZSBVbmlmaWVkIEtlcm5lbCBJbWFnZSBTcGVjaWZpY2F0aW9ufQo+ICBA
ZW5kIGRlZmZuCj4KPiArQG5vZGUgdW5zZXQKPiArQHN1YnNlY3Rpb24gdW5zZXQKPiArCj4gK0Bk
ZWZmbiBDb21tYW5kIHVuc2V0IGVudnZhcgo+ICtVbnNldCB0aGUgZW52aXJvbm1lbnQgdmFyaWFi
bGUgQHZhcntlbnZ2YXJ9Lgo+ICtAZW5kIGRlZmZuCj4gKwo+ICsKPiAgQGlnbm9yZQo+ICBAbm9k
ZSB2YmVpbmZvCj4gIEBzdWJzZWN0aW9uIHZiZWluZm8KPiAtLQo+IDIuNTEuMAo+Cj4KPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
