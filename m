Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRkwy-0007i4-V5
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33642)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRkwx-0007hD-92
 for grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:39 -0400
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b]:45602)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRkwv-0001Lu-Fz
 for grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:38 -0400
Received: by mail-ot1-x32b.google.com with SMTP id
 91-20020a9d08640000b0290237d9c40382so524003oty.12
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 17:12:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=iSs7QXgqIrtrZuq/+97kbreMZykrOLxlnUcV7/V+BBI=;
 b=PT0I07UVABiXuJzucXt0/bp4VAwnepyz/h/8TVl0Zm8h37u/ZO/rHfzNNp+PaRW25X
 +FndzXtbC9Ut7asUiE0ziCe/6iQes+ZJ1orXIytbjIs4vutlV5i/YZNTyBaHVE75F+32
 qLqSXbzAQ7gGTi2k3G1aqzVAuL1wAYGIiERJ03v17duOcLfwXkBG/4PCZ5tNeTinTI2n
 uJn4F5Tna+NlWeCcbWBuPrVru/iw7DJ1Xn66okiUrNo8n8crV9jY+pqGRGzz6r8tcgrz
 qSZISoA+UfSdJYoc5OlyIUft35xb9pYCcDNictka2M0BFv1vHcLHMpK6rAtCj+kxlnX8
 TVZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=iSs7QXgqIrtrZuq/+97kbreMZykrOLxlnUcV7/V+BBI=;
 b=lGQfJdltiN3XNqHHS4iy0BqqK6h+OLMg4R3ysFHM1LcdoaBbXVlHWOCyWc5NKW28GN
 NllHT8Ea34kPz/mPlRkapH74e+dfvKQQ1SK2liihtRnyg9xIgavTgFuF764ItT8CGGeQ
 bYw7/5u+HdG/2oIxI3VwhuzSCxTVcBi9JNvvos0aHM6m5Qvb0OYilopF5s47w0GHmTsC
 Pu6aGWr1mXCxN7kcTXCc+US7PUiavdgryK0CcoUQINyMbsz/jd8QX8NHY3qkkqptroQP
 PWD8z0B5ZG+bkAJsvAfirQL+BQH6z8Y0rOthFkvNlyPuvX1qiyJAAcIagL9kmKlCQL+R
 ExHw==
X-Gm-Message-State: AOAM531MhnXB0OGyGsfzryL3+dvSNwiwnH9nADpvbjZ7/K0vUytHNJn/
 32hRuQv7DYDzE7N2zTDRBqNXiR4G4Jm/TA==
X-Google-Smtp-Source: ABdhPJzvkHTJvvDgQ3BK3GVf+l6EXav4zn8nlI0c3u7FK19KFi3WqGu2R3akW+H6TOhHw7QLbRw27Q==
X-Received: by 2002:a05:6830:3115:: with SMTP id
 b21mr4623418ots.318.1617235954590; 
 Wed, 31 Mar 2021 17:12:34 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:1cb0:2038:b70a:65b5])
 by smtp.gmail.com with ESMTPSA id h18sm746900oov.43.2021.03.31.17.12.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 31 Mar 2021 17:12:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] docs: Add note to cryptomount that UUIDs should be
 specified without dashes
Date: Wed, 31 Mar 2021 19:11:52 -0500
Message-Id: <77dc90b9c0ffa25660f041c2d6664b58f1844e1c.1617235760.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1617235760.git.development@efficientek.com>
References: <cover.1617235760.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::32b;
 envelope-from=development@efficientek.com; helo=mail-ot1-x32b.google.com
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
X-List-Received-Date: Thu, 01 Apr 2021 00:12:39 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/docs/grub.texi b/docs/grub.texi
index eeb3118eb..93ae12a88 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4307,6 +4307,9 @@ GRUB suports devices encrypted using LUKS, LUKS2 and geli. Note that necessary
 modules (@var{luks}, @var{luks2} and @var{geli}) have to be loaded manually
 before this command can be used. For LUKS2 only the PBKDF2 key derivation
 function is supported, as Argon2 is not yet supported.
+
+Also, note that, unlike filesystem UUIDs, UUIDs for encrypted devices must be
+specified without dash separators.
 @end deffn
 
 @node cutmem
-- 
2.27.0


