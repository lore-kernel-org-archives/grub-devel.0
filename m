Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16104C282D1
	for <grub-devel@archiver.kernel.org>; Thu,  6 Mar 2025 19:47:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tqHBV-00062X-FF; Thu, 06 Mar 2025 14:47:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tqHBS-00062H-Uw
 for grub-devel@gnu.org; Thu, 06 Mar 2025 14:47:06 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tqHBR-000377-FD
 for grub-devel@gnu.org; Thu, 06 Mar 2025 14:47:06 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-6fbaa0582a6so17068437b3.1
 for <grub-devel@gnu.org>; Thu, 06 Mar 2025 11:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1741290423; x=1741895223; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=69uaKsqOBFl5Ra3Rr8CqobSe0Njflx1lAqM2K/mYc3E=;
 b=cLf8ULgAIAZbv7q8cwjh+vh871qVBqgzc9QNazs+mf5LGvWCT/qb6qJnaWtVpFVBJM
 qQi1NLrzTFlAB0Uk51a1DDwe/vBp67aaybYrKwfG6+TFQ8OLBXO045QkPOUCKpObVlLX
 EucKF7Nb5utMDsDPMv+k1BgQugKLdyPlKPUWUZPYT4shPtzTFCocBEm0CnhDAmyh+xWy
 Hx8qQdf9EkYSZOealAoEmaBsyU1YHbt7DcRdqkqWRKRqaaijlmzdqd2Hbqrd8izwZdBf
 DE76AwjMgAquf5lL0/jIDmw0EQsQapOvxpC/qXSGMaZaBoOFc/wMxJrNUD/R2hcFh49X
 Dl7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741290423; x=1741895223;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=69uaKsqOBFl5Ra3Rr8CqobSe0Njflx1lAqM2K/mYc3E=;
 b=YQTzVdfz3qIs00c8FTyXW2dod4FnxtzToRWJgWT/w01DQqZVEJ0At2Xyc5wyNSOmzY
 8R5J3E3uVypgTuNHCfmFL60EK+GPIEioQObO2BpFyw34ka0QVmOmgO1KvFmdPnVdF9tr
 8Hd9FmMBpq8IZawq9Lrf7+t6mnxawadfw40CYbgC8k3uGqld1IXHVAQC16zK+k3QXQtE
 jb2BDU320tldt6EGpoF3LvT7WirmwyrE9oJoafm22X+FEGT7sTycEaJYXznserYFWDqu
 pofeUn2gDOP5Nz9afDfwnIYLDPg0p3oVQBp5trDsMVXPAJXuR7Wzf4pJoWhJuiAnuTLt
 q0sA==
X-Gm-Message-State: AOJu0YxxWMzfvx2h2guUadAcu5VXWewR7Qj2Tl7colUa+fHkeaJE4tk4
 5XoGIK8oHUiW0AiS2nAo/omgDvwLR3kCh0x333qFSOKlbAPp3/sHxcwv8+LFpwYwnVIXdN1IvgP
 6WvquKUGwdIZIqyazgsjJ9kczEBIuNrHo
X-Gm-Gg: ASbGnctgqjUEmfYGeW7pK9w23bZFWpkKM70k2CpN1RuDtAn7EXCkV+HyxoO/41yxMGY
 CRayTRb/GajUo/HrZuqBtTjFJz4yrjGfIa0l4P78oVpvP1MJlcA6jOIXy6dR2vjxLzyAMgqlr6o
 Qmm2McGr6ya5Vciu6lsj80AOZ8EJekJraWkaudX+SE/4UUcv3wDZcG06QMdscg
X-Google-Smtp-Source: AGHT+IENQE/Yi+m2OKTQPYamFKJeS88i6Rg1j8MBAFW7lyfrD4Nk61hWzbPgWGU4ykAHwzVyXBYP4Ymxxqnd91tIVak=
X-Received: by 2002:a05:6902:e01:b0:e5e:18bc:f17 with SMTP id
 3f1490d57ef6-e635b13f69emr1359375276.1.1741290423644; Thu, 06 Mar 2025
 11:47:03 -0800 (PST)
