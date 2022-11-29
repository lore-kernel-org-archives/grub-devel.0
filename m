Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p01RY-0007KE-T9
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2022 09:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p01RQ-0007J9-N7
 for grub-devel@gnu.org; Tue, 29 Nov 2022 09:18:37 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p01RP-0005R3-0P
 for grub-devel@gnu.org; Tue, 29 Nov 2022 09:18:32 -0500
Received: by mail-pl1-x629.google.com with SMTP id y4so13539306plb.2
 for <grub-devel@gnu.org>; Tue, 29 Nov 2022 06:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=cTIRchyqnHK+N+BubAocvIAWBGAKMPasnuz+ETkYfmo=;
 b=I65IS+YWwGlILQGQDORniMHksP/+5+M/YuXY6+33akSl95J6v5QsYhLUmUHsZqz2DA
 ZLSEiShf/2IPc9uPgN26MhMItCpXHMS2VYIK2g2shov9UkrQvFnK6mfBIqYxdSgvCm3C
 zVV0cxetdZRhuXrYIhjYo2wxSCixl4TpsKmylHVQ3VbFBQC6byigNpo54kIo6DeMB/vA
 OHQWZLGxaV5ZRuXK5Q7Tm0bTwah40qOC3xUsc8g5B2cQi+nrbiK+3vlVHATOTbovIicQ
 hLZQpY2iMlL30couxTNbb81hOU5ieL/XIGDACFO1Ug4lMDXpwwQAqEX29rqrcIrB8xRG
 6nXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=cTIRchyqnHK+N+BubAocvIAWBGAKMPasnuz+ETkYfmo=;
 b=RcahI0XDEQZwrGzql10lsp5iWUt3Bgu1cYw648kH5DM9f0lWI4VqYMldO5zzj0QgdX
 QVCINeiq06zMt/IbSTNVJy9eIchWDx7TPPXV+Y0pilhdXacgS+GduT4ZTY8rGT4t0VyB
 Tv2Wbc6THH1H4nWPBP+pEIfJO9OP9uz/SjzfULKf9Y2vpPszn92y2WgqP4+j9S+54a7X
 KyHXVRi2YJRMyGCu4UxlWXbdfTHcIXHrBof2p1t0jXWNjuGoNQ+9op/NAiNl40YNmoVT
 RsSg4gHgUPbXb/1JFCYEvnnhfV906lcjlmEnwcpkfAQ6A2RdVkESzPtEAysx3h62rycb
 D/Gw==
X-Gm-Message-State: ANoB5pn1dQCunDaGZQguVdf4rN0nLJCLbL5n6ceS9G7piIxNizV8Ap7W
 KzB6Rr1hj1EdNiMyCvJ9tPq7YNLGaz0=
X-Google-Smtp-Source: AA0mqf5TX36F4lhe4Lt7sxUyeWP7MZAr/sJ1kdqo/J+V+75sraGvTi2aQrI+ln3bdsru/F/LpcV45A==
X-Received: by 2002:a17:902:e983:b0:189:651c:efb4 with SMTP id
 f3-20020a170902e98300b00189651cefb4mr22699935plb.89.1669731508449; 
 Tue, 29 Nov 2022 06:18:28 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 x11-20020aa7940b000000b0056da63c8515sm1600239pfo.91.2022.11.29.06.18.27
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Nov 2022 06:18:28 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/2] mm: Better handling of adding new regions
Date: Tue, 29 Nov 2022 22:17:32 +0800
Message-Id: <20221129141734.123708-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x629.google.com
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
X-List-Received-Date: Tue, 29 Nov 2022 14:18:38 -0000

This patchset is splitted from the patch at
https://lists.gnu.org/archive/html/grub-devel/2022-10/msg00077.html

Sending as new patchset since some part of previous patchset have been
merged.

Changes:
Renamed `guarantee` to `bound`.
New region size is now adjuested before comparing to GRUB_MM_HEAP_GROW.
(i.e. GRUB_MM_HEAP_GROW now doesn't take management cost into account)

Best Regards,
Zhang Boyang



