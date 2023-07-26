Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qObCr-0001Iw-OU
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2023 05:53:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qObCo-0001Ft-Gu
 for grub-devel@gnu.org; Wed, 26 Jul 2023 05:53:18 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qObCm-0003xn-E7
 for grub-devel@gnu.org; Wed, 26 Jul 2023 05:53:18 -0400
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C3E4C3F71D
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 09:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1690365190;
 bh=VqmdOiDQa+GPkuygcxljckMGBFHvfziCuUl1Nm+u8x4=;
 h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type;
 b=PMutprxlenYyDAURZ3qtm2lerdPTsdTwm3BH4TLBim3/RWlv4zCud7KHYzn+DpDdt
 ihjU/AXL3TtbAu+9AcZrxjSB8PkRrAUXH6mvnN1JH2XfFtM1nUEXthNzSjLmhD2r6u
 jGRXw1Fp+BWEbYw2lKLH1Dq/NXaJ+WpsuxeStlMfhVtms8AWcwYErn68qH3MyKcy3D
 rUwYQyYALofnd+i2ZkmPdLCI6/WECGJiZbG1dyaHGDq0KIBB0/fYrVNMDA+rrP3M1h
 hd6+l2x6hakqnQjlbBZlffmZQHJe8robxuS/Cp6wzBFpNwPKt/D69ARFgTm1bVUpsl
 l9dtpXBAO/6Bg==
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-4fe0800f960so1580225e87.0
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 02:53:10 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690365190; x=1690969990;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=VqmdOiDQa+GPkuygcxljckMGBFHvfziCuUl1Nm+u8x4=;
 b=Mmy0bM4pmHYspbCt/qcsrfI2/r8+H71HQ4AOP/M6FgnqW5JgZGzBGJXiHnx01Z/5BD
 y2DlkihEsvz0hFOJFnUUWbM7ZcqY5v/WtINgUXX/hHhGHne9DHcuQIUCH/MDYBAhNxmd
 Ht0ojUByivwiK1wloN6AYsqa6RqBrILLD9F6W9MJJI/sc/n7uPpR7qAqGcfGtv+SF5s0
 DWow6bSBWuBluLO6MykhmYvt1bU/qKsXevlY3XlfA+As1sZroTzMJk+CwfJaoOzxyCxJ
 jDGqj9HjOMJQ9nPnTblyhcgixG5icoikDhm1SLwnaSGD11T1pfVW9h389ekf9AagAxmx
 4umA==
X-Gm-Message-State: ABy/qLYx5ihGSfdAOwdw20QTV5FxSGbin4aTu/kfRZ5iOOTn45Oc0W79
 vCBJ0tqeZ+zSpb+5eekwdq2seUhqPoOj9u1Jd2FO7eclcRZFayFCoc0f9YgZHqZc585cGYwpdYE
 aEIkszPYuSu5Ji2uXqkd1Qi+MoJ/WsT/YyIJnks2GTIdCyioort0EHII=
X-Received: by 2002:a05:6512:446:b0:4f8:418e:1e49 with SMTP id
 y6-20020a056512044600b004f8418e1e49mr1032547lfk.16.1690365189955; 
 Wed, 26 Jul 2023 02:53:09 -0700 (PDT)
X-Google-Smtp-Source: APBJJlG+dXkQgI89Hr0azw7sbbmFHKibaT9jDmdj4N9EcJxtP1c1gmtMTAw3Z3ztlB6Z+4PFH0/06/tdcVQmcTQ28vA=
X-Received: by 2002:a05:6512:446:b0:4f8:418e:1e49 with SMTP id
 y6-20020a056512044600b004f8418e1e49mr1032534lfk.16.1690365189594; Wed, 26 Jul
 2023 02:53:09 -0700 (PDT)
MIME-Version: 1.0
From: Julian Andres Klode <julian.klode@canonical.com>
Date: Wed, 26 Jul 2023 11:52:58 +0200
Message-ID: <CAFkuMLM1vm22tR9DshJjEnYn9RtM9p8OC2+78jVU8NrgRp0Vmg@mail.gmail.com>
Subject: RFC: Signed grub extension images
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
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
X-List-Received-Date: Wed, 26 Jul 2023 09:53:18 -0000

Hi,

after some thinking about device trees and secure boot today, I
pondered if we should just allow wrapping a filesystem image in a
signed PE binary into a "grubext" section perhaps. Use cases can be:

- signed fonts packages
- signed themes packages
- signed device trees

This probably needs some reworking of the verifiers such that if we
load files from the image in the signed PE, they inherit the
verification.

The caveat is that this works for architectures with secure uefi boot,
but for example, the secure boot on POWER has a different scheme for
signing.

A GPG-based solution which grub already has kind of works for
everyone, but it involves gpg and exists outside the normal boot trust
chain which seems suboptimal to me - tying the data we load directly
to the shim or firmware certificate is a nicer theory.

