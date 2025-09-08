Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C13B2CA1016
	for <grub-devel@archiver.kernel.org>; Mon,  8 Sep 2025 07:32:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvWLo-0004aa-8x; Mon, 08 Sep 2025 03:31:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uvWLD-0004L4-Bk
 for grub-devel@gnu.org; Mon, 08 Sep 2025 03:31:18 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uvWKv-0002gN-GY
 for grub-devel@gnu.org; Mon, 08 Sep 2025 03:31:05 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-3e2055ce7b3so2467831f8f.0
 for <grub-devel@gnu.org>; Mon, 08 Sep 2025 00:30:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757316641; x=1757921441; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3hoGMV5lLBiQl1pmcv2cj4Pb4z+SlOBkctvJDuAtQ2c=;
 b=VL9W2XdiIQNZBSh9VO78ROj83Pt72Hl9OqlCPHiVjyjkks4HYfEU1NLkxhELPpodnX
 +QJuR4RgDLjvRnWjwifRxfK5IviVo93moxteLbFDEaAwlGFUUmIbizzqvWNsD9WL4wlR
 vzJcBsJgXqBzMQ1oZxbbaF1AqA004iAgb3BQAjzu7tXrPvRBrf5oiqRkkm2lqERTt6lm
 WZKhzFkEogNXBVyxhaWwjqW00lzvwLSS/mA34MLZHc4dfoRk5wWTA+3ZmgxtbpPSoaTI
 YNUgWOPp6e5E91R1W9kEljRxXLM+pLY2/vb8I70yPJBoHtc2Xh8xQbIDJh9g1ihQNv0r
 ItjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757316641; x=1757921441;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=3hoGMV5lLBiQl1pmcv2cj4Pb4z+SlOBkctvJDuAtQ2c=;
 b=nlJ2RXXKAYGAWC7LBo4SogsejeaUiEZ8A/8EnB1oPWxkGHmVzO4Ol6tbnB0dIfuvIu
 3p8gknrCEChLcBK5lBsitehW9PwUgksNLDvc+bFEZL22R9T2YoRa19A0L55Fhps8KyaN
 g24CMVTYnUKycJ9r5C+1A6aHTrUi5jg2GZdy02IeYr/MLTQfafSEtFUYOZIYCh19olj7
 f9NtWPG2INDP23FcjyzcTGSOtU+b79SEzDFUXsJEVJHAtfYNr2zyELaVnwQz7h9k1cLO
 rmJ930Qh/fZa3XGwfsSP+fcHF+LbHtPxz3a+L/1Zak1EJEY6uD+K16xhpRovj8r5tHKn
 zGPQ==
X-Gm-Message-State: AOJu0YzdzB0EyLHLysiX9nvQ1eCY6dFKp3epZc2zHJWfcbq6ToQbSTVz
 /Gqgq6ZnunhZdOLId379cNBkTsBzrxSsHFpabD9PEs4y6gyzr961/BD5+rxfv21nRnbDXl6yN01
 iA1M6
X-Gm-Gg: ASbGncsEadsDCtxZ7ATsDdoiqWVlDEcg3BF7MDZvdfv2ml7G3G2UJM6797PpExOpEjx
 +9dGYIjlZRaRa/BOK8SJkw0N3bj4HTeUFZfojbA7MLEnjs9fWzLbUzoQamsfzfN94PHxU5CBHFC
 L2GtLWDsBKBQYlwQCw5iGZeosJnl5kkRjSl7CswEMjKrnC7FY64JrF1kxF2/MJlWTApIEtpSLqj
 jgIHp0ebQEv7YSvi5VRN+8U/GV66Freg0EVy+n12HWRL5sa+n/ILuipCc1D2MikHNIt2X8IOdjI
 71Jau7bZRtKOe+XT1Ju6l+QUfRPYzxG3wU+2BL+C+O2SUBb8IgQcN0xwGmrZqS8q1pb+uM7bQeZ
 Z4x8YispzOfPB1uHQthogYrDeUZHRgor1UbkNSKN36TZYhkwey1t0jowe3cLzRIi9ew70lFzAYd
 2lMxrncTlf0U8lg3Q=
X-Google-Smtp-Source: AGHT+IE4U3AJmrytYviwSH5P20mD3Z7tfiMBhLxgGrR2Z8Q/aSgJHxPOK4GmR2ZXeova2o7ATiy7LQ==
X-Received: by 2002:a5d:5d12:0:b0:3e5:f1e2:6789 with SMTP id
 ffacd0b85a97d-3e64c692dfcmr5776856f8f.59.1757316640927; 
 Mon, 08 Sep 2025 00:30:40 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1eb2-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1eb2:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24cb28e33d7sm119455495ad.89.2025.09.08.00.30.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 08 Sep 2025 00:30:40 -0700 (PDT)
Date: Mon, 8 Sep 2025 15:30:38 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 0/8] Add support for external environment block on Btrfs
Message-ID: <di43sexd3cstvfz3y3rczqddnp5tk72h4dak4t4gqxxpm2a6gs@zi6nre277g42>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20250902064605.206895-1-mchang@suse.com>
 <20250905203224.lgovonklipxkkboh@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250905203224.lgovonklipxkkboh@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBTZXAgMDUsIDIwMjUgYXQgMTA6MzI6MjRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgU2VwIDAyLCAyMDI1IGF0IDAyOjQ1OjU2UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIHNlcmllcyBhZGRzIHN1
