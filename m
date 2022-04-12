Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1neJqy-0006pu-Lw
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33996)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1neJqu-0006kY-Ez
 for grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:53 -0400
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a]:42606)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1neJqs-00030a-Ry
 for grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:52 -0400
Received: by mail-qk1-x72a.google.com with SMTP id j6so14219132qkp.9
 for <grub-devel@gnu.org>; Tue, 12 Apr 2022 09:58:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=aNWKvLLm/2Hq1RcxC33M3JXS8n1YA0plF5W2QtYi0Yg=;
 b=OpeU1VM08OmZujoCUVlJ2HXH9Z5Fb+AySIxhjWDeKvrEseY0OVdTODGZUOSWGJjs2F
 bre9Hm/bYfYNhjsSX+f4NOj2S0ThRpJDdv5Tc8rqD0/NVc9vqUHpvmIsJcRHyrqw51pT
 AkP74I1VPA8Qc1VppF/heyCpK4aY8BQ2srJ3Vm8T0PydS6kVgSJvOSV8gBqJLBJjKmvt
 wKqlJ0wtcJ/74SPAHxAjsyXwK06bO/+zEQxtuq9BhL4v4PF+CppYw6B97AwAdF1w0r/l
 JNRck/eInmq5xaUZskSFVMUFVd1e92/z3mxzs1EGwxaWbYLFl42ybvbATOA46UdAft4f
 t8QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=aNWKvLLm/2Hq1RcxC33M3JXS8n1YA0plF5W2QtYi0Yg=;
 b=b0QyiWPoQ0o8a5A1hw9zydj2jdwd98F3aFcFuqvEumsg3I/Jbom6pwSzUzVDm1/eMI
 nljloiEtZykLBllSGIZkEazDgb4lP+P6KA5AcDBcuk3omW1wl/5KZmMM3V79QgGWhyHN
 m34q3rDg/u/8T8Uywz0L4WkSuw9cF8V0yEnBmYHlH4iQr6DEIV5ohvSHA9SWL2EXUA/C
 MyeGD6Gg6HRdqFX6f2P2Bqkmp1iY7aExrGaLKE9/R7vn91QFusysaqrDbWK4LFq8ptrW
 +fSrHXgIKWNZkB/Is7djpRqw0TCki9wBGq5vnheaJx8IB86LZ40yIitJFX2sqjfVtL1R
 KmgQ==
X-Gm-Message-State: AOAM533w465jQ7GkK737EtGi2p1IEMVuhtOogi/o8Dfc0htnd5niD+8y
 rGgvy+8Lp3qLbZY61dMDD+thP/u6t/ugXw==
X-Google-Smtp-Source: ABdhPJwYfHlXNqnsPL0RessjbWRElH9icWElIZU0IC/CgO3hduaePgXaMcxwh4RaEuzORxz5cV7z3g==
X-Received: by 2002:ae9:e202:0:b0:69b:f9c9:3017 with SMTP id
 c2-20020ae9e202000000b0069bf9c93017mr3674083qkc.251.1649782729739; 
 Tue, 12 Apr 2022 09:58:49 -0700 (PDT)
Received: from localhost.localdomain (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id
 8-20020ac85948000000b002e1cd3fa142sm29279666qtz.92.2022.04.12.09.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Apr 2022 09:58:49 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/3] docs: Clarify meaning of 'list' and 'cond' for 'if' and
 'while' commands respectively
Date: Tue, 12 Apr 2022 16:56:19 +0000
Message-Id: <13f2e6b821d15583a7d66d5c3b6749a84b30f573.1649782409.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1649782409.git.development@efficientek.com>
References: <cover.1649782409.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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
X-List-Received-Date: Tue, 12 Apr 2022 16:58:53 -0000

It is not clear from the documentation what a 'list' is in the context of
the 'if' command. Note that its a list of simple commands separated by a
';' and that only the exist status of the last command matters. The same is
true for the 'cond' parameter to the 'while' command.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index a5070cdd24..e4124dea88 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1781,18 +1781,20 @@ of the last command that executes.  If the expansion of the items following
 status is 0.
 
 @item if @var{list}; then @var{list}; [elif @var{list}; then @var{list};] @dots{} [else @var{list};] fi
-The @code{if} @var{list} is executed.  If its exit status is zero, the
-@code{then} @var{list} is executed.  Otherwise, each @code{elif} @var{list}
-is executed in turn, and if its exit status is zero, the corresponding
-@code{then} @var{list} is executed and the command completes.  Otherwise,
-the @code{else} @var{list} is executed, if present.  The exit status is the
-exit status of the last command executed, or zero if no condition tested
-true.
+The @code{if} @var{list} is executed, where @var{list} is a series of
+@dfn{simple command}s separated by a ';'.  If its exit status of the last
+command is zero, the @code{then} @var{list} is executed.  Otherwise, each
+@code{elif} @var{list} is executed in turn, and if its last command's exit
+status is zero, the corresponding @code{then} @var{list} is executed and the
+command completes. Otherwise, the @code{else} @var{list} is executed, if
+present.  The exit status is the exit status of the last command executed, or
+zero if no condition tested true.
 
 @item while @var{cond}; do @var{list}; done
 @itemx until @var{cond}; do @var{list}; done
 The @code{while} command continuously executes the @code{do} @var{list} as
-long as the last command in @var{cond} returns an exit status of zero.  The
+long as the last command in @var{cond} returns an exit status of zero, where
+@var{cond} is a list of @dfn{simple command}s separated by a ';'.  The
 @code{until} command is identical to the @code{while} command, except that
 the test is negated; the @code{do} @var{list} is executed as long as the
 last command in @var{cond} returns a non-zero exit status.  The exit status
-- 
2.25.1


