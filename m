Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B602D4417D
	for <grub-devel@archiver.kernel.org>; Fri, 12 Dec 2025 11:18:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vU1A4-0006SD-R2; Fri, 12 Dec 2025 06:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1vU1A2-0006Ru-1C
 for grub-devel@gnu.org; Fri, 12 Dec 2025 06:18:10 -0500
Received: from mail-yw1-f176.google.com ([209.85.128.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1vU1A0-0004z1-5Z
 for grub-devel@gnu.org; Fri, 12 Dec 2025 06:18:09 -0500
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-78ab03c30ceso9928727b3.2
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 03:18:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765538287; x=1766143087;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=w++7yJaWXhQbCUXeJK8q9ub/RYXePUrwlIzCihD+DNw=;
 b=hzxfb4RNbZb2xnJqsE/iT+11bpUKIqQqrSa9eCbFsC/CXq5aeLSTIk6nvl5s9Lnk31
 l06wum1I+4NbWqP0TTGn+PGYOCw1E2SvSrfGc7M6oRACCviexPMAG0oL4LDTdkW0kiie
 txzrNvMlskqCpJh9BwxN8kO/Kv8wYEwiUbQD94cTdXhGstfz/xoCX6FMx8crPZiQs+nl
 VWd7j6fAVB0japW8pwn+4BTwAqqKlMNHZDWS1UT7Cgp1o0I8x3og/44nl7sXoPQPyIl3
 Woh/TBwH9PVCMcSdImOKvWM6qmahjKAnIP4+jqiPeg90aPnvkl27gM2t8MacA/CFRFST
 tjyw==
X-Gm-Message-State: AOJu0YwOB4RAWPIvTnweA9HBVWCDO4tGt8iaQwZmRS2AAA+voYijVQm/
 XTJzmaERdIX80LoStwRmVwkcLJwReZcDyZKWe5eahRKveTe8Ghbl1uJo9dvDaVS8
X-Gm-Gg: AY/fxX6UhfGwRDGeia8/PzRgFVHrMua8J4d2RYCypflF7XmEP19TrISyaUfW1kOOyoe
 mBfX7Hg2jJfK/5qqc/AtqojtBND5ZEqLWMHQdzs9zrIInKwDiJhZCr0zZaXqWfufDfSkOMIBS+R
 98pXuD5WRKOHT4+U6ojg+QgFvjF4I/dO9xJJFM66xzBceBQbnRV+20FmUkpKk5A3Ohn0XOgym9W
 oTq5b/y0JmtD1Hz4BBcGMWqdzl7kHbtdiw4OFgfbS/OaZsXrDxjgePe7XSvwt3MO2j+L39MsjqP
 yifF2vsGXn/CsGCKnOvQOhg9iQMHVCtRd+8TtXuRHPRCAxTMC+0EJA7ZR5apqjwWWFaEPMdc5+d
 CeK3Za4HjrXUWgYnhLrcs1w2BQZsBrA5PkH9W71O5As7b0tz4Ackua9xWvfWgRqHhnzQVBZlZyf
 5RQsS+VxaCkdJiVW1TfhiNfv+OVJXX+k0GYHQDevc0KyI=
X-Google-Smtp-Source: AGHT+IF7Yr9rLMN5nSmVo51f65UYdfZ4EIh2D8tWwq9HJuKBoHbHW0Wala7LYXkfW+Zmmlkm4564lg==
X-Received: by 2002:a05:690c:6c0a:b0:786:a8bd:3511 with SMTP id
 00721157ae682-78e6694cfbdmr15310567b3.4.1765538286709; 
 Fri, 12 Dec 2025 03:18:06 -0800 (PST)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com.
 [74.125.224.41]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-78e69fd11dcsm3692077b3.8.2025.12.12.03.18.06
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 12 Dec 2025 03:18:06 -0800 (PST)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-6420c08f886so1379598d50.3
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 03:18:06 -0800 (PST)
X-Received: by 2002:a05:690e:4106:b0:644:71f7:a9ee with SMTP id
 956f58d0204a3-64555680bc7mr997836d50.97.1765538286046; Fri, 12 Dec 2025
 03:18:06 -0800 (PST)
MIME-Version: 1.0
References: <20251212090050.2893967-1-radoslav.kolev@suse.com>
 <CAEg-Je9bRsksXFtXg7_dD-uJaR0TnBT_udvmNZpJuLp3PSgRrg@mail.gmail.com>
In-Reply-To: <CAEg-Je9bRsksXFtXg7_dD-uJaR0TnBT_udvmNZpJuLp3PSgRrg@mail.gmail.com>
From: Luca Boccassi <bluca@debian.org>
Date: Fri, 12 Dec 2025 11:17:54 +0000
X-Gmail-Original-Message-ID: <CAMw=ZnTuS3XO4ixkF05pQ7NMj02GdmUs908Z7y2RmNUz=o5wMw@mail.gmail.com>
X-Gm-Features: AQt7F2pJ5gt8dci-EsNaYJTMQ2g3YWkKuUq1a2PeZJL6lIt0Xh8MCbJ2FUrRkv8
Message-ID: <CAMw=ZnTuS3XO4ixkF05pQ7NMj02GdmUs908Z7y2RmNUz=o5wMw@mail.gmail.com>
Subject: Re: [PATCH 0/2] blsuki: Add support for the XBOOTLDR partition
To: Neal Gompa <ngompa13@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com, 
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com, 
 mate.kukri@canonical.com, julian.klode@canonical.com
Received-SPF: pass client-ip=209.85.128.176;
 envelope-from=luca.boccassi@gmail.com; helo=mail-yw1-f176.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_BL_SPAMCOP_NET=1.347,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gRnJpLCAxMiBEZWMgMjAyNSBhdCAxMToxMSwgTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwu
Y29tPiB3cm90ZToKPgo+IE9uIEZyaSwgRGVjIDEyLCAyMDI1IGF0IDQ6MDLigK9BTSBSYWRvc2xh
diBLb2xldiB2aWEgR3J1Yi1kZXZlbAo+IDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+ID4K
PiA+IFRoZSBkZWZhdWx0IEVTUCBwYXJ0aXRpb24gb24gc29tZSBzeXN0ZW1zIGlzIGxpbWl0ZWQg
aW4KPiA+IHNwYWNlIGFuZCBzdG9yaW5nIGEgbnVtYmVyIG9mIGtlcm5lbCBhbmQgaW5pdHJkIGlt
YWdlcwo+ID4gY2FuIGZpbGwgaXQgdXAgcXVpY2tseS4KPiA+Cj4gPiBJdCdzIG5vdCBhbHdheXMg
cHJhY3RpY2FsIHRvIGluY3JlYXNlIHRoZSBzaXplIG9mIHRoZQo+ID4gZXhpc3RpbmcgRVNQLCBz
byB0aGUgQm9vdCBMb2FkZXIgU3BlYyBkZWZpbmVzIGEgbmV3IEV4dGVuZGVkCj4gPiBCb290IExv
YWRlciBQYXJ0aXRpb24gKFhCT09UTERSKSB3aXRoIEdQVCB0eXBlIEdVSUQgb2YKPiA+IGJjMTNj
MmZmLTU5ZTYtNDI2Mi1hMzUyLWIyNzVmZDZmNzE3MiB0byBiZSBzZWFyY2hlZCBmb3IgQkxTCj4g
PiBlbnRpZXMgYW5kIFVLSXMgaW4gYWRkaXRpb24gdG8gdGhlIEVTUC4KPiA+Cj4gPiBDdXJyZW50
bHkgc2VhcmNoaW5nIGZvciB0aGlzIHBhcnRpdGlvbiBpcyBiYXNlZCBvbiB0aGUgJHJvb3QKPiA+
IHZhcmlhYmxlLCBidXQgdGhlIHNwZWMgcmVxdWlyZXMgZm9yIHRoaXMgcGFydGl0aW9uIHRvIGJl
IG9uIHRoZSBzYW1lCj4gPiBkZXZpY2UgYXMgdGhlIEVTUC4gSW4gbWFueSBjYXNlcyB0aGF0IHdv
dWxkIGJlIHRoZSBjYXNlIGZvciAkcm9vdCwgYnV0Cj4gPiB0aGVyZSBtYXkgYmUgZXhjZXB0aW9u
cy4gQWZ0ZXIgbG9va2luZyBpbnRvIGl0IGEgYml0IEknbSB0aGlua2luZyBpdCBtYXkgYmUKPiA+
IGJldHRlciBpbiB0aGlzIGNhc2UgdG8gc2VsZWN0IHRoZSBkZXZpY2UgdG8gc2VhcmNoIGJhc2Vk
IG9uICRjbWRwYXRoIGluc3RlYWQKPiA+IFBsZWFzZSBsZXQgbWUga25vdyB5b3VyIG9wcGluaW9u
IG9uIHRoaXMuCj4gPgo+ID4gTW9yZSBkYXRhaWxzIGNhbiBiZSBmb3VuZCBhdCAgaHR0cHM6Ly91
YXBpLWdyb3VwLm9yZy9zcGVjaWZpY2F0aW9ucy9zcGVjcy9ib290X2xvYWRlcl9zcGVjaWZpY2F0
aW9uLwo+ID4KPiA+IFJhZG9zbGF2IEtvbGV2ICgyKToKPiA+ICAgYmxzdWtpOiBzY2FuIFhCT09U
TERSIHBhcnRpdGlvbiBmb3IgQkxTL1VLSXMgaWYgaXQgZXhpc3RzCj4gPiAgIGJsc3VraTogc2Vh
cmNoIGRlZmF1bHQgbG9jYXRpb24gb24gWEJPT1RMRFIgcGFydGl0aW9uLCBldmVuIGlmIGVudHJp
ZXMKPiA+ICAgICBmb3VuZCBvbiBFU1AKPiA+Cj4gPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3Vr
aS5jICB8IDk1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLQo+ID4gIGluY2x1
ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmggfCAgNyArKysKPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDkz
IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCj4gPgo+ID4gLS0KPiA+IDIuNTEuMQo+ID4K
Pgo+IFdvdWxkIGl0IGJlIHdvcnRoIGl0IHRvIGNvbnNpZGVyIGFsc28gc2VhcmNoaW5nIHRoZSBS
T09UIHZvbHVtZSB0b28KPiAoaW4gL2Jvb3QvbG9hZGVyL2VudHJpZXMpIHNpbWlsYXJseSB0byBY
Qk9PVExEUiwgZXNwZWNpYWxseSBpbiB0aGUKPiBjYXNlIHdoZXJlIC9ib290IGlzIHBhcnQgb2Yg
dGhlIG1haW4gZGlzayB2b2x1bWU/CgpObywgYXMgdGhhdCBpcyB2ZXJ5IGV4cGxpY2l0bHkgYWdh
aW5zdCB0aGUgc3BlY2lmaWNhdGlvbiwgc28gaXQgZG9lcwpub3QgYmVsb25nIGluIHRoZSBibHN1
a2kgbW9kdWxlLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
