Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFFAFD5C0D1
	for <grub-devel@archiver.kernel.org>; Tue, 16 Dec 2025 08:22:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vVQJU-0002Jt-PJ; Tue, 16 Dec 2025 03:21:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vVQJT-0002Jl-Kd
 for grub-devel@gnu.org; Tue, 16 Dec 2025 03:21:43 -0500
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vVQJR-0004Bx-PB
 for grub-devel@gnu.org; Tue, 16 Dec 2025 03:21:43 -0500
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5945510fd7aso3675443e87.0
 for <grub-devel@gnu.org>; Tue, 16 Dec 2025 00:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1765873300; x=1766478100; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=uIqpGKMjQ+cYz23IwUP5OjkQbmnWRQnlGdDyHhpOoZw=;
 b=HexVYrJu9Sy3OT/XE9CkwQybN4DfnjcAuHZmzYph52QRCroSbYhzRT9ld+7BrwLLv6
 mgt3zd3ll8xXcMaAkBD9gCElQ3rdLvreUG47x8TS5JpSqXPjGdJEAOvpk2OG6EmuWDhB
 xHBBXoYV/BirmF/66s811FDr1k2gBok/BggGgRpFRPxz0daGR6h56TPDrFOPW9rpLBZh
 oPgfpKQ1PsvkojEe2mGTUCLRSJjwTBHwcKUu8r43WG8h7coIQFM9gLoKvlCtiAwbrRAz
 CDhFMN7Oc9PuAVx/IsqaHhOk77xCd877FXC8ksJ7Bk+yoyIj6X92kiv5UdHkBOGRu+Qc
 Gzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765873300; x=1766478100;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=uIqpGKMjQ+cYz23IwUP5OjkQbmnWRQnlGdDyHhpOoZw=;
 b=bv3STBbxm+ldv3zxXf/JmeT59Q66I13uAKa8kSADSbHgXhN/ZBj7hm0h2NU66OBKpk
 InRateLW6mEHXJ595ZvzqmT1nAEPgs0hVDj0JVyUHmvVvJc4j0Le9RRoHWimVUMeeJVt
 IEnSW8ml5wUyR0d8EPWqqpTs6NHwH3F2k1H0UxLFIPuTqfOrdJurjH0fBGJFB3dHw19s
 xCpz+nRi9dQSEqWpvnO6CByKALun2VIXNkWFl+5SVb4jBEB+zunzW685z8G9Z6873t8P
 n55HPkmm8Pfxyy4AFQ28wYZO4rMoVsnx70i7eM80J421Ht5XlaqYG6bL4u680jQtQI6s
 24mQ==
X-Gm-Message-State: AOJu0YzYGh61zs3Rh2Mtf8b+by8s8+VzCW06v6FZ5tGWLsntzlZAkSIB
 bvTT6NjORpp68fWpkai4sBc0a+7AkKG3UuzjXi3P2nRhMSyBK6XLWUHKshclNEJLm2BGZmrISMR
 wnjaLE9d0Vlul/9kcrjFeEUDEJCFjbSd+Lo0v3WfWHg==
X-Gm-Gg: AY/fxX5jkrmlZlWleGSlTo+5/XI20wkjsKXaogJ3ceDHcqYt78d64K5tlT72f1t1+D2
 goxRq5x9s+bv3nOjZP/nWbYZTujN0JxQhP5/BCeEAoADYFyFV1z7HE3fdIyoh5t1ySEPkhDx1xg
 fl5sPq3zJkXaA00rsVdd8OSQukhKi3B5/5pYrKcHkgMHY3LO4N4S2UkWyAF3XvGf9UiSB+lWFsZ
 RIiy6G4fmvUqxwYwFkyC9pqykbrBPL/kObtBGVRpcUWndJxZr/Iq379ZQCDqBLR4l+4SLlFkLNx
 Mvl+50o=
X-Google-Smtp-Source: AGHT+IE2MGBpcGcVpOoytif6LkKTJQHOl+2sxNe/u2Mc2nUVMHDnlR9v+yfCC+QuQUTNNDzbiyPA1d9AXm5fbVS5JrE=
X-Received: by 2002:a05:6512:70e:b0:598:fb09:5360 with SMTP id
 2adb3069b0e04-598fb095367mr2748229e87.53.1765873299699; Tue, 16 Dec 2025
 00:21:39 -0800 (PST)
