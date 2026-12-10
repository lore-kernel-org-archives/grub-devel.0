Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729AC606A32D
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoVatku3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1q-0007CZ-5S; Thu, 10 Dec 2026 08:17:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm9-0004nM-Kf
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:17 -0500
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm7-0002VM-JN
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:17 -0500
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-7f4dda21facso239792a34.1
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892314; cv=none;
 d=google.com; s=arc-20260327;
 b=abGjyYxUarE+tBs/RhDKxAf7YQui0ssA1sUrHNaaAnudtfobhr0bNxEcn3JZaz8XRW
 SUHF2RlxAN2fKMs2/mClvasqnB/+R25HNPZjYkZUeE+LSTJm7ZA4aho6oZA2Ch7mLZMW
 vaP1JiKZndD5D8dvPC3szcdTjMeCo1r+lFsi/4CnHR/sj8U4LPJHboW/44W9Oeth7Nri
 nGOjd+OqV29677LtlHwj4RjZeb+Dy3KskUGNUQeu4x81SbtrOKaFP2x6CX6bXcZ+eFs1
 c9qfltpe9HmXzhiYFq/EDREd92o7D/vQ//fX+iUVCMmu4rN4YS7OGyqCCqOHetZZTmLu
 5NNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=4SimS0Rrz7Kxlb8GQutN/pu1qLW3EDfQyvvV/PhtFmw=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=gpL4QU7nmFTT5sZZ5nOUmNZF/hdA3VvYlt3m0Q/CZ/Hx8WdaOnGy3QjFK8naJqn6Ar
 PIpAUpkRIOH/gqBsII5lGILyfDrRmFD575H2OgqvHK7OhKf4G3fvV782OKSa7bOl+ySY
 4t2l3HacFr3CBaDvXP+t3js4GX0AuamuyP7/vU7LaYxZPtlxwAE8GxdN4i4HFUxv/E3D
 I6E5aei4XViJNQXscFc69ehByQxf5dD+c0pm9hxZ7ge2oAcfkOsJ24mhW7MhAnE/B4r3
 eOP+Ovj5vcTTwrh9AORUMPt517Hn3NkVTHWKqjCS4LpBGK7U3w8BiahELS/U1h72Wk/x
 1eQg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892314; x=1797497114; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4SimS0Rrz7Kxlb8GQutN/pu1qLW3EDfQyvvV/PhtFmw=;
 b=WoVatku3wbKNR/NGf7SNqogEt9/VC+7RZ3TRrIMBBMjDCXVondetwn4kikJJ9n/XaV
 0FBsU1YkujTLCVaPens4E3eTVYeD22YBqf6bYfihyMdo73Ndm3+YOW19XAv0cWKMozzX
 Y0c3bX0VGoNl7+icE3D0TsxBQg1E0qi70nkqtjc+kKrDt/+3vZe5E/WAGpmSm5iL2lYk
 h64aN6u2evhi8vHjSn34LJlVS5DMjm0X1NnSJmYIVZyuPoQfIsJ854gJQv9HQfMFOYmQ
 pT/HLp8dlV+ISgWiljK7UXKWIzffVZ6AY1yTnNjN6EsJohI7+pOmpEQAqU+oUnoHsZUN
 oFpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892314; x=1797497114;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4SimS0Rrz7Kxlb8GQutN/pu1qLW3EDfQyvvV/PhtFmw=;
 b=0eU/PMIAnQS938QEQ3SXd+f+KqvZJfoE8y+CN75Uj3PpCpvmUMX0m/hvb/IpRjYCFh
 PpwGMQIZSdXQ7Et274cEOn6AVhL9kPr+VgxrmDMulBIXRKyps3m3CSHgYa+kvCih9X5I
 8mdpVTOzpaqbq8A1dTDmqeLAyFQHSMLDJm+Pw44VD/98Q0Dl30/i8nuj6qKBTJuQvcVP
 kP4hNFfKHaKhrgz2DIGSi1K6C15U1Aqo/sc/cuWhn+/RHje2wWUehnYbTOHOa4hv8JmK
 g/GZ1ZZzoWkn46ZMss8E/exisqOdbvadPRq5MbyNfAiJujJFmp4F9bij49PTWf6+792S
 9G5A==
