Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qGmP2-0005dd-CI
	for mharc-grub-devel@gnu.org; Tue, 04 Jul 2023 16:13:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qGmP1-0005dG-AM
 for grub-devel@gnu.org; Tue, 04 Jul 2023 16:13:35 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qGmOz-0007nK-AE
 for grub-devel@gnu.org; Tue, 04 Jul 2023 16:13:35 -0400
Received: by mail-qt1-x82a.google.com with SMTP id
 d75a77b69052e-403713e7344so6921761cf.2
 for <grub-devel@gnu.org>; Tue, 04 Jul 2023 13:13:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1688501612;
 x=1691093612; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=dvGMAdyMQa+skE+avLgDrhHtxMJYzoWLzJ1lz4sDwiY=;
 b=L8UQ6OmFfd+ok4Ro3IC4n0TYsxi0TSEE7cdmcDAq7TNIjPNDAMlTXIlKWF5fMM1no5
 AfPid03+jCBABNYJWlZyOMsT8GOwVPNp/AZfvlmwWxJJeRNXTpuYaZQdiPnvL01fJYRC
 jfhImWc3XuO52ZIKbw//FGOP8y2y0//URH9MltrmC+gJSAUHsqEAYB2LE4W5LYgzHBSQ
 pWubeLD1ub5L1BSSE4pDQveQ1iQ+Mto1/K3lnBmAUP/gi3p5Hcm0BNBVHy7hIgVeRuc4
 +ZQ3HzDqCvpa0orquAou/Q2AjaQycIirZRdeLPw96tKrG/vUrn+gtuQbXQ9PP7JxnCCB
 F1LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688501612; x=1691093612;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=dvGMAdyMQa+skE+avLgDrhHtxMJYzoWLzJ1lz4sDwiY=;
 b=J25rNpndRZwJIhHSYtEvJIzkoTUcNTsqTEdz7yuxQof1tlZxKmjmN7NJeg5P0T5faf
 dUkpACmjZyEYdlBq/rZ3GLsDwd3p2vGZXuXI552gay0iRweyjNv4cXiVKBRiiJ1SOG+G
 BKpBY1D2Dj/KLrYY6pwecHzyELHYkE/hqf39Ku9rRrVogOT09sVVEdNf0D6n6cOGzMH5
 5p6nKZiv0yr5ud5VIJtsp4mpvCUTVNIS5EmeVP3iciaTOhoxB6e8CSufYNkOQkdKYh2w
 DbsZxn06RcZlXxJIgD8FX7PJPwjVUCHOqdS27duHSfTyLNRaY8id8CY76I0g364yCLIU
 VeTg==
X-Gm-Message-State: AC+VfDwyKpqEqaWEzs/acLUt8zoDynOJeyVHFGzHvqMQd5kJM4/DEJPx
 cwRj/u/KpXx40eFBHM8xM8K7Ng==
X-Google-Smtp-Source: ACHHUZ6zvEZPDNJkX4DQ7BBmfycYUg3IAtDxoPTeAv/vMB2WbD/jTDQNJV9SqnqOo9zzVlCg5eQVfA==
X-Received: by 2002:ac8:7fd4:0:b0:3f6:84ac:659f with SMTP id
 b20-20020ac87fd4000000b003f684ac659fmr16736372qtk.29.1688501611918; 
 Tue, 04 Jul 2023 13:13:31 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 r10-20020ac867ca000000b004009f6e7e7csm11913158qtp.31.2023.07.04.13.13.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 04 Jul 2023 13:13:31 -0700 (PDT)
Date: Tue, 4 Jul 2023 15:13:21 -0500
From: Glenn Washburn <development@efficientek.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2] docs: Add missing assumption
Message-ID: <20230704151321.7839701a@crass-HP-ZBook-15-G2>
In-Reply-To: <ZKOL0T4tW-y2O0Rz@dj3ntoo>
References: <20230704010115.1231933-1-development@efficientek.com>
 <ZKOL0T4tW-y2O0Rz@dj3ntoo>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 04 Jul 2023 20:13:35 -0000

On Mon, 3 Jul 2023 22:02:41 -0500
Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:

> On Mon, Jul 03, 2023 at 20:01:15 -0500, Glenn Washburn wrote:
> > Also reword a prior sentence to be more clear.
> > 
> > Fixes: 5a3d2b4742df (docs: Add debugging chapter to development documentation)
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > Changes from v1:
> >  * Rebased onto latest master
> > ---
> >  docs/grub-dev.texi | 7 ++++---
> >  1 file changed, 4 insertions(+), 3 deletions(-)
> > 
> > diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> > index 0834ca562ad6..84d19dece9d6 100644
> > --- a/docs/grub-dev.texi
> > +++ b/docs/grub-dev.texi
> > @@ -660,10 +660,11 @@ GDB is started from the @file{grub-core} directory in the GRUB2 build
> >  directory. GRUB2 developers have made this more simple by including a GDB
> >  script which does much of the setup. This file is at @file{grub-core/gdb_grub}
> >  in the build directory and is also installed via @command{make install}.
> > -If not building GRUB, the distribution may have a package which installs
> > +When using a pre-built GRUB, the distribution may have a package which installs
> >  this GDB script along with debug symbol binaries, such as Debian's
> > -@samp{grub-pc-dbg} package. The GDB script is intended to be used
> > -like so, assuming:
> > +@samp{grub-pc-dbg} package. The GDB scripts is intended to by used
> 
> Did you intentionally reintroduce the last 's' that I removed from "GDB
> scripts"?

Nope, I'll correct that.

Glenn

> 
> - Oskari
> 
> > +like so, assuming that @samp{/path/to/script} is the path to the directory
> > +containing the gdb_grub script and debug symbol files:
> >  
> >  @example
> >  cd $(dirname /path/to/script/gdb_grub)
> > -- 
> > 2.34.1
> > 

