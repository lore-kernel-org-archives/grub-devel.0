Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50B69C3064D
	for <grub-devel@archiver.kernel.org>; Thu, 27 Jun 2024 10:27:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMmLG-0003Uz-Si; Thu, 27 Jun 2024 06:27:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sairon@sairon.cz>) id 1sMmLF-0003Uk-94
 for grub-devel@gnu.org; Thu, 27 Jun 2024 06:27:01 -0400
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sairon@sairon.cz>) id 1sMmLC-0004O6-VP
 for grub-devel@gnu.org; Thu, 27 Jun 2024 06:27:00 -0400
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-a7245453319so285849666b.1
 for <grub-devel@gnu.org>; Thu, 27 Jun 2024 03:26:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sairon.cz; s=google; t=1719484017; x=1720088817; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7zX7TITyaniHNw3MKiBtyvGJxlUTyVTAE7JrDBEKoaA=;
 b=Ujc0wsUYGhZZUD4L0gTOn3oLRIDsqIJxAjZMcTF0X3jX5P+WG5cikwI8lob++DbG5u
 alOpV4yxRA9wpeYpnr+224rb7V9y4C7g+cVNV+OFbzW4Rq4JAF2xkkBLH3Xhk5u21gMC
 BuztNtvq3UQIV5yIxg9viBeiSs6EjedbCEpB3gEpcq09jiGWBL9dvVoIcePZ7yLtMBXN
 XeecLqDzc7pR859E/KrvT04A0yk/+PVMwj9s4XmGy4Hau9rXEGGAJc/smTGRjw2/RGOg
 bcE96jc6rXgiK9fL5TcTwbYaIRl0aUebzFgwwoIR5xeOEx5z5Zcpd1LQ1DYJuHEXDHxw
 CUvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719484017; x=1720088817;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=7zX7TITyaniHNw3MKiBtyvGJxlUTyVTAE7JrDBEKoaA=;
 b=ggT7j5/aF/47nBXRQlII6zJjRiiX6cAVtOEyVcB0PsyPqhf7aducbkc2qDSakHJRif
 IB7a1Pa7exGpeMrdP90Ag17QKyLJw0xuQTyP8oI9QNN+NYKwhuWWGJIvy4sQHDED+5Nt
 aUG/YrK4m0MB1XBiTD2VTk77vkljAu2lZl1xgvkN7SDYFeGgQ2sEUhje/UBzgO9ai6HA
 f6RpruKKJHjhYA/RbORJh7/uiW01aio2sn5vsXHguQArOXq236EGduDc5mGxq3dlHYKx
 WHdRWhuidHQb+sEzAWPbVTHYznbMRqfCseBWMGm/gJEhuqOLEi8BdJDtI8Ipb8n8kS9d
 se4g==
X-Gm-Message-State: AOJu0YwyTSUo/8xXt8FLf0HdtE83/y++kzZXbcdqMsI4cIs0AXJY0WY1
 q7pAdrAVNmJHUPLoC3gGCd1Ukeenye4Lz44RffTOU02yHW14/ukN22OMlka2o88=
X-Google-Smtp-Source: AGHT+IH4EZYVy11yn8DUqygyiQgFiMwrUcgREgCHOvtaBM9OumAP6lvy8unATPFWy7+dNaeEgSB69g==
X-Received: by 2002:a17:906:9c93:b0:a6e:f53c:8da0 with SMTP id
 a640c23a62f3a-a7296f3e1aamr202624366b.8.1719484016557; 
 Thu, 27 Jun 2024 03:26:56 -0700 (PDT)
