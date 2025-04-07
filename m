Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B89EBC36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 22:12:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1uhU-0006kN-K0; Mon, 07 Apr 2025 18:12:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1u1uhR-0006k6-4a
 for grub-devel@gnu.org; Mon, 07 Apr 2025 18:12:13 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1u1uhO-0006wY-QA
 for grub-devel@gnu.org; Mon, 07 Apr 2025 18:12:12 -0400
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BAEE23F196
 for <grub-devel@gnu.org>; Mon,  7 Apr 2025 22:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1744063927;
 bh=Hd/R7H1a+QNzJ6JBMR6GSm+D/JJlIkoz4+JKZeNUgA0=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=SHOdboWQIHqk0kzp6N4soVrrGaRetS+DmcMl6qOvtviEbDGV+ST67k9jndYEbecCM
 7yVpCJxF3Lyw65geucp1r6DceRHsrIpzGPp3rJ5QVay92cURjV9mOqxM2ZKJGP7kOW
 S0tGCsZMVWuINJlh0AmepWQr/5XmWWHJn6+HtvEOr+tzS3LNIAn7S0NHH98LvKztA8
 eMpzdBWaS+of2gCaV7r5pGY9Xnt+qiYXnGbh4gwDH+8bh2ZOsOLbv+zXog0E9basaY
 ijTgN1SbkJ0jeZ5GMav28z1rkEI5I2rVd+FBYWwUzHsHlrc0gC4JMCBLuywxVeIdDf
 ja0AVgQnX5kZw==
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-86d376bc992so7895322241.3
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 15:12:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744063927; x=1744668727;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Hd/R7H1a+QNzJ6JBMR6GSm+D/JJlIkoz4+JKZeNUgA0=;
 b=IgG1XChyyC/RGYXdObAAa1nEGBhsBdXACVdLHzSNwZpohjI3WsOTObHMa2XTNyERSq
 OSvjfyoO60NycwHXqcXEEc6vdnsPwEyrcFl9fzUx69PebO0rXr4Fm9iiGvB8EXvZEHhs
 kXYiUxu/3EqELibzo3PfrIm8Bkte7vRo2j9LQxiufO6WkCaaTmGN0gttQojnMzfF5L+n
 skvzETWpaZjRZuDsoynGdtV/gWwQaZqoqjXd/MJB3TY479KEaf7kX2CAnLSOzeQSQuqs
 jolyUhrrzejs/BVIX+lsSZXQ2C7Ma0QeoLbGLG52RvPC/tO7J5HwtJ7H2NPnUeTJc3mf
 9LNw==
X-Gm-Message-State: AOJu0YwJvd3LsGDHY9/C96aeC/8RhmBbYAsDUrYjqjboMkGAtfPp3QOM
 nMaVQWKcM3oRdLHnYHTTHzF0WUUi7XPIxfeu50gfxRwmRPWRog/xqqfVZ72cx2hLcWMxRAa4d4Y
 TmqpMzJHQpKh1C1davip0COrF5S18/1M4jauoG3wI2Mij3ILB+vSFxNw7XXsZK02l1bpX4/g7tE
 6DmsodgAnddRpLkWcKbX9kFGBn0ipWQCWcrf+rQ1EKUXQucHLKqw==
X-Gm-Gg: ASbGnctc9a9b5UGps1cWC3M9Qukq8+g9yGd9Rv61P0ptnR56odqdsaO9i9nmet3r96Q
 WWJIINiQdelcbshoZWPdG2dtRa6KCYw4GFBSNQUvZ9DCLUP8vx2Rnfgzoi7gFf6a3cMrw2v9oIq
 N25fVxUPEF5vovO3EK/8PXhGzDiwwZ
X-Received: by 2002:a05:6102:5719:b0:4bb:9b46:3f71 with SMTP id
 ada2fe7eead31-4c863687728mr7934640137.8.1744063926780; 
 Mon, 07 Apr 2025 15:12:06 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IE0KZ13Anqd+H1Z6sYKDJ7o1CemgdycCKCfJA6wABTvnrKoryd8RFsBSId3MS3yTkxS/PgKUVdScplAgKTV5V8=
X-Received: by 2002:a05:6102:5719:b0:4bb:9b46:3f71 with SMTP id
 ada2fe7eead31-4c863687728mr7934636137.8.1744063926450; Mon, 07 Apr 2025
 15:12:06 -0700 (PDT)
MIME-Version: 1.0
References: <20250407183002.601690-1-tobias.heider@canonical.com>
 <CAEaD8JNsUSnTXwuzYR8MDL8OOuRSkXTUBvorFTeq9aUSfw-9wQ@mail.gmail.com>
