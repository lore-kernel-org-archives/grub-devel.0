Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nJxWe-0002PY-Dx
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2022 08:05:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53236)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nJxWa-0002LR-3N
 for grub-devel@gnu.org; Tue, 15 Feb 2022 08:05:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:51462)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nJxWW-0002Lh-3n
 for grub-devel@gnu.org; Tue, 15 Feb 2022 08:05:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1644930338;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0YuKpFrtftt6rCmiya0prRj5AhWpJ9mrz/WUXTvASfI=;
 b=a+YzJZ0b+bUIy3WchINyHXhgMT/yHx7e+lu5C/HX0tj2n/zCM8TzraZbthhT57s4MqoRuc
 GlA1m5JdlhmsfHxIANkXXcusXyYTsHEgpCdQXd6znUsKZfpXYt5Sbm8K6Rslon+7ynOOJr
 LhR24gSbCIriZqFf3VtXVkWmloh1iLw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-70-m2LPFrOjNJ6Obnl6QURapw-1; Tue, 15 Feb 2022 08:05:37 -0500
X-MC-Unique: m2LPFrOjNJ6Obnl6QURapw-1
Received: by mail-wr1-f71.google.com with SMTP id
 w26-20020adf8bda000000b001e33dbc525cso8286293wra.18
 for <grub-devel@gnu.org>; Tue, 15 Feb 2022 05:05:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=0YuKpFrtftt6rCmiya0prRj5AhWpJ9mrz/WUXTvASfI=;
 b=2MyONbH+DGCO6yJi4/5fNsKqqs4TdudC73/z0wNOGE6Z3tVx9S3gQ4XYVS/p6zLtR0
 nlBEOWoFc/uJ0RxDd2DJZaeeAOrsg+BoLHzpQo+X+QlSqMBG1uX0YZe3yuA/BQ6ijtcI
 flCEe97sSFJZ3vUStQDhKxS4vHFNHuz70+E2CPDirejGcewdr0jgVhAxfL/4cPTW58oe
 3iWswuxhkuPo/EM9bWK+vBbZjO/r/ToIRhtbCmydYPBpfq6DmGEaYjhlGGeW5GCu3maP
 6P9L0vlRYKhXD8JaCCG/OSN6IMbcYuLiWCpsi2NLRNXLMi0FuoforTftSGC4s8Clp7dQ
 Qcng==
X-Gm-Message-State: AOAM533VSLpP4uwCpOO4nPAo4La0JSTHR7/B4U2LFx0JZ7A8/O/C2rvi
 JSI5UiESTfT2fN8yQoaTQYE3Yy+jit1Nfy5QrfEtxyQZ/g6L+FahbHPl+1dMYrM85dOxGFRqoPi
 H0uvNhuagQYnTIoYDLNdNh7yHWGHjnmh9Lkzjj/8QcbxejOa+uR8Kr+xZ+EPvgpM=
X-Received: by 2002:a7b:c3d9:: with SMTP id t25mr3065602wmj.63.1644930333846; 
 Tue, 15 Feb 2022 05:05:33 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzWfz81/KITANflKsiaQ/QlerYzR7Uh0IxRgkvGJub89ZRT+99fpzVNmNgNsqljRx7lPl7Jlw==
X-Received: by 2002:a7b:c3d9:: with SMTP id t25mr3065475wmj.63.1644930331842; 
 Tue, 15 Feb 2022 05:05:31 -0800 (PST)
Received: from t590.redhat.com (lfbn-gre-1-180-51.w90-112.abo.wanadoo.fr.
 [90.112.144.51])
 by smtp.gmail.com with ESMTPSA id x11sm14919094wmi.37.2022.02.15.05.05.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Feb 2022 05:05:30 -0800 (PST)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
Subject: [PATCH v3 1/2] lsefi: fixed memory leaks
Date: Tue, 15 Feb 2022 14:05:21 +0100
Message-Id: <20220215130522.88835-2-rmetrich@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20220215130522.88835-1-rmetrich@redhat.com>
References: <20220215130522.88835-1-rmetrich@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.083,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 15 Feb 2022 13:05:44 -0000

Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
---
 grub-core/commands/efi/lsefi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/commands/efi/lsefi.c b/grub-core/commands/efi/lsefi.c
index d1ce99af4..b1f2d4695 100644
--- a/grub-core/commands/efi/lsefi.c
+++ b/grub-core/commands/efi/lsefi.c
@@ -136,8 +136,12 @@ grub_cmd_lsefi (grub_command_t cmd __attribute__ ((unused)),
 			 (unsigned) protocols[j]->data4[7]);
 	}
 
+      if (protocols)
+	grub_efi_free_pool (protocols);
     }
 
+  grub_free (handles);
+
   return 0;
 }
 
-- 
2.34.1


