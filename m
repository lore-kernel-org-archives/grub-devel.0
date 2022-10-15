Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ojhwr-0008Nm-Qg
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2022 10:15:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1ojhwp-0008JP-GP
 for grub-devel@gnu.org; Sat, 15 Oct 2022 10:15:31 -0400
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a]:36569)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1ojhwo-0002qs-0p
 for grub-devel@gnu.org; Sat, 15 Oct 2022 10:15:31 -0400
Received: by mail-pg1-x52a.google.com with SMTP id s196so5420617pgs.3
 for <grub-devel@gnu.org>; Sat, 15 Oct 2022 07:15:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=CQZBB2qW5GDmkdg62Pjrgk+9evQIbe5Kk2pmO8vasys=;
 b=eZCoDDuDFg0ZHUV1WS/Blbx8e4i0cYcbZJjEhEWNFb2x9eizLA8TCdkWeKhowr9GhS
 47jlZ1cZWJ3AGhnA8Z/sG5iseXhF4icANx8tzubMyfgpFN0uQellJVFdOGygxiDGhJWd
 2wObWxQcruDLvxHmN2CpLgTv5IamlsWxqE50o5AzTxux3L1t6A+0iKzVJeO7Zh532qcG
 CITs/f/U4AVRnrFD/W3BD3mPDrujEWW/vKZ9xS5iEojYiW06htvWZS8BQI0INvQqLlLQ
 BicO2TmfInWw7uz60/Igd8iH4N7VY5NPzBni9uN0y2buLAj1aR3V2lXTjYpXrJDtdSsC
 dPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=CQZBB2qW5GDmkdg62Pjrgk+9evQIbe5Kk2pmO8vasys=;
 b=Mse5JcgQLvfRcNwzdTJL6TEkHJOF/LHlM4L3Qdx0YNJtsbii77g4gvoMLl30v9RyJH
 XQYeAzJDUxPxCL0xEMLotUFmescViF3gRE1bwPGy+dDTfvy9YNpqGdVffY/1Km0qwc28
 e5Whq6dtVcjcV6Hchc3P2rJsPCeweNe0id1b0V6yai+eZ7QOhIZWbHhDYL2AtOaCfuec
 k1QfIkJjKOhhtE+2VmJZNF1GPQregnnjqh0kMRBzBgSgTSw/4uhHicCgJuWJYcvR0ayp
 nnFefvNge4pBCG8e+bIifkVM11m2AdQ+bmlznL6t7tXnzdrNUfKMKZX87vr01FGjZHZm
 FW+w==
X-Gm-Message-State: ACrzQf1S7aLkk3/Rw2yQ6M4W9vGnsGDbXzs/vRyzSGmt/LofnASmVlir
 W2NL1VxT+veXtTUnWLG2Y1mk4lG5jodHHA==
X-Google-Smtp-Source: AMsMyM4VO/N/DFp+TJ3/al/jA2Vrc9M6c9jzKh3M80dVgD0MtJbxTvw5EAA+aVDNaD1iFTQk+4GmHg==
X-Received: by 2002:a63:5762:0:b0:43c:c1b5:3e75 with SMTP id
 h34-20020a635762000000b0043cc1b53e75mr2727675pgm.380.1665843328441; 
 Sat, 15 Oct 2022 07:15:28 -0700 (PDT)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 i15-20020a62870f000000b00562adeac326sm3580890pfe.102.2022.10.15.07.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 15 Oct 2022 07:15:28 -0700 (PDT)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, ps@pks.im, jim945@mail.ru, glin@suse.com,
 dja@axtens.net, droidbittin@gmail.com, heinrich.schuchardt@canonical.com,
 langner.marcel@myiq.de, marcan@marcan.st
Subject: [PATCH v4 0/2] mm: Better handling of adding new regions
Date: Sat, 15 Oct 2022 22:15:10 +0800
Message-Id: <20221015141512.72193-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pg1-x52a.google.com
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
X-List-Received-Date: Sat, 15 Oct 2022 14:15:31 -0000

Hi,

Changes in V3 -> V4:

* [PATCH v4 1/2] mm: Try invalidate disk caches last when out of memory
  Added "Reviewed-by" tags.

* [PATCH v4 2/2] mm: Better handling of adding new regions
  Made this patch standalone.
  Moved (and renamed back) new constants to "mm_private.h" from "mm.h".
  Documented more details in comments.

* The allocation type patch will be posted later.

Best Regards,
Zhang Boyang

----

Changes in V2 -> V3:

1. Splited into two patches. One deal with the disk cache problem. The
other is focused on improvement.
2. Add types to regions. So small and large allocations are effectively
seperated into different heaps. This facility can also seperate module
segments and plain data chunks.
3. Region management costs are now denoted by GRUB_MM_MAX_COST,
seperated from GRUB_MM_GROW_SMALL ( =GRUB_MM_HEAP_GROW in previous
patch).

Some notes for the size of heap growth:

In order to guarantee the success of allocation when heap exhausted, the
new region size should be at least (size + align + GRUB_MM_MAX_COST).
For small chunks, it's adjusted to (GRUB_MM_GROW_SMALL +
GRUB_MM_MAX_COST) to improve performance.





