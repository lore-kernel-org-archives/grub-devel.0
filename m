Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F1E9C61D9B
	for <grub-devel@archiver.kernel.org>; Wed, 22 Nov 2023 10:33:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5kXg-0005Uc-2o; Wed, 22 Nov 2023 05:33:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r5kXe-0005Sg-2d
 for grub-devel@gnu.org; Wed, 22 Nov 2023 05:33:10 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r5kXc-00026c-55
 for grub-devel@gnu.org; Wed, 22 Nov 2023 05:33:09 -0500
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BC6ED40614
 for <grub-devel@gnu.org>; Wed, 22 Nov 2023 10:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700649185;
 bh=yK80K7QDUhovCYyJAIqBfB/vnmWNj8pXnNCAnnTofyI=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=GThJ7dcL+EpeOxEPplQ7IxC/DyHg+nEYOWRxbWHrik6bD/+OyzhnYTNqchtW7XPiK
 RnT/A4F4hAuzkFFQZudXwPjOga+xKMHNSzisOvdf60labgzH9LifW+7e37OJ1lYFEZ
 oxPXvTwZSDaqHSUJ3I+fZTa+o0tEfu7D1IeuN7yggXrhCFErRO7HNxGbMZxXM2sGxr
 KggwOOABONhAD+wLFPF5fMe6toRAx0tDHTaIATKZqi6fxZWeLND9t4lAyjgFeKSsFz
 52lD7UuV3jXxVu2ARpkddzlJ1SanX8rNgOHuQigUjh8FV/QUDSOQ9MtDI8RwT0u0VF
 ICQU3kZB4JyjQ==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-408374a3d6bso24682555e9.0
 for <grub-devel@gnu.org>; Wed, 22 Nov 2023 02:33:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700649184; x=1701253984;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=yK80K7QDUhovCYyJAIqBfB/vnmWNj8pXnNCAnnTofyI=;
 b=gQNLABtQS3Nz+DURs2pkBfEqf4zSVECpnMFL17SEZXegbceyKsjAqqfAj3GIBKsk+K
 LkPN0PLxZ63TzLavQf62fBaaLRu28t9rFpnN1oVqaIMruAaHxteI+xIZ6UQVrU9ZneVI
 lNtbI8pnEU/YhDVhaB4OQ2iRyv7r7SXo67SrK1KSLlk3Lfr3weZ3lyVTUNuiPWvSrKF0
 Iwk/Oni02/77MV8aUCbbSb+NaGNBSigVdBLvl89/3lSnZOf8Hc5z64PbydR6/dBO/dRP
 TshM5/+iErUkzRAwI7vJWFBHRIHgCcHEMh26v8218H/5+YtsOjuysvfuwKTH9bHIiIWV
 bm8A==
X-Gm-Message-State: AOJu0Yw+OLaDWmL/0LOY1rhAt45GBVM4CZjSsc59TGuXmqX9e8nZzbkj
 827tUr26fbVmxEsGQ6pzOQ2BMb6RE8RM8firED6S7FsGEr68Fron+IeTNheMo6lirwmEsk71JGL
 l3/UxMvTzv+HYLZPmEmqyKbVNLbBB9dvbmHBl
X-Received: by 2002:a05:6000:1ac6:b0:332:ce60:5c34 with SMTP id
 i6-20020a0560001ac600b00332ce605c34mr1312317wry.49.1700649184677; 
 Wed, 22 Nov 2023 02:33:04 -0800 (PST)
X-Google-Smtp-Source: AGHT+IE0UbgtmAp7rTtj+0B2FoqzrSbnPDUuzGha9ZOHYSkdHdayeZLbLU6QE72oiHrvegJmnnYQAg==
X-Received: by 2002:a05:6000:1ac6:b0:332:ce60:5c34 with SMTP id
 i6-20020a0560001ac600b00332ce605c34mr1312304wry.49.1700649184351; 
 Wed, 22 Nov 2023 02:33:04 -0800 (PST)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 a10-20020a056000100a00b00332d32efff5sm983207wrx.74.2023.11.22.02.33.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 22 Nov 2023 02:33:04 -0800 (PST)
Date: Wed, 22 Nov 2023 11:33:02 +0100
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: Re: [PATCH v2] grub-install: Delay copying files to grubdir after
 install_device was validated.
Message-ID: <20231122103302.jyian6vi4kqlbpvg@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20231122100627.26688-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231122100627.26688-1-mate.kukri@canonical.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

