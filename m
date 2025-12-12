Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E5E6D4417D
	for <grub-devel@archiver.kernel.org>; Fri, 12 Dec 2025 11:17:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vU198-0006AB-3b; Fri, 12 Dec 2025 06:17:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1vU192-000697-21
 for grub-devel@gnu.org; Fri, 12 Dec 2025 06:17:10 -0500
Received: from mail-yx1-f42.google.com ([74.125.224.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1vU18y-0003eV-BA
 for grub-devel@gnu.org; Fri, 12 Dec 2025 06:17:06 -0500
Received: by mail-yx1-f42.google.com with SMTP id
 956f58d0204a3-641e9422473so994628d50.2
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 03:17:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765538222; x=1766143022;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=x56zTsUukwNiLmKCGT7ICO/wuHmm+AQqKeIkxeRKb4A=;
 b=EQed4FR+i+NVKKI6jpWGjzFMFM3MVaMBBDxZSEuttGz8gqtC4tAFmq80txSMdRCfmX
 bT+qk+Trt0aUNe1ogigoblNWruE2IAVYXhpNkge2O9FAy22jIGvYHuhE6G9QeAwNPpPU
 BOZa7QM+ZFzQ9FUq8JVbEZEZAG7U73l73eay+lW07FGKeXNpSV4f5+657ku1414pbI1T
 tT20BOeT8sUybrBc1olkjgNRYVK8asueIJliRQM5Xtn9ZQlzUcJiGfNkpZsK9Fdemj/d
 OcxwvlNP+G4luWT1To6+ZEyLb5v5it6LljJSqvT/ghWdJS6FjEleXyh4ip/AeJS4lfWL
 RweQ==
X-Gm-Message-State: AOJu0YxZnt0ZxrBRepfUuuNvNM3+89y1/O6N08pxoq03/0xw+xWAeV8t
 FgJalN0sUrk/ON6MsIc0YPpVt/wVWp3dxSDzPcX/HIR5rMOhOOWO7z9Ntcj8R++U
X-Gm-Gg: AY/fxX4U7G9qB1lvGxXuxC+XxeAqs/95VPRn77z8Qaa9CHPufPjAJe9/gnn7pNIbBvR
 O8cWVkHVQ2F2ZafPKqpDXqEtm7pcLYjE7z2JKV4MkgNuLnEvDz6UckgtMSLTSH1DSFYQWW9wJL/
 ZW1w4+g0kp2elZoZOvH+0vXup+VZLumblcBVDm+iMYq5q6YPWB6LMTDSRvnIsRGoDQIYgli+ISs
 bprUfdmdpAMibyPxG7mkidcdub7FasUh2Aqeiu4TJ9BDiY1QhSv1weYkk2uMmeI4rSJFuiNyfdH
 yeuTOeHLe/oIpcy+6ohw9ZEZOEO0UKHYNdCBistMrxoKi3PeGatnaBgNhYT7yi3ljWEBtj9P14/
 iMtPUx9tpKy0TjO0SRGRZRGVOSFZu2xJndbo06Wkr+pwzpu4v45NcHyBcHzMB1dICkYv4vlER4b
 zU/em0ZANTOBfJ7aDjhet8lglqRpuohu13JHWIVBiEyJ4DR0I=
X-Google-Smtp-Source: AGHT+IEEcGMYA85Pf5B+wWRDas3HxANawaVN1BZ+xqGJ3yWFvCGobSIT0oYiSYfKOUn/XAdWOOiUVA==
X-Received: by 2002:a05:690c:4988:b0:787:ed2a:79df with SMTP id
 00721157ae682-78e66caa9afmr29654827b3.10.1765538221451; 
 Fri, 12 Dec 2025 03:17:01 -0800 (PST)
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com.
 [209.85.128.182]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-78e69fd18basm3674037b3.4.2025.12.12.03.17.01
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 12 Dec 2025 03:17:01 -0800 (PST)
Received: by mail-yw1-f182.google.com with SMTP id
 00721157ae682-78c2e5745bdso10336367b3.0
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 03:17:01 -0800 (PST)
X-Received: by 2002:a05:690c:3681:b0:78d:7307:76a4 with SMTP id
 00721157ae682-78e66caaeaemr29012737b3.11.1765538220904; Fri, 12 Dec 2025
 03:17:00 -0800 (PST)
MIME-Version: 1.0
References: <20251212090050.2893967-1-radoslav.kolev@suse.com>
In-Reply-To: <20251212090050.2893967-1-radoslav.kolev@suse.com>
From: Luca Boccassi <bluca@debian.org>
Date: Fri, 12 Dec 2025 11:16:49 +0000
X-Gmail-Original-Message-ID: <CAMw=ZnT09_uXWVn=hptJvxHGMzqMGRju6a4RH7p7sGbmazWfmw@mail.gmail.com>
X-Gm-Features: AQt7F2pJjthwmneY32dcfKyHWYeGoE6tp0L0T2AMCfOQ1LSQXGqsbC9na4b8ImY
Message-ID: <CAMw=ZnT09_uXWVn=hptJvxHGMzqMGRju6a4RH7p7sGbmazWfmw@mail.gmail.com>
Subject: Re: [PATCH 0/2] blsuki: Add support for the XBOOTLDR partition
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, pjones@redhat.com, 
 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com, 
 mate.kukri@canonical.com, julian.klode@canonical.com
Received-SPF: pass client-ip=74.125.224.42;
 envelope-from=luca.boccassi@gmail.com; helo=mail-yx1-f42.google.com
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

T24gRnJpLCAxMiBEZWMgMjAyNSBhdCAwOTowMSwgUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2Lmtv
bGV2QHN1c2UuY29tPiB3cm90ZToKPgo+IFRoZSBkZWZhdWx0IEVTUCBwYXJ0aXRpb24gb24gc29t
ZSBzeXN0ZW1zIGlzIGxpbWl0ZWQgaW4KPiBzcGFjZSBhbmQgc3RvcmluZyBhIG51bWJlciBvZiBr
ZXJuZWwgYW5kIGluaXRyZCBpbWFnZXMKPiBjYW4gZmlsbCBpdCB1cCBxdWlja2x5Lgo+Cj4gSXQn
cyBub3QgYWx3YXlzIHByYWN0aWNhbCB0byBpbmNyZWFzZSB0aGUgc2l6ZSBvZiB0aGUKPiBleGlz
dGluZyBFU1AsIHNvIHRoZSBCb290IExvYWRlciBTcGVjIGRlZmluZXMgYSBuZXcgRXh0ZW5kZWQK
PiBCb290IExvYWRlciBQYXJ0aXRpb24gKFhCT09UTERSKSB3aXRoIEdQVCB0eXBlIEdVSUQgb2YK
PiBiYzEzYzJmZi01OWU2LTQyNjItYTM1Mi1iMjc1ZmQ2ZjcxNzIgdG8gYmUgc2VhcmNoZWQgZm9y
IEJMUwo+IGVudGllcyBhbmQgVUtJcyBpbiBhZGRpdGlvbiB0byB0aGUgRVNQLgo+Cj4gQ3VycmVu
dGx5IHNlYXJjaGluZyBmb3IgdGhpcyBwYXJ0aXRpb24gaXMgYmFzZWQgb24gdGhlICRyb290Cj4g
dmFyaWFibGUsIGJ1dCB0aGUgc3BlYyByZXF1aXJlcyBmb3IgdGhpcyBwYXJ0aXRpb24gdG8gYmUg
b24gdGhlIHNhbWUKPiBkZXZpY2UgYXMgdGhlIEVTUC4gSW4gbWFueSBjYXNlcyB0aGF0IHdvdWxk
IGJlIHRoZSBjYXNlIGZvciAkcm9vdCwgYnV0Cj4gdGhlcmUgbWF5IGJlIGV4Y2VwdGlvbnMuIEFm
dGVyIGxvb2tpbmcgaW50byBpdCBhIGJpdCBJJ20gdGhpbmtpbmcgaXQgbWF5IGJlCj4gYmV0dGVy
IGluIHRoaXMgY2FzZSB0byBzZWxlY3QgdGhlIGRldmljZSB0byBzZWFyY2ggYmFzZWQgb24gJGNt
ZHBhdGggaW5zdGVhZAo+IFBsZWFzZSBsZXQgbWUga25vdyB5b3VyIG9wcGluaW9uIG9uIHRoaXMu
CgpZZXMgaXQgaXMgZXh0cmVtZWx5IGltcG9ydGFudCB0byBlbnN1cmUgdGhlIGF1dG9kaXNjb3Zl
cmVkIHBhcnRpdGlvbgppcyBvbiB0aGUgc2FtZSBkZXZpY2UgYXMgdGhlIEVTUCB3aGVyZSB0aGUg
cnVubmluZyBib290bG9hZGVyIHdhcwpsb2FkZWQgZnJvbS4gT3RoZXJ3aXNlIGJhZCB0aGluZ3Mg
Y2FuIGhhcHBlbiAtIGZvciBleGFtcGxlLCBzb21lb25lCmNhbiBwbHVnIGluIGEgdXNiIGRpc2sg
YW5kIHRyaWNrIHlvdSBpbnRvIGJvb3Rpbmcgc29tZXRoaW5nIHRoYXQgeW91Cm5ldmVyIGludGVu
ZGVkIHRvLiBJdCdzIGZ1bmRhbWVudGFsIGZvciBhdXRvZGlzY292ZXJ5IG5vdCBvbmx5IGluIEVG
SQptb2RlLCBidXQgaW4gdXNlcnNwYWNlIGxhdGVyLCBzbyBwbGVhc2UgZW5zdXJlIHRoaXMgcmVz
dHJpY3Rpb24gaXMKcmVzcGVjdGVkLiBUaGFua3MKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
