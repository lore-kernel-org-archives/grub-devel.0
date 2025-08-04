Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B588C87FDA
	for <grub-devel@archiver.kernel.org>; Mon,  4 Aug 2025 06:05:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uioKN-00005z-5Z; Mon, 04 Aug 2025 02:05:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uioKC-0008QG-Qg
 for grub-devel@gnu.org; Mon, 04 Aug 2025 02:05:34 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uioKA-0002Ux-Sc
 for grub-devel@gnu.org; Mon, 04 Aug 2025 02:05:32 -0400
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-60c9d8a169bso5240629a12.1
 for <grub-devel@gnu.org>; Sun, 03 Aug 2025 23:05:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754287528; x=1754892328; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=vHkL1QABuWbEi0JdrAFfjuq0Y9hRzcYATd8l/EHR54g=;
 b=VcFuDelYcTHYqo1sT6R3tw5p7VTBN8buXSr/pDMrxgxqsADr/IqwdcTQ8swho+r3LU
 9qa4YFLGqmRey7ba9gOQ88J3bRRw/IUQ3z8m+aM2xuTz6ahKzx6+1fm+u2ggR12gfpJR
 enCXr3I8cBZbucWJx7MV3XSmzQ7iFukMYBVOs9V/wHDYBGQMvdWcXw3Ym5iMs5XDbG0/
 ZzCNVTmvCZsThGZb8gTVXMbNlDUQ5y+mW4enuAB7HRt7YLyiaCdIZ3AFBGkzDyIJyrwX
 1BjZCvP9+WAdafCJKZBOMHSRCxbBYLOg03Hpz8of33RdgnnDgIuneL0oPWp6x85QLhhb
 dnTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754287528; x=1754892328;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vHkL1QABuWbEi0JdrAFfjuq0Y9hRzcYATd8l/EHR54g=;
 b=Wm9xmFYnUZmVqRH2vfVBResAILuL35EfG2J1uJ5aO60GSERmZwBIChncfc9R0UBc7J
 E5slkcO24+fzfBjOB5ENZsZPvsuX15W3lgA/CppSJhmyc6rNyLtznrFbranHKxXh5LRQ
 xsTSb8IfA9sHKYgonCasnKI1LEgC39LXz1Kexzv/focYeLnf+kGPF/rYDaNPdesvpNPd
 ItP5jsGqX3PTh01CQgTXOBQf+6Li0gMxWTc9j1Q5NBfyeRQrZHUF/ehpRzoMnBCU1Ykg
 iYyN1dAyv0DSXB1pFiHNxyz7ejKEplhvY3lRAjhqHFXPkgMrNGTFwbXdCNqMblsEB4eP
 G46Q==
X-Gm-Message-State: AOJu0YxiRXcHciLPfFT815u6DNmoQsqL6aKdP+108PjZFoDIO1rm69OO
 QECWXzfZB63UbIxlWoeXkhKMbhD493vPjk1kfpBbm9xm8cOoUImRJJYNKQKOnPVMVMMP1MmfOtq
 tyGWX
X-Gm-Gg: ASbGncsakhVqs61Rz8MEGOKmeR8ccqDgNM/3mhqa3mbQQeY+MAJCvWQBAEVC2LgTuJi
 1zSoOS6AF9f9SFQQfwiD1TN7LjXljdJlVS+4s9AdXqp49/r78nMUdr1rz7SzzXaswtJ4l639kQK
 sjU9bt+pC/TVfgUdIOtBfLToIHahNDlOH1H0Qm3WV1JuKjtv6HqQpHtHnHjr0di/ZbU0RPlVfNl
 4efVfMfyjx7fMLBYC2PqdJ6t6xzJiFjDogZlGBwmpESSKWSMGZlKyt8XvwzjGlsQarSIsMaYSJb
 4qqwhYouI4AGRCo8S6SoVsQonyGs5YS/RMVl//tUKKTU2o8gV0ttlMAFBMyv7R5ba94NL5M3SXs
 HXbm7sFWXX8Or1+3sDQkeHLpp8uqiCYPH1JTNYjZSF9d1WBuZvnA=
X-Google-Smtp-Source: AGHT+IEoPRWq+jYmUk+TN0pz6dg6wSUkfCVaalh7OBu1ReNKg7Rzbq058aAXbSwtWo8CjCfJkHP8Sg==
X-Received: by 2002:a17:907:3f2a:b0:ae6:f15e:88c4 with SMTP id
 a640c23a62f3a-af93ffb937amr920985766b.10.1754287528205; 
 Sun, 03 Aug 2025 23:05:28 -0700 (PDT)