MIME-Version: 1.0
From: Yann Diorcet <diorcet.yann@gmail.com>
Date: Thu, 6 Mar 2025 20:46:52 +0100
X-Gm-Features: AQ5f1JrF3JzTaBJn3rSSe8dYYbM74s9j8r6YAJjUiArmt880sJQVcvjDTx8Tjho
Message-ID: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
Subject: [PATCH] tss2: restore buffer offset on tpm2_submit_command retry
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=diorcet.yann@gmail.com; helo=mail-yw1-x112c.google.com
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

V2hlbiB0cG0yX3N1Ym1pdF9jb21tYW5kX3JlYWwgaXMgY2FsbGVkIGZvciBhIHJldHJ5LCB0aGUg
Y29udGVudCBvZgpvdXQgYnVmZmVyIGNhbiBhbHJlYWR5IGJlIHNldCB3aXRoIHByZXZpb3VzIGdy
dWJfdGNnMl9zdWJtaXRfY29tbWFuZApjYWxsJ3MgcmVwbHkuIFJlc3RvcmUgcHJldmlvdXMgb2Zm
c2V0IGFsbG93aW5nIHRoZSBuZXh0CnRwbTJfc3VibWl0X2NvbW1hbmRfcmVhbCBjYWxscyB0byBz
dWNjZWVkLgoKVGhpcyBzb2x2ZXMgdGhlIGlzc3VlcyBvY2N1cnJpbmcgZHVyaW5nIFRQTV9DQ19M
b2FkIGNvbW1hbmQgb24gdGhlIGludGVncmF0ZWQKVFBNIDIuMCBpbiBJbnRlbCBFbGtoYXJ0IExh
a2UgY2hpcC4KClNpZ25lZC1vZmYtYnk6IERpb3JjZXQgWWFubiA8ZGlvcmNldC55YW5uQGdtYWls
LmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYyB8IDQgKysrKwogMSBmaWxl
IGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvdHNz
Mi90cG0yX2NtZC5jIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKaW5kZXggNmQyNWRi
MWFiLi42YmU2YzhmYzUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvdHNzMi90cG0yX2NtZC5j
CisrKyBiL2dydWItY29yZS9saWIvdHNzMi90cG0yX2NtZC5jCkBAIC04NSw2ICs4NSw3IEBAIHRw
bTJfc3VibWl0X2NvbW1hbmQgKGNvbnN0IFRQTUlfU1RfQ09NTUFORF9UQUdfdCB0YWcsCiAgICAg
ICAgICAgICAgICAgICAgIHN0cnVjdCBncnViX3RwbTJfYnVmZmVyICpvdXQpCiB7CiAgIFRQTV9S
Q190IGVycjsKKyAgZ3J1Yl9zaXplX3Qgb2Zmc2V0ID0gb3V0LT5vZmZzZXQ7CiAgIGludCByZXRy
eV9jbnQgPSAwOwoKICAgLyogQ2F0Y2ggVFBNX1JDX1JFVFJZIGFuZCBzZW5kIHRoZSBjb21tYW5k
IGFnYWluICovCkBAIC05Myw2ICs5NCw5IEBAIHRwbTJfc3VibWl0X2NvbW1hbmQgKGNvbnN0IFRQ
TUlfU1RfQ09NTUFORF9UQUdfdCB0YWcsCiAgICAgaWYgKCpyZXNwb25zZUNvZGUgIT0gVFBNX1JD
X1JFVFJZKQogICAgICAgYnJlYWs7CgorICAgIC8qIE1heSBiZSBhbHJlYWR5IGZpbGxlZCB3aXRo
IHByZXZpb3VzIHRwbTJfc3VibWl0X2NvbW1hbmRfcmVhbCBjYWxsOgorICAgICAgIHJlc3RvcmUg
aW5pdGlhbCBvZmZzZXQgKi8KKyAgICBvdXQtPm9mZnNldCA9IG9mZnNldDsKICAgICByZXRyeV9j
bnQrKzsKICAgfSB3aGlsZSAocmV0cnlfY250IDwgMyk7CgotLQoyLjM5LjUKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
