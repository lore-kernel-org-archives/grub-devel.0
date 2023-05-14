Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1py17T-0004Rv-3N
	for mharc-grub-devel@gnu.org; Sat, 13 May 2023 22:05:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1py17R-0004O2-3q
 for grub-devel@gnu.org; Sat, 13 May 2023 22:05:53 -0400
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1py17O-0004Lo-RM
 for grub-devel@gnu.org; Sat, 13 May 2023 22:05:52 -0400
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-3f4c8d78a18so49374721cf.2
 for <grub-devel@gnu.org>; Sat, 13 May 2023 19:05:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1684029949;
 x=1686621949; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=UgCSIlgyEMMgAB6v8zySAaMnnUf3CG4Hf9DMcWBj2a0=;
 b=TGVs28x7uO5DDErAAZ+wCbFlY8o/Cze5n5TTrwjXzug4eas4qULh+X0pqRIT8Uq78B
 78gaJEEZWRzHw74aZlxnZTk/yI7yEsMPidMZAZzaLzQ6jORbMqqmY50YSHKL2ZDx7Y48
 2KUt9nrDTkMk6FzdXxwD1haqIm+1EUxJP6TZsSmL5Ge2gz1cN0DtXBjBxd+q/iwFEZkj
 J2NCCKOnXIJyIgtOpPSSEM7MywULba5dcwQ8Fd2/71ca8C+PKqtWm0M95RKYvXvD8xP8
 Xye5U89SECtHIzbz7lkIRLGf39GzHgMvfy2mk6z3UJaRp00cjdj8Y3EXG5wFMh/Y5oQG
 cpqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1684029949; x=1686621949;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=UgCSIlgyEMMgAB6v8zySAaMnnUf3CG4Hf9DMcWBj2a0=;
 b=M7sEYi4l6Kw2ayX0dE+tNDpX3akzo6RsReJKl50JLsyuzWUr3clh9hbpgYL45aJo8j
 lUs++Wu2ioJ4xefKEXJTikva75ROxiWLvUU+t7JMASGUxAknyNAp5wMhH4wevIqeJWMn
 ikuHztuVyYf6mynmnhtjrJ8H2vVpinBdxF5XiyMSwyqYcx22tkQPT+xer+recdeUurC6
 uObY1VHLlmQ4nbIWl/xvWgqnaQ4bxKcqXIyjSPkBhoKKmekHIKha+//4HYSnNbZDpBO8
 j6+19TFmFhIWhGHPT1AwDjteVMFP8O8k/ZWsoEREq3BTzaZQMbzjlBXwuXZ8qnu3gW+s
 fDiw==
X-Gm-Message-State: AC+VfDwjQvtm1UC0XQmOF9R2io1jdyaOvc+xYkpusHBn1fdhTyxs58SQ
 AG9T0AH92z6CHyQWhqpmPdtTNDxFoarYNPd36qM=
X-Google-Smtp-Source: ACHHUZ43WzrnFpUTSZMTOI+QUXKOoab0cEi5WNkJMSyM8EQs+W/iZvN+g7O6qKHuK8/EscymgYMisQ==
X-Received: by 2002:ac8:7d42:0:b0:3f3:8819:67ec with SMTP id
 h2-20020ac87d42000000b003f3881967ecmr42278811qtb.15.1684029949006; 
 Sat, 13 May 2023 19:05:49 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 q3-20020ae9e403000000b0074df3f7e14esm6317619qkc.67.2023.05.13.19.05.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 13 May 2023 19:05:48 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] docs: Commandline and menu entry commands are now separated
Date: Sat, 13 May 2023 21:05:35 -0500
Message-Id: <20230514020535.226393-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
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
X-List-Received-Date: Sun, 14 May 2023 02:05:53 -0000

The menu entry commands now have their own section. Change the wording in
the section that they were in to reflect this.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 1324175fbe3f..9d4adf0b8ab6 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -3167,9 +3167,8 @@ The command-line interface provides a prompt and after it an editable
 text area much like a command-line in Unix or DOS. Each command is
 immediately executed after it is entered@footnote{However, this
 behavior will be changed in the future version, in a user-invisible
-way.}. The commands (@pxref{Command-line and menu entry commands}) are a
-subset of those available in the configuration file, used with exactly
-the same syntax.
+way.}. The commands (@pxref{Commands}) are a subset of those available
+in the configuration file, used with exactly the same syntax.
 
 Cursor movement and editing of the text on the line can be done via a
 subset of the functions available in the Bash shell:
@@ -3910,7 +3909,7 @@ shell}.
 * Menu-specific commands::
 * Loader commands::
 * General commands::
-* Command-line and menu entry commands::
+* Command-line commands::
 * Networking commands::
 * Undocumented commands::
 @end menu
@@ -4283,8 +4282,8 @@ printed.
 @end deffn
 
 
-@node Command-line and menu entry commands
-@section The list of command-line and menu entry commands
+@node Command-line commands
+@section The list of command-line commands
 
 These commands are usable in the command-line and in menu entries.  If
 you forget a command, you can run the command @command{help}
-- 
2.34.1