cHBvcnQgZm9yIHN0b3JpbmcgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sgaW4KPiA+IGEgcmVz
ZXJ2ZWQgYXJlYSBvZiB0aGUgQnRyZnMgaGVhZGVyLiBPbiBjb3B5IG9uIHdyaXRlIGZpbGVzeXN0
ZW1zIHN1Y2gKPiA+IGFzIEJ0cmZzLCB0aGUgbm9ybWFsIGZpbGUgYmFzZWQgZW52YmxrIGNhbm5v
dCBiZSB1cGRhdGVkIHNhZmVseSBhdAo+ID4gcnVudGltZSBiZWNhdXNlIGJsb2NrIGFkZHJlc3Nl
cyBhcmUgbm90IHN0YWJsZS4gVGhlIHJlc2VydmVkIGFyZWEKPiA+IHByb3ZpZGVzIGEgZml4ZWQg
bG9jYXRpb24gdGhhdCBHUlVCIGNhbiB3cml0ZSBkaXJlY3RseSwgYWxsb3dpbmcKPiA+IGNvbW1h
bmRzIHN1Y2ggYXMgZ3J1Yi1yZWJvb3QgYW5kIHNhdmVkZWZhdWx0IHRvIHdvcmsgb24gQnRyZnMg
dm9sdW1lcy4KPiA+Cj4gPiBUaGUgc2VyaWVzIHByb2NlZWRzIGluIHNtYWxsIGNodW5rcyB0byBr
ZWVwIGVhY2ggY2hhbmdlIGJ1aWxkYWJsZSBhbmQKPiA+IGVhc2llciB0byByZXZpZXcuIFRoZSBm
aXJzdCBwYXRjaGVzIGFkZCBuZXcgZGF0YSBzdHJ1Y3R1cmVzIGFuZCBoZWxwZXJzCj4gPiBmb3Ig
Y3JlYXRpbmcsIG9wZW5pbmcsIGFuZCB3cml0aW5nIGFuIGVudmlyb25tZW50IGJsb2NrIGluIHRo
ZSByZXNlcnZlZAo+ID4gYXJlYS4gTGF0ZXIgcGF0Y2hlcyB1cGRhdGUgc2V0X3ZhcmlhYmxlcywg
dW5zZXRfdmFyaWFibGVzLCBhbmQKPiA+IGxpc3RfdmFyaWFibGVzIHNvIHRoZXkgY2FuIHVzZSB0
aGUgZXh0ZXJuYWwgYmxvY2sgd2hlbiBpdCBpcyBwcmVzZW50LiBBbgo+ID4gZW50cnkgaXMgYWRk
ZWQgdG8gdGhlIEJ0cmZzIGhlYWRlciB0byByZXNlcnZlIHNwYWNlIGF0IDI1NiBLaUIgZm9yIHRo
ZQo+ID4gZW52aXJvbm1lbnQgYmxvY2suIEZpbmFsbHksIGdydWIuY2ZnIGlzIG1vZGlmaWVkIHNv
IHRoYXQgbG9hZF9lbnYgYW5kCj4gPiBzYXZlX2VudiB1c2UgdGhlIGV4dGVybmFsIGJsb2NrIGF1
dG9tYXRpY2FsbHkgd2hlbiBlbnZfYmxvY2sgaXMgZGVmaW5lZC4KPiA+Cj4gPiBNaWNoYWVsIENo
YW5nICg4KToKPiA+ICAgdXRpbC9ncnViLWVkaXRlbnY6IGFkZCBiYXNpYyBzdHJ1Y3R1cmVzIGFu
ZCBwcm9iZSBjYWxsIGZvciBleHRlcm5hbAo+ID4gICAgIGVudmJsawo+ID4gICB1dGlsL2dydWIt
ZWRpdGVudjogYWRkIGZzX2VudmJsayBvcGVuIGhlbHBlcgo+ID4gICB1dGlsL2dydWItZWRpdGVu
djogYWRkIGZzX2VudmJsayB3cml0ZSBoZWxwZXIKPiA+ICAgdXRpbC9ncnViLWVkaXRlbnY6IHdp
cmUgc2V0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZibGsKPiA+ICAgdXRpbC9ncnViLWVk
aXRlbnY6IHdpcmUgdW5zZXRfdmFyaWFibGVzIHRvIG9wdGlvbmFsIGZzX2VudmJsawo+ID4gICB1
dGlsL2dydWItZWRpdGVudjogd2lyZSBsaXN0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZi
bGsKPiA+ICAgYnRyZnM6IGFkZCBlbnZpcm9ubWVudCBibG9jayB0byByZXNlcnZlZCBoZWFkZXIg
YXJlYQo+ID4gICAwMF9oZWFkZXIuaW46IHdpcmUgZ3J1Yi5jZmcgdG8gdXNlIGVudl9ibG9jayB3
aGVuIHByZXNlbnQKPiAKPiBJIGhhdmUgc3RvcHBlZCByZXZpZXdpbmcgdGhlIHNlcmllcyBhdCB0
aGUgcGF0Y2ggIzQuIFNvbWUgY29kZSByZXF1aXJlcwo+IGNsYXJpZmljYXRpb24uIEFkZGl0aW9u
YWxseSwgcGxlYXNlIGFkZCBhIGRlc2NyaXB0aW9uIG9mIHRoZSBuZXcgZmVhdHVyZQo+IHRvIHRo
ZSBHUlVCIGRvY3VtZW50YXRpb24uCgpUaGFua3MgYSBsb3QgZm9yIHlvdXIgdGltZSBhbmQgZWZm
b3J0IGluIHJldmlld2luZyB0aGUgcGF0Y2hlcy4gSSB3aWxsCmFkZCBhIHNlY3Rpb24gaW4gdGhl
IGRvY3VtZW50YXRpb24gdG8gYmV0dGVyIGRlc2NyaWJlIHRoZSBmZWF0dXJlIGluIHRoZQpuZXh0
IHZlcnNpb24uCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
