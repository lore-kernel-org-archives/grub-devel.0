Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5462C54791
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 10:26:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkLoG-0002Xb-63; Wed, 13 Mar 2024 06:26:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rkLo8-0002U5-83
 for grub-devel@gnu.org; Wed, 13 Mar 2024 06:26:00 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rkLo3-0001Mk-UH
 for grub-devel@gnu.org; Wed, 13 Mar 2024 06:25:58 -0400
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 82E903F26A
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 10:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1710325547;
 bh=kTN4jvmjpgCVV1DVDa4NBgE4NnOhMiygoKALtPD52o8=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=sArhx/F9biKt0zlFbLzpldhc9IMyFEP8PXq/ggMYrE8Xt4xVJo6xD5gY+F0zfuDmA
 CTpiyXhSv61c71KRfzGeImuFnhFRztfpf9gGODzN8bRK1V58bFb6HjLES0pS8ZksKY
 +t9yGHc3Vctu+QHDez8k/PeqaKo+iQ1L0fdz2BFh6hkZSPgCc9/Q/qbXg/mK+/Orqb
 1paFsY8hdVLltBG90uMAfjYfgIeYgkAorojmTgTaQwIEzmFScJr1gAsGFyKbi9RbmI
 DuguFBiH9E6i0daqAVAYix/Z4u2CNSR5cPKrl+Z7LMB5QleetExmPiudU0i9F3WNgz
 55rlHi+hA15hQ==
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-6e4ee6e8e41so4937431a34.3
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 03:25:47 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710325546; x=1710930346;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kTN4jvmjpgCVV1DVDa4NBgE4NnOhMiygoKALtPD52o8=;
 b=o1FCcf2b2GiK6MQYYdqPHkIToOIky7Zu6ictmTrPmD6SkkLo+5KZD6Mb4ooAU/C36c
 8oK5bKaZMPxKnM3V+oTVv672s5rzgSL/wHlgUBVmLfoYqimAKEPjcQ+UIXMearPoeGks
 Ln1xFaIELixRmyzVP+lNoVM0znXkW/zpRnuvU+BGO5HIfnWPCS1E/Bi3rIBnoHKT0wxD
 GealF1yfZgzrKSZnYJqtbKMUwB+GojQycUDQCwyywCGJJ8MEmLtNdYj4ZvDww18iN0gu
 W34vTCaTlsnFSQPJ2S39KfzOWFnb9q2txa9j3mrSCtqzPCexvCKV6Nk1nqgr7UHnxOUF
 1JPw==
X-Gm-Message-State: AOJu0YxQF/N78Qrcg7XnylyKFL5Oi0MOK0N8Q4nXXb9tmYFRvEtAQksA
 ll10k4nrgwY4pFHlUoQoFkzs2Yg3mrbZM4rWTou0N8IuxZQTyyqCqkgF5+Bg04P0l4ZO5Tu4mkh
 UP46gjWrxYo98Pyny6WMu2eqpSwXcZzFTkk26ALtEQD/3K+4vNoEfMjNeE3gLGiq8KmloUnS/Ax
 4+3DB0B6KXOqOt4tZamRojIJm2k8EgSc3XOaHNzDdkUJjnIEQ=
X-Received: by 2002:a05:6870:2c8c:b0:221:c9ef:3e with SMTP id
 oh12-20020a0568702c8c00b00221c9ef003emr3028169oab.13.1710325546424; 
 Wed, 13 Mar 2024 03:25:46 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEb23Pt+PtrA8LBRm0Nn0LsI4g3DVV2dBRu151F2bRxAsSgszpal4LE+4CfhVvY7OC4CK1OeoT/XmmRAJu2EJk=
X-Received: by 2002:a05:6870:2c8c:b0:221:c9ef:3e with SMTP id
 oh12-20020a0568702c8c00b00221c9ef003emr3028162oab.13.1710325546087; Wed, 13
 Mar 2024 03:25:46 -0700 (PDT)
