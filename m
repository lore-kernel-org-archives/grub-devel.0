Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B17A6C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 17:46:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAYz7-0006ZT-Vb; Fri, 24 May 2024 13:45:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYyo-0006KX-4Q
 for grub-devel@gnu.org; Fri, 24 May 2024 13:45:35 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYym-0005cV-7P
 for grub-devel@gnu.org; Fri, 24 May 2024 13:45:21 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2e538a264f7so104291301fa.0
 for <grub-devel@gnu.org>; Fri, 24 May 2024 10:45:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716572718; x=1717177518; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=G5qx4JJvZ/x9ploEdRHyiqooJMDapjuefzQNHqWv51k=;
 b=jgt8nwcdKIcLrTr4ZPl+scOcq9MMh+co1z2WITvZrRloZVB2yiZb2iuNi4tzrD7QlH
 bxPm9/pEkaQs4PSFIwiHV4VjAlWFTNCz6lmsuR0uo7cCJj10/zvafZFSaajo6W/ndm6w
 +XC6TzqpEsHbZqIUOQPO2Jy7XI7qsf1bxZBKw4m/8aFkVl/djuIxQP24a75wSRIEncl+
 wrZRqoiRoGmBJbxMKSftcKuR3/Bqv1OOVY1w4Pcjq6FaBc5NeN8rZEBcUJr0YL2WZylG
 1MCCM7lfSWQMhThNL2m17OQNL1XnwNTAI+ZnE7ipwo3ruNTu9eUKAPuj4oab8bjNJ5zY
 Spgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716572718; x=1717177518;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=G5qx4JJvZ/x9ploEdRHyiqooJMDapjuefzQNHqWv51k=;
 b=i/yIGcrHJAcojq2FfK3WR+yVEIzwkyLna5eKUA79/cMDpvdyEuYF93GvFMqCZS4PfN
 l4lo7OvTJIbyPhld0n+VGnuPL+o1HWwaoK76YrxoJxDTiTU7cT5OTX1BBzmvjB6nUtGG
 Hccl7Qp9eOPAPGOeTt6ECX+k3r9MjqqxSSSj8awI3k7i1eesrHwjuW9CmJHNxryM9IQp
 vqZjIB6A/qYiaNbDOh1soU+LmLx8/WHrpaJU/QLoOxbA68Lwec4kBvt4EHI+IZSNzp9+
 SQjts+PkG42L7EE8TIsQVrUd+kzWNJzMPzqx3DORM5w4mbPQEDTg784LryB2j+dflkKX
 IuDg==
X-Gm-Message-State: AOJu0Yx6gi44dRG9Z2l9aOFsvZvofwH/xiPwm1cLUauAavvSBmfH7+Zp
 bj/S89fcQN8l2pLoqJot4+MjUhgmhwFJoJFyQ97MbYBjwTPtwdr1ZJ4kXiyrdhHhvUuSPXjQuU8
 YabPapY6DzKcS1QsdTAGil2PZsvD8+MhpVMDqq490
X-Google-Smtp-Source: AGHT+IF7EvTQl4NRRZlh2S+xV9EXrexABoDrKWYAYakWOuXeI0W1t6t1zpK/kCZISFISnorclBzVepPUdBwmU8mJu48=
X-Received: by 2002:a2e:871a:0:b0:2e5:2eaf:b095 with SMTP id
 38308e7fff4ca-2e95b2875a8mr19540981fa.39.1716572717502; Fri, 24 May 2024
 10:45:17 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
 <20240524110402.203880-4-mate.kukri@canonical.com>
In-Reply-To: <20240524110402.203880-4-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 May 2024 20:45:04 +0300
Message-ID: <CAEaD8JPKN48GxDZK1+3BytD1WBOhQGFCr0Kig2-eCuiNGCRugw@mail.gmail.com>
Subject: Re: [PATCH 03/15] modules: Don't allocate space for non-allocable
 sections.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

UmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28KCk9uIEZyaSwgTWF5IDI0LCAyMDI0IGF0
IDI6MDbigK9QTSBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+IHdyb3RlOgo+
Cj4gRnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+Cj4gQ3VycmVudGx5IHdo
ZW4gbG9hZGluZyBncnViIG1vZHVsZXMsIHdlIGFsbG9jYXRlIHNwYWNlIGZvciBhbGwgc2VjdGlv
bnMsCj4gaW5jbHVkaW5nIHRob3NlIHdpdGhvdXQgU0hGX0FMTE9DIHNldC4gIFdlIHRoZW4gY29w
eSB0aGUgc2VjdGlvbnMgdGhhdAo+IC9kby8gaGF2ZSBTSEZfQUxMT0Mgc2V0IGludG8gdGhlIGFs
bG9jYXRlZCBtZW1vcnksIGxlYXZpbmcgc29tZSBvZiBvdXIKPiBhbGxvY2F0aW9uIHVudG91Y2hl
ZCBmb3JldmVyLiAgQWRkaXRpb25hbGx5LCBvbiBwbGF0Zm9ybXMgd2l0aCBHT1QKPiBmaXh1cHMg
YW5kIHRyYW1wb2xpbmVzLCB3ZSBjdXJyZW50bHkgY29tcHV0ZSBhbGlnbm1lbnQgcm91bmQtdXBz
IGZvciB0aGUKPiBzZWN0aW9ucyBhbmQgc2VjdGlvbnMgd2l0aCBzaF9zaXplID0gMC4KPgo+IFRo
aXMgcGF0Y2ggcmVtb3ZlcyB0aGUgZXh0cmEgc3BhY2UgZnJvbSB0aGUgYWxsb2NhdGlvbiBjb21w
dXRhdGlvbiwgYW5kCj4gbWFrZXMgdGhlIGFsbG9jYXRpb24gY29tcHV0YXRpb24gbG9vcCBza2lw
IGVtcHR5IHNlY3Rpb25zIGFzIHRoZSBsb2FkaW5nCj4gbG9vcCBkb2VzLgo+Cj4gU2lnbmVkLW9m
Zi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+IChjaGVycnkgcGlja2VkIGZy
b20gY29tbWl0IDBmNzZiNTNmMmZlODY1NDIxMjNjN2FhMWFlMzljOTA4NTI5NzJhOTkpCj4gU2ln
bmVkLW9mZi1ieTogSmFuIFNldGplLUVpbGVycyA8amFuLnNldGplZWlsZXJzQG9yYWNsZS5jb20+
Cj4gU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgo+
IC0tLQo+ICBncnViLWNvcmUva2Vybi9kbC5jIHwgMyArKysKPiAgMSBmaWxlIGNoYW5nZWQsIDMg
aW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2RsLmMgYi9ncnVi
LWNvcmUva2Vybi9kbC5jCj4gaW5kZXggMGJmNDBjYWE2Li4zN2RiOWZhYjAgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2RsLmMKPiBAQCAt
MjM3LDYgKzIzNyw5IEBAIGdydWJfZGxfbG9hZF9zZWdtZW50cyAoZ3J1Yl9kbF90IG1vZCwgY29u
c3QgRWxmX0VoZHIgKmUpCj4gICAgICAgICBpIDwgZS0+ZV9zaG51bTsKPiAgICAgICAgIGkrKywg
cyA9IChjb25zdCBFbGZfU2hkciAqKSgoY29uc3QgY2hhciAqKSBzICsgZS0+ZV9zaGVudHNpemUp
KQo+ICAgICAgewo+ICsgICAgICBpZiAocy0+c2hfc2l6ZSA9PSAwIHx8ICEocy0+c2hfZmxhZ3Mg
JiBTSEZfQUxMT0MpKQo+ICsgICAgICAgY29udGludWU7Cj4gKwo+ICAgICAgICB0c2l6ZSA9IEFM
SUdOX1VQICh0c2l6ZSwgcy0+c2hfYWRkcmFsaWduKSArIHMtPnNoX3NpemU7Cj4gICAgICAgIGlm
ICh0YWxpZ24gPCBzLT5zaF9hZGRyYWxpZ24pCj4gICAgICAgICB0YWxpZ24gPSBzLT5zaF9hZGRy
YWxpZ247Cj4gLS0KPiAyLjM5LjIKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxA
Z251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwKCgoKLS0gClJlZ2FyZHMKVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