X-Gm-Message-State: APuU4Z+rsPvEpR6Swj6V7H+Sff7htmgUI8hp0Li2NYv7dNqX1Sn0n00p
 aNgOsVDpsANvc88yNA7JymwmEVZUkSub6NfS9/duSJtyMQB7JO9NfRv2RejH+w6KvfCPsfyci0r
 Jd0HPZLctqNQZ+eFpAhQORCMuAm24+J2e1g9u
X-Gm-Gg: AZFdTZejtYsqITLX62hv8a57Sg/efNdRs2NOa0ZxzjEST2h2hym847hQPDpthgwLNJZ
 bOqT1o4s9Eo70SPcqSz619x30S6IGeNG698d43fNi/vGKl8iIjuwXt6ShaMcSJT+BxLJjobM8NT
 3uNsIJ0CQ85akUzzoErZYBeAwziCXMUutD+Bwq0WZ/UI5WKf1nBeK3FozADjoQ1iVLwseudSFmi
 /vPEQMUNEKxIfgZKm7JOcS4I5P52NJWP+X9o5zArQcXPaejviNeUq/xR+eqjgjlcwBewWTNwD3N
 C5haYWr8Irx3vJP5nbS+mVCz8bFrswoTz2+jtjslVj4MEqmtHV240Zaonx2IX4ZHjIm23ayXga/
 GRWAqeNoA9Fns/XFCl7qexO5BHmAKPPacMg==
X-Received: by 2002:a05:6830:a150:10b0:863:6bf7:c262 with SMTP id
 46e09a7af769-8643c4b27admr4669602a34.3.1796892314482; Thu, 10 Dec 2026
 00:45:14 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:13 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:13 -0800
X-Gm-Features: Aa3M54pgakblfGldIMNR3u-mg0XAHqWRFi-700Gv6dRIN4Wqct-kQvM2Hg-UxDM
Message-ID: <CAPbPpgPHV+pC-TOrd75A5fgNxxi2uC9_B92O=m0M2Z=Uck6inw@mail.gmail.com>
Subject: [PATCH 4/7] fs/bfs: Clamp btree key start offsets and enforce start
 <= end
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::32d;
 envelope-from=anyashprasad.work@gmail.com; helo=mail-ot1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:17:42 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW4gZmluZF9pbl9iX3RyZWUoKSwgdGhlIGtleSBlbmQgb2Zmc2V0IHdhcyBjbGFtcGVkIHRvIHRv
