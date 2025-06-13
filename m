Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 26472C71135
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 04:52:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPwOO-0007v1-RY; Fri, 13 Jun 2025 00:51:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wbx@openadk.org>) id 1uPwOH-0007uS-VJ
 for grub-devel@gnu.org; Fri, 13 Jun 2025 00:51:46 -0400
Received: from helium.openadk.org ([2a00:1828:2000:679::23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wbx@openadk.org>) id 1uPwOE-0006jK-Ro
 for grub-devel@gnu.org; Fri, 13 Jun 2025 00:51:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=openadk.org; s=2022;
 t=1749790272; bh=TZIPepJwLvs8CVoHSrZbrDU36KXMSbi1IAoNwntCEh0=;
 h=Date:From:To:Subject:References:In-Reply-To:From;
 b=DoDrsRaVTJlb5lpyUgZCZgXbsD7KqKx/X8IkN7YnSJYBHfvYFGu2jbCagMKEel6mj
 GMOw2iivCBSwMiUm4GfYdMDQSFRx+2HuM993Knmj1eXF172dzAo9jvcP2NSlHsS7LA
 mxWz1BL+q7Unm5VAFOW+sKDljsl+4Phb3HW4/OkGObROtPTqQy9p0uan86YSeJZTyG
 YdFJsV1GGwc3lTrEQxnDpFjplS8m29MZsDvcZT7XvAzDwxy5NBTvx9WorCG/R+S4J2
 1GJnyMfs29w4+gHLsanFMCgGY+CZLbLCIoS64OzcVMSCmjrnWIfRWTsMH8n6oSKwt2
 MONKT9z5jim9A==
Received: by helium.openadk.org (Postfix, from userid 1000)
 id CFC8C35389F2; Fri, 13 Jun 2025 06:51:11 +0200 (CEST)
Date: Fri, 13 Jun 2025 06:51:11 +0200
From: Waldemar Brodkorb <wbx@openadk.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Add xHCI support
Message-ID: <aEuuP5og_1LhYM4G@waldemar-brodkorb.de>
References: <aCcyj77F11G1cbdl@waldemar-brodkorb.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aCcyj77F11G1cbdl@waldemar-brodkorb.de>
X-Operating-System: Linux 6.1.0-32-amd64 x86_64
Received-SPF: pass client-ip=2a00:1828:2000:679::23;
 envelope-from=wbx@openadk.org; helo=helium.openadk.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

SGksCmZyaWVuZGx5IHBpbmcKCmJlc3QgcmVnYXJkcwogV2FsZGVtYXIKCldhbGRlbWFyIEJyb2Rr
b3JiIHdyb3RlLAoKPiBBZGQgc3VwcG9ydCBmb3IgeEhDSSBVU0IgY29udHJvbGxlcnMuCj4gVGhl
IGNvZGUgaXMgYmFzZWQgb24gc2VhYmlvcyBpbXBsZW1lbnRhdGlvbiwgYnV0IGhhcyBiZWVuIGhl
YXZpbHkKPiBtb2RpZmllZCB0byBtYXRjaCBncnVicyBpbnRlcm5hbHMuCj4gCj4gQSB2ZXJzaW9u
IG9mIHRoaXMgcGF0Y2ggd2FzIHN1Z2dlc3RlZCB0byBRZW11IGRldmVsb3BlcnMgaW4gMTIvMjAy
MC4KPiBTaW5jZSB0aGVuIGl0IHdhcyBtb2RpZmllZCBieSBFbHRhbiB0byB3b3JrIG9uIG1vcmUg
aGFyZHdhcmUuCj4gQWZ0ZXJ3YXJkcyBteSBjb2xsZWFndWUgRGVpdmlkYXMgUHVwbGF1c2thcyBm
aXhlZCBhIGxvdCBvZiBidWdzLCB3aGljaAo+IHdlcmUgZm91bmQgd2hpbGUgdXNpbmcgeEhDSSBz
dXBwb3J0IG9uIG91ciBvd24gaGFyZHdhcmUuCj4gCj4geEhDSSBzdXBwb3J0IHdhcyB0ZXN0ZWQg
aW4gUWVtdSBhbmQgb24gTVNDIEM2Qi1DRkxSwrkgYm9hcmRzLgo+IAo+IFN1cHBvcnQgZm9yIGZv
bGxvd2luZyBkZXZpY2VzIHdhcyB0ZXN0ZWQ6Cj4gLSBVU0IgbWFzcyBzdG9yYWdlCj4gLSBVU0Ig
RFZEIGJ1cm5lcgo+IC0gVVNCIDIuMCBodWIKPiAKPiDCuSBodHRwczovL2VtYmVkZGVkLmF2bmV0
LmNvbS9wcm9kdWN0L21zYy1jNmItY2Zsci8KPiAKPiBTaWduZWQtb2ZmLWJ5OiBQYXRyaWNrIFJ1
ZG9scGggPHBhdHJpY2sucnVkb2xwaEA5ZWxlbWVudHMuY29tPgo+IFNpZ25lZC1vZmYtYnk6IHN5
bHYgPHN5bHZAc3lsdi5pbz4KPiBTaWduZWQtb2ZmLWJ5OiBGcmFucyBIZW5kcmlrcyA8ZmhlbmRy
aWtzQGVsdGFuLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBFcmlrIHZhbiBkZW4gQm9nYWVydCA8ZWJv
Z2FlcnRAZWx0YW4uY29tPgo+IFNpZ25lZC1vZmYtYnk6IERlaXZpZGFzIFB1cGxhdXNrYXMgPGQu
cHVwbGF1c2thc0BpbmZvZGFzLmRlPgo+IFNpZ25lZC1vZmYtYnk6IFdhbGRlbWFyIEJyb2Rrb3Ji
IDx3LmJyb2Rrb3JiQGluZm9kYXMuZGU+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
