Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 60333CA0EED
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:38:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqN6L-0006DO-53; Sun, 24 Aug 2025 22:38:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6J-0006DD-8S
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:27 -0400
Received: from mail-il1-x131.google.com ([2607:f8b0:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6H-0006HM-Ar
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:27 -0400
Received: by mail-il1-x131.google.com with SMTP id
 e9e14a558f8ab-3ec25655e38so4294455ab.2
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:38:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756089503; x=1756694303; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=lrCtETSeEZltoXWCk4XQyRpidKQ10Mej41x6YZb7eD0=;
 b=MPq4TnVc31aqP3NA/bA5OPWBS8v0BphW6mtOZRGyo+zQZcxqhH4m2e3pzePVeGOAC1
 uo7V51pIxUVnk0pO7exuifrLW97UTYQjt7yY8aeK6/RQLO/6zWs0e9Dx0QJjKeEreln2
 E72sjphnf4OTvVBhGs2eStHiXFsv7tqoWa3ZnkPUkpqjZAIchRVx76WByRWK1fkppedn
 LeFMVF/Zqs9Yaj+tMZbgIx0MJ9J2+zACcYTck5E139QjuJcoZ5YzMuOHj4AEyjYCCJuB
 Lqnyp90j8l5mdKlcTTRANPsYe0MxZ8sBXBdETYMqnLIiOrLXMid7/XhGOOYj8ndKgHmY
 kIZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756089503; x=1756694303;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=lrCtETSeEZltoXWCk4XQyRpidKQ10Mej41x6YZb7eD0=;
 b=vsC56lSLDg9DG9A2UGW6CiGvGF/E78Zqy5yqCnE6faI4mo/j1swmWZCRdw+wafEP3E
 sAd5YI3s3B2pnToLnaAHkuefQEgZP4KCWY4R/0ALsPgDQAa300VZomM0yUinCS/IvcsZ
 FZOq9WgUpOkOgqD/P+3iQkBvO0C3fA/9DEtukrLhsamgpLw3A2qVnC8pEsPUcl6dA43y
 4dHHZ8MF3vrFl1Vopqg/frVfhzdX0Ju+dphdhq0TFR6fNruRLytGF16yCMS7R4+wtdKm
 TE5C2gbg6rlHXglehrBz9CiMifEvn/IzFDs7G72q4c0VKsUacfVVVwTmws32Jz88RxQQ
 BzsQ==
X-Gm-Message-State: AOJu0YwMta9R79BRhpFp3BWYjBaB2qvrKmqljPxnXNN0z54rKUU8HlwM
 PVBDts9PNr3cg1fMbaZxji9PI3xYnVwqhyDcQ8yods6yx8FeRzHzP8ieomzgiwlY
X-Gm-Gg: ASbGnctkpH1NScpcYRYDhz+OP/Pee6cSuAd9+Bzk4DdlCezhsba5xox5u7A4Xk+C5SO
 ikpitC7JCFZNu+4l+Ia2vJO6kACXpLTB2hm86ukxNQCiuAjOhlQWZcU8fUwGGWgrcTNf5uQA0hN
 Zu9xmMuz6DaC1mF/AWGcaBBspEs6ef5lCBrXPh1x2STH/uLXWl4YNQHxyM1Tvklx/V0qhpKbkq/
 pVyjjuGoBwcHNJ7Ly2dLe4k/3ihXPEi+XwYdNNIgC2WyADggfrY8Eeb/DOGyF+Si9hEL5II65Hu
 +ETUEYPecu+qVAcNLVwcTKdfpHK07Ci2WM8af7ehw3SZY62ALQ3U3pa2MqEnVBDLHdZ23c1ymOC
 0FLM/ALhsmqTZhCqmosoU1ao8CoOL8UNdSYfaoNA8Ff5IPmHfVNgybKM4Js2QPpu29rSJyOJWLt
 mDXQjtoBcn1w==
X-Google-Smtp-Source: AGHT+IH3UJiHwjqxsi607+aE/PneZ7tEK9mC0CBUaeT73PC4KLsZrqXzFTiCWZqa1tAOAYWYHq6ANw==
X-Received: by 2002:a05:6e02:18c5:b0:3e5:52a3:dafd with SMTP id
 e9e14a558f8ab-3e91fc28027mr144820995ab.7.1756089502815; 
 Sun, 24 Aug 2025 19:38:22 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4bcb60a2sm42307605ab.6.2025.08.24.19.38.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:38:22 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/3] Fix Several Test Failures
Date: Sun, 24 Aug 2025 21:38:11 -0500
Message-Id: <20250825023814.128441-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::131;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x131.google.com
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

Q29ycmVjdCBzZXZlcmFsIHRlc3QgZmFpbHVyZXMgb2JzZXJ2ZWQgd2hpbGUgcnVubmluZyBHUlVC
ICdtYWtlIGNoZWNrJwpvbiBEZWJpYW4gMTMuIFRoZSB0ZXN0IGZhaWx1cmVzIGZpeGVkIGhlcmUg
YXJlOgoKMS4gWkZTIFpTVEQgLSBUZXN0IHdhcyBmYWlsaW5nIHpmc190ZXN0IGR1ZSB0byBsYWNr
IG9mIHN1cHBvcnQgaW4KemZzLWZ1c2UgZm9yIHpzdGQgY29tcHJlc3Npb24uIFRoaXMgc3BlY2lm
aWMgdGVzdCBjYXNlIHdhcyBzcGxpdAppbnRvIGEgbmV3IHRlc3QgZmlsZSBhbGxvd2luZyBza2lw
cGluZyB0aGUgdGVzdCBpZiB6c3RkIGlzIG5vdApzdXBwb3J0ZWQgdG8gYXZvaWQgbWFza2luZyBv
dGhlciBwb3NzaWJsZSAoZnV0dXJlKSB6ZnMgdGVzdCBmYWlsdXJlcy4KMi4gQ29ycmVjdCB0ZXN0
IGZhaWx1cmUgaW4gZXJvZnNfdGVzdCBpbiBuZXdlciBMaW51eCBkaXN0cm9zIGNhdXNlZApieSBh
IGNoYW5nZSBpbiBta2ZzLmVyb2ZzIHRvIGxpbWl0IHRoZSBtYXhpbXVtIGZpbGUgc3lzdGVtIGxh
YmVsCmxlbmd0aCB0byAxNSBjaGFyYWN0ZXJzLiBSZWR1Y2UgdGhlIGxhYmVsIHVzZWQgZm9yIHRl
c3RpbmcgdG8gd29yawp3aXRoaW4gdGhpcyBsaW1pdC4KMy4gQ29ycmVjdCB0ZXN0IGZhaWx1cmUg
aW4gZXh0MjM0X3Rlc3QgaW4gbmV3ZXIgTGludXggZGlzdHJvcyBjYXVzZWQKYnkgYSBjaGFuZ2Ug
aW4gZTJmc3Byb2dzIHRoYXQgcmVtb3ZlZCB0aGUgYWJpbGl0eSB0byBzZXQgInZlcnNpb24gMCIK
ZXh0MiBmaWxlIHN5c3RlbXMgdXNpbmcgdGhlICItciIgZmxhZy4gSW5zdGVhZCBhIG5ldyBmbGFn
IGlzIGFkZGVkCnRvIHN1cHBvcnQgdGhpcy4gVXBkYXRlIHRoZSB0ZXN0IHRvIHN1cHBvcnQgdGhl
IG9sZCBtZXRob2QgaW4gb2xkZXIKZGlzdHJvcyBhbmQgdGhlIG5ldyBtZXRob2QgaW4gbmV3ZXIg
ZGlzdHJvcy4KCkluIGFkZGl0aW9uLCBhIGZldyBzdHJheSBiaW5hcmllcyAvIGdlbmVyYXRlZCBm
aWxlcyB3ZXJlIGFkZGVkIHRvCi5naXRpZ25vcmUgYWxvbmcgd2l0aCB0aGUgbmV3IHpmc196c3Rk
X3Rlc3QgZmlsZS4KCkFuZHJldyBIYW1pbHRvbiAoMyk6CiAgdGVzdHM6IFNwbGl0IFpGUyBaU1RE
IFRlc3QgSW50byBOZXcgRmlsZQogIHRlc3RzOiBBdm9pZCBUZXN0IEZhaWx1cmUgaW4gZXJvZnMg
Zm9yIGxhYmVsIGxlbmd0aAogIHRlc3RzOiBTdXBwb3J0IENoYW5nZWQgbWtmcy5leHQyIEJlaGF2
aW9yIGZvciAtciBGbGFnCgogLmdpdGlnbm9yZSAgICAgICAgICAgICAgICAgICB8ICA3ICsrKysr
KysKIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgfCAgNiArKysrKysKIHRlc3RzL3V0aWwv
Z3J1Yi1mcy10ZXN0ZXIuaW4gfCAxMyArKysrKysrKysrLS0tCiB0ZXN0cy96ZnNfdGVzdC5pbiAg
ICAgICAgICAgIHwgIDEgLQogdGVzdHMvemZzX3pzdGRfdGVzdC5pbiAgICAgICB8IDMwICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKwogNSBmaWxlcyBjaGFuZ2VkLCA1MyBpbnNlcnRpb25z
KCspLCA0IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3pmc196c3RkX3Rl
c3QuaW4KCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