MIME-Version: 1.0
References: <20251212090050.2893967-1-radoslav.kolev@suse.com>
 <CAMw=ZnT09_uXWVn=hptJvxHGMzqMGRju6a4RH7p7sGbmazWfmw@mail.gmail.com>
In-Reply-To: <CAMw=ZnT09_uXWVn=hptJvxHGMzqMGRju6a4RH7p7sGbmazWfmw@mail.gmail.com>
Date: Tue, 16 Dec 2025 10:21:27 +0200
X-Gm-Features: AQt7F2oGExRf2slbePdS1XnBsLc3lzPuT9x6T0y3gNggCS2GjgOwQxDsjUnKGGE
Message-ID: <CAPZ8gQtA9Wrfuzha270_m54w8+6hSfsChtmi1NpdVxpwHYMfTQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] blsuki: Add support for the XBOOTLDR partition
To: Luca Boccassi <bluca@debian.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=radoslav.kolev@suse.com; helo=mail-lf1-x129.google.com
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
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, grub-devel@gnu.org,
 alec.r.brown@oracle.com, pjones@redhat.com, 93sam@debian.org,
 mlewando@redhat.com, lsandova@redhat.com, mate.kukri@canonical.com,
 julian.klode@canonical.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBEZWMgMTIsIDIwMjUgYXQgMToxN+KAr1BNIEx1Y2EgQm9jY2Fzc2kgPGJsdWNhQGRl
Ymlhbi5vcmc+IHdyb3RlOgo+IFllcyBpdCBpcyBleHRyZW1lbHkgaW1wb3J0YW50IHRvIGVuc3Vy
ZSB0aGUgYXV0b2Rpc2NvdmVyZWQgcGFydGl0aW9uCj4gaXMgb24gdGhlIHNhbWUgZGV2aWNlIGFz
IHRoZSBFU1Agd2hlcmUgdGhlIHJ1bm5pbmcgYm9vdGxvYWRlciB3YXMKPiBsb2FkZWQgZnJvbS4g
T3RoZXJ3aXNlIGJhZCB0aGluZ3MgY2FuIGhhcHBlbiAtIGZvciBleGFtcGxlLCBzb21lb25lCj4g
Y2FuIHBsdWcgaW4gYSB1c2IgZGlzayBhbmQgdHJpY2sgeW91IGludG8gYm9vdGluZyBzb21ldGhp
bmcgdGhhdCB5b3UKPiBuZXZlciBpbnRlbmRlZCB0by4gSXQncyBmdW5kYW1lbnRhbCBmb3IgYXV0
b2Rpc2NvdmVyeSBub3Qgb25seSBpbiBFRkkKPiBtb2RlLCBidXQgaW4gdXNlcnNwYWNlIGxhdGVy
LCBzbyBwbGVhc2UgZW5zdXJlIHRoaXMgcmVzdHJpY3Rpb24gaXMKPiByZXNwZWN0ZWQuCgpJIHdv
dWxkIHNheSBpbiBVRUZJIGNhc2UgdGhlIGJlc3QgYXBwcm9hY2ggaXMgZ2V0dGluZyB0aGUgZGV2
aWNlIG5hbWUKdmlhIGdydWJfZWZpX2dldF9sb2FkZWRfaW1hZ2UoKS0+ZGV2aWNlX2hhbmRsZS4g
SSdtIGp1c3Qgbm90IHN1cmUgaWYKdGhlIFhCT09UTERSIHBhcnRpdGlvbiBjYW4gYmUgdXNlZCBp
biBub24tVUVGSSBzeXN0ZW1zIHRoYXQgc3VwcG9ydApCTFMgKGxpa2UgczM5MD8pIGFuZCB3aGF0
IHdvdWxkIGJlIGEgd2F5IHRvIGhhbmRsZSB0aG9zZSBjYXNlcyBhcyB3ZWxsLgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
