Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9B774FF6E7C
	for <grub-devel@archiver.kernel.org>; Tue, 17 Mar 2026 21:10:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w2bfq-0006BD-VP; Tue, 17 Mar 2026 17:09:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1w2bfp-0006AS-6Q
 for grub-devel@gnu.org; Tue, 17 Mar 2026 17:09:57 -0400
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1w2bfn-0000wl-DC
 for grub-devel@gnu.org; Tue, 17 Mar 2026 17:09:56 -0400
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1279eced0b9so8705285c88.0
 for <grub-devel@gnu.org>; Tue, 17 Mar 2026 14:09:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773781793; x=1774386593; darn=gnu.org;
 h=content-transfer-encoding:mime-version:user-agent:message-id:date
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zdljsQm0O5y1MbhybLhjp/TuAutlKEDubEYRZI+M450=;
 b=TSjGyg+j4+zKkLqbQMsuArlit1anulIaYkdEDyj5VZx6VE8ooVrH4OsxkS22f5NJJo
 Lh1aghDWQbKbAZ+9KVW8V0BIYK65EU4pKhmnxTZJAajqFXp1krkGatTRAwjVfy53X7mS
 HidLEeGh9RZeBGATFIV/D5u4hGRIFwG5LB8KBaNv10rufl+gH7IGrc8E9VdqzbFSx13f
 g17G5S1uRszsV4/xi/kc4ZthhKERR5prQ4l2WcyUAHTuHjr40OPCjui9SKKUIJnmrS+7
 fQbLMKhQaIg7AOAdroSh77XQf2jBr0UU4fTDw9cxYPqW8EUNpv0LrR4sKAe85G85ImxE
 /3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773781793; x=1774386593;
 h=content-transfer-encoding:mime-version:user-agent:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=zdljsQm0O5y1MbhybLhjp/TuAutlKEDubEYRZI+M450=;
 b=AUupIcQipgWeHUqT+O+0XNGKi9aJDuINwgbfTslZh1fab28uuT4NHWBhLj4xqaxVS8
 apmGnTTMXEuXmhECKiElhOApOeibJGy5N+GKAHzJSSkBcY1kuDqOVi+zlbdQm0Wu7oKV
 MC5xqqlYwXt5KMg1cPkexNYcX02mV5H0jIIQLEu8jnuytKPeZipORgfHNZCVuFEZPWFh
 CYLYIWroESe+E4+FpM6qR4Ov+JKfyMBTmVeLpQRyEETNOGuCCHoMScGsPPvDArHIdvdt
 X7kfu9sV1h2EPOaKOFhpqVkyJhJV7LY4SEcLDRGCbF19UnvgxJ1R3YnTDA1bP/qFMuiL
 5gOQ==
X-Gm-Message-State: AOJu0YyaxAqOwOK/dP+KiHz6i1SssTxpGq7ErbHRs7cP3Ab3Iw3UuMJM
 k7ePuAGvix6BHPCSlbW++mJpvmcz2rqr0oztS5rACKyRugvBebJf5M3k
X-Gm-Gg: ATEYQzwTX5A9MhnlOdevFLcfju7aPV/IzTDPPe42TDBXkhPNY07hdtYd41iib94nzeB
 xAJrX5J0LgPfO4J9bC0op0Py0mwrQy0SH36LwiDhrsBjHmq/Z+UYwWTwXI7jSNxEED2B16qLG7o
 IDVpxFD/iAwPDs6ZUrLprdgUWiP+2s/yhM15MbciCtgXrGykyY3aNX5TBNNz+i3IngUoIekunxI
 ZIl/gBKp5GFO/CAvmUCeYf959e00N4aq9qz3xPyDWpHoni7xZ17NMRqkf8RMh+fiCygVrrsSY17
 lT+lU4033Q7RWL3W7uHecMnMpbmioh3knS68g0CGpE4WxNIBbf0PQ2GWjKFeY3wFSg2G0ivUvTm
 fsMe51J46Z6k3r/Z/qp4px4MtVC5pq2zSr8Xi2XnT6PQ/Nzbu100E0pyK4nH4lmjlTvnzZgdRNQ
 ARigBz/d/bzjbQNaXQSG1+w8YZxVKgx1Xf3Q+pSRzDg0wBru6zwcrO
X-Received: by 2002:a05:7022:b9f:b0:128:cc63:82f0 with SMTP id
 a92af1059eb24-129a71478f8mr595754c88.25.1773781793340; 
 Tue, 17 Mar 2026 14:09:53 -0700 (PDT)