Received: from [192.168.127.42] (ip-89-103-66-201.bb.vodafone.cz.
 [89.103.66.201]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a729d731cfbsm45589866b.96.2024.06.27.03.26.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 27 Jun 2024 03:26:56 -0700 (PDT)
Message-ID: <53670c23-fcfd-430f-9b1b-079049801a5d@sairon.cz>
Date: Thu, 27 Jun 2024 12:26:55 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Re: [PATCH v4 5/5] efi: Use generic EFI loader for
 x86_64 and i386
To: Ard Biesheuvel <ardb@kernel.org>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>, Stefan Agner <stefan@agner.ch>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
 <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
 <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?B?SmFuIMSMZXJtw6Fr?= <sairon@sairon.cz>
In-Reply-To: <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=sairon@sairon.cz; helo=mail-ej1-x62d.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgQXJkLAoKc29ycnksIEkgZmVlbCBhIGxpdHRsZSBhc2hhbWVkIGZvciByZXBseWluZyBhZnRl
ciBzdWNoIGEgbG9uZyB0aW1lIGJ1dCBJIAp3YW50ZWQgdG8gZG8gc29tZSBkdWUgZGlsaWdlbmNl
IGZpcnN0IGFuZCBkaWRuJ3QgaGF2ZSB0aW1lIChvciB0aGUgQXRvbSAKYm9hcmQgYXJvdW5kKSB1
bnRpbCBub3cuCgo+IERvZXMgeW91ciBLY29uZmlnIGhhdmUgRUZJX0RJU0FCTEVfUENJX0RNQSBl
bmFibGVkIGJ5IGFueSBjaGFuY2U/IFRoYXQKPiBjb3VsZCBkZWZpbml0ZWx5IHByb2R1Y2UgdGhl
IGlzc3VlcyB5b3UgYXJlIG9ic2VydmluZy4KCk5vLCB0aGlzIG9wdGlvbiBpcyBub3Qgc2V0IGlu
IG91ciBrZXJuZWwuCgo+IEluIGFueSBjYXNlLCBnaXZlbiB0aGF0IHlvdSBuZXZlciByZWxpZWQg
b24gdGhlIEVGSSBzdHViIGluIHRoZSBwYXN0Cj4gb24geDg2XzY0IChhcyBHUlVCIDIuMDYgZG9l
cyBub3QgcmVseSBvbiBpdCksIHlvdSBjb3VsZCBqdXN0IGRpc2FibGUKPiB0aGF0IGluIHlvdXIg
S2NvbmZpZy4KPiAKPiBUaGF0IG9mIGNvdXJzZSBkb2VzIG5vdCBzb2x2ZSB0aGUgRnVqaXRzdSBp
c3N1ZSwgd2hpY2ggYXBwYXJlbnRseQo+IHJlcXVpcmVzIGJvb3QgdmlhIHRoZSBFRkkgc3R1Yiwg
YnV0IEkgZG9uJ3QgaGF2ZSBhIHNvbHV0aW9uIGZvciB0aGF0IC0KPiBJIHN1cHBvc2UgdGhhdCBz
aW1wbHkgbmV2ZXIgd29ya2VkIHdpdGggdGhlIG9sZCAnd29ya2luZycgdmVyc2lvbiBvZgo+IHRo
ZSBPUz8KClRoZSBnb2FsIGlzIHRvIGhhdmUgYSBzaW5nbGUgY29uZmlndXJhdGlvbiB0aGF0IHdv
cmtzIGZvciBib3RoIChvciAKaWRlYWxseSAtIGFsbCBhbWQ2NCkgdGFyZ2V0cyBzbyBkaXNhYmxp
bmcgRUZJIHN0dWIgaXMgbm90IGFuIG9wdGlvbi4gCldpdGggbm8gY2hhbmdlcyBpbiB0aGUga2Vy
bmVsIGluIHRoZSBtZWFudGltZSwganVzdCBHUlVCIDIuMDYgbG9hZGVkIAprZXJuZWwgd2l0aG91
dCBpc3N1ZXMgb24gYm90aCBkZXZpY2VzLgoKQW55d2F5LCB3aGF0IGhlbGQgbWUgdXAgYSBiaXQg
aXMgdGhhdCBJIHdhbnRlZCB0byB0cnkgYW55IG9mIHRoZSBtYWpvciAKZGlzdHJpYnV0aW9ucyB0
aGF0IGFscmVhZHkgYWRvcHRlciBHUlVCIDIuMTIuIEkgdGVzdGVkIFVidW50dSAyNC4wNCBhbmQg
CkFyY2gncyBidWlsZCBvZiBHUlVCLiBXaGlsZSBBcmNoJ3MgR1JVQiBiZWhhdmVzIGV4YWN0bHkg
dGhlIHNhbWUgd2F5IAooZXJyb3IgbG9hZGluZyBpbWFnZSkgSSB3YXMgYSBiaXQgcHV6emxlZCB0
aGF0IGl0J3Mgbm90IHRoZSBjYXNlIG9mIApVYnVudHUuIEl0IHRvb2sgbWUgYSB3aGlsZSB0byBm
aWd1cmUgb3V0IHdoeSBiZWNhdXNlIHRoZXJlIGFyZSBxdWl0ZSAKbWFueSBwYXRjaGVzIGFwcGxp
ZWQgYnV0IGluIHRoZSBlbmQgaXQgYm9pbGVkIHVwIHRvIHRoZSBmb2xsb3dpbmcgdHdvIApmcm9t
IHRoZSBncnViIHBhY2thZ2UgcmVwbyBbMV06CgotIGxvYWRlci1mcmFtZXdvcmsucGF0Y2gKLSBl
ZmktdXNlLXBlaW1hZ2Utc2hpbS5wYXRjaAoKVmFuaWxsYSBHUlVCIHdpdGggdGhlc2UgdHdvIHBh
dGNoZXMgQU5EIHdpdGggdGhlIGludHJvZHVjZWQgYHBlaW1hZ2VgIAptb2R1bGUgYWRkZWQgdG8g
dGhlIEdSVUIgYmluYXJ5IGJvb3RzIG91ciBrZXJuZWwgY29ycmVjdGx5LgoKQXQgdGhpcyBwb2lu
dCBJIGRvbid0IGhhdmUgdGhlIGtub3dsZWRnZSB0byBmaWd1cmUgb3V0IGlmIGl0J3MganVzdCBz
aWRlIAplZmZlY3Qgb2YgdGhhdCBjaGFuZ2VzIG9yIGlmIHRoZXkgaW5kZWVkIG1ha2UgYW55IGRp
ZmZlcmVuY2UuIEFuZCBJJ20gCm5vdCBzdXJlIHdoYXQgZWZmZWN0IGl0IGhhcyBvbiB0aGUgRnVq
aXRzdSBib2FyZCBidXQgSSBjYW4ndCBmaW5kIGFueSAKbWVudGlvbnMgb2YgaXQgaW4gVWJ1bnR1
J3MgaXNzdWUgdHJhY2tlciBvciBhbnl3aGVyZSBvbiB0aGUgaW50ZXJuZXQgc28gCkkgKmd1ZXNz
KiBpdCdzIGZpbmUuCgpJIGRvbid0IGtub3cgd2hhdCBlbHNlIHRvIHRyeSBhdCB0aGlzIHBvaW50
LiBJZiB5b3UnZCBsaWtlIHRvIGxvb2sgaW50byAKdGhlIGlzc3VlIHlvdXJzZWxmLCBJIGNhbiBn
aXZlIHlvdSB0aGUgYm9hcmQgSSBoYXZlLCBpbiB0aGUgZW5kIGl0IGhhcyAKbm8gb3RoZXIgdXNl
IGZvciBtZSB0aGFuIG1ha2luZyBzdXJlIHRoYXQgb3VyIE9TIGJvb3RzIGNvcnJlY3RseSB0aGVy
ZSwgCmFuZCBpZiB0aGUgaXNzdWUgZ2V0cyByZXNvbHZlZCwgaXQgd2lsbCBiZSBqdXN0IGdhdGhl
cmluZyBkdXN0LiBMZXQgbWUgCmtub3cgaWYgeW91J3JlIGludGVyZXN0ZWQgLSBpZiB5b3UgZ2l2
ZSBtZSBhbiBFVSBhZGRyZXNzIHRvIHNoaXAgdG8sIEkgCmNhbiBhcnJhbmdlIHRoYXQuIE91dHNp
ZGUgdGhlIEVVIEknbSBhZnJhaWQgdGhlIHNoaXBwaW5nIGNvc3RzIGFuZCAKZHV0aWVzIHdvdWxk
IGJlIGhpZ2hlciB0aGFuIHRoZSBjb3N0IG9mIHRoZSBoYXJkd2FyZSBpdHNlbGYgOikKClRoYW5r
cywKSmFuCgpbMV0gCmh0dHBzOi8vZ2l0LmxhdW5jaHBhZC5uZXQvfnVidW50dS1jb3JlLWRldi9n
cnViLytnaXQvdWJ1bnR1L3RyZWUvZGViaWFuL3BhdGNoZXMvc2VjdXJlLWJvb3QKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
