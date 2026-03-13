Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DCC11105F7A2
	for <grub-devel@archiver.kernel.org>; Fri, 13 Mar 2026 12:31:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w11fe-0001RA-A5; Fri, 13 Mar 2026 08:31:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1w11fY-0001Fb-9l
 for grub-devel@gnu.org; Fri, 13 Mar 2026 08:31:10 -0400
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1w11fW-0002qZ-FT
 for grub-devel@gnu.org; Fri, 13 Mar 2026 08:31:07 -0400
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-7d749f99691so1073742a34.3
 for <grub-devel@gnu.org>; Fri, 13 Mar 2026 05:31:05 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773405064; cv=none;
 d=google.com; s=arc-20240605;
 b=ACoRgzLDPYER0Sfds+PYOsy03SX4pbTtYNnLsnJW3bUl1gOJqhQoqEJAuxTmTjaDie
 HOu5A85VDccTIvBJ4OYuzUeF3ITwW/Qq5ffg5Q1tm6ftQi3qDHXD8Zl3NL1DpU+ntn+D
 0rF1Pb6Fpi5sQ9bB2fwvyjtdZ6SF1+gf0aY7Amgvy0IFnq/oNeI/gO2J4acRbxrHOmvv
 Ocg5gAZ/GkjrVrvBKXvqtrR0R6a8wYRNUWIMLJPXocBF97/DvC/bP0z+RbsjZ4gYQ+WV
 3ylu2JAq1omQ8Bxge8lm2wlVylaUJIRyrJHtcxTon1pdn61+YVsFUuOrxH+/1d9FYeLt
 8CYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=/uSGqLmwN6AJy1mj2mms9H5Deq53OA6lI74fX7PeklM=;
 fh=m5jCd5M6XKI1NXz/oOQr2flQneyuOwwHDX8JRqvh6QU=;
 b=OFvLjuNg9Tn3iK3pgjvQGLXTuW2yG5j0F5S96yNLqMBc3hc+A+coeehrUOaMmATCLo
 rezU/dfuLXD9+P2ekAIzoIkUdDw8d3lVPbuB80b0D4yYBgCWgS944YV9bsZdiYe1++5W
 nCehPTHJUGT2WrXvkzcumhyt7WanNedVwpxuruMUqRRe3Xr6gTLrrR17LbMA5od9XpSM
 W/LUjgSyXuzHNRlHAUl3+UtIdilxlTtIEHXOEa6kMC8AT3EEqurS/KuoTil3vV7KdX8K
 u78kINxpDAkeE0n7LuDbnzd2nCCEn93HBFElDCY39oU6ZNC6Ui+ew3cshtMA5EDnjmCB
 gUVA==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773405064; x=1774009864; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/uSGqLmwN6AJy1mj2mms9H5Deq53OA6lI74fX7PeklM=;
 b=VgPu+/xcp1ds44gCrvay5k0s31sNqJwhSTGDgo2sa4n66lkhBAUQmz+gDpLacBcm2p
 45zzNr+VqBSOmyc0lMHwMC07LMOvAi86eJEvACM0PK6wtpg2RwmEA7IBic6YOQKkRcTe
 P6PjCGxSpUpvQjrfpe7eALzjOBb2leK08GdSMe1JIrPj8LP9ZGR+BGNSxOF9SJeHUYga
 pmOvyLjWz3zEdferF6Kg1fr07R4Dmev5MtOe56GSfPybrB2fpnXPNfkygzWlnOCOmUyA
 zeOf229r2S8W70DNlrlmpcsuBQLPGI2Hxt0RJPO04xaPjLjaaWibN9MXlucWNFBP8mk5
 xezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773405064; x=1774009864;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=/uSGqLmwN6AJy1mj2mms9H5Deq53OA6lI74fX7PeklM=;
 b=ANIrAawQ6UkJwMBTjag5HA1Xv7PWINKM+zeMvZcroxX3+n1zfUP3N0fZYRq/7A9Wto
 3wAZiFgclEfr2jTkP0YfKxvgtPkhW1E7AoYxpcMXAXwAAw9MoQeUxU6Pm5tX6QgCCfbX
 UPX3mOtbq1uHhP2FnN9yrdpQd+67yXD5dGmakWxmIoKcPWYXDuShGB6MgI+XISAUQUA3
 X8N83qGyW0xtG5SuJQOc75jQm0lbA6R9T7lf24rcVkRl7hC+fw2Der0/nhU70kv1+R8+
 JryU9a0JLIGd33l4D2KnfaO6i82/or9FBNxRSM5UBOP6OvbHRdZDSJjpqpANj0cZj68t
 FqNg==
