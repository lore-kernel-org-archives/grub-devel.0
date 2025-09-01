Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 558E2CA0FF2
	for <grub-devel@archiver.kernel.org>; Mon,  1 Sep 2025 02:29:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1usuHN-0005z6-DN; Sun, 31 Aug 2025 22:28:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1usuHK-0005yQ-8s
 for grub-devel@gnu.org; Sun, 31 Aug 2025 22:28:18 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1usuHA-0004wf-6h
 for grub-devel@gnu.org; Sun, 31 Aug 2025 22:28:10 -0400
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6188b5ae1e8so3908100a12.0
 for <grub-devel@gnu.org>; Sun, 31 Aug 2025 19:28:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756693684; x=1757298484; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=b2YNQmmc7lj863Lltx53PIRYMJ1CZTQLphecHqn49a0=;
 b=a7U5Jz0HfjPFAirBUmmaT8rSa/w8NQD1QYbCBjPYt9ibCp4lm4EbkiQpXczcE64fHh
 RzR/Ka/5CGWgV+I2QrMlsUUwmxAC72NGd8TyByoIuxhR0G+8MMR+3pGIB6pasJXsJz5J
 LmtYZ7NKd5IfAfzBE1gmxd9I+GS9vFsoScBZM9M2vJ/+n9yOYlMCxqKxVV0QzAr67G4f
 H8XjMuXCMeFs6apFiIpllgzSW1sDXcEoUtsr6Of8E2myxl9JscrqsTtKkWCKKcRInuE0
 h86TbvQvA18AnNH+JlyZpLWogk7jpACj8GOEooF/Cxt4x2m2zB7B+WjlNFKbHtkST8Nt
 XA3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756693684; x=1757298484;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=b2YNQmmc7lj863Lltx53PIRYMJ1CZTQLphecHqn49a0=;
 b=CrmagXLR7+JhU0Val01tDTzm2FoWEOc1qovCGTqW5DSaqM3DhLrRwmuT3eqLH6lNm4
 186bOIGX6m5HubxoKWppeiBPVDDdAO4cEGEZWh4W4xsTE8WrQijJlQs/uY15q8T/DdNt
 iwh7gNJxf3mR8aEMlk7EogQ3DybjZMYfT++eURyt201WxNvlT14EeCEuVse4W48o1tzJ
 SBgJXaBX3kP/NUztFHhW62rwX7fgxP3//i2Q2o9grA/1xH7lKaX6L5XGP0IPs6oQpufb
 pXmoPcMxHEkhDrXDc/VERG4dbmZudXXmtSu3dptjYyXzEMTiK0kQngMkR70YrdUiqpgX
 zMbw==
X-Gm-Message-State: AOJu0Yz7+EQ/cMccWuwgujzJBb3weo6nw4MxyhUPcdqRJax+YDueu3Ma
 ZOfy6L707aVHbALU9cK/m5Icw0ibb6TWwxjtqStiXqaZf41ChFTdKxHUXvBdkG0lUOM=
X-Gm-Gg: ASbGncuch9+VtrrmD6vTggBPjuSerZWHU2dHs+40ylCqa6kbTVFJHvzoocwzEGPqcYX
 +4Wj72NkjEfFeIufthE7jYjqr7W2LxnrdNFJoN8avhfsBMQL2dScej7bQRRZPOhfIB6oyGPcFUe
 tydVgHFtFLj9ByvzW/jlx3Y9GHwRddlBaAIVc2lQAvsCx5pVPrTbNlW/c8fIE+maX+5SY0oXOUG
 GZmhYu5OZGfOj81z53BaeJCukvQju5qXTHciWejeFde7nmSwHQ1U7LND8qV2xPOmN7JTkiVb7Hu
 86ywOmLJYijTgfCr9lnH50qpOfUXjII8musG+li3nycAwJG39Q2zISm3saiA+HmfOeMYBZWd9pY
 xoXTYLLvG0qRRQ4BJwiFAMLw4vkMTWFMXqko9r7eGi6wzEnDqnYBakA==
