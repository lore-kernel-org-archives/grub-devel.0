Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E687AC25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 19:08:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAaGn-0007R4-By; Fri, 24 May 2024 15:08:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sAaGi-0007Ps-LD
 for grub-devel@gnu.org; Fri, 24 May 2024 15:07:57 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sAaGf-0004Hc-R3
 for grub-devel@gnu.org; Fri, 24 May 2024 15:07:56 -0400
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com
 [209.85.161.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 31D073F847
 for <grub-devel@gnu.org>; Fri, 24 May 2024 19:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716577671;
 bh=5Cy1e/QoEGslWY2TM3o9tD/h1jsRjtUe5NUiRZvq9qI=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=N1rMqSIqCOqD4pV/Dz4yRNcD2b5fDAHFbvzj3Ugdj3Rb/KnfJ6AWYdZ7jt/Z+6TL0
 RYbRbe5xaaTR/tRX7kA9X4VrooDVt8/Rk3T8XrJFJlzQcImdLa/Gf8XWMs083XSn66
 4edUzddRdCa2TBUSCW9WvEBqkK4RSg3TfXu2wdVz4UVLwESjMjfzkRvLF5tk0tpLX/
 6xa3dVlqxSQ0yImMQf8mKv5BQpcYbnvWD82p49RW5Gjhx8fX0B2jyg0heO+XkNB+P/
 Aj0FoQCpGFlAhlXMuHknY81dqAh0upajRy/kpq3U2HldFXB/PmOmML04UqmMpMrZVz
 5AXpS8gvzrsIQ==
Received: by mail-oo1-f71.google.com with SMTP id
 006d021491bc7-5b953e5f483so1526570eaf.2
 for <grub-devel@gnu.org>; Fri, 24 May 2024 12:07:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716577670; x=1717182470;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5Cy1e/QoEGslWY2TM3o9tD/h1jsRjtUe5NUiRZvq9qI=;
 b=lNekissF/3eTx3Us+BFV5sFOg6sMjaJfw25OH0GdJmT4aoghwf1GZeuWKAW2OT2W3a
 y+B2+OrrY4X+Ra7CVJHLR2hC1ZDTp036utXtljZSmEs7vGcp2TikEZ4W5oYGmIJE9IG4
 jwKqzk2wrQUR+2/+Lk1jOJyuf5sPKmdm4Hn9Tc8T4Q6vq3Ltp4LYDg7STpgBIr1EhKcd
 var1LL2WnxauWnLRk9QWhKMTyIW+juxn56/kMCToH8YJZVyyvcyMK/kZbbGiDQddYG8Q
 RLcPh5mVlxgLIXiC9ee4bazBxtyxCSRzETBbuCIIvqIGnxJW9S4pDX4DGTrluATMxMjg
 X2bA==
X-Gm-Message-State: AOJu0Yxx7ZTLHm3I+c8Gm4bhXL1yWknL8pdnGdArPAOXy00G3N3rsRtM
 iyH42FueeHdyBKCaQfkl7Z4cfxAkmsFYMVf7gB9EslScZkpLjjFp6c8g65HfXhytDKhbanstQxE
 7ABdCs6ZV41+0BOEF1mF/AjSF/Hjk2ll3B0pVMmZCD94P7d7wWPrL2U+fCPzkg6MeraoKdhDOw3
 GdTis80W+qtT1huongrFl+4pD5cnJyDyfpVMsJZVX1G5CbqeNs4g==
X-Received: by 2002:a05:6820:1ad0:b0:5b2:2b8:e419 with SMTP id
 006d021491bc7-5b95ccebd6bmr3855362eaf.0.1716577670038; 
 Fri, 24 May 2024 12:07:50 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG1MWJBcgdhUHNNawp7uuc57k4V5R3IQMEiFqu6/n+/BsUUD89BIXOVZKW0LHiiN1Xa56kzXHmjE5Y+RZll8ps=
X-Received: by 2002:a05:6820:1ad0:b0:5b2:2b8:e419 with SMTP id
 006d021491bc7-5b95ccebd6bmr3855350eaf.0.1716577669660; Fri, 24 May 2024
 12:07:49 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
 <CAEaD8JN7YmK28nyiMEwJSKLziFeCgtPeascz8a7CVJOt2Cjv_A@mail.gmail.com>
In-Reply-To: <CAEaD8JN7YmK28nyiMEwJSKLziFeCgtPeascz8a7CVJOt2Cjv_A@mail.gmail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Fri, 24 May 2024 20:07:39 +0100
Message-ID: <CAAfJHtqvuwQWPkDvnJczikod=Bxpwt2D37Odh1qJbdJJ=uAFQw@mail.gmail.com>
Subject: Re: [PATCH 00/15] UEFI NX support and NX Linux loader using shim
 loader protocol
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

SGkgVmxhZGltaXIsClRoYW5rcyBmb3IgdGhlIHJldmlld3MsIEknbGwgZ2V0IGJhY2sgdG8gYWRk
cmVzc2luZyB5b3VyIGNvbW1lbnRzIG5leHQgd2Vlay4KSW4gdGhlIG1lYW50aW1lLCBJIGFtIG5v
dCBzdXJlIHdoYXQgaGFwcGVuZWQgdG8gcGF0Y2ggMTUvMTUsIGJ1dCBJIGF0CmxlYXN0IHRyaWVk
IHNlbmRpbmcgaXQsIGFuZCBpdCBzZWVtcyB0byBiZSBhdmFpbGFibGUgaW4gdGhlIGFyY2hpdmUK
aGVyZTogaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQt
MDUvbXNnMDAyMjEuaHRtbApNYXRlCgpPbiBGcmksIE1heSAyNCwgMjAyNCBhdCA3OjI34oCvUE0g
VmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToK
Pgo+ID4gRnV0dXJlIHdvcms6Cj4gPiAtIENvbXBsZXRlbHkgZGlzYWJsZSBub24tTlggY29tcGF0
aWJsZSBsb2FkZXJzIHdoZW4gaGVhcCBhbGxvY2F0aW9uIGFyZSBtYXJrZWQgTlguCj4gPiAgIFRo
aXMgc2hvdWxkIGJlIGluZGVwZW5kZW50IGZyb20gdGhlIE5YLWVuZm9yY2VtZW50IGZsYWcgYW5k
IFNlY3VyZSBCb290IHN0YXR1cy4KPiA+ICAgKE5vdGUgdGhhdCB0aGlzIGlzIG5vbi1jcnRpdGlj
YWwgZm9yIHNlY3VyaXR5LCBhcyBub24tVUVGSS9MaW51eCBsb2FkZXJzIGFyZSBkaXNhYmxlZAo+
ID4gICAgYnkgU0IgbG9ja2Rvd24sIGJ1dCB3b3VsZCBiZSBuaWNlIHRvIGF2b2lkIGNyYXNoZXMg
Zm9yIHVuc3VzcGVjdGluZyB1c2VycyBvbiBmdXR1cmUKPiA+ICAgIGhhcmR3YXJlKS4KPiA+IC0g
SW1wbGVtZW50IE5YIGluIG5vbi1MaW51eCBsb2FkZXJzIHdoZXJlIGFwcGxpY2FibGUuCj4KPiBJ
IHRoaW5rIGl0IGFwcGxpZXMgdG8gYWxsIGxvYWRlciBhY3R1YWxseSBhbmQgZmlyc3QgcGFydCBp
cyB1bm5lY2Vzc2FycnkuCj4KPiBQYXRoIG51bWJlciAxNSBpcyBtaXNzaW5nCj4KPiBfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFp
bGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
