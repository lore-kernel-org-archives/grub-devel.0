Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRhQR-0008Hh-HN
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2023 17:35:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pRhQP-0008GF-2m
 for grub-devel@gnu.org; Mon, 13 Feb 2023 17:35:53 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pRhQM-00056j-Jr
 for grub-devel@gnu.org; Mon, 13 Feb 2023 17:35:52 -0500
Received: by mail-qt1-x835.google.com with SMTP id m12so15652284qth.4
 for <grub-devel@gnu.org>; Mon, 13 Feb 2023 14:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rMaCoDn4bor0CvNRzNEhQVbek560+GK9/yLYnwwAyr8=;
 b=T46xacy6yUmmIEczC0ufhgLhG4X9yI4b6tBGRcSN6ZGHnmle/E4TuhgGxg/Uiro11f
 pxWbDzV0xxHTbTnCV2KD9oAl3j1HTv6/HEKbz5Vly+iEGP7T4my0MD0hFeKJnsFJqdCt
 +OCK3Z8YVcekgphKFJIhPuJGVZnSAcFz5j6kUJ+TCi36UuRNnryGtSSNk6Fa/9/O6TvX
 BHXV+n/lzMBbDWAOyHGJeSYrYuuU1ZISSRrR+bDrdmG6iTwMdQskIL5+6UPtDhvSM9ri
 hoClT6aaofvZcVHtprXs4eaYQR1xl/jYQgfScU1MVN6qmtwccMyaumtj2OyvW5ZqopNk
 7x5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rMaCoDn4bor0CvNRzNEhQVbek560+GK9/yLYnwwAyr8=;
 b=jBl943hZGies3fBjTZZ/CdRqfyWOsgb1b2I8pP0823qbLzhEAwziB0+fXEG1/EsktK
 benWx3pcYeg/U/HG6TKOQkyhdZ5zqaR2mCrGSy7JhSSH1TNmioTLFd4w67z3NCsDVAMC
 gxxFJiaBhzYTVmx8ELeAbxDUIedxf9FZYb3kRv38M6pNwAYG33RJ/LabldPSI0+M4g4j
 jXQ2NrfVssWt/Xm8EBoiJlj4h/iDnAiWvbHWWdHLfx81xFzmIhSB/icnTqfjIGoLBCQX
 SOeMRjsuc/uA+4DubZ2VgNX5R5fjK/IevNVPSs4kQFNVNXWYOGwq5A/+I4ooVWGWPOh4
 zSFg==
X-Gm-Message-State: AO0yUKXH6LJzdCOFdOqqLxAPxrx0Eh7Sbckk4SQ7TT2xocCbF6xnOu6u
 oXeFzk9b1kKedRhCyOhylqL32g==
X-Google-Smtp-Source: AK7set8BM2q7tf5YJ96844A6DqWrMq8t+TnB1zONpOUtJzh97CYsP7iPXcSqinX4Xk3e+Mn332dIgQ==
X-Received: by 2002:ac8:7d03:0:b0:3b6:3ab8:6396 with SMTP id
 g3-20020ac87d03000000b003b63ab86396mr46607606qtb.36.1676327749075; 
 Mon, 13 Feb 2023 14:35:49 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 j25-20020ac86659000000b003b9a426d626sm9982835qtp.22.2023.02.13.14.35.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Feb 2023 14:35:48 -0800 (PST)
Date: Mon, 13 Feb 2023 16:35:42 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: make check: grub-mkrescue fails missing unicode.pf2. Leftovers
 in /tmp
Message-ID: <20230213161400.5ebd6598@crass-HP-ZBook-15-G2>
In-Reply-To: <13303390270227427405@scdbackup.webframe.org>
References: <13303390270227427405@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 13 Feb 2023 22:35:54 -0000
Message-ID: <20230213223542.Ec6xB3ZFu7Xwbe_CepRTzmz0lzkosD_BTSZDYNbOnDE@z>

On Fri, 10 Feb 2023 12:10:39 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> i encountered some stumblestones after running "make check":
> 
> -------------------------------------------------------------------------
> I see in file ./test-suite.log :
> 
>   FAIL: grub_func_test
>   ====================
> 
>   xorriso 1.5.2 : RockRidge filesystem manipulator, libburnia project.
>   ...
>   xorriso : FAILURE : Cannot determine attributes of source file
> '[...]/unicode.pf2' : No such file or directory ...
>   ./grub-mkrescue: error: `xorriso` invocation failed
>   .
>   FAIL grub_func_test (exit status: 1)
> 
> Instead of "[...]/" before "unicode.pf2" the log shows the absolute
> path of the local git repository of GRUB.
> I do not see a file unicode.pf2 anywhere in the repo tree after
> "make".
> 
> I ran "make check" as ordinary user. But it would be strange if the
> existence of that file depends on superuser powers.
> 
> -------------------------------------------------------------------------
> The /tmp directory is full of "grub" directories, like:
> 
>   drwx------ 2 thomas thomas      4096 Feb 10 09:54
> grub-shell.0DW38c5CQP
> 
> They are mostly empty, except a few with sub-directory "netdir":
> 
>   /tmp/grub-shell.OS3deKSNYs:
>   total 4
>   drwxr-xr-x 3 thomas thomas 4096 Feb 10 10:25 netdir
> 
> and some with more content:
> 
>   /tmp/grub-shell.wi7ZdDgpLf:
>   total 12
>   -rw-r--r-- 1 thomas thomas  347 Feb 10 10:25 grub.cfg
>   drwxr-xr-x 2 thomas thomas 4096 Feb 10 10:25 rom_directory
>   -rw-r--r-- 1 thomas thomas   20 Feb 10 10:25 testcase.cfg
> 
> The timestamps of a group of data files in /tmp suggests that they
> stem from the "make check: run, too:
> 
>   -rw-r--r-- 1 thomas thomas     17408 Feb 10 10:13 tmp.2XL4eFJ59j

Yes, I think these are made by some of the test scripts. I think these
should be better named (like "grub-tmp.TEST_NAME.XXXXXXX").

> 
> 
> (No .iso files are to see. I looked into /tmp after realizing that
> those would not appear in the repo but in /tmp.)

You can change the tmp used via the TMPDIR envvar. It would be nice for
the grub-shell script to cleanup these empty grub-shell.*
temporary directories. Although there are reasons not to cleanup them
up, like for debug purposes or not test error.

-------------------------------------------------------------------------
> And a noob question:
> 
> Is there a way to only run the iso9660_test with all surrounding code
> of "make check" being in effect ?
> (I looked into Makefile but got stuck when looking for the entrails of
> target "check-recursive".)

Yes there is[1]. You can run them like: 

  make TESTS=iso9660_test SUBDIRS= check

Glenn

[1]
https://www.gnu.org/software/automake/manual/html_node/Parallel-Test-Harness.html

> 
> 
> Have a nice day :)
> 
> Thomas
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

