Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED6A8D2ECF6
	for <grub-devel@archiver.kernel.org>; Mon, 19 Jan 2026 23:15:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vhySU-0000AE-IU; Mon, 19 Jan 2026 18:14:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vhyST-00008y-Dm
 for grub-devel@gnu.org; Mon, 19 Jan 2026 18:14:53 -0500
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vhySR-00080f-U4
 for grub-devel@gnu.org; Mon, 19 Jan 2026 18:14:53 -0500
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-88a2f2e5445so60554276d6.1
 for <grub-devel@gnu.org>; Mon, 19 Jan 2026 15:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1768864490; x=1769469290; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=SfAZST0pPkqGDRMyd7+Uc1PWJkcc2QoFME+7+xGg3sg=;
 b=TYUsvbUsGT92E4HwvVqk9Wl2nd351JTxaUltqfpg33xoDWW4f5MphEDX4zPQY5MuPE
 7u0MvXzo/w+6ZkZdDPgQoDUJCxgjCZjZfh5Cvs9I+XMZvVcppacS5E0y2H3bO/u+W+9z
 eaTx0WkFnHAVb7L6NvuJDYLGXdcY+TRp6cXK+dgZxn4QmzUmBTNrzdXF18TN3k0nuZ93
 zOiNEJCeUqCzLHsVzBA1cApPW8fDGsSJdLBpyDOlWtLxKWIXbGOXjjXzqts5yAG4DVre
 oDggkc5dxaFkVS40fKD5K5+B/hqnHHPsWKltgDILoFi9aswvKZW8iZKyYrT84zWrDA0C
 /ZYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768864490; x=1769469290;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=SfAZST0pPkqGDRMyd7+Uc1PWJkcc2QoFME+7+xGg3sg=;
 b=Qp7dnQaDS266Hid14Zqfhl89O3bf7ZMA5MeGlUwIlWV4KHQqJNRZtaweEfkrspbJP8
 Dd1ZEumP0nbmBrl2HFIAUSzc0KllgWKDIQFJkuCTF2oNwnBLzYp+bINbzV8KJhvx6EFk
 0XMU8cX8bB3Hsf4oOlHv3UmOKpAC38xgfpLN+zrxnEugNekl1YUBbKTBumdaSLVHOyFR
 W0ix1TwQptqFGpaKxX79UpL2xXGzBlgajqgPMcEi0ptXEL1IgFbs1LBYwXyA8TUPCy0A
 esNPD6x6eU7+FH0Cn+J8Tzs5Zmd/WqjAbDdWu4alm9qJMy9qVEmD7itcS9XxObpt5hxW
 C4pQ==
X-Gm-Message-State: AOJu0YzIv6zRrfnZKbYmTIZtc1m+/XxKfwnEtezBhJda9fsRdphVBU63
 dMz6jTKjbxOY6gufqtpY+zxKQTXB4LUaFHVCT2liwvUXLhs3UqBlz3Up
X-Gm-Gg: AZuq6aLpV4YCh77GZu4W8MIg/lGbkxqNHU8qzdoKOk2iqsI0EY6/ISGtMTLPWeI2Bca
 yclAEY4BN+qse0dnt63fVOQWyZwqHuRE4In7H/lSxNR6983pWr4uL6iA9JcLETB9J6X5cUq+n9P
 bRB8WrV/A8EGbckMUYndqmUEIgcQGg3O6IHJFeal3U0MeYBinb3KyI4BXjGFQlgCSOmq2MpG/nJ
 CTcuXAnWYTq/mjoCH7NP033fylQjrZCMa1nfROpTZ5uf++I+GWadn2jC65R1hSwFrnM8bMNpoPI
 hLrtt9cJ+b9pFcc21pvZUk0k3nUNAXMD+2Aem5AwI9DgAAPC2C3MGf7PUHpSvr+K/k7dfyzYjK3
 Suxo15Ke6F3a6PezIqZITrC5a0wrbimk9YGOzKYfZAlMV4l39ZG+YHzpbLF+dQn02uAFTK8OZEM
 E42uO3kGUPtqpL1kdVLl19VAlaJGSXySDLtVE+ewJy8jFBokUAfoDq0G0=
