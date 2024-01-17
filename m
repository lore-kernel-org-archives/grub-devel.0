Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EEBCFC47077
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 02:52:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPw2K-0008Da-9R; Tue, 16 Jan 2024 21:52:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPw2I-0008BF-Gu
 for grub-devel@gnu.org; Tue, 16 Jan 2024 21:52:14 -0500
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPw2G-000411-TL
 for grub-devel@gnu.org; Tue, 16 Jan 2024 21:52:14 -0500
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2ccbc328744so127202421fa.3
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 18:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705459930; x=1706064730; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=okeOu4MCBvU1Nige+3iQsOoPmx53LjF81Nkw6PBgpzg=;
 b=nrz5HIlxuW4R4zH1ZdUNGP19qkScVsc0JHK3LNqtvDehNmg6np4X/Vb/P85WVPhowS
 wr1PyIyrK3jpfNlFAk+b8nYiosrpghpTfvhBqbNiwzzP0oc3lPwqVOfMQc/ts+8pJTqc
 hny0FrGB/UGxXlbSrzc3ff5eSOd0/o6qQnGE815HOplR5DpmTdxCYc8xqtalfV69Xd8Q
 tlRxsdXx0g2XVr0CjqOOl/5KSpxDRvPOvO2BAOtVSSYhl3fvq+XLWLaFpLIt9tHworAi
 AdbhuocTS3J/K9Rr+lsEF6RPmVKR25WeORHZlgakKP2MGUbn3S7vMFU4AimqvCKVYate
 vF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705459930; x=1706064730;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=okeOu4MCBvU1Nige+3iQsOoPmx53LjF81Nkw6PBgpzg=;
 b=NIKUjrAKMzfTtGj67+NaRiaKLvnREzOKoJV2MCHzWFqqqXGUhonb2TNRncHSEn7gTH
 N5fm4Coli3UWGVwccehWGsVMq3xlM3w47VbEY5fxzugz4nGB0yTfmyY24bS10SU8Ccjz
 DBq8Wew7ksL7t6DZ0RhdTR2pttephBavVzO9At25zvUu7QiRhsnnAj/n616kW0Fbj6ym
 RaUDk1S6STFF74mHZld3vInl0QEuUYAt1X+Q4tExFbFcEU73KmgViQrX07OdyOe7lf+G
 YiQ0oBojxhR43EepqmesskBB0+BsEAUztXDrxEG7MFBDqdGvhMe1/kVs7A/GrL8EAFN+
 KBfw==
X-Gm-Message-State: AOJu0YyK+JgFMmc4qc2T5t09+HTKVHWFtNCVC3rH3aXHfDuaK1JM0lwN
 K3jrJmJO4sS+MQayOvQJF28bRa9KpFXy64YzJC9kAByNTenvCJKR+gk=
X-Google-Smtp-Source: AGHT+IHvL31osN3KCSPhmldl4ZNFT0s3cWux22M6y2nIxreNhHuPWuarAltt2IuDtuZDKzRAFyP//czop8VmXeO7K4A=
X-Received: by 2002:a2e:80cc:0:b0:2cd:5b8c:b119 with SMTP id
 r12-20020a2e80cc000000b002cd5b8cb119mr3598356ljg.106.1705459930091; Tue, 16
 Jan 2024 18:52:10 -0800 (PST)
MIME-Version: 1.0
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-5-glin@suse.com>
In-Reply-To: <20240116092100.1221-5-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 05:51:58 +0300
Message-ID: <CAEaD8JMxqUomR-YhVRO3jLft5KuWYx29wp3hrOF=TYemBdDsAA@mail.gmail.com>
Subject: Re: [PATCH v8 04/22] libtasn1: changes for grub compatibility
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>, 
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, 
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com, 
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com, 
 jejb@linux.ibm.com, mchang@suse.com
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