In-Reply-To: <CAEaD8JNsUSnTXwuzYR8MDL8OOuRSkXTUBvorFTeq9aUSfw-9wQ@mail.gmail.com>
From: Tobias Heider <tobias.heider@canonical.com>
Date: Tue, 8 Apr 2025 00:11:55 +0200
X-Gm-Features: ATxdqUErDV3F2zOsqq78eXzGCL8kE1D-7ih99OzV04VyM9_goHtBQha-uHuDsHA
Message-ID: <CAARv3RTsAXgrQJ2MncHruc9reXNsdkB81GFU0DnUQpS1f2DGSQ@mail.gmail.com>
Subject: Re: [PATCH] arm64: Limit memory allocations to 4GB boundary
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.32,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gTW9uLCBBcHIgNywgMjAyNSBhdCA5OjEz4oCvUE0gVmxhZGltaXIgJ3BoY29kZXInIFNlcmJp
bmVua28KPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPgo+IFdoeSBkb2VzIGl0IGNyYXNoPyBJ
cyBpdCBiZWNhdXNlIG9mIE1NVSBvciBpcyBpdCBiZWNhdXNlIG9mIHJlbG9jYXRpb25zPwoKVGhl
IGZpcnN0LCBpdCBjcmFzaGVzIHN1cGVyIGVhcmx5IG9uIGJlZm9yZSBhbnl0aGluZyBpcyBldmVu
IHZpc2libGUgb24gc2NyZWVuLgpJIHRoaW5rIGl0IGlzIGVzc2VudGlhbGx5IGEgZmlybXdhcmUg
ZXJyb3Igd2hlcmUgaXQgdGhleSBhZHZlcnRpc2UKbWVtb3J5IHRoYXQgaXNuJ3QgYWN0dWFsbHkg
dXNhYmxlLgoKPiBBcm0gaXMgdHJpY2tpZXIgdGhhbiB4NjQgYWRkIHdlIGNhbid0IGJlIHN1cmUg
dGhhdCB0aGVyZSBpcyBhbnkgbWVtb3J5IHVuZGVyIDRHaUIgbWFyay4gRW50aXJlIG1lbW9yeSBt
YXkgYmUgbWFycmllZCBhYm92ZSA0R2lCCgp1cmdoIGluZGVlZC4gSnVzdCBsZWFybnQgdGhhdCBp
dCB3b24ndCB3b3JrIG9uIEFwcGxlIGhhcmR3YXJlIGZvciBleGFtcGxlLgoKSSBzdXBwb3NlIGFu
b3RoZXIgd2F5IHRvIGRlYWwgd2l0aCB0aGlzIGNvdWxkIGJlIGEgbWFjaGluZSBzcGVjaWZpYwpx
dWlyay4gV2UgY2FuIGlkZW50aWZ5CnRoZSBhZmZlY3RlZCBtYWNoaW5lcyB2aWEgc21iaW9zIGJ1
dCBpdCB3b3VsZCBoYXZlIHRvIGhhcHBlbiBwcmV0dHkKZWFybHkgb24gdG8gd29yay4KCj4KPiBM
ZSBsdW4uIDcgYXZyLiAyMDI1LCAyMTozMSwgVG9iaWFzIEhlaWRlciA8dG9iaWFzLmhlaWRlckBj
YW5vbmljYWwuY29tPiBhIMOpY3JpdCA6Cj4+Cj4+IFNvbWUgUXVhbGNvbW0gU25hcGRyYWdvbiBY
IEVsaXRlIGJhc2VkIG1hY2hpbmVzIGxpa2UgdGhlIExlbm92byBUaGlua3BhZCBUMTRzCj4+IGNy
YXNoIHdoZW4gdHJ5aW5nIHRvIHVzZSBtZW1vcnkgYWJvdmUgMHhmZmZmZmZmZi4KPj4gRW5mb3Jj
aW5nIHRoZSBzYW1lIDRHQiBsaW1pdCBhcyB3ZSBkbyBvbiB4ODZfNjQgZml4ZXMgdGhlIGlzc3Vl
Lgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBUb2JpYXMgSGVpZGVyIDx0b2JpYXMuaGVpZGVyQGNhbm9u
aWNhbC5jb20+Cj4+IC0tLQo+PiAgaW5jbHVkZS9ncnViL2FybTY0L2VmaS9tZW1vcnkuaCB8IDIg
Ky0KPj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+Pgo+
PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2FybTY0L2VmaS9tZW1vcnkuaCBiL2luY2x1ZGUv
Z3J1Yi9hcm02NC9lZmkvbWVtb3J5LmgKPj4gaW5kZXggYzZjYjMyNDE3Li4yYzY0OTE4ZTMgMTAw
NjQ0Cj4+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9hcm02NC9lZmkvbWVtb3J5LmgKPj4gKysrIGIvaW5j
bHVkZS9ncnViL2FybTY0L2VmaS9tZW1vcnkuaAo+PiBAQCAtMSw2ICsxLDYgQEAKPj4gICNpZm5k
ZWYgR1JVQl9NRU1PUllfQ1BVX0hFQURFUgo+PiAgI2luY2x1ZGUgPGdydWIvZWZpL21lbW9yeS5o
Pgo+Pgo+PiAtI2RlZmluZSBHUlVCX0VGSV9NQVhfVVNBQkxFX0FERFJFU1MgMHhmZmZmZmZmZmZm
ZmZVTEwKPj4gKyNkZWZpbmUgR1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNTIDB4ZmZmZmZmZmYK
Pj4KPj4gICNlbmRpZiAvKiAhIEdSVUJfTUVNT1JZX0NQVV9IRUFERVIgKi8KPj4gLS0KPj4gMi40
OC4xCj4+Cj4+Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCj4+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4KPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
