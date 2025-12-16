Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3837AD5C0D6
	for <grub-devel@archiver.kernel.org>; Tue, 16 Dec 2025 08:14:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vVQBy-0000fe-BE; Tue, 16 Dec 2025 03:13:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vVQBs-0000fC-1Z
 for grub-devel@gnu.org; Tue, 16 Dec 2025 03:13:53 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vVQBp-0002Di-Ml
 for grub-devel@gnu.org; Tue, 16 Dec 2025 03:13:51 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-37fd6e91990so27450951fa.3
 for <grub-devel@gnu.org>; Tue, 16 Dec 2025 00:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1765872826; x=1766477626; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HIwVtfITgXBZFb5tYCu4f2kiAnoiXSRRwsq0dbwpEgc=;
 b=eCW+YW0fXl28QQK7oIRDD0UB0ebh0Q3433/k8OKpDlGeKK8n0sLyshY9uyMg2Vs+LY
 1Ri9SV2l4tStn9HczgaFWE11YQe21SJT1I3u6cTj/CUqq56CT4/rfxstuIqKHcBgrShA
 xuJyWEwG+gv4HEuptlq+VC9No6EoKA8EdiJoXiVcekIt2jNxK41vhqTcQeCuZgmwDRIx
 9Q0/gOyDjsSN8YalpAFIi5qJXXb1UYtv0DGGgbdhRag3SkNXrx5klax9ocWz/ycX3Nyg
 O1dyPttdeeSdiNaphq4wNcnrIrTZlHw8a07GLkbNUIkPYXooViSedpeG2hxtd/sgKiyo
 fc1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765872826; x=1766477626;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=HIwVtfITgXBZFb5tYCu4f2kiAnoiXSRRwsq0dbwpEgc=;
 b=NX6Ge3kdTuEof6FCCJftk02DaqD9TZZMFv2nG2LvA2HZ28fGCwtE/ITvfCWtzag1AW
 FthHd/8Vs1uKuFKR3WRBb5eyqoGjhZyluofFtlazHnRxHLwgNkpaMRBy+kgsAjinboPb
 86yTGOSzk9eq6Z74swYq1hvth7SFnu5gJur5raWwyRHGcfvEQr+FuYJKv95tJCoJjomE
 kG+3FG5Z5UXysCDx4M8dIa82riGyxpgMX10SOQvZGRJL157NArcffXye+bUc/PdEoZTm
 Y+7uz1A7JmpdO6/+19vFHDODmXIetEk0BiwvrD1r/GaOS4+TrZiouKrDSXjDezGIAums
 ol6g==
X-Gm-Message-State: AOJu0YzR1vEBqD1stUYmOWj2CatejRW7vQC+f72h2JgbG8kuKtA97tTP
 JYtvN2B+mvGteBzk/jyIfR3dFvti6OTBpn4xyJVM6uSDx53sL1zm524bjZm42TtJee3esMq8Nwh
 T1+XbnPwbiFnNQ7SrnDczARfxFrA/F/qCZq/dugKFmw==
X-Gm-Gg: AY/fxX6oltsUy2tNJ8CxRTeNJulqdIzJqBWFRhnINkbzEFyxkaxAGFq3N2k8oOTy3fj
 SvtLk5kA52CxgfhaL3D3S8CsAj4fK/WlcFPEi9BssIYf3+3xNNezORrrgaN5bRBFVp8TNuP0adm
 wZl87KWpHq/UzIFrGcUqD8O1zcEwTQCAIPR8YLy/qvHdZ64cTMvz5HPMUr5tQCatudKcW201zEv
 y6WP0fkLtNTr+9btsZrH9hn1xydamSYNhvTDmAoHMq3ymk7VFDRJEHtRPbuB5GjUqSIjtyc
