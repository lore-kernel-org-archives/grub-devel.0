Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D25F6E7717F
	for <grub-devel@archiver.kernel.org>; Tue, 17 Dec 2024 13:48:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNXvc-0001KO-B1; Tue, 17 Dec 2024 08:48:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zdenek.kabelac@gmail.com>)
 id 1tNUhp-0004v1-1D
 for grub-devel@gnu.org; Tue, 17 Dec 2024 05:21:33 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zdenek.kabelac@gmail.com>)
 id 1tNUhm-00064a-V6
 for grub-devel@gnu.org; Tue, 17 Dec 2024 05:21:32 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-43622354a3eso35549855e9.1
 for <grub-devel@gnu.org>; Tue, 17 Dec 2024 02:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1734430888; x=1735035688; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=bBIlBfb4EFSVfIGl1b/hj6kFg7hYVxGCzH0y0auCe7w=;
 b=YYRuQgRUKV0PseoxtcwbbFZrIc0LHSCm0BTdqJCEGM5CjSWeKtUlj3CxdvADne3GaX
 GdHtA8DzORrarc6wr9N40veeouF4ogOQV7HO2XKjZ1CUE4QtcEM7j5bbyM+EMjoQx3kF
 nv/H91EklTxnNIvCNNFd5MubDtE6w07IcNjZn5paB/4Ozdf/+lAJzfag/gl8fcosO+xZ
 eb6JMefko2co6NQe89LxNAsiG+705MLzmz7Kf+Rxnf/oD3j0jTX6ktO6ux+y9XTCg4ke
 ErkaHtKKzXYttl62adDMhloyLoqV8ZsDQ5cUkr88NvI/FmRsmWfX8fWY/MoadBCbjuXO
 OgCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734430888; x=1735035688;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=bBIlBfb4EFSVfIGl1b/hj6kFg7hYVxGCzH0y0auCe7w=;
 b=YrDdVOVIF8EvUzq7guPfEHCrbKwTuBEKrUAxhh935/TpEt2dO2tMd3WLNQ3ksphhVL
 oVV2pLsqI0KnC12D7IB6su2tZFzpujXQX+2E6LVl84Sp7HEOY5xpJ3cAZ0z++tdYDQJK
 d0X2qQhFXICuVikVKOzlBeo+m8T54wWujyoJCKk55HHEa3013z3T5ReJPPiHOs0gFaF7
 V3l66iaIedXA88yvQGVU8yjGQkOUutvSh+2Iqc2tVPMC3f+3u2BSron1or0MaR/ykf+b
 8IaxWsviGu7xIKlZidIhOhaxIRUvw8LX0RgNgp36GteUrn/7nJncG3wBdOTstPaJ37LZ
 +dEA==
X-Forwarded-Encrypted: i=1;
 AJvYcCVYl0nFQDt9tPOuoM4SlvSDZcrHst398mUGZbzoksSbZ356nLa2TJw3Noz/Haj34+wKfhErmsG0fOqt@gnu.org
X-Gm-Message-State: AOJu0YwO1R48F6R1FkXuoMjmwNJcoKahpRy1ZHPX9heN07TR5OKaszF1
 TmGeDmyeUZqNQl0J9Xlsqox46S2+NpIRkj7l03BGBs8H3dUx5sG9
X-Gm-Gg: ASbGnctNhsaXtSWCbd9Qoq10tVY2MY7GvUQmurGLTAw8FfLx1Gp5buLTt4vUnD2a8Nn
 D3+y3kndCD5pdE8aeCAz7oV3br/N4rsl0dXug6gE+Eux6xAhow3uEVZDALsGUwfNAVslbN/l/gT
 iQCh1g0VFQSFylfMinAv6n/zCkLA0O8M2xOSUg7q+CUsAW9OVIjqD2BuKuFtIxwjo/HgKmC6Hi3
 V5/x79Mb4lBfgmiehHPl7Q1xPU7BORlWDXrH1zXcXpxEqMCegeevKZsMpxg27YotiwrW8DDGCVg
 ieSCyoB2ZiIBaQ==
