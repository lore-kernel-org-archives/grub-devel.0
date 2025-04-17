Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5FDFCC369B2
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 15:13:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5QvS-00015f-0A; Thu, 17 Apr 2025 11:13:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paymon@encs.concordia.ca>)
 id 1u5QvO-000156-HC
 for grub-devel@gnu.org; Thu, 17 Apr 2025 11:13:10 -0400
Received: from perseverance.encs.concordia.ca ([132.205.96.94])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paymon@encs.concordia.ca>) id 1u5QvM-0001jr-81
 for grub-devel@gnu.org; Thu, 17 Apr 2025 11:13:10 -0400
X-Scanned-By: MIMEDefang 3.1 on perseverance.encs.concordia.ca at 2025-04-17
 11:13:04 EDT
Received: from frostbite.encs.concordia.ca (frostbite.encs.concordia.ca
 [132.205.47.172] port 57472)
 by perseverance.encs.concordia.ca (envelope-from paymon@encs.concordia.ca)
 (8.17.1/8.17.1) with ESMTP id 53HFD4FY006379
 for <grub-devel@gnu.org>; Thu, 17 Apr 2025 11:13:04 -0400
DKIM-Filter: OpenDKIM Filter v2.11.0 perseverance.encs.concordia.ca
 53HFD4FY006379
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=encs.concordia.ca;
 s=perseverance-2024; t=1744902784;
 bh=fo+1xBANEn6+s/yIdvrsHZls29k8YZeYOJ2jUL+4C4A=;
 h=Date:From:To:Subject:References:In-Reply-To:From;
 b=Zlc9QrOmzTrqzu09v+aPGXSfKQ30ZgrQaC6KGh6o72+jzW5Aez0aRFOX19yAgmhGb
 ajtqjVALIMYlOgBFTx6X77bbhrNDCip9zrutAPXx/14kdjQ1PgIkZwcPyxrMTwDw8z
 Jt6SjJ9Glt56I9EHNVWsIlvjOrVgt1+8ADDGOF3Q=
Received: by frostbite.encs.concordia.ca (Postfix, from userid 60092)
 id 3F0352909D5E; Thu, 17 Apr 2025 11:13:04 -0400 (EDT)
Date: Thu, 17 Apr 2025 11:13:04 -0400
From: Paymon <paymon@encs.concordia.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efi/mm: relax memory type request we're asking for from
 allocate_pages()
Message-ID: <6eovbev6m6mqrouuhu27rxk2rfknwjvtergwuvhpa3fcesnyqp@deg47d3d63na>
References: <20250416195914.3936384-1-paymon@encs.concordia.ca>
 <CAEaD8JOdCPmcND+uLENgKdRETddkchgUn5rQfPtsWuwYV_xEWQ@mail.gmail.com>
 <7k6z7ibdia6hcb5xckg4hkfxxqfqdeokkxg7vekhcs3ilmbghy@erx5dseo7ift>
 <CAEaD8JPy5v2ARL8QQtiswF98PcO8SvgoPkHs5LdzQLzgbUaHiw@mail.gmail.com>
 <CAEaD8JNr2YX_yW34G-vjEN-G-1_VcefY34N9FAJU=XJtj7z0mw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JNr2YX_yW34G-vjEN-G-1_VcefY34N9FAJU=XJtj7z0mw@mail.gmail.com>
Received-SPF: pass client-ip=132.205.96.94;
 envelope-from=paymon@encs.concordia.ca; helo=perseverance.encs.concordia.ca
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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

T24gVGh1LCBBcHIgMTcsIDIwMjUgYXQgMTI6NTc6MTFQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gSSBtYWRlIGEgZHJhZnQgb2YgYSBuZXcgd29ya2Fyb3Vu
ZDoKPiBodHRwczovL2dpdGh1Yi5jb20vcGhjb2Rlci9HUlVCL2NvbW1pdC8yMjA1MDM5YzQ4ODgz
YzFhMjE0YzJhMmUyZjc0ZjNmM2UwOTA3NTA1Cgpkb24ndCBoYXZlIGFjY2VzcyB0byB0aGF0IG1h
Y2hpbmUgdG9kYXk7IHdpbGwgZ2l2ZSBpdCBhIHRyeSB0b21vcnJvdy4KCmkgbWlnaHQgaGF2ZSBn
byBhdApbdGhpc10oaHR0cHM6Ly9naXRodWIuY29tL3BoY29kZXIvR1JVQi9jb21taXQvMjIwNTAz
OWM0ODg4M2MxYTIxNGMyYTJlMmY3NGYzZjNlMDkwNzUwNSNkaWZmLThlMzc0NjJlZjJiYzg1Y2Vh
ZmJkMjg4YmYxMjRhMDIxN2U5NmFkYjdhMmYwMGIxNDY1YWRiZDYwN2I4YTk2ZTZSNS1SMzcpCgot
LSAKCiAgICAgICAgICAgICAgIFBheW1vbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
