Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78DFBCCD19A
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 07:59:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLGbs-0003Sw-Ty; Tue, 18 Nov 2025 02:58:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLGbm-0003Qc-40
 for grub-devel@gnu.org; Tue, 18 Nov 2025 02:58:38 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLGbk-0002fM-B1
 for grub-devel@gnu.org; Tue, 18 Nov 2025 02:58:37 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-477632d45c9so37836875e9.2
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 23:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763452714; x=1764057514; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=iM1RY0A7q38NCeCGeKMaEqCF20/xgF5hBX4MwHCGmrg=;
 b=LcrTSe0EjeaXUNGpuD0G1u/yeDP5NQIHyuZ/hiOmmcNrTVnwC8/E0bymAq+PWNRV8p
 hhgt9n0w821QUUSwCmrNFPn/d2qAqbdq5sL9iAmXi8nptdaiEscbEHMJOsLCZakkkWzE
 qRus4cDW3VrIIKfbussXQGs6ra8wGMwhDqf9HvIBDqANsx+q5hqMdcP/QV8b+rCoGgh5
 dnMfaOgXIvbre2IuOve/tb+qcewc2ao3wplqQrr/QPZkKsHNtQ0DUm2K0rFyNbnfZWkD
 i0EMD8BiBvyLCepkC47ZRZQkc60/O4qevQbq1xLgkEGbdAnhfgKeJfpGUUhztQbmYmss
 LLXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763452714; x=1764057514;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=iM1RY0A7q38NCeCGeKMaEqCF20/xgF5hBX4MwHCGmrg=;
 b=TNehwpqTNnY1xNGbeCr8DZBKK12sj+C1G23KHZ5zLinFKaeDWPOo+SNjocW7XLFCm/
 E2m6pB/hQ+DEYsNIFjE/xtOI5ORdd9MbDGA/AOgSW67wmk+8ygeP95AI49iJayj3Est2
 kDDTgWPKBfCMpGruCSR4ojezuTBtV0MjfDu3e6xzezdXl1fvKI3jYOG6YcmmU25Wfq2I
 ZgBA2DRic+KyLvYLpN7O3BbT1GDOxkTPSwMRkmui+RJ5y6t1pVCXFLcCQkQrQ2+t956j
 IKGjATXisnOSGNmgE1NnWNCINtZQyPP481vu8jgQPFGIioF2A2cT+ZHmNOLr5kkOZU9U
 1sFQ==
X-Gm-Message-State: AOJu0Yxnf0AwkZ0+IfFWUIc+mFf8hvXMALWMP0jdgP6JJwInKsXm2jT7
 JDq2xF4J8F62OzzGskZTtOefDEYxPj+XcVlDphYm3O5XqUHZ9Vvpwlta09UQglb1Td0=
X-Gm-Gg: ASbGncsUQw1yNK+j7IEh3VK4qHqFniTMLc1JTI2u4EPDyFx1ZSVCItI7Qh0DBiYz2bt
 x9lIfP0VUhLuxOBbSgZTbQyc6Zaz+jsXZkysSj+GZbTGOLdr7l4MDezRBuHJIyF/RB6K0uWEIdI
 dgLqFm+NAEKzNPEqOmhvTW25nDasDPJ5Y9Q18zypFi19lldwViQOSKpc+v9aXLesJfjxrFLA6UM
 Tqen0Cqbv4AFkEdCY961AKlAK0Kry4zDJpRiRGpeoF/tonVRTthvJzYl6FfH/EJ0Cjmly+HY4i/
 2iMTHQpObwQ0eXBL3x2cxYL9MUjfD6GLnNIp/ilt6HziBrI3TXbfnHJYkiTbShvIP80VK9i/usJ
 tasHpSlkf0pOXBPhbaHTz0AmkuNYbnqWaBZ4haHSMZzmtTJ5XHPWsP7D3ihujkPYlQVsFtOTM1i
 Vq2cZWDI6c3UoXnEwNwECfZ9ca/tpaKKPnZ/49xaRp/UAXi4k8kp+trvdVhD9kLFE5QUJew54xA
 caWYS/+MR5CFO07OQ==
X-Google-Smtp-Source: AGHT+IE7+BEXhVaKd8KRl97d2mIooH5+brCjTaEEccq1ZBreOcxqD1VnUbuLPSGTPElYXLcDk8zK6g==
X-Received: by 2002:a05:600c:1d12:b0:477:7991:5d1e with SMTP id
 5b1f17b1804b1-4778fe797a2mr128343145e9.25.1763452713820; 
 Mon, 17 Nov 2025 23:58:33 -0800 (PST)
Received: from localhost
 (2001-b011-300c-d125-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:d125:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2985c2cca46sm161769825ad.100.2025.11.17.23.58.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Nov 2025 23:58:33 -0800 (PST)
Date: Tue, 18 Nov 2025 15:58:30 +0800
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH v2] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <kbddbqtpsswr2d7v4rloyasqjyzniuzmqmmutsv64pcot2blrk@ylmnozba66iz>
Mail-Followup-To: Alec Brown <alec.r.brown@oracle.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20251111064920.199446-1-mchang@suse.com>
 <CH3PR10MB6834724CFDFC10C051848FDDBCCCA@CH3PR10MB6834.namprd10.prod.outlook.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CH3PR10MB6834724CFDFC10C051848FDDBCCCA@CH3PR10MB6834.namprd10.prod.outlook.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32c.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBOb3YgMTIsIDIwMjUgYXQgMDI6NTY6MDFQTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBPbiBUdWUsIE5vdiAxMSwgMjAyNSBhdCAxOjQ5IEFNLCBNaWNoYWVsIENoYW5nIDxtY2hh
