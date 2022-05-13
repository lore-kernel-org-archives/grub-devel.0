Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npeTK-0006tO-Bv
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 19:13:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56098)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTI-0006o0-Bw
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:20 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29]:45703)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTG-0007QF-O2
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:20 -0400
Received: by mail-vk1-xa29.google.com with SMTP id bc42so4895617vkb.12
 for <grub-devel@gnu.org>; Fri, 13 May 2022 16:13:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=tgfkcISkZRPpbNXDYlKSBGRygfowuWUf356v4CiftQM=;
 b=QIW19/p8LN4Y5iJoSLpZd384G7uzRfIexb8d4qie8mXYBcGaMvuzTox/ZAFwwLBs6n
 /BOsCsG6/4Vz+RKPppIPnlWYgcPqn0eFtXlu3J/Aluz9VGdCg87jqCx0cqnYMom6uKpl
 j9CA20GuS69lSCDvcILVi9IDJWhWwNJFFXXEdykJ1Eya8v2kUjR8OEF5NTbxY0x0eiyn
 oO6SmdvmO3By0H6isDREOwuOo1kI4ZXkDIsbguTRhO2n9H61cD2HJSvm01Kg3dOYIn55
 PyOLfQVYc/v7xUuZ8N5dPBR1NTz2hqxjWGHnjZX0ovu4HzbY5fbn7tHgQ/pbzoCtJVNJ
 zaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=tgfkcISkZRPpbNXDYlKSBGRygfowuWUf356v4CiftQM=;
 b=wBcAKPkz1MWcPka1ZyqVU0AbQ36Eqmlgyx/X5+eBUakBNxtpQXOcH9UVe9ecOgby28
 l1hzTH4jqnNrhM/fjInSNEqOWs48de5yc0BNOd0zZCSTJWg5IQMi6KWCuCr0YLMstBkp
 m3dRxP3DbvJPN/XKiFpB58QtBkOY5RPOiw1JTiaweHFCnV8JIk5wdXp4zaV2JyRPJ6a2
 6e2C7mW5htGu+q11Q+kiG+yptDKXTiobjagOWSFUVbwM3m279rzS9I4ANY83NEFMxf7h
 Tq0v1tZKbkKazQc+idiavQWXaowegWZfNfXwhn5WNdigMT1T1o0W484JGYapbdWmAsb/
 euBQ==
X-Gm-Message-State: AOAM532wo1MmRzixNmZpOs2usOY4egK+o56iOvHgURydtitODvjYhZFC
 rUXeoJTC/sMx5pfH6xLXLk67yKrKIdLXkFAX
X-Google-Smtp-Source: ABdhPJwDErV+X4GqR22fibSq5rWcTCddyB0hViAp0Lu+hcUsETX1q+CuBzo7S1pZVwMdh/D4/oF16Q==
X-Received: by 2002:a05:6122:d0e:b0:345:d1f6:fb3 with SMTP id
 az14-20020a0561220d0e00b00345d1f60fb3mr3336709vkb.37.1652483597535; 
 Fri, 13 May 2022 16:13:17 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 129-20020a1f1387000000b0034e6f1fd067sm423865vkt.49.2022.05.13.16.13.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 16:13:16 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>, Robbie Harwood <rharwood@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 05/15] gdb: Get correct mod variable value
Date: Fri, 13 May 2022 18:12:38 -0500
Message-Id: <901cce11e8a7b26c12c28949b79f0ae85ddefb08.1652482822.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652482822.git.development@efficientek.com>
References: <cover.1652482822.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa29.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 May 2022 23:13:20 -0000

For some reason, GDB is breaking on grub_dl_add() before the function
has setup its stack frame, but GDB thinks it has. So the value of mod
is bogus. To get the correct value, create a one-time break on
grub_dl_get(), which is the first line of grub_dl_add(). When this break
point hits, grub_dl_add() will have finished setting up it stack frame.
But at this point we will be in grub_dl_get()'s stack frame. So go one
frame up, which will be grub_dl_add(), to get mod's value.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 61dc4644f..78219ea36 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -74,7 +74,17 @@ define runtime_load_module
 	break grub_dl_add
 	commands
 		silent
-		load_module mod
+		# GDB has stopped before the call frame is setup, so mod does
+		# not have the correct value. Create a one-time break on the
+		# next function call and then go one frame up, back to the
+		# grub_dl_add frame, to get the correct value for mod.
+		tbreak grub_dl_get
+		commands
+			silent
+			fr 1
+			load_module mod
+			cont
+		end
 		cont
 	end
 end
-- 
2.34.1