Received: from GaryLaptop (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-af91a0766e2sm674097366b.27.2025.08.03.23.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 03 Aug 2025 23:05:27 -0700 (PDT)
Date: Mon, 4 Aug 2025 14:05:21 +0800
To: Waldemar Brodkorb <wbx@openadk.org>
Subject: Re: [PATCH 0/7] Support Argon2 KDF
Message-ID: <poxmyfanudcbwxta3ywxy3oviamhon55tmc5umbbhbzvcapytx@32fia4wqvd7d>
References: <20250731021923.23144-1-glin@suse.com>
 <aIx8f1PF4sXuFOhi@waldemar-brodkorb.de>
 <4axj3i2rv6ffh3xy4axtdopinh7ldzabgm4rhxtgwa3g3ndbly@26io53viedhy>
 <aIyxYxKsPrQgB6DS@waldemar-brodkorb.de>
 <aIzJXJKlQ837cf9U@waldemar-brodkorb.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aIzJXJKlQ837cf9U@waldemar-brodkorb.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=glin@suse.com; helo=mail-ed1-x531.google.com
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

T24gRnJpLCBBdWcgMDEsIDIwMjUgYXQgMDQ6MDQ6MTJQTSArMDIwMCwgV2FsZGVtYXIgQnJvZGtv
cmIgd3JvdGU6Cj4gSGkgR2FyeSwKPiBXYWxkZW1hciBCcm9ka29yYiB3cm90ZSwKPiAKPiA+IEhp
IEdhcnksCj4gPiBHYXJ5IExpbiB3cm90ZSwKPiA+IAo+ID4gPiBPbiBGcmksIEF1ZyAwMSwgMjAy
NSBhdCAxMDozNjoxNUFNICswMjAwLCBXYWxkZW1hciBCcm9ka29yYiB3cm90ZToKPiA+ID4gPiBI
aSBHYXJ5LAo+ID4gPiBIaSBXYWxkZW1hciwKPiA+ID4gCj4gPiA+ID4gR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGUsCj4gPiA+ID4gCj4gPiA+ID4gPiBUaGlzIHBhdGNoIHNlcmllcyBpbXBv
cnRzIHRoZSBBcmdvbjIgY29kZSBhbmQgdGVzdHMgZnJvbSBsaWJnY3J5cHQgYW5kCj4gPiA+ID4g
PiBhZGRzIEFyZ29uMiBzdXBwb3J0IHRvIExVS1MyLgo+ID4gPiA+IAo+ID4gPiA+IEkgYW0gdHJ5
aW5nIHRvIHVzZSB5b3VyIHBhdGNoIHNlcmllcywgYnV0IGNvbXBpbGF0aW9uIGlzIGZhaWxpbmcu
Cj4gPiA+ID4gSSBhbSB1c2luZyBEZWJpYW4gMTIgd2l0aCBnY2MgMTIuCj4gPiA+ID4gCj4gPiA+
ID4gQXR0YWNoZWQgaXMgdGhlIGxvZ2ZpbGUgb2YgdGhlIG1ha2UgaW52b2NhdGlvbiB3aXRoIHRo
ZSBmYWlsdXJlcy4KPiA+ID4gPiAKPiA+ID4gPiBBbnkgaWRlYXMgd2h5IGl0IGlzIHdvcmtpbmcg
Zm9yIHlvdT8gT2xkZXIgZ2NjPyBPciBhcmUgeW91IHVzaW5nCj4gPiA+ID4gLS1kaXNhYmxlLXdl
cnJvciBpbiB0aGUgY29uZmlndXJlIHN0ZXA/Cj4gPiA+ID4gCj4gPiA+IEkgZGlkbid0IHRvdWNo
IGFyY2ZvdXIuYy4gQXJlIHlvdSB1c2luZyBnaXQgbWFzdGVyPyBDb3VsZCB5b3UgdHJ5IHRvCj4g
PiA+IHJlbW92ZSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViLyBhbmQgcnVuICdhdXRvZ2Vu
LnNoJyB0byB1cGRhdGUKPiA+ID4gbGliZ2NyeXB0LWdydWI/Cj4gPiAKPiA+IFRoYW5rcyEgVGhh
dCBtYWRlIGl0IHdvcmsuIFNvcnJ5IGZvciB0aGUgbm9pc2UsIEkgZm9yZ290IHRvCj4gPiBhdXRv
Z2VuLnNoIGFmdGVyIHB1bGxpbmcgdGhlIGxhdGVzdCBzdHVmZi4KPiA+IEF0IGxlYXN0IEkgc2Vl
IG5vIHJlZ3Jlc3Npb24gYWZ0ZXIgaW5zdGFsbGluZyBncnViIHdpdGggeW91ciBwYXRjaAo+ID4g
c2V0LiBOZXh0IEkgdHJ5IHRvIGNvbnZlcnQgdG8gYXJnb24yLgo+IAo+IFRoYXQgd29ya2VkLCB0
b28uIFlvdSBjYW4gYWRkIG15IAo+IFRlc3RlZC1CeTogV2FsZGVtYXIgQnJvZGtvcmIgPHdieEBv
cGVuYWRrLm9yZz4KPiBpZiB5b3Ugd2FudC4KVGhhbmtzIGZvciB0ZXN0aW5nIHRoZSBwYXRjaGVz
IQoKSSdsbCBhZGQgeW91ciBUZXN0ZWQtQnkgZ3JhdGVmdWxseS4KCkNoZWVycywKCkdhcnkgTGlu
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