Received: from fedora (c-73-93-224-2.hsd1.ca.comcast.net. [73.93.224.2])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-129b3e8dc1fsm1489592c88.8.2026.03.17.14.09.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Mar 2026 14:09:52 -0700 (PDT)
From: Collin Funk <collin.funk1@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Subject: Re: [PATCH] Fix bootstrap check for po directory
In-Reply-To: <CACF7NTiW3yCp+1pDvU22OT1L98e_Nq32E4SqEX7=-mQqEQMb4w@mail.gmail.com>
References: <jda_8V2BshJiBaxRlfYbPA5IzB3fCZfwF2UOIaxCBXP6PEzudVEzzOsjeGm9C5rivhiKcndEQJlWm0pBFOpDHI3wmin-K5XQz77381ClNlw=@azban.net>
 <CACF7NTiW3yCp+1pDvU22OT1L98e_Nq32E4SqEX7=-mQqEQMb4w@mail.gmail.com>
Date: Tue, 17 Mar 2026 14:09:51 -0700
Message-ID: <87jyva9n8g.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=collin.funk1@gmail.com; helo=mail-dl1-x1236.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TGVvIFNhbmRvdmFsIHZpYSBHcnViLWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyaXRlczoK
Cj4gQXpiYW4sCj4KPiBDYW4geW91IGNyZWF0ZSBhIFBSIG9uIGZyZWVkZXNrdG9wPyBJIGFtIHdv
cmtpbmcgb24gYSBDT05UUklCVVRJTkcgZmlsZSBidXQKPiBmb3IgdGhlIG1vbWVudCBwbGVhc2Ug
cmVmZXIgdG8gdGhlIGVtYWlsIHNlbnQgcmVjZW50bHkKPgo+IGh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI2LTAzL21zZzAwMDM2Lmh0bWwKCkp1c3Qgd2Fu
dCB0byBub3RlIHRoYXQgdGhpcyBib290c3RyYXAgZmlsZSBpcyBpbXBvcnRlZCBmcm9tIEdudWxp
Yi4gSQp0aGluayBpdCB3b3VsZCBiZSBiZXR0ZXIgdG8gY2hhbmdlIHRoZXJlIGFuZCBpbXBvcnQg
aXQgaW50byBHcnViCih0aG91Z2gsIEkgaGF2ZSBub3QgbG9va2VkIGF0IHRoZSBjaGFuZ2UgdG8g
a25vdyBpZiBpdCBpcyBjb3JyZWN0KS4KCj4KPiBPbiBNb24sIE1hciAxNiwgMjAyNiBhdCA2OjM1
4oCvQU0gYXpiYW4gPG1lQGF6YmFuLm5ldD4gd3JvdGU6Cj4KPj4gVGhlIHN5bnRheCBmb3IgdGhl
IGNoZWNrIGhlcmUgd2FzIGluY29ycmVjdC4gSWYgdGhlIGRpcmVjdG9yeSBkaWRuJ3QKPj4gZXhp
c3QsIGl0IHdvdWxkIGNyZWF0ZSBpdCwgYnV0IGlmIGl0IGRpZCBleGlzdCwgaXQgd291bGQgbm90
IHJldHVybiBhbmQgaXQKPj4gd291bGQgcmVkb3dubG9hZC4KPj4KPj4gZGlmZiAtLWdpdCBhL2Jv
b3RzdHJhcCBiL2Jvb3RzdHJhcAo+PiBpbmRleCBkYzlmYjQzODMuLjFkOWM2YTcwZiAxMDA3NTUK
Pj4gLS0tIGEvYm9vdHN0cmFwCj4+ICsrKyBiL2Jvb3RzdHJhcAo+PiBAQCAtOTMxLDcgKzkzMSw3
IEBAIHVwZGF0ZV9wb19maWxlcygpIHsKPj4gICAgIyBVc3VhbGx5IGNvbnRhaW5zICouczEgY2hl
Y2tzdW0gZmlsZXMuCj4+ICAgIHJlZl9wb19kaXI9IiRwb19kaXIvLnJlZmVyZW5jZSIKPj4KPj4g
LSAgdGVzdCAtZCAkcmVmX3BvX2RpciB8fCBta2RpciAkcmVmX3BvX2RpciB8fCByZXR1cm4KPj4g
KyAgdGVzdCAtZCAkcmVmX3BvX2RpciAmJiByZXR1cm4gfHwgbWtkaXIgJHJlZl9wb19kaXIKPj4g
ICAgZG93bmxvYWRfcG9fZmlsZXMgJHJlZl9wb19kaXIgJGRvbWFpbiBcCj4+ICAgICAgJiYgbHMg
IiRyZWZfcG9fZGlyIi8qLnBvIDI+L2Rldi9udWxsIHwKPj4gICAgICAgIHNlZCAnc3wuKi98fDsg
c3xcLnBvJHx8JyA+ICIkcG9fZGlyL0xJTkdVQVMiIHx8IHJldHVybgo+Pgo+PiBfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBHcnViLWRldmVsIG1haWxp
bmcgbGlzdAo+PiBHcnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+Pgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRl
dmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