dGFsX2tleV9sZW4KYnV0IHN0YXJ0IHdhcyB0YWtlbiBzdHJhaWdodCBmcm9tIGtleWxlbl9pZHgg
d2l0aG91dCBjbGFtcGluZywKYWxsb3dpbmcgYmZzX3N0cmNtcCgpIHRvIHJlYWQgcGFzdCB0aGUg
YWxsb2NhdGVkIG5vZGUgYnVmZmVyLiBBCm5vbi1tb25vdG9uaWMga2V5bGVuX2lkeCAoc3RhcnQg
PiBlbmQpIGFsc28gdW5kZXJmbG93ZWQgZW5kIC0gc3RhcnQgdG8KYSBsYXJnZSBncnViX3NpemVf
dC4KClRoZSBzYW1lIG5vbi1tb25vdG9uaWMga2V5bGVuX2lkeCBidWcgZXhpc3RlZCBpbiBpdGVy
YXRlX2luX2JfdHJlZSgpOgp3cml0aW5nIGtleV9kYXRhW2VuZF0gPSAwIGJlZm9yZSBzdGFydCBs
ZWZ0IGtleV9kYXRhICsgc3RhcnQKdW50ZXJtaW5hdGVkLCBjYXVzaW5nIHRoZSBkaXJlY3Rvcnkg
aG9vayB0byByZWFkIHBhc3QgdGhlIG5vZGUgYnVmZmVyLgoKQ2xhbXAgc3RhcnQgdG8gdG90YWxf
a2V5X2xlbiBpbiBmaW5kX2luX2JfdHJlZSgpLCBhbmQgZW5mb3JjZSBzdGFydCA8PQplbmQgaW4g
Ym90aCBmaW5kX2luX2JfdHJlZSgpIGFuZCBpdGVyYXRlX2luX2JfdHJlZSgpLgoKQXNzaXN0ZWQt
Ynk6IE11c2UgQUksIEdvb2dsZSBBbnRpZ3Jhdml0eQpTaWduZWQtb2ZmLWJ5OiBBbnlhc2ggUHJh
c2FkIDxhbnlhc2hwcmFzYWQud29ya0BnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2Jmcy5j
IHwgNiArKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvZnMvYmZzLmMgYi9ncnViLWNvcmUvZnMvYmZzLmMKaW5kZXggMDEzNTJlNS4u
MjE0MzE4MSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2Jmcy5jCisrKyBiL2dydWItY29yZS9m
cy9iZnMuYwpAQCAtNTQ4LDYgKzU0OCw4IEBAIGl0ZXJhdGVfaW5fYl90cmVlIChncnViX2Rpc2tf
dCBkaXNrLAogCSAgZW5kID0gZ3J1Yl9iZnNfdG9fY3B1MTYgKGtleWxlbl9pZHhbaV0pOwogCSAg
aWYgKGdydWJfYmZzX3RvX2NwdV90cmVlaGVhZCAobm9kZS0+dG90YWxfa2V5X2xlbikgPD0gZW5k
KQogCSAgICBlbmQgPSBncnViX2Jmc190b19jcHVfdHJlZWhlYWQgKG5vZGUtPnRvdGFsX2tleV9s
ZW4pOworCSAgaWYgKHN0YXJ0ID4gZW5kKQorCSAgICBzdGFydCA9IGVuZDsKIAkgIGMgPSBrZXlf
ZGF0YVtlbmRdOwogCSAga2V5X2RhdGFbZW5kXSA9IDA7CiAJICBpZiAoaG9vayAoa2V5X2RhdGEg
KyBzdGFydCwgZ3J1Yl9iZnNfdG9fY3B1NjQgKGtleV92YWx1ZXNbaV0udmFsKSwKQEAgLTYzOCw4
ICs2NDAsMTIgQEAgZmluZF9pbl9iX3RyZWUgKGdydWJfZGlza190IGRpc2ssCiAJICAgIGNvbnRp
bnVlOwogCSAgc3RhcnQgPSBncnViX2Jmc190b19jcHUxNiAoa2V5bGVuX2lkeFsoaSB8ICgxIDw8
IGopKSAtIDFdKTsKIAkgIGVuZCA9IGdydWJfYmZzX3RvX2NwdTE2IChrZXlsZW5faWR4WyhpIHwg
KDEgPDwgaikpXSk7CisJICBpZiAoZ3J1Yl9iZnNfdG9fY3B1X3RyZWVoZWFkIChub2RlLT50b3Rh
bF9rZXlfbGVuKSA8PSBzdGFydCkKKwkgICAgc3RhcnQgPSBncnViX2Jmc190b19jcHVfdHJlZWhl
YWQgKG5vZGUtPnRvdGFsX2tleV9sZW4pOwogCSAgaWYgKGdydWJfYmZzX3RvX2NwdV90cmVlaGVh
ZCAobm9kZS0+dG90YWxfa2V5X2xlbikgPD0gZW5kKQogCSAgICBlbmQgPSBncnViX2Jmc190b19j
cHVfdHJlZWhlYWQgKG5vZGUtPnRvdGFsX2tleV9sZW4pOworCSAgaWYgKHN0YXJ0ID4gZW5kKQor
CSAgICBzdGFydCA9IGVuZDsKIAkgIGNtcCA9IGJmc19zdHJjbXAgKGtleV9kYXRhICsgc3RhcnQs
IG5hbWUsIGVuZCAtIHN0YXJ0KTsKIAkgIGlmIChjbXAgPT0gMCAmJiBsZXZlbCA9PSAwKQogCSAg
ICB7Ci0tIAoyLjU2LjEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