X-Google-Smtp-Source: AGHT+IF2SltHPq2DAaU3iaBQgzQo6CO2Ue9ChXTEdmaIUbZJJmZgLi4xNeh+lD2fbGmMOZll1+X95yOeg6/u7cyzmBU=
X-Received: by 2002:a2e:a913:0:b0:37a:421c:cc50 with SMTP id
 38308e7fff4ca-37fd08bebdemr42496301fa.33.1765872825627; Tue, 16 Dec 2025
 00:13:45 -0800 (PST)
MIME-Version: 1.0
References: <20251212090050.2893967-1-radoslav.kolev@suse.com>
 <CAEg-Je9bRsksXFtXg7_dD-uJaR0TnBT_udvmNZpJuLp3PSgRrg@mail.gmail.com>
In-Reply-To: <CAEg-Je9bRsksXFtXg7_dD-uJaR0TnBT_udvmNZpJuLp3PSgRrg@mail.gmail.com>
Date: Tue, 16 Dec 2025 10:13:33 +0200
X-Gm-Features: AQt7F2pRhp5njr3a5jKc3kksN4q9vzgrtiE8Oh6xdn11khEXGOi8XPwcFH9hVOw
Message-ID: <CAPZ8gQuZw0sEFYQgTwzX8s1aNGa-O8SJ8sUdt2dMtreuGBLEhQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] blsuki: Add support for the XBOOTLDR partition
To: Neal Gompa <ngompa13@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=radoslav.kolev@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, alec.r.brown@oracle.com,
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBEZWMgMTIsIDIwMjUgYXQgMToxMeKAr1BNIE5lYWwgR29tcGEgPG5nb21wYTEzQGdt
YWlsLmNvbT4gd3JvdGU6Cj4gV291bGQgaXQgYmUgd29ydGggaXQgdG8gY29uc2lkZXIgYWxzbyBz
ZWFyY2hpbmcgdGhlIFJPT1Qgdm9sdW1lIHRvbwo+IChpbiAvYm9vdC9sb2FkZXIvZW50cmllcykg
c2ltaWxhcmx5IHRvIFhCT09UTERSLCBlc3BlY2lhbGx5IGluIHRoZQo+IGNhc2Ugd2hlcmUgL2Jv
b3QgaXMgcGFydCBvZiB0aGUgbWFpbiBkaXNrIHZvbHVtZT8gVGhpcyBjYXNlIGV4aXN0cyBpbgo+
IEZlZG9yYSBDbG91ZCAoRjQ0KyBhcyBhIEJ0cmZzIHN1YnZvbHVtZVsxXSksIFJIRUwgKFJIRUwx
MCsgYXMgYSBmb2xkZXIKPiBpbiB0aGUgcm9vdCBYRlMgdm9sdW1lWzJdKSwgYW5kIFNVU0UgZGlz
dHJpYnV0aW9ucyAod2hlcmUgL2Jvb3QgaXMgYQo+IGZvbGRlciBpbiB0aGUgcm9vdCBzdWJ2b2x1
bWUgYW5kIGNvbnRlbnRzIG9mIGl0IGFyZSBzdWJ2b2x1bWVzWzNdKS4KPgo+IEl0J3Mgbm93IGNv
bW1vbiBlbm91Z2ggdGhhdCBiYXNpYyBhdXRvZGlzY292ZXJ5IG9mIHRob3NlIGNhc2VzIG1ha2Vz
Cj4gc2Vuc2UgdG8gYmUgYWJsZSB0byBjb25zaWRlci4KCk15IGxvZ2ljIGhhcyBiZWVuIHRvIGtl
ZXAgYXMgY2xvc2UgdG8gdGhlIHNwZWMgYXMgcG9zc2libGUgaWYgdGhlCmJsc2NmZyBjb21tYW5k
IGlzCmNhbGxlZCB3aXRoIG5vIHBhcmFtZXRlcnMuIFNjZW5hcmlvcyBsaWtlIHRoZSBhYm92ZSBj
YW4gYmUgaGFuZGxlZAp1c2luZyB0aGUgLS1wYXRoCnBhcmFtZXRlci4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