T24gV2VkLCBOb3YgMjIsIDIwMjMgYXQgMTA6MDY6MjdBTSArMDAwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBQcmV2aW91c2x5IGdydWItaW5zdGFsbCBjb3BpZWQgbW9kdWxlcyB0byBncnViZGlyIGJl
Zm9yZSBkb2luZyBhbnkgdmFsaWRhdGlvbiBvbgo+IHRoZSBpbnN0YWxsX2RldmljZS4KPiAKPiBX
aGVuIGdydWItaW5zdGFsbCB3YXMgY2FsbGVkIHdpdGggYW4gaW52YWxpZCBpbnN0YWxsX2Rldmlj
ZSwgbW9kdWxlcwo+IHdlcmUgYWxyZWFkeSBjb3BpZWQgdG8gL2Jvb3QgYmVmb3JlIGl0IGZvdW5k
IG91dCBhbmQgd2FzIGZvcmNlZCB0byByZWx5Cj4gb24gYXRleGl0IHJvbGxiYWNrLgo+IAo+IFRo
aXMgcGF0Y2ggZGVsYXlzIGNvcHlpbmcgdGhlIG1vZHVsZXMgYWZ0ZXIgYXQgbGVhc3Qgc29tZSBp
bnN0YWxsX2RldmljZQo+IHZhbGlkYXRpb24gd2FzIGRvbmUsIGFuZCB0aHVzIHJlZHVjZXMgcmVs
aWFuY2Ugb24gc3VjY2Vzc2Z1bCByb2xsYmFjay4KPiAtLS0KPiAgdXRpbC9ncnViLWluc3RhbGwu
YyB8IDE0ICsrKysrKystLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyks
IDcgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91
dGlsL2dydWItaW5zdGFsbC5jCj4gaW5kZXggMWFkMDRkYjM2Li5mZDc5OWE3NWYgMTAwNjQ0Cj4g
LS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYwo+ICsrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiBA
QCAtMTI5MSwxMyArMTI5MSw2IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gIAl9
Cj4gICAgICB9Cj4gIAo+IC0gIGdydWJfaW5zdGFsbF9jb3B5X2ZpbGVzIChncnViX2luc3RhbGxf
c291cmNlX2RpcmVjdG9yeSwKPiAtCQkJICAgZ3J1YmRpciwgcGxhdGZvcm0pOwo+IC0KPiAtICBj
aGFyICplbnZmaWxlID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0ICgyLCBncnViZGlyLCAiZ3J1YmVu
diIpOwo+IC0gIGlmICghZ3J1Yl91dGlsX2lzX3JlZ3VsYXIgKGVudmZpbGUpKQo+IC0gICAgZ3J1
Yl91dGlsX2NyZWF0ZV9lbnZibGtfZmlsZSAoZW52ZmlsZSk7Cj4gLQo+ICAgIHNpemVfdCBuZGV2
ID0gMDsKPiAgCj4gICAgLyogV3JpdGUgZGV2aWNlIHRvIGEgdmFyaWFibGUgc28gd2UgZG9uJ3Qg
aGF2ZSB0byB0cmF2ZXJzZSAvZGV2IGV2ZXJ5IHRpbWUuICAqLwo+IEBAIC0xNDE5LDYgKzE0MTIs
MTMgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAgCX0KPiAgICAgIH0KPiAgCj4g
KyAgZ3J1Yl9pbnN0YWxsX2NvcHlfZmlsZXMgKGdydWJfaW5zdGFsbF9zb3VyY2VfZGlyZWN0b3J5
LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViZGlyLCBwbGF0Zm9ybSk7Cj4gKwo+
ICsgIGNoYXIgKmVudmZpbGUgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGdydWJkaXIsICJn
cnViZW52Iik7Cj4gKyAgaWYgKCFncnViX3V0aWxfaXNfcmVndWxhciAoZW52ZmlsZSkpCj4gKyAg
ICBncnViX3V0aWxfY3JlYXRlX2VudmJsa19maWxlIChlbnZmaWxlKTsKPiArCj4gICAgaWYgKCFo
YXZlX2Fic3RyYWN0aW9ucykKPiAgICAgIHsKPiAgICAgICAgaWYgKChkaXNrX21vZHVsZSAmJiBn
cnViX3N0cmNtcCAoZGlza19tb2R1bGUsICJiaW9zZGlzayIpICE9IDApCj4gLS0gCj4gMi4zOS4y
CgpUaGlzIGxvb2tzIHJlYXNvbmFibGUgdG8gbWUsIHRoZXJlIGlzIHNvbWUgbW9yZSBjb2RlIHRo
ZXJlIHdyaXRpbmcgdG8KdGhlIGdydWIgZGlyIGJlZm9yZSB0aGUgZGlzayBoYXMgYmVlbiBpZGVu
dGlmaWVkOgoKZ3J1Yl91dGlsX3VubGluayAobG9hZF9jZmcpOwoKYW5kIGZvbGxvd2luZyBsaW5l
czsgaXQgbWF5IG1ha2Ugc2Vuc2UgdG8gbW92ZSB0aGVtIGxhdGVyIHRvbywgSSB0aGluawppdCB3
b3VsZCBvdmVyYWxsIG1ha2UgbW9yZSBzZW5zZSB0byBoYXZlIHRoZW0gd2hlcmUgd2UgZ2VuZXJh
dGUgYW4gZW1wdHkKZ3J1YmVudi4KCkJ1dCBhc2lkZSBmcm9tIHRoYXQgaGFwcHkgdG8gYWRkIG15
CgpSZXZpZXdlZC1ieTogSnVsaWFuIEFuZHJlcyBLbG9kZSA8anVsaWFuLmtsb2RlQGNhbm9uaWNh
bC5jb20+CgotLSAKZGViaWFuIGRldmVsb3BlciAtIGRlYi5saS9qYWsgfCBqYWstbGludXgub3Jn
IC0gZnJlZSBzb2Z0d2FyZSBkZXYKdWJ1bnR1IGNvcmUgZGV2ZWxvcGVyICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgaSBzcGVhayBkZSwgZW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