T24gVHVlLCBKYW4gMTYsIDIwMjQgYXQgMTI6MjPigK9QTSBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZl
bAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+IEZyb206IERhbmllbCBBeHRlbnMgPGRq
YUBheHRlbnMubmV0Pgo+Cj4gRG8gYSBmZXcgdGhpbmdzIHRvIG1ha2UgbGlidGFzbjEgY29tcGls
ZSBhcyBwYXJ0IG9mIGdydWI6Cj4KPiAgLSByZWRlZmluZSBfYXNuMV9zdHJjYXQuIGdydWIgcmVt
b3ZlZCBzdHJjYXQgc28gcmVwbGFjZSBpdCB3aXRoIHRoZQo+ICAgIGFwcHJvcHJpYXRlIGNhbGxz
IHRvIG1lbWNweSBhbmQgc3RybGVuLiBVc2UgdGhpcyBpbnRlcm5hbGx5IHdoZXJlCj4gICAgc3Ry
Y2F0IHdhcyB1c2VkLgo+CnN0cmNhdCBpcyBlc3BlY2lhbGx5IGRhbmdlcm91cy4gSWYgeW91IGNh
bid0IGVhc2lseSByZXBsYWNlIGl0IHdpdGgKc3RybmNhdC9zdHJsY2F0LCB5b3UgcHJvYmFibHkg
aGF2ZSBhIGJ1ZmZlciBvdmVyZmxvdyBvciBwb3RlbnRpYWwgdG8KaGF2ZSBvbmUgYWZ0ZXIgc29t
ZSBjb2RlIHJlZmFjdG9yaW5nLnN0cmNweSBpc24ndCBncmVhdCBlaXRoZXIgYnV0IGEKYml0IGJl
dHRlci4gbWVtY3B5K3N0cmxlbiBpc24ndCBhIGdvb2QgcmVwbGFjZW1lbnQuIE1heWJlIHdlIGNh
bgp1cHN0cmVhbSB1c2Ugb2Ygc3RybmNhdCwgbm90IGJhc2VkIG9uIEdSVUIgbmVlZHMgYnV0IGJh
c2VkIG9uIGRhbmdlcnMKb2Ygc3RyY2F0Lgo+ICAtIHJlcGxhY2UgY19pc2RpZ2l0IHdpdGggZ3J1
Yl9pc2RpZ2l0IChhbmQgZG9uJ3QgaW1wb3J0IGMtY3R5cGUgZnJvbQo+ICAgIGdudWxpYikgZ3J1
Yl9pc2RpZ2l0IHByb3ZpZGVzIHRoZSBzYW1lIGZ1bmN0aW9uYWxpdHkgYXMgY19pc2RpZ2l0OiBp
dAo+ICAgIGRldGVybWluZXMgaWYgdGhlIGlucHV0IGlzIGFuIEFTQ0lJIGRpZ2l0IHdpdGhvdXQg
cmVnYXJkIGZvciBsb2NhbGUuCkNhbiB3ZSBhZGQgYy1jdHlwZS5oIGludG8gcG9zaXggY29tcGF0
Pwo+Cj4gIC0gcmVwbGFjZSBHTF9BVFRSSUJVVEVfUFVSRSB3aXRoIF9fYXR0cmlidXRlX18oKHB1
cmUpKSB3aGljaCBiZWVuCj4gICAgc3VwcG9ydGVkIHNpbmNlIGdjYy0yLjk2LiBUaGlzIGF2b2lk
cyBtZXNzaW5nIGFyb3VuZCB3aXRoIGdudWxpYi4KPgpXaHkgbm90IGFkZCAtREdMX0FUVFJJQlVU
RV9QVVJFPS4uLiBpbnRvIGNwcGZsYWdzPyBPciBldmVuIHRvIHBvc2l4CndyYXAgYXMgbG9uZyBh
cyB3ZSdyZSBub3QgaW4gZ251bGliPyAoZS5nLiAjaWZuZGVmIEdOVUxJQiAuLi4gI2VuZGlmKQo+
ICAtIGFkanVzdCBsaWJ0YXNuMS5oOiBkcm9wIHRoZSBBU04xX0FQSSBsb2dpYywgaXQncyBub3Qg
bmVlZGVkIGZvciBvdXIKPiAgICBtb2R1bGVzLiBVbmNvbmRpdGlvbmFsbHkgc3VwcG9ydCBjb25z
dCBhbmQgcHVyZSBhdHRyaWJ1dGVzIGFuZCBhZGp1c3QKPiAgICBoZWFkZXIgcGF0aHMuCldoeSBu
b3QgLURBU04xX0FQST0gaW4gY3BwZmxhZ3M/CmNvbnN0L3B1cmUgbG9naWMgc2VlbXMgb2sgYXMg
aXQgd2FzLiBEaWQgeW91IGVuY291bnRlciBhbnkgcHJvYmxlbXM/PgogICAgICBpZiAoZGVzdF90
b3Rfc2l6ZSA+IGRlc3Rfc2l6ZSkKPiAgICAgICAgIHsKPiAtICAgICAgICAgc3RybmNhdCAoZGVz
dCwgc3JjLCAoZGVzdF90b3Rfc2l6ZSAtIGRlc3Rfc2l6ZSkgLSAxKTsKPiArICAgICAgICAgbWVt
Y3B5IChkZXN0ICsgZGVzdF9zaXplLCBzcmMsIChkZXN0X3RvdF9zaXplIC0gZGVzdF9zaXplKSAt
IDEpOwoKUGxlYXNlIGFkZCBzdHJuY2F0IGludG8gcG9zaXggd3JhcCBpbnN0ZWFkLiBUaGlzIGlz
IGEgYmFkIGNoYW5nZS4KCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtv
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