X-Google-Smtp-Source: AGHT+IEi5Y2cyRNI2grzMr1cfLVFoSITBrcKhjUOnMI6fduCOd6xRHgHQRjujEfjLRsQ7Yek4SWoUA==
X-Received: by 2002:a05:6402:90c:b0:61b:ff85:398b with SMTP id
 4fb4d7f45d1cf-61d268930c3mr5096418a12.14.1756693684323; 
 Sun, 31 Aug 2025 19:28:04 -0700 (PDT)
Received: from GaryLaptop (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-61cfc5575dcsm6261152a12.49.2025.08.31.19.28.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 31 Aug 2025 19:28:03 -0700 (PDT)
Date: Mon, 1 Sep 2025 10:27:57 +0800
To: upcountry_ahead800@slmail.me
Subject: Re: [RFC PATCH 0/6] Enable libgcrypt HW Acceleration
Message-ID: <foucnxlmxuapl3qqsta7sgw4fwkaks5s3eneexgzi372ye6pr7@664h2wvehgcz>
References: <175669094081.6.5837292314537779548.881415305@slmail.me>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <175669094081.6.5837292314537779548.881415305@slmail.me>
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=glin@suse.com; helo=mail-ed1-x533.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBTZXAgMDEsIDIwMjUgYXQgMDM6NDI6MTlBTSArMDIwMCwgdXBjb3VudHJ5X2FoZWFk
ODAwQHNsbWFpbC5tZSB3cm90ZToKPiAKPiBIaSwKPiAKPiA+IEdpdCByZXBvOgo+ID4gaHR0cHM6
Ly9naXRodWIuY29tL2xjcC9ncnViMi90cmVlL2xpYmdjcnlwdC0xLjExLjAtYXJnb24yLWh3LWFj
Y2VsLXVwc3RyZWFtCj4gPsKgCj4gPiBUaGlzIHBhdGNoc2V0IGlzIGJhc2VkIG9uIFZsYWRpbWly
J3MgbGliZ2NyeXB0IDEuMTEuMCBwYXRjaGVzLgo+ID7CoAo+ID4gV2l0aCB0aGUgbmV3ZXIgbGli
Z2NyeXB0IGNvZGUsIGl0J3MgcG9zc2libGUgdG8gZHJvcCB0aGUgaGFyZHdhcmUKPiA+IGFjY2Vs
ZXJhdGlvbiBjb2RlIGludG8gbGliZ2NyeXB0LWdydWIuIEkgbWFuYWdlZCB0byBidWlsZCB0aGUg
c2hhMjU2IGFuZAo+ID4gYmxha2UyIG1vZHVsZXMgd2l0aCB0aGUgYXZhaWxhYmxlIG9wdGltaXph
dGlvbiBjb2RlIGZvciBncnViLWVtdSwgYW5kCj4gPiB0aGUgcmVzdWx0IGxvb2tzIHByb21pc2lu
Zy4gRm9yIGEgMjBNQiBMVUtTMiBibG9jayB3aXRoIHBia2RmMiAoc2hhMjU2KSwKPiA+IHRoZSBv
cmlnaW5hbCBkZWNyeXB0aW9uIHRpbWUgaXMgMTB+MTEgc2Vjb25kcy4gV2l0aCBpbnRlbCBzaGFl
eHQsIGl0Cj4gPiBiZWNvbWVzIDN+NCBzZWNvbmRzLgo+ID7CoAo+ID4gSSBhbHNvIGhhdmUgYSB0
ZW50YXRpdmUgaW1wbGVtZW50YXRpb24gZm9yIEFyZ29uMi4gV2l0aCBBVlgyIHN1cHBvcnQsCj4g
PiB0aGUgZGVjcnlwdGlvbiB0aW1lIGlzIGRvd24gZnJvbSAyNiBzZWNvbmRzIHRvIDIwIHNlY29u
ZHMuCj4gCj4gVGhpcyBpcyByZWFsbHkgdXNlZnVsISBJIHdhcyBhYmxlIHRvIGdldCB0aGUgZGVj
cnlwdGlvbiB0aW1lIGZyb20gMTcgcyB0byA5IHMgZm9yIG15IGNhc2UgYWZ0ZXIgY2hlcnJ5LXBp
Y2tpbmcgdGhpcyBwYXRjaCBzZXJpZXMgb250b8KgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hp
dmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDgvbXNnMDAyMjYuaHRtbC4KPiAKVGhhbmtzIGZvciB0
ZXN0aW5nIHRoZSBwYXRjaC4gU2luY2UgeW91IG1lbnRpb25lZCBTSEE1MTIgYmVsb3csIHlvdQph
cmUgbGlrZWx5IHVzaW5nIFBCS0RGMi4gVGhlIEFyZ29uMiBwYXRjaGVzIGFyZSBub3QgbmVjZXNz
YXJ5IGluIHlvdXIgdXNlCmNhc2UuCiAKPiBJIGFsc28gaGFkIHRvIG1ha2Ugc29tZSBzbWFsbCBj
aGFuZ2VzIHRvIGZpeCBzb21lIGJ1aWxkIGVycm9ycyAoc2luY2UgeW91ciBwYXRjaCBzZXJpZXMg
c2VlbXMgdG8gYmUgZm9yIGVtdSwgYnV0IEkgYW0gYnVpbGRpbmcgZm9yIGVmaSA2NC9teSBuYXRp
dmUgbWFjaGluZSkgYW5kIHRvIGluY2x1ZGUgU0hBNTEyIG9wdGltaXphdGlvbnMgc2luY2UgdGhh
dCdzIHdoYXQgbXkgcGFydGl0aW9uIHVzZXMuIFRoZXkncmUgYXTCoGh0dHBzOi8vY29kZWJlcmcu
b3JnL2xqY2hpdS9ncnViL3NyYy9icmFuY2gvbGliZ2NyeXB0LTEuMTEuMC1hcmdvbjItaHctYWNj
ZWwtdXBzdHJlYW07IG15IGNoYW5nZXMgYXJlIHF1aXRlIGhhY2t5LCBidXQgSSB3YXMgYWJsZSB0
byBnZXQgdGhlbSB0byB3b3JrLS1ob3BlZnVsbHkgdGhpcyBpcyB1c2VmdWwgdG8gYW55b25lIGVs
c2Ugd2hvIHdhbnRzIHRvIGhhc3RlbiB0aGVpciBkZWNyeXB0aW9uIHRpbWVzIGNvbnNpZGVyYWJs
eSEgSSB3YXMgYWxzbyBjb25zaWRlcmluZyBwb3J0aW5nIHRoZSBSaWpuZGFlbCBvcHRpbWl6YXRp
b25zIHRvbywgYnV0IGl0IHNlZW1zIHF1aXRlIG5vbnRyaXZpYWw7IG5ldmVydGhlbGVzcyBJJ20g
c2F0aXNmaWVkIHdpdGggd2hhdCBJIGhhdmUsIHRoYW5rIHlvdSEKPiAKSSdtIHdvcmtpbmcgb24g
dGhlIEhXIGFjY2VsZXJhdGlvbiBwYXRjaGVzIHRvIGVuYWJsZSB0aGVtIG9uIHg4Nl82NCBFRkkK
YW5kIHBsYW5uaW5nIHRvIHN1Ym1pdCB0aGVtIHNvb24uIEknbGwgc3RhcnQgd2l0aCBTSEEyNTYg
b25seSBidXQgeW91CnN0aWxsIGNhbiBlYXNpbHkgYWRkIFNIQTUxMiBhc20gZmlsZXMuCgpPbiB0
aGUgb3RoZXIgaGFuZCwgeW91IGNvdWxkIGFsc28gdHJ5IG15IFBCS0RGMiBvcHRpbWl6YXRpb24g
cGF0Y2hlczoKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIw
MjUtMDgvbXNnMDAwODAuaHRtbAoKQ29tYmluaW5nIHdpdGggdGhlIEhXIGFjY2VsZXJhdGlvbiBw
YXRjaGVzLCB0aGUgZGVjcnlwdGlvbiB0aW1lIGNhbiBiZQpyZWR1Y2VkIHRvIGEgcmVhc29uYWJs
eSBsb3cgbnVtYmVyLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