X-Google-Smtp-Source: AGHT+IH9CftQqkJrpJh5Jo4Q3meQJz56Dslt97zvVxG6Ps41w313C/cTfNJXPEj1UrFhnnxZd9VZww==
X-Received: by 2002:a05:600c:3b9c:b0:42c:c401:6d8b with SMTP id
 5b1f17b1804b1-4362aa2deaemr135600015e9.7.1734430888093; 
 Tue, 17 Dec 2024 02:21:28 -0800 (PST)
Received: from [10.43.17.62] (nat-pool-brq-t.redhat.com. [213.175.37.10])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-436362b64a5sm114620265e9.29.2024.12.17.02.21.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 17 Dec 2024 02:21:27 -0800 (PST)
Message-ID: <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
Date: Tue, 17 Dec 2024 11:21:26 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
To: Glass Su <glass.su@suse.com>, Heming Zhao <heming.zhao@suse.com>
Cc: "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, mchang@suse.com, 
 grub-devel@gnu.org, util-linux@vger.kernel.org
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
Content-Language: en-US, cs
From: Zdenek Kabelac <zdenek.kabelac@gmail.com>
In-Reply-To: <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=zdenek.kabelac@gmail.com; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 17 Dec 2024 08:47:57 -0500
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

RG5lIDE3LiAxMi4gMjQgdiAxMDoxMyBHbGFzcyBTdSBuYXBzYWwoYSk6Cj4gCj4+IE9uIERlYyAx
NywgMjAyNCwgYXQgMTY6MzQsIEhlbWluZyBaaGFvIDxoZW1pbmcuemhhb0BzdXNlLmNvbT4gd3Jv
dGU6Cj4+Cj4+IEhpIExWTTIgbWFpbnRhaW5lcnMsCj4+Cj4+IE9uZSBvZiBTVVNFJ3MgY3VzdG9t
ZXJzIGVuY291bnRlcmVkIGFuIGlzc3VlIHdpdGggTFZNMi4gVGhlIHVzZXIgY3JlYXRlZCBzZXZl
cmFsIHBhcnRpdGlvbnMsIG9uZSBvZiB3aGljaCB3YXMgbWFya2VkIGFzICJCSU9TIGJvb3QiICg0
KSBpbnN0ZWFkIG9mICJMSU5VWCBMVk0iICg4RSkuIFN1YnNlcXVlbnRseSwgdGhlIHVzZXIgcmFu
IHB2Y3JlYXRlL3ZnY3JlYXRlL2x2Y3JlYXRlIG9uIHRoaXMgcGFydGl0aW9uLiBEdXJpbmcgYSBz
eXN0ZW0gdXBkYXRlLCBncnViMi1pbnN0YWxsIGluc3RhbGxlZCBHUlVCMiBpbiB0aGUgIkJJT1Mg
Ym9vdCIgcGFydGl0aW9uLCByZXN1bHRpbmcgaW4gTFZNMiBtZXRhZGF0YSBjb3JydXB0aW9uLgo+
Pgo+PiBUaGUgcm9vdCBjYXVzZSBvZiB0aGlzIGlzc3VlIGlzIHRoYXQgZ3J1YjItaW5zdGFsbCB0
YXJnZXRzIHRoZSAiQklPUyBib290IiBwYXJ0aXRpb24gd2hlbiB0aGlzIGx2bTIgZGV2aWNlIGlz
IHNwZWNpZmllZCBmb3IgaW5zdGFsbGF0aW9uLiBJZiB0aGUgdXNlciBoYWQgaW5pdGlhbGx5IG1h
cmtlZCB0aGUgcGFydGl0aW9uIGFzICJMSU5VWCBMVk0iLCBncnViMi1pbnN0YWxsIHdvdWxkIG5v
dCBoYXZlIGNob3NlbiB0aGlzIHBhcnRpdGlvbi4KPj4KPj4gT24gdGhlIG90aGVyIGhhbmQsIGl0
IHdvdWxkIGJlIGJlbmVmaWNpYWwgaWYgTFZNMiBjb3VsZCBpbXBsZW1lbnQgYSBuZXcgZmlsdGVy
IG9yIGEgZmlsdGVyIGZ1bmN0aW9uIHRvIGRldGVjdCBhbmQgZXhjbHVkZSB0aGUgIkJJT1MgYm9v
dCIgcGFydGl0aW9uIGZyb20gYmVpbmcgY29uc2lkZXJlZCBhIHZhbGlkIHRhcmdldCBmb3IgTFZN
MiBkZXZpY2UgY3JlYXRpb24uIFRoaXMgY291bGQgaW52b2x2ZSBpc3N1aW5nIGEgd2FybmluZyBv
ciBlcnJvciBtZXNzYWdlIHRvIGFsZXJ0IHRoZSB1c2VyIG9mIHRoZSBwb3RlbnRpYWwgY29uZmxp
Y3QuIFRoaXMgbWF5IGFsc28gaGVscCB1c2VyIHRvIG5vdGljZSB0aGUgaXNzdWUgbW9yZSBlYXNp
bHkuCgpIaQoKbHZtMiBpcyB1c2luZyAgYmxraWQgdG8gZGV0ZWN0ICdwcmVzZW50JyBzaWduYXR1
cmUgb24gYSBibG9jayBkZXZpY2UgLSBhbmQgCm5vcm1hbGx5IHByb21wdCB0byBjb25maXJtIHdp
cGluZyBzdWNoIHNpZ25hdHVyZS4KCldlIG1heSBwb3NzaWJseSBhZGQgc2ltaWxhciBsb2dpYyBm
b3IgJ3BhcnRpdGlvbiBzaWduYXR1cmVzJy4KCkhvd2V2ZXIgdGhlcmUgaXMgc3RpbGwgdGhlIHBs
YWluIGZhY3QgdGhhdCBsdm0yICB3aXRoICAtLWZvcmNlICBvciBldmVuIGp1c3QgCictLXllcycg
b3B0aW9uIGlzIGFzc3VtZWQgdG8gc2ltcGx5IHByb2NlZWQgIGFuZCBjbGVhbiZjbGVhciBzdWNo
IGNvbmZsaWN0aW5nIApzaWduYXR1cmVzIGFuZCBzaW1wbHkgbWFrZXMgdGhlIGJsb2NrIGRldmlj
ZSB0byBiZSBhIFBWLgoKQWxsIHRoYXQgc2FpZCBJTUhPIHByaW1hcnkgYnVnIGhlcmUgaXMgd2l0
aGluICAnZ3J1YjItaW5zdGFsbCcgIHdoaWNoIHNpbXBseSAKc2hvdWxkIG5vdCBiZSBibGluZGlu
Z2x5IG92ZXJ3cml0aW5nICBibG9jayBkZXZpY2Ugd2hpY2ggaXMgaW4gdXNlIC0gdGhpcyAKc2hv
dWxkIGJlIGZpeGVkIEFTQVAgYXMgdGhlcmUgaXMgdGhlIGJpZ2dlc3QgcmlzayBvZiBkYXRhIGxv
c3MsIGFsdGhvdWdoIEkgCmd1ZXNzIGV2ZXJ5b25lIGlzIHVzaW5nICAnZ3J1YjItaW5zdGFsbCAt
LWZvcmNlJyAgLSBhcyB3aXRob3V0IHRoaXMgb3B0aW9uIAooZXZlbiBpbiBteSBwZXJzb25hbCBl
eHBlcmllbmNlKSBpcyB0eXBpY2FsbHkgcmVmdXNpbmcgdG8gZG8gYW55IHdvcmsuLi4uCgpBbmQg
c2FtZSBhcHBsaWVzIHRvIG1vc3QgVUkgdG9vbHMgSSd2ZSBzZWVuIHRoYXQgdXNlIGx2bTIgLSBh
bGwgc2VlbSB0byBiZSAKcHVzaGluZyAgJy0tZm9yY2UgJiAtLXllcycgd2l0aCBlYWNoIGl0IGVt
aXR0ZWQgbHZtMiBjb21tYW5kLi4uCgpSZWdhcmRzCgpaZGVuZWsKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