MIME-Version: 1.0
References: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
In-Reply-To: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Wed, 13 Mar 2024 10:25:35 +0000
Message-ID: <CAAfJHtotY-BhWN-3eA5O8S-D4XkzG=tTFyRUH7cXWHw4SUzxFQ@mail.gmail.com>
Subject: Re: Idea: Improve ext2 to allow for embedding
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.687,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_SORBS_WEB=1.5, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SGVsbG8sCgpEbyB5b3UgaGF2ZSBhIHByb3Bvc2VkIHVzZS1jYXNlIGZvciB0aGlzIGluIG1pbmQ/
Ck9uIE1CUiBkaXNrcyB0aGVyZSBpcyB1c3VhbGx5IGVub3VnaCBzcGFjZSBmb3IgY29yZS5pbWcg
YmVmb3JlIHRoZQpmaXJzdCBwYXJ0aXRpb24uCk9uIEdQVCB5b3UgY2FuIHNpbXBseSBjcmVhdGUg
YSBzby1jYWxsZWQgIkJJT1MgYm9vdCBwYXJ0aXRpb24iIHRvCnN0b3JlIGNvcmUuaW1nLgpCdXQg
aW4gZWl0aGVyLCBCSU9TIGlzIGEgbGVnYWN5IHBsYXRmb3JtLCBzbyBJIGRvdWJ0IG1hbnkgbmV3
IHVzZXJzIG9mCnRoaXMgd291bGQgZW1lcmdlLgoKQmVzdCByZWdhcmRzLApNYXRlCgpPbiBXZWQs
IE1hciAxMywgMjAyNCBhdCAxMDoyMuKAr0FNIERyLiBUaWxtYW5uIEJ1YmVjayA8dGlsbWFubkBi
dWJlY2tzLmRlPiB3cm90ZToKPgo+IEkgd291bGQgbGlrZSB0byBwcm9wb3NlIGEgY2hhbmdlIHRv
IEdSVUIgdG8gYWxsb3cgZW1iZWRkaW5nIChmc19lbWJlZCkKPiBvZiBjb3JlLmltZyBmb3IgZXh0
Mi8zLzQgaW50byB0aGUKPiBmaWxlc3lzdGVtLiBUaGlzIGFsbG93cyB0aGUgaW5zdGFsbGF0aW9u
IG9mIEdSVUIgaW50byBleHQyIHdpdGhvdXQgdGhlCj4gbmVlZCB0byB1c2UgKHVuc2FmZSkgYmxv
Y2sgbGlzdHMuCj4KPiBJdCB3aWxsIGJlIHJlYWxpemVkIHVzaW5nIHRoZSBpb2N0bChFWFQ0X0lP
Q19TV0FQX0JPT1QpIGludHJvZHVjZWQgaW50bwo+IExpbnV4IDMuMTAgaW4gMjAxMy4gVGhpcyBp
b2N0bCBiYXNpY2FsbHkgc3dhcHMgdGhlIGRhdGEgYmxvY2tzIG9mIHRoZQo+IGFzc29jaWF0ZWQg
ZmlsZSB3aXRoIHRoZSBFWFQyX0JPT1RfTE9BREVSX0lOTyBpbm9kZS4gQWZ0ZXIgdXNpbmcgdGhl
Cj4gaW9jdGwgdGhlIGNvZGUgb2YgY29yZS5pbWcgaXMgc3RvcmVkIGluIHRoZSBCT09UX0xPQURF
UiBpbmNvZGUgb2YgdGhlCj4gZmlsZXN5c3RlbSBhbmQgaXQgaXMgbm90IGFjY2Vzc2libGUgdG8g
ZmlsZSBzeXN0ZW0gdG9vbHMgYW55bW9yZS4gVGhpcwo+IGVuc3VyZXMsIHRoYXQgdGhlIGJvb3Qg
Y29kZSBpcyBzYWZlIGFuZCBpbnN0YWxsYXRpb24gaW50byBhIHBhcnRpdGlvbiBpcwo+IHBvc3Np
YmxlLgo+Cj4gV2hhdCB3b3VsZCB5b3UgdGhpbmsgYWJvdXQgdGhpcyBwcm9wb3NhbC4gQXJlIHlv
dSB3aWxsaW5nIHRvIGludGVncmF0ZQo+IHRoaXMsIGlmIEkgZGV2ZWxvcCB0aGlzIGZvciBHUlVC
Pwo+Cj4gQ2hhbmdlcyB3aWxsIGJlIGRvbmUgbWFpbmx5IGluIHNldHVwLmMgYW5kIGV4dDIuYwo+
Cj4gS2luZCByZWdhcmRzCj4gICAgIFRpbG1hbm4gQnViZWNrCj4KPiBfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0
Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