X-Gm-Message-State: AOJu0Yxnk5MwVo1QYmnwZCQRbbXZoqu7DwT4Dpb8UvJGR2ma8cRV74nX
 F5DZ5IbazKJaxI4yNSJ7ZCQ8I3KXK7tGP4DVfh++EDAfAzQQTuBM/y/RerlrSkIF61wHWPJh9mf
 lC2NjUsrlU4Wfb1UhW2tGF9VOu0fdHIdb5HG8
X-Gm-Gg: ATEYQzxjei7LPLlNgv8c7z0O//LjqnBFNn9k5Gg/hSS75dYCtd68vcJ/mjqmM0eDV5T
 2mo9GUCKgfNM3TEIfqvSGw8+DKjsgP37/AqtXFBAEa59cO6ghAXtfQ88n5XLAtsOzdxYfDuF2Wr
 pDyI2YdUn+rbXSC8PNaoEwtjYE+BKFEWOFEutr+tzb/oAHmR7+T/nk28fbpTt+uz/ddlO0BPkxX
 XMnYGMotmTJ211UptzKYZeLjioStcqiPySQHrOOQrEbw+4dzIgQ5AOpTVmnAT1KPK889HOkoELb
 Bg0D8qLx3gRmzazDqNuO8/eCnfziACbVqTjqxUTq89A198VPKsrzrDvnAKYsT9pFZHz0MfduTb/
 NnUhrfLCEcuGHO53vUvvzcIkf
X-Received: by 2002:a05:6830:82e3:b0:7c9:5959:8de with SMTP id
 46e09a7af769-7d782462911mr2242691a34.9.1773405064292; Fri, 13 Mar 2026
 05:31:04 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
In-Reply-To: <20260312163042.2189685-2-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 13 Mar 2026 08:30:27 -0400
X-Gm-Features: AaiRm52SNt6MHkskIaPwZMp5dwH2VTnFQdrWyTxjwDHO37Avc7n5YDKzdrlqPN0
Message-ID: <CAEg-Je_iLR54h7Ue_wuUshuN38-OWY3Gu3A-qzMKN886qWGXLQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::335;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x335.google.com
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

