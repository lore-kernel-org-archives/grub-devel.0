Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJHqH-0008Tx-JF
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 12:03:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3KLsnYQcKCk01p7z6pDv33v0t.r31v69q-stAt0v29.36v@flex--maskray.bounces.google.com>)
 id 1mJHqB-0008Qx-FD
 for grub-devel@gnu.org; Thu, 26 Aug 2021 12:02:56 -0400
Received: from mail-yb1-xb49.google.com ([2607:f8b0:4864:20::b49]:53034)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3KLsnYQcKCk01p7z6pDv33v0t.r31v69q-stAt0v29.36v@flex--maskray.bounces.google.com>)
 id 1mJHq6-0008WA-TW
 for grub-devel@gnu.org; Thu, 26 Aug 2021 12:02:55 -0400
Received: by mail-yb1-xb49.google.com with SMTP id
 q9-20020a252a09000000b0059b9b61f6ceso3445420ybq.19
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 09:02:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
 h=date:message-id:mime-version:subject:from:to:cc;
 bh=WiZDVcZ9G2AvJUAg2OTQZHkL0ReUXQqFGBg4VflmIKI=;
 b=tkeczgl+0TTHsChUJL/96paeoyKKOqAK5NfCroy6dovb67UOetZnbJ2Oyq6kAPULjY
 xfG4Doc2Qu7r+zqBpquZWxX9ErE6f8a043G5ko8Ql9hbL7BpWNq3RWqYnusElKRMzFg2
 Ly6Z2Gta77+VSFssGexVAoB+I5c3i3mR/YiJV7FrxyISZAwsMHYLKIXlGppkv2ZN2jT4
 IGNTG7cUpBYFdMEj70hN3tk5JLbBNNwCRsdo+xq5zwkdFWZAo/fgH4yNenVyI+807MRk
 tt53KAJQEa6A3yWZ8EtzEmXLv3XBxVnyb8tZXh6hbf1As3iJRjCiBM0viM+8Qfb6TU1i
 9QMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:message-id:mime-version:subject:from:to:cc;
 bh=WiZDVcZ9G2AvJUAg2OTQZHkL0ReUXQqFGBg4VflmIKI=;
 b=EbMFT1qYpz5YxmBxHTCMBiSen0fY2CFFT+9q/0Be8tfSm4eW6Tpq9rDlFef6G3VSmB
 b8Uf84GZddGyFLGQK6PTRbmxO0ZBacfj4STSOzvEwh8l3DVZwxEd3b12L7MVTIoTCE+w
 a2KI7rN6EErfII3kwidd1/MCOBGFXeIT9i3owxlXGs7lZypL6BhWOxMnAoQKmhizHIUl
 nsh9xAkCsWGRwX3eQd/gpLnx/9CGrhMLzppi9Yx+LlbQoIzeXiLqmrv2/4gX8wvxpONa
 rmS4zh/aLXf2nr8TWX6fCguRO5uIx58ht/7/Dgv0qDK4yPvljv4v+uohSnjlQ1zbNVBc
 a1Qg==
X-Gm-Message-State: AOAM533p3Lr2F1eaIIXQaVMMwgodEuEV96PspP9XHrfXSGPe60Sd1Qvy
 nqjVo54YcVUkiZXwC+GsyaK7+D36YECIoxGzd+VNka3hHMteonTOfm9jes4VUa+7IpXGejZGjXK
 gZGeUdqFHgHUyGi7ROhVMKf/gPkSLYM+vGhg/2TBLcKWaCut6HlzrS7bX6ro=
X-Google-Smtp-Source: ABdhPJxVaFqy2W2W3CanWK4AzTODvQa3W+8dbDMk5I/5viXwH2nWFRf+Ope0oVEnOLmBWP/weQG+F2I9Mxx9
X-Received: from maskray1.svl.corp.google.com
 ([2620:15c:2ce:200:15b4:cfcb:3ed7:d7d2])
 (user=maskray job=sendgmr) by 2002:a25:d307:: with SMTP id
 e7mr5879653ybf.119.1629993768048; Thu, 26 Aug 2021 09:02:48 -0700 (PDT)
Date: Thu, 26 Aug 2021 09:02:30 -0700
Message-Id: <20210826160232.1189046-1-maskray@google.com>
Mime-Version: 1.0
Subject: [PATCH v3 0/2] configure: Remove -malign-* and fix Clang 14 breakage
From: Fangrui Song <maskray@google.com>
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Alex Burmashev <alexander.burmashev@oracle.com>, 
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Fangrui Song <maskray@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b49;
 envelope-from=3KLsnYQcKCk01p7z6pDv33v0t.r31v69q-stAt0v29.36v@flex--maskray.bounces.google.com;
 helo=mail-yb1-xb49.google.com
X-Spam_score_int: -95
X-Spam_score: -9.6
X-Spam_bar: ---------
X-Spam_report: (-9.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2021 16:02:56 -0000

Replaces https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00094.html
("[PATCH 0/2] configure: Remove -malign-* and fix Clang 14 breakage")

Changes from v2:
  Split -falign-jumps=1 -falign-loops=1 checks
  Change a tab to spaces

Fangrui Song (2):
  configure: Remove obsoleted -malign-{jumps,loops,functions}
  configure: Check -falign-jumps=1 beside -falign-loops=1

 configure.ac | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

-- 
2.33.0.rc2.250.ged5fa647cd-goog


