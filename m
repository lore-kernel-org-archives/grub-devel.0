Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 48D70C25B77
	for <grub-devel@archiver.kernel.org>; Wed, 22 May 2024 05:45:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s9emy-0001aN-Ut; Wed, 22 May 2024 01:45:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s9emq-0001X9-QB
 for grub-devel@gnu.org; Wed, 22 May 2024 01:45:17 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s9emp-0007jf-54
 for grub-devel@gnu.org; Wed, 22 May 2024 01:45:16 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2e576057c56so52732271fa.3
 for <grub-devel@gnu.org>; Tue, 21 May 2024 22:45:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1716356713; x=1716961513; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=tG7/BfKYPqpd7qpBtuiU1L8aQ6eAshSmJABxVLX68P8=;
 b=E0BKA3SVX9JCScFSIMKj6NV54KBSKZw0XK+qgzyye4jHrpuwpD1chEq7c00728qB4N
 G6UHG+GVojYjFVPYrXPaoL95oThBEXByOLLbC4jL3VXt3hp/pCk6LenaAYNel1aeUe//
 k5Dp64qHN8Dt/WX55ZI63WU3MRjvoCQ+un1vVG/w09aLXFy1l7YF69F0FSQdnmsTnvmQ
 hvuIisRju69Hvodd4e4Lwp23Sqkq7aO+wEGk4O0SwDyJMMxGEbXXtZeZctBXKj5hnNHQ
 w4X5ddkVvd/WzmGURf2RgvKi1C7CGM2zKqEtlTM0V+xSmvoae6Art8popT7Qozl1sYEd
 MPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716356713; x=1716961513;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=tG7/BfKYPqpd7qpBtuiU1L8aQ6eAshSmJABxVLX68P8=;
 b=ol68BJBt1VdQe+ml3WRkrr+TM5nfo3g2GKuH0aHkLC1hdJKScVp/IB2TaV3nGKnr7s
 U4y44fGv73qn79AwFXkC55qoXyeZIAIlWU7UX0RWMO5zpt6dqWLA9WUFTQ0H1R9Tr57S
 088vUYzjDUMYCoDBsJwcxkyH2ppCwvODPxnBzOf85g5BuMJ6F01K0v1Y3Um5WRscK8Hz
 8Q7pa13XZVYQs44rSsSnj3FvM4L72FyBLVyTMjKir4LgYiqoq4XASxJFMhw3wGPMzjjg
 f4xZA2KrvKMEogWvNXqQyafUvODIUZ3NmDixIFmQjLUn9xD56z//t53ZjVkNaR0arxX7
 ahyw==
X-Gm-Message-State: AOJu0YxRK75HLWwn+v+dRZUrII6t+LZBgBsLFBvNO46QpJH5dbtGmfCs
 M1Z196JktDx/PPa1vEidYTTptB5/7xA2VczmzRWCdfr9X6y1uXdv7VzesVcCySY=
X-Google-Smtp-Source: AGHT+IH1hT4N7aQVlE/jjYQ8Vhyxe+cbVTkxTU60Jq71BtC17vp3NrDqXHPENBnxC3sNA9i0NBewew==
X-Received: by 2002:a2e:7805:0:b0:2d8:9d8c:9533 with SMTP id
 38308e7fff4ca-2e9496b1cd4mr4273251fa.53.1716356712578; 
 Tue, 21 May 2024 22:45:12 -0700 (PDT)
Received: from GaryLaptop (111-240-150-31.dynamic-ip.hinet.net.
 [111.240.150.31]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-6f4d2ae2fcasm21684557b3a.123.2024.05.21.22.45.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 May 2024 22:45:12 -0700 (PDT)
Date: Wed, 22 May 2024 13:45:08 +0800
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 1/3] Import libgcrypt 1.10.3
Message-ID: <20240522054508.rgsvheqzjqaqw72c@GaryLaptop>
References: <20240516182743.2350-1-phcoder@gmail.com>
 <20240521073230.gcfdsya6uyitbmdx@GaryLaptop>
 <CAEaD8JP=jHsZ7NrFHBmcuuWQAoHypbzr9wKfq1tVpFSkadjDkw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JP=jHsZ7NrFHBmcuuWQAoHypbzr9wKfq1tVpFSkadjDkw@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXkgMjEsIDIwMjQgYXQgMDE6MzY6MThQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gSSB0aGluayBhdCBsZWFzdCBBVVRIT1JTIGFuZCBDT1BZ
SU5HIHNob3VsZCBiZSBpbmNsdWRlZC4KSSBzZWUgdGhlIHBvaW50IHRvIGtlZXAgQVVUSE9SUyBh
bmQgQ09QWUlORyBidXQgb3RoZXIgbGlicmFyeSBzdWNoCm1pbmlsem8gb25seSBjb3BpZXMgdGhl
IGVzc2VudGlhbCAuYy8uaCBmaWxlcy4gCgo+IFJlc3QgaXMgZm9yIHRoZSBlYXNlIG9mIHVwZGF0
ZSBpbiB0aGUgZnV0dXJlLgpUaG9zZSB1bnVzZWQgZmlsZXMgc2VlbSBub3QgdmVyeSBoZWxwZnVs
IGZvciB0aGUgZnV0dXJlIHVwZGF0ZS4gSU1ITywKd2hhdCB3ZSBuZWVkIGlzIGhvdyBsaWJnY3J5
cHQgaXMgaW1wb3J0ZWQsIHNvIHRoYXQgZGV2ZWxvcGVycyBjYW4gcmVwcm9kdWNlCnRoZSBjb2Rl
IGFuZCBmb2xsb3cgdGhlIHN0ZXBzIHRvIHVwZGF0ZSBpbiB0aGUgZnV0dXJlLgoKVGhhbmtzLAoK
R2FyeSBMaW4KCj4gCj4gTGUgbWFyLiAyMSBtYWkgMjAyNCwgMTA6MzIsIEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPiBhIMOpY3JpdCA6Cj4gCj4gPiBIaSBWbGFkaW1pciwKPiA+Cj4gPiBPcmlnaW5h
bGx5LCB0aGVyZSBhcmUgb25seSBjaXBoZXIsIG1waSwgYW5kIHNyYyBpbiB0aGUgbGliZ2NyeXB0
Cj4gPiBkaXJlY3RvcnksIGJ1dCB0aGUgdW5uZWNlc3Nhcnkgc3R1ZmYsIGUuZy4gQVVUSE9SUywg
Q09QWUlORywgYnVpbGQtYXV4LAo+ID4gdGVzdHMsIGV0Yy4sIHdhcyBhZGRlZCBhbmQgYmxvYXRl
ZCB0aGUgc2l6ZSBvZiB0aGUgcGF0Y2guIENvdWxkIHlvdQo+ID4gcmVtb3ZlIHRoZW0gYW5kIG9u
bHkga2VlcCB0aGUgbmVjZXNzYXJ5IGZpbGVzPwo+ID4KPiA+IFRoYW5rcywKPiA+Cj4gPiBHYXJ5
IExpbgo+ID4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
