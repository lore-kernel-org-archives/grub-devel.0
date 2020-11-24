Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1khfY9-0003oK-5z
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2020 16:08:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46498)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1khfY4-0003ms-JU
 for grub-devel@gnu.org; Tue, 24 Nov 2020 16:08:30 -0500
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c]:37794)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1khfXy-0002Zp-Lk
 for grub-devel@gnu.org; Tue, 24 Nov 2020 16:08:28 -0500
Received: by mail-lj1-x22c.google.com with SMTP id z1so5310890ljn.4
 for <grub-devel@gnu.org>; Tue, 24 Nov 2020 13:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:subject:message-id:reply-to:mime-version
 :content-transfer-encoding;
 bh=5G8A7bW9+3EJYusEo0cU6lZawJc0vETQQiNd8TNeYfM=;
 b=FFCs3fgtOEBxC4tLpItj6OHCM0voMRrK7ABbtfXmYmtvxqiy7mP5mE0SI+1t5ZDVph
 zIahUYKy3lkL0ADb3LFL+m8T+0d2uToXzwUdzNJUwtrfiT98Sf4lKGERNdqh2omOcn1S
 RKi+kDZnItt54CwgHLYc0vA+mG+TY9wkZlkaJa/6z2D7lpUjM2lbqqlOW956J3XLRgCA
 lN19fbOqyQOgtVHDHgXw4d+jKxkTTmWkNk1zYArfWgj7dx0yb3sFAV2gu9Qzjkx3Ph/4
 mJJqBMHw0icu4033luzsPkV3BzzE1F9sQVyOqUqUL9apKVpfaGplp0nWEImyLpBg/c3R
 sgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:reply-to
 :mime-version:content-transfer-encoding;
 bh=5G8A7bW9+3EJYusEo0cU6lZawJc0vETQQiNd8TNeYfM=;
 b=AL+8PnoH6ykXGY9QooS5fXSS6Yw1bzVxjc/n2ncWVSoBCq+bpGnDXEhAvOeXpjkejZ
 Xg9wREf6ipZUALugZ5G3HjrLDTeXFBzdJsrsu8dMAh71PkPQ/BQwt0SZprW7L9KRAdiF
 vNMfo53kluZyllp6Zs72z9wAADqZnYdQ/sViiI9FrxcN/xkpdNPqSW7SG3XfAAwr7rUJ
 fiXq3+8i2Jin5BL/4137TleqtPfl5z1GpdsO1nvHkOAjzqEnPmmv6LDwzCmUCOeaPWDK
 qpahl5AfpS5omRO5uSE/2pRcG2Pcbgtanp76q788CPMJGPBYig4i37bph222f3U3Hk4s
 7huw==
X-Gm-Message-State: AOAM5304is8Onnev7CD0rTi17EUr/ibn6qW15WfqWVsezvWDH68Ahb95
 1Bb1I3ZYO8O0KR4q00toQkeWzRqSCNThQw==
X-Google-Smtp-Source: ABdhPJw6IvcCqV155wwS7GJDayPm7yUXFZNJQ2tuYvm+KTIY0GdzN2c2Fq5TFoUcB7c/U7PxvXnvBQ==
X-Received: by 2002:a2e:3a04:: with SMTP id h4mr63647lja.435.1606252099092;
 Tue, 24 Nov 2020 13:08:19 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id w18sm15509lfc.5.2020.11.24.13.08.17
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Nov 2020 13:08:18 -0800 (PST)
Date: Tue, 24 Nov 2020 15:08:06 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Policy on which strings should be translated?
Message-ID: <20201124150806.20c995da@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=development@efficientek.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 24 Nov 2020 21:08:30 -0000

Hi,

Is there a policy or unwritten rules about which strings should be
translated? (That is wrapped with the N_() macro)  I've done a basic
search, but haven't found anything.

Looking in cryptodisk.c, it looks like grub_error() strings are not
wrapped, unless they fall in a GRUB_UTIL ifdef.  But in diskfilter.c,
they are both wrapped and not outside of such an ifdef block.  Also, it
looks like grub_dprintf strings are never wrapped.

If the current state is that there is no consistency, what *should* the
policy be?  Should every grub_error() and grub_dprintf() string be
wrapped?  It seems right that every string shown to the user during
normal operation should be wrapped.

Glenn