bmdAc3VzZS5jb20+IHdyb3RlOgo+ID4gVGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lf
aXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBzZXQgZ3J1Yl9lcnJubwo+ID4gdG8gZWl0aGVyIEdSVUJf
RVJSX0JBRF9OVU1CRVIgb3IgR1JVQl9FUlJfT1VUX09GX1JBTkdFIGlmIHRoZSBpbnB1dAo+ID4g
c3RyaW5nIGlzIGludmFsaWQgb3Igb3V0IG9mIHJhbmdlLgo+ID4gCj4gPiBUaGlzIGVycm5vIHZh
bHVlIGlzIGN1cnJlbnRseSBsZWZ0IHVuY2xlYXJlZCwgd2hpY2ggY2FuIGxlYWQgdG8KPiA+IHVu
ZXhwZWN0ZWQgYmVoYXZpb3IgaW4gc3Vic2VxdWVudCBmdW5jdGlvbnMgdGhhdCByZWx5IG9uIGNo
ZWNraW5nCj4gPiBjdXJyZW50IHN0YXRlIG9mIGdydWJfZXJybm8uCj4gPiAKPiA+IENsZWFyIGdy
dWJfZXJybm8gYW5kIHJldHVybiBmYWxzZSB3aGVuIEdSVUJfRVJSX0JBRF9OVU1CRVIgb3IKPiA+
IEdSVUJfRVJSX09VVF9PRl9SQU5HRSBpcyBlbmNvdW50ZXJlZC4gVGhpcyBlbnN1cmVzIHRoYXQg
dGhlIGVycm9yIGlzCj4gPiBoYW5kbGVkIGFzIGZhbHNlIHJldHVybiBhbmQgbm8gZ3J1Yl9lcnJu
byBsZWFrYWdlLgo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdA
c3VzZS5jb20+Cj4gPiBSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgo+ID4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGlu
dXguaWJtLmNvbT4KPiAKPiBUaGlzIHBhdGNoIExHVE0hIFRoYW5rcyEKPiAKPiBSZXZpZXdlZC1i
eTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpUaGFuayB5b3UuIEknbGwg
YWRkIHlvdXIgUmV2aWV3ZWQtYnkgaW4gbmV4dCB2ZXJzaW9uLgoKUmVnYXJkcywKTWljaGFlbAoK
PiAKPiBBbGVjIEJyb3duCj4gCj4gPiAtLS0KPiA+ICBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtp
LmMgfCA2ICsrKysrKwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKykKPiA+IAo+
ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9j
b21tYW5kcy9ibHN1a2kuYwo+ID4gaW5kZXggMjFkNzY3ZjA1Li44YTM0NDYzMzYgMTAwNjQ0Cj4g
PiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiA+ICsrKyBiL2dydWItY29yZS9j
b21tYW5kcy9ibHN1a2kuYwo+ID4gQEAgLTE1MTAsNiArMTUxMCwxMiBAQCBibHN1a2lfaXNfZGVm
YXVsdF9lbnRyeSAoY29uc3QgY2hhciAqZGVmX2VudHJ5LCBncnViX2Jsc3VraV9lbnRyeV90ICpl
bnRyeSwKPiA+IGludAo+ID4gICAgICByZXR1cm4gdHJ1ZTsKPiA+IAo+ID4gICAgZGVmX2lkeCA9
IGdydWJfc3RydG9sIChkZWZfZW50cnksICZkZWZfZW50cnlfZW5kLCAwKTsKPiA+ICsgIGlmIChn
cnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9OVU1CRVIgfHwgZ3J1Yl9lcnJubyA9PSBHUlVCX0VS
Ul9PVVRfT0ZfUkFOR0UpCj4gPiArICAgIHsKPiA+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9F
UlJfTk9ORTsKPiA+ICsgICAgICByZXR1cm4gZmFsc2U7Cj4gPiArICAgIH0KPiA+ICsKPiA+ICAg
IGlmICgqZGVmX2VudHJ5X2VuZCAhPSAnXDAnIHx8IGRlZl9pZHggPCAwIHx8IGRlZl9pZHggPiBH
UlVCX0lOVF9NQVgpCj4gPiAgICAgIHJldHVybiBmYWxzZTsKPiA+IAo+ID4gLS0KPiA+IDIuNTEu
MQo+ID4gCj4gPiAKPiA+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCj4gPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+ID4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4gPiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi0KPiA+IGRldmVsX187ISFBQ1dWNU45TTJSVjk5aFEhSklHNTNa
RFNLbllneWRFNWJDYlVXdk16aWhwOE92Q09jWHdmSTNBbXRnWDdTMXpsQWFOQWw4WC0KPiA+IFJ6
eFpNcFVTVW1uSzhuWnFxeURFZW1ocWJHQmgkCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
