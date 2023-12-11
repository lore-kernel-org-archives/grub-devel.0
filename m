Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27FF6C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 08:23:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCbZP-0002lz-AQ; Mon, 11 Dec 2023 03:23:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rCbZN-0002lr-Lt
 for grub-devel@gnu.org; Mon, 11 Dec 2023 03:23:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rCbZJ-000274-Ir
 for grub-devel@gnu.org; Mon, 11 Dec 2023 03:23:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1702282990;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=A0QplGfxeNUSViLE9CU9FdTCTljlvAH+SJ9dmnGA4rE=;
 b=HzPS99E+KMQVZcBoNoeEQKNlLI30PRuTlAXCoMU921XFAJx7P+lSrcq9Rr9ks69ggUQQxq
 qiB1tO2A7GMY7LdeHicj964f8vske2TUGUgLfT2ZtMYF1dEjpEvo8r56tMbdNp4QjLCW3g
 owGuihhb6nmYxuQm7JTd5Wz1i7D+gu8=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611-vqowa2BBMEqlw-6PZGfPPg-1; Mon, 11 Dec 2023 03:23:08 -0500
X-MC-Unique: vqowa2BBMEqlw-6PZGfPPg-1
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2c9f80d8d0bso32920701fa.1
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 00:23:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702282986; x=1702887786;
 h=to:subject:message-id:date:user-agent:from:references:in-reply-to
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=A0QplGfxeNUSViLE9CU9FdTCTljlvAH+SJ9dmnGA4rE=;
 b=uqgBA8fpd4z++vwIAT/sYr/XJfWEAniWWIxceuobQHputd/NL7eHWX2i43PL7H4+eU
 XmWTH3lrnpTeYbJF+RWIJT1KC2xEPbyrn4/SxKj8g5SHo8wzrWX0T7rs9qNcita8Z8wI
 RnkIXvt0wuWnHG5EjgLxU6umfu4KKzB0WVB0WqZI/VnveUJEqEXWFD3MC0VJWI8TjfcD
 HGAXUrqWSjHLN0GlSEsDPcuZWBOQTosivv9sHT55VaLMgiAhMDEFkLPKxL0HRT3P/6JV
 LGalozdbi0jT8HUbMzVtUNn4qvvKdGIMyEo7eyN9rNBbCopAE/NL7PqUNnK4RYA5iMgT
 GhqQ==
X-Gm-Message-State: AOJu0Yx+GwQbW8cpUcqWRTXA7lhI9FEuHJhDmJCfFDYHx+fU5oJw4rNy
 ICYqO5SpefGC0LlqAokB+mTRqimalQh4GiuVgNENuAje20Rzw8jgzaQS1acBFPz19Y85tmTmnXH
 T7Ipkayvh8OonkCVR59lzBgBTv+16vy9Caag=
X-Received: by 2002:a2e:2204:0:b0:2cc:1d8a:f6c1 with SMTP id
 i4-20020a2e2204000000b002cc1d8af6c1mr800108lji.44.1702282986788; 
 Mon, 11 Dec 2023 00:23:06 -0800 (PST)
X-Google-Smtp-Source: AGHT+IFD/B/MmzRgCE7s7Z7nKtQNlKn9LHaF54VHoLNAwq0hKyaZmiOBGfEVL2UYFVgeqZAsV2BviZgo+jL5XqErmpg=
X-Received: by 2002:a2e:2204:0:b0:2cc:1d8a:f6c1 with SMTP id
 i4-20020a2e2204000000b002cc1d8af6c1mr800103lji.44.1702282986471; Mon, 11 Dec
 2023 00:23:06 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 11 Dec 2023 00:23:05 -0800
MIME-Version: 1.0
In-Reply-To: <20231208172011.896440-1-mate.kukri@canonical.com>
References: <20231208172011.896440-1-mate.kukri@canonical.com>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Mon, 11 Dec 2023 00:23:05 -0800
Message-ID: <CA+bRGFo1k_7SgegjPOUZTk9PcQCoeC2Wm_N04DLOBAeLwwot3g@mail.gmail.com>
Subject: Re: [PATCH] grub-core/Makefile.am: Make path to extra_deps.lst
 relative to $(top_srcdir)/grub-core
To: Mate Kukri <mate.kukri@canonical.com>, grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

UXVvdGluZyBNYXRlIEt1a3JpICgyMDIzLTEyLTA4IDE4OjIwOjEyKQo+IDE1NGRjYjFhZWE5Zjhm
YzQyYjJiY2U5OGJlYmVkMDA0ZDc3ODNhN2QgYnJva2Ugb3V0IG9mIHRyZWUgYnVpbGRzIGJ5Cj4g
aW50cm9kdWNpbmcgdGhlIGV4dHJhX2RlcHMubHN0IGZpbGUgaW50byB0aGUgc291cmNlIHRyZWUg
YnV0IHJlZmVyZW5jaW5nCj4gaXQganVzdCBieSBuYW1lIGluIGdydWItY29yZS9NYWtlZmlsZS5h
bS4KPgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNv
bT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmFtIHwgNCArKy0tCj4gIDEgZmlsZSBjaGFu
Z2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL01ha2VmaWxlLmFtIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCj4gaW5kZXggYTQ4Y2Uz
N2I0Li5mMTg1NTBjMWMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCj4gKysr
IGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCj4gQEAgLTQ1NCw4ICs0NTQsOCBAQCBjcnlwdG8ubHN0
OiAkKHNyY2RpcikvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9jcnlwdG8ubHN0Cj4gIHBsYXRm
b3JtX0RBVEEgKz0gY3J5cHRvLmxzdAo+ICBDTEVBTkZJTEVTICs9IGNyeXB0by5sc3QKPgo+IC1z
eW1pbmZvLmxzdDogZ2Vuc3ltaW5mby5zaCBrZXJuZWxfc3ltcy5sc3QgZXh0cmFfZGVwcy5sc3Qg
JChNT0RVTEVfRklMRVMpCj4gLSAgICAgICBjYXQga2VybmVsX3N5bXMubHN0IGV4dHJhX2RlcHMu
bHN0ID4gJEAubmV3Cj4gK3N5bWluZm8ubHN0OiBnZW5zeW1pbmZvLnNoIGtlcm5lbF9zeW1zLmxz
dCAkKHRvcF9zcmNkaXIpL2dydWItY29yZS9leHRyYV9kZXBzLmxzdCAkKE1PRFVMRV9GSUxFUykK
PiArICAgICAgIGNhdCBrZXJuZWxfc3ltcy5sc3QgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvZXh0
cmFfZGVwcy5sc3QgPiAkQC5uZXcKPiAgICAgICAgIGZvciBtIGluICQoTU9EVUxFX0ZJTEVTKTsg
ZG8gXAo+ICAgICAgICAgICBzaCAkPCAkJG0gPj4gJEAubmV3IHx8IGV4aXQgMTsgXAo+ICAgICAg
ICAgZG9uZQo+IC0tCj4gMi4zOS4yCgpMb29rcyBnb29kIHRvIG1lLgoKVGhhbmsgeW91IGZvciBw
b3N0aW5nIHRoaXMuCgotT2xpdmVyCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