T24gVGh1LCBNYXIgMTIsIDIwMjYgYXQgMTI6MzLigK9QTSBMZW8gU2FuZG92YWwgdmlhIEdydWIt
ZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4KPiBXZSBhcmUgYW5ub3VuY2luZyB0
aGUgbmV3IHBsYWNlIHdoZXJlIHRoZSBHUlVCIHJlcG9zaXRvcnkgWzFdIHdpbGwgYmUgaG9zdGVk
Cj4gYW5kIGl0cyBjb3JyZXNwb25kaW5nIG1haWxpbmcgbGlzdCBbMl0uIFRoZSByZXBvc2l0b3J5
IGF0IGZyZWVkZXNrdG9wIFsxXSB3b3VsZAo+IGJlY29tZSBzb29uIHRoZSB1cHN0cmVhbSByZXBv
c2l0b3J5LCBzbyBuZXcgY29udHJpYnV0aW9ucyB3aWxsIG5lZWQgdG8KPiBiZSBkb25lIHRocm91
Z2ggbWVyZ2UtcmVxdWVzdHMuCj4KPiBUaGUgZGVjaXNpb24gdG8gbWlncmF0ZSB0byBhIG1vcmUg
bW9kZXJuIHJlcG9zaXRvcnkgc3lzdGVtIChmcmVlZGVza3RvcCBpcwo+IGluZGVlZCBhIGdpdGxh
YiBpbnN0YW5jZSkgaXMgY2xlYXIgYW5kIGJhc2VkIG9uIHNldmVyYWwgcHJvcG9zZWQKPiBvcHRp
b25zLCBmcmVlZGVza3RvcCB0dXJuZWQgb3V0IHRvIGJlIHRoZSBiZXN0IG9wdGlvbi4gTW9yZQo+
IGluZm9ybWF0aW9uIGFib3V0IHRoaXMgbWlncmF0aW9uIGlzIGNvbW1pbmcgc29vbi4KPgo+IFsx
XSBodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvZ251LWdydWIvZ3J1Yi8KPiBbMl0gaHR0
cHM6Ly9saXN0cy5mcmVlZGVza3RvcC5vcmcvcG9zdG9yaXVzL2xpc3RzL2dydWItZGV2ZWwubGlz
dHMuZnJlZWRlc2t0b3Aub3JnLwo+Cj4gU2lnbmVkLW9mZi1ieTogTWFydGEgTGV3YW5kb3dza2Eg
PG1sZXdhbmRvQHJlZGhhdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogTGVvIFNhbmRvdmFsIDxsc2Fu
ZG92YUByZWRoYXQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+Cj4gLS0tCj4gIE1BSU5UQUlORVJTIHwgMTAgKysrKy0tLS0tLQo+ICAx
IGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAt
LWdpdCBhL01BSU5UQUlORVJTIGIvTUFJTlRBSU5FUlMKPiBpbmRleCBlZWVmNzBmNDJmLi4yZDdk
Y2MyMDczIDEwMDY0NAo+IC0tLSBhL01BSU5UQUlORVJTCj4gKysrIGIvTUFJTlRBSU5FUlMKPiBA
QCAtMTQsMTAgKzE0LDkgQEAgZmlsZSB0byBnZXQgbW9yZSBpbmZvcm1hdGlvbiBob3cgdG8gcHJv
cGVybHkgcmVwb3J0IHRoaXMga2luZCBvZiBidWdzIHRvCj4gIHRoZSBtYWludGFpbmVycy4KPgo+
ICBUaGUgR1JVQiBkZXZlbG9wbWVudCBoYXBwZW5zIG9uIHRoZSBncnViLWRldmVsIG1haWxpbmcg
bGlzdCBbMV0uIFRoZSBsYXRlc3QKPiAtR1JVQiBzb3VyY2UgY29kZSBpcyBhdmFpbGFibGUgYXQg
U2F2YW5uYWggZ2l0IHJlcG9zaXRvcnkgWzJdLgo+IC0KPiAtVXNlcnMgY2FuIGFzayBmb3IgaGVs
cCBvbiB0aGUgaGVscC1ncnViIG1haWxpbmcgbGlzdCBbM10uCj4gK0dSVUIgc291cmNlIGNvZGUg
aXMgYXZhaWxhYmxlIGF0IGZyZWVkZXNrdG9wIGdpdCByZXBvc2l0b3J5IFsyXS4KPgo+ICtVc2Vy
cyBjYW4gYWxzbyBhc2sgZm9yIGhlbHAgb24gdGhlIHNhbWUgZ3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QgWzFdLgo+Cj4gIExpc3Qgb2YgcGFzdCBHUlVCIG1haW50YWluZXJzIGFuZCBwZW9wbGUgd2hv
IHN0cm9uZ2x5IGNvbnRyaWJ1dGVkIHRvIHRoZSBwcm9qZWN0Cj4gID09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09Cj4gQEAgLTMyLDYgKzMxLDUgQEAgc3Ryb25nbHkgY29udHJpYnV0ZWQgdG8gdGhlIHBy
b2plY3Q6Cj4gICAgLSBZb3NoaW5vcmkgSy4gT2t1amkuCj4KPgo+IC1bMV0gaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+IC1bMl0gaHR0cHM6Ly9naXQu
c2F2YW5uYWguZ251Lm9yZy9naXR3ZWIvP3A9Z3J1Yi5naXQmdmlldz12aWV3K2dpdCtyZXBvc2l0
b3J5Cj4gLVszXSBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9oZWxwLWdy
dWIKPiArWzFdIGh0dHBzOi8vbGlzdHMuZnJlZWRlc2t0b3Aub3JnL3Bvc3Rvcml1cy9saXN0cy9n
cnViLWRldmVsLmxpc3RzLmZyZWVkZXNrdG9wLm9yZy8KPiArWzJdIGh0dHBzOi8vZ2l0bGFiLmZy
ZWVkZXNrdG9wLm9yZy9nbnUtZ3J1Yi9ncnViLwo+IC0tCj4gMi41Mi4wCj4KCkZpbmFsbHkhIEkg
d2FzIGp1c3QgYWJvdXQgdG8gc2VuZCBhbiBlbWFpbCBhc2tpbmcgYWJvdXQgdGhpcyBhbmQgSSBz
YXcgdGhpcy4KCldvbyEKCgotLSAK55yf5a6f44Gv44GE44Gk44KC5LiA44Gk77yBLyBBbHdheXMs
IHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
