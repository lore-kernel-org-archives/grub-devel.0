Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E85F3C369AB
	for <grub-devel@archiver.kernel.org>; Wed, 16 Apr 2025 01:08:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4rGR-0004KS-6N; Tue, 15 Apr 2025 21:08:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1u4rGJ-0004Jw-3d
 for grub-devel@gnu.org; Tue, 15 Apr 2025 21:08:24 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sandeen@redhat.com>)
 id 1u4rGG-0005O3-MM
 for grub-devel@gnu.org; Tue, 15 Apr 2025 21:08:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1744765697;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PnUD6o8LkfuSlz5weQQkvz1iOTi4TbDFUvt1UAY4edw=;
 b=cfsrc/CHkKDx2yqiE1Lp9X/iMJhP/5pDneVsYzPqUMUrSRlf0JNEvjpzH4XQ73S3ZevCWe
 9gjpZkWKOKBb6COshX9+GHCijDIPRa9XNQIYcJpeFnFJaSmy3Z9xQb4hV4WDmnaCSURjL6
 Wv/UGDxiMe1/jO6P4PpmfXVRsQB7qaA=
Received: from mail-io1-f69.google.com (mail-io1-f69.google.com
 [209.85.166.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-221-GV76a9T4NJCREXDagPCFKg-1; Tue, 15 Apr 2025 21:08:16 -0400
X-MC-Unique: GV76a9T4NJCREXDagPCFKg-1
X-Mimecast-MFC-AGG-ID: GV76a9T4NJCREXDagPCFKg_1744765695
Received: by mail-io1-f69.google.com with SMTP id
 ca18e2360f4ac-851a991cf8bso21763739f.0
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 18:08:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744765695; x=1745370495;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :cc:to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=PnUD6o8LkfuSlz5weQQkvz1iOTi4TbDFUvt1UAY4edw=;
 b=ZRZ0Sxtcb/GZbEQObi7KGYRGn5uLignE0a7uotDHNkBL8Xd9aCGykeT3G64dWoNl/b
 xKsc4PCcYft26MI7o8TJYxEUZldnnqRCqGpxOZIRdpRhLCv2HilFysjiIpZaO0pbddEB
 HocmB/uqWdNgpqnfXwZWnXadZJM7bMIPtm3BDzCBDqAirkGsuAFzyz78k3gPSRTLoMDL
 mrLWRlRlY+tlUZuO7y/kuxa22NtF2gAZaAtKhQZ7V7hMMWq/dnBuxtio9ibDVOT3W40s
 e9zUHMm3hE/7DRt0vsumD+pcuCWTagHd02sozSjJxTF1rwicRX2bpJAInGnpcp2zOBIF
 VlDg==
X-Gm-Message-State: AOJu0YzVZNiSj5vE4N6rrxIksItoclBeYmzVWFCea5BCeBS3sLNwE0co
 mCy0LihKQjezMZxAcPD62AJW3YBfnpWFsEneO0V6ps+1a7/WmsW7Cs7vGZ24mZy+741bpL7xAwf
 Q8gk5z+IPBjO0VhCPt4/KtgJ93jk3uu1A2Z8kAhO7BWKbf4V/dFf95bw7I6YD8TL+dOVBxDCZsL
 WOV0Ljkh1vcq7tJHX2ySDU/E/U9nJTKbs=
X-Gm-Gg: ASbGncs7Vzbbe++e2m1hzg53lJOZWomzGT+Oe3vWcEdzrBIoKyhvlixdIHYXO/hCW64
 fF5duWzSipZ68C9+5Q7Wdwn0eTczY/JBxAzegqlZc+JwtvaN0PBw39zyLosjqVPu+sYjiCVTC9f
 p1rA41EHsGLXNQXKW1OmtiESXKs70ncwKyjGXEn59MWU4siMdXjclWRkmBuD5K3Wh5KXqRjHpXP
 aK+o/c+wLvmVS+A2JeGjeaTD2ETRdy9/skL0NflutJSwv+qAZUueeZEwKK2NvAYy0OSQfmQzYnY
 a3kirvrnCcKjH8V7NJmb
X-Received: by 2002:a05:6602:4015:b0:85b:4cb9:5cf6 with SMTP id
 ca18e2360f4ac-861bf575e96mr187849239f.0.1744765694960; 
 Tue, 15 Apr 2025 18:08:14 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEmBbM7oGnkrU390jVkDSj1WU3WVXh2he4wCf1ddH+hgPZBq9yNUjrgkTQk+ItcOcm5czui6w==
X-Received: by 2002:a05:6602:4015:b0:85b:4cb9:5cf6 with SMTP id
 ca18e2360f4ac-861bf575e96mr187847139f.0.1744765694510; 
 Tue, 15 Apr 2025 18:08:14 -0700 (PDT)
Received: from [10.0.0.82] ([65.128.104.55]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-861656e176csm278223839f.42.2025.04.15.18.08.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Apr 2025 18:08:14 -0700 (PDT)
Message-ID: <5c60155e-baa6-4a6c-a872-587397cf677a@redhat.com>
Date: Tue, 15 Apr 2025 20:08:12 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
To: grub-devel@gnu.org
References: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
 <0e47cb04-542c-460a-a5b9-e9b0f3ef6c1f@redhat.com>
In-Reply-To: <0e47cb04-542c-460a-a5b9-e9b0f3ef6c1f@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rHo3pIZqbFIunGR6TBj5AW04xqbIgAbKIFyswJEeBBk_1744765695
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.129.124; envelope-from=sandeen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Eric Sandeen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Sandeen <sandeen@redhat.com>,
 "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>,
 Anthony Iliopoulos <ailiop@suse.com>, Marta Lewandowska <mlewando@redhat.com>,
 Jon DeVree <nuxi@vault24.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q2FuIEkgYnJpYmUgc29tZW9uZSB0byBtZXJnZSB0aGlzIGZpeCwgcGVyaGFwcz8gOykKCk9uIDMv
MjcvMjUgMjo0OCBQTSwgRXJpYyBTYW5kZWVuIHdyb3RlOgo+IEdydWIgZm9sa3MsIHBpbmcgb24g
dGhpcz8gSXQgaGFzIDIgcmV2aWV3cyBhbmQgdGVzdGluZyBidXQgSSBkb24ndCBzZWUgaXQKPiBt
ZXJnZWQgeWV0Lgo+IAo+IFRoYW5rcywKPiAtRXJpYwo+IAo+IE9uIDEyLzQvMjQgNzo1MCBBTSwg
RXJpYyBTYW5kZWVuIHdyb3RlOgo+PiBXaGVuIGxhcmdlIGV4dGVudCBjb3VudGVyIC8gTlJFWFQ2
NCBzdXBwb3J0IHdhcyBhZGRlZCB0byBncnViLCBpdCBtaXNzZWQKPj4gYSBjb3VwbGUgb2YgZGly
ZWN0IHJlYWRzIG9mIG5leHRlbnRzIHdoaWNoIG5lZWQgdG8gYmUgY2hhbmdlZCB0byB0aGUgbmV3
Cj4+IE5SRVhUNjQtYXdhcmUgaGVscGVyIGFzIHdlbGwuIFdpdGhvdXQgdGhpcywgd2UnbGwgaGF2
ZSBtaXMtcmVhZHMgb2Ygc29tZQo+PiBkaXJlY3RvcmllcyB3aXRoIHRoaXMgZmVhdHVyZSBlbmFi
bGVkLgo+Pgo+PiAoVGhlIGxhcmdlIGV4dGVudCBjb3VudGVyIGZpeCBsaWtlbHkgcmFjZWQgb24g
bWVyZ2Ugd2l0aAo+PiAwNzMxOGVlN2UgKCJmcy94ZnM6IEZpeCBYRlMgZGlyZWN0b3J5IGV4dGVu
dCBwYXJzaW5nIikgd2hpY2ggYWRkZWQgdGhlIG5ldwo+PiBkaXJlY3QgbmV4dGVudHMgcmVhZHMg
anVzdCBwcmlvciwgY2F1c2luZyB0aGlzIGlzc3VlLikKPj4KPj4gRml4ZXM6IGFhN2MxMzIyNjcx
ZSAoImZzL3hmczogQWRkIGxhcmdlIGV4dGVudCBjb3VudGVycyBpbmNvbXBhdCBmZWF0dXJlIHN1
cHBvcnQiKQo+PiBTaWduZWQtb2ZmLWJ5OiBFcmljIFNhbmRlZW4gPHNhbmRlZW5AcmVkaGF0LmNv
bT4KPj4gLS0tCj4+Cj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMveGZzLmMgYi9ncnViLWNv
cmUvZnMveGZzLmMKPj4gaW5kZXggOGUwMmFiNGEzLi45MjA0NmY5YmQgMTAwNjQ0Cj4+IC0tLSBh
L2dydWItY29yZS9mcy94ZnMuYwo+PiArKysgYi9ncnViLWNvcmUvZnMveGZzLmMKPj4gQEAgLTky
Niw3ICs5MjYsNyBAQCBncnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRp
ciwKPj4gIAkgICAgICogTGVhZiBhbmQgdGFpbCBpbmZvcm1hdGlvbiBhcmUgb25seSBpbiB0aGUg
ZGF0YSBibG9jayBpZiB0aGUgbnVtYmVyCj4+ICAJICAgICAqIG9mIGV4dGVudHMgaXMgMS4KPj4g
IAkgICAgICovCj4+IC0JICAgIGlmIChkaXItPmlub2RlLm5leHRlbnRzID09IGdydWJfY3B1X3Rv
X2JlMzJfY29tcGlsZV90aW1lICgxKSkKPj4gKwkgICAgaWYgKGdydWJfeGZzX2dldF9pbm9kZV9u
ZXh0ZW50cygmZGlyLT5pbm9kZSkgPT0gMSkKPj4gIAkgICAgICB7Cj4+ICAJCXN0cnVjdCBncnVi
X3hmc19kaXJibG9ja190YWlsICp0YWlsID0gZ3J1Yl94ZnNfZGlyX3RhaWwgKGRpci0+ZGF0YSwg
ZGlyYmxvY2spOwo+PiAgCj4+IEBAIC05ODAsNyArOTgwLDcgQEAgZ3J1Yl94ZnNfaXRlcmF0ZV9k
aXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCj4+ICAJCSAqIFRoZSBleHBlY3RlZCBudW1iZXIg
b2YgZGlyZWN0b3J5IGVudHJpZXMgaXMgb25seSB0cmFja2VkIGZvciB0aGUKPj4gIAkJICogc2lu
Z2xlIGV4dGVudCBjYXNlLgo+PiAgCQkgKi8KPj4gLQkJaWYgKGRpci0+aW5vZGUubmV4dGVudHMg
PT0gZ3J1Yl9jcHVfdG9fYmUzMl9jb21waWxlX3RpbWUgKDEpKQo+PiArCQlpZiAoZ3J1Yl94ZnNf
Z2V0X2lub2RlX25leHRlbnRzKCZkaXItPmlub2RlKSA9PSAxKQo+PiAgCQkgIHsKPj4gIAkJICAg
IC8qIENoZWNrIGlmIGxhc3QgZGlyZW50cnkgaW4gdGhpcyBibG9jayBpcyByZWFjaGVkLiAqLwo+
PiAgCQkgICAgZW50cmllcy0tOwo+Pgo+Pgo+IAo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
