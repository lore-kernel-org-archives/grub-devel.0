Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n7qz1-0000Qi-8N
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2022 22:41:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37138)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7qyt-0000PF-Fz
 for grub-devel@gnu.org; Wed, 12 Jan 2022 22:40:56 -0500
Received: from [2607:f8b0:4864:20::82a] (port=43591
 helo=mail-qt1-x82a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n7qyr-0007R8-Pw
 for grub-devel@gnu.org; Wed, 12 Jan 2022 22:40:55 -0500
Received: by mail-qt1-x82a.google.com with SMTP id q14so5553371qtx.10
 for <grub-devel@gnu.org>; Wed, 12 Jan 2022 19:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GYhPe/7v9KOlCbCaYZfFhaGBaGtxzWfs1kS7KXS/nhA=;
 b=hZ2z+Cj25jX1SXzSFnjeaZFNWYiM+OfBowf/BLvmu11sNcEqjLPqVSfAA5odssETnK
 8zmR1gYjua8r9b4ikoyMOX4JWAObEKp00/CAfsT3/ER9RCK/0KNUFpnlwkDYIF2hG18f
 ZltaJEmLymdqR8B2fyovHVmU5l8RG4k979dUxoRz0HChqFrW40mRiHcpEii6V52vPIFT
 VL4SQfkXDNHOh4c6uSAf98eUeurcEoBd1JJBYqKTWAMTDcIvcBw5021P4Tr5k/WsZajm
 jucwy0Vjb7OeFwEyIH/UNUxLD8tPO7TwC2inWOahv6Bexu6tJRO/yvUHVMymeG1koJKj
 VKbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GYhPe/7v9KOlCbCaYZfFhaGBaGtxzWfs1kS7KXS/nhA=;
 b=a5oKfccrFhFSb/o0NrM/NLRnZRIHmN93HxTdjW55yIkDaD8lJzz5tlfWFbDsiOt58a
 CPwk/sOlUqjBiuGrwQSgIMPN3szsEbkGh9vEx530I0QREczoLqrhG/jHNRfemI89hzbv
 5OGjlI3DPT8hxaalgKYReoK1RxvVj6XOylcf5npXKtuu3bJiSi7wBPOxVe3rI+CmWwyc
 9yQyht5CX1AiSYCKIUk3moJPnC1KbkjOMMCmBanQj9rcGCkC+pUWfd9L9H1RgHEi/o1E
 wzHMZMompDpIea2I3khjSS4Aaa0Z8d/21VdSPOZxqXvH+Ixo9sxDgaWpSayIM5YfpWVr
 sjQw==
X-Gm-Message-State: AOAM530RpexCD5wh16Akq9xZsmXAw1QUSjoFsCgO1QfTXwAbbemqD96h
 vJ1RYserZrgr4y78RG/CVIpyqQ==
X-Google-Smtp-Source: ABdhPJz2wNgq3aXETs0VuPTG2wVbflIccx5Muev2dNKUc7u5VE6nNJh2/Cxdti07wLR3Aq3f+bjhew==
X-Received: by 2002:a05:622a:1455:: with SMTP id
 v21mr2265334qtx.358.1642045252931; 
 Wed, 12 Jan 2022 19:40:52 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id y15sm1159452qko.74.2022.01.12.19.40.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jan 2022 19:40:52 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] Makefile: Only look for @MARKER@ at the start of a line
 when generating libgrub_a_init.lst
Date: Wed, 12 Jan 2022 21:40:21 -0600
Message-Id: <fc39e5fb09d53ed2a4b94a3c3c1de95d778caf1c.1642044782.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1642044782.git.development@efficientek.com>
References: <cover.1642044782.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 13 Jan 2022 03:40:58 -0000

Under certain conditions libgrub.pp gets generated with a such that it
contains a bunch of CPP defines, at least one of which contains "@MARKER@".
This line should not be used when generating libgrub_a_init.lst, otherwise
we get compiler errors like:

  libgrub_a_init.c:22:18: error: stray ‘#’ in program
     22 | extern void grub_#define_init (void);
        |                  ^
  libgrub_a_init.c:22:19: error: expected ‘=’, ‘,’, ‘;’, ‘asm’ or ‘__attribute__’ before ‘define_init’
     22 | extern void grub_#define_init (void);
        |                   ^~~~~~~~~~~
  libgrub_a_init.c:23:18: error: stray ‘#’ in program
     23 | extern void grub_#define_fini (void);
        |                  ^
  libgrub_a_init.c:23:19: error: expected ‘=’, ‘,’, ‘;’, ‘asm’ or ‘__attribute__’ before ‘define_fini’
     23 | extern void grub_#define_fini (void);
        |                   ^~~~~~~~~~~
  ...

When generating libgrub_a_init.lst only lines starting with "@MARKER@" are
desired.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 Makefile.am | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Makefile.am b/Makefile.am
index 10faf670b..81a196cdc 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -52,7 +52,7 @@ libgrub.pp: config-util.h grub_script.tab.h grub_script.yy.h $(libgrubmods_a_SOU
 CLEANFILES += libgrub.pp
 
 libgrub_a_init.lst: libgrub.pp
-	cat $< | grep '@MARKER@' | sed 's/@MARKER@\(.*\)@/\1/g' | sort -u > $@ || (rm -f $@; exit 1)
+	cat $< | grep '^@MARKER@' | sed 's/@MARKER@\(.*\)@/\1/g' | sort -u > $@ || (rm -f $@; exit 1)
 CLEANFILES += libgrub_a_init.lst
 
 libgrub_a_init.c: libgrub_a_init.lst $(top_srcdir)/geninit.sh
@@ -66,7 +66,7 @@ grub_fstest.pp: $(grub_fstest_SOURCES)
 CLEANFILES += grub_fstest.pp
 
 grub_fstest_init.lst: libgrub.pp grub_fstest.pp
-	cat $^ | grep '@MARKER@' | sed 's/@MARKER@\(.*\)@/\1/g' | sort -u > $@ || (rm -f $@; exit 1)
+	cat $^ | grep '^@MARKER@' | sed 's/@MARKER@\(.*\)@/\1/g' | sort -u > $@ || (rm -f $@; exit 1)
 CLEANFILES += grub_fstest_init.lst
 
 grub_fstest_init.c: grub_fstest_init.lst $(top_srcdir)/geninit.sh
-- 
2.27.0