X-Received: by 2002:a05:6214:4b98:b0:894:4707:abf7 with SMTP id
 6a1803df08f44-8944707acf6mr77016196d6.33.1768864490280; 
 Mon, 19 Jan 2026 15:14:50 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:50c9:1453:8b28:5bf3?
 ([2602:47:d950:ab00:50c9:1453:8b28:5bf3])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8c6a71ad7a2sm925357385a.3.2026.01.19.15.14.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 19 Jan 2026 15:14:49 -0800 (PST)
Message-ID: <08077541-ff49-4974-afd6-ec296d98fea4@gmail.com>
Date: Mon, 19 Jan 2026 18:14:49 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/1] Check linker for --image-base support
To: Daniel Kiper <dkiper@net-space.pl>, nine-ball@tutanota.com
Cc: grub-devel@gnu.org, list@eworm.de, Mike Gilbert <floppym@gentoo.org>
References: <OjG1w2f--F-9@tutanota.com>
 <20260119150830.vob662ugki75lzos@tomti.i.net-space.pl>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20260119150830.vob662ugki75lzos@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf31.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

CgpPbiAxLzE5LzI2IDEwOjA4LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gSGksCj4gCj4gQWRkaW5n
IE5pY2hvbGFzIGFuZCBNaWtlLi4uCj4gCj4gT24gU3VuLCBKYW4gMTgsIDIwMjYgYXQgMDE6MjE6
MTRQTSArMDEwMCwgSHVzdGxlciBPbmUgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4+IEkgaGFkIHRv
IHJldmVydCB0aGUgY29tbWl0IHdoZW4gdXBkYXRpbmcgR1JVQiB0byAyLjE0IG9uIFtuaXhwa2dz
XShodHRwczovLwo+PiBnaXRodWIuY29tL05peE9TL25peHBrZ3MvcHVsbC80ODExMTIpLgo+Pgo+
PiBBbHNvLCBMZWFoIFJvd2UgaGFzIGFsc28gZG9uZSB0aGUgc2FtZSBvbiBbTGlicmVib290XSho
dHRwczovL2NvZGViZXJnLm9yZy8KPj4gbGlicmVib290L2xibWsvc3JjL2JyYW5jaC9tYXN0ZXIv
Y29uZmlnL2dydWIvbnZtZS9wYXRjaGVzLzAwMTAtUmV2ZXJ0LQo+PiBjb25maWd1cmUtQ2hlY2st
bGlua2VyLWZvci1pbWFnZS1iYXNlLXN1cHBvcnQucGF0Y2gKPj4gKS4KPj4KPj4gRm9yIG1lLCBh
dCBsZWFzdCwgYmVoYXZpb3Igd2FzIHVuaXZlcnNhbGx5IGJyb2tlbiBvbiBib3RoIGNsYW5nIChM
TFZNMjEpIGFuZAo+PiBHQ0MuCj4gCj4gSXQgbG9va3MgaXQgaXMgcmVsYXRlZCB0byBuZXdlciBs
aW5rZXIgdmVyc2lvbnMuIE9sZGVyIG9uZXMgd29yayB3aXRob3V0Cj4gYW55IGlzc3VlLiBBbnl3
YXksIHNvcnJ5IGZvciB0aGUgaXNzdWVzLi4uCj4gCj4gTmljaG9sYXMsIG1heSBJIGFzayB5b3Ug
dG8gaW52ZXN0aWdhdGUgdGhpcyBicmVha2FnZSBhbmQgcG9zdCBhIGZpeD8KCkkndmUgYWxyZWFk
eSBzdGFydGVkIGxvb2tpbmcuCgpJJ2xsIGxldCB5b3Uga25vdyB3aGVuIEkgaGF2ZSBzb21ldGhp
bmcuCgpUaGFua3MsCk5pY2hvbGFzIFZpbnNvbgoKPiAKPiBEYW5pZWwKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
