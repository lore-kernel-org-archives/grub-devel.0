Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRh5Q-0002DO-RP
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2023 17:14:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pRh5P-0002BT-82
 for grub-devel@gnu.org; Mon, 13 Feb 2023 17:14:11 -0500
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pRh5L-0007ry-Tj
 for grub-devel@gnu.org; Mon, 13 Feb 2023 17:14:10 -0500
Received: by mail-qt1-x82d.google.com with SMTP id h24so15556628qta.12
 for <grub-devel@gnu.org>; Mon, 13 Feb 2023 14:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=QxgIYE04+DzMualVI8haw3vkO9QATkruFL6Qo/+cYfc=;
 b=QnRuGY3Rv5nnAAL1Q5bu7rmRpfa4JU9bSPwRFPZ1b7Hv1ZdKxenzAenXDUMviU6KKg
 xfTibiXh6cWkbBSyW1rowU1CbXM5LN1Bhk3nZng2OQU08uqC1YcDmqpXN7Q+Q6MNFLVL
 Y2ZTG73uz2bmi7hWOyPjGc5au2Gow/Upmjj+An0Xk6hhuXP7v6TKOhf7+Y5KJ3Kh4DBU
 MOo0CqkdQhcWprYKvmAo23L2xmq+GNZbu4XmGkMCsrzo9NK4qIPTYNJwT9sBDnZAqQcC
 s9qEvWyPUp1Rd1UzV3vcHcBjZwpHfwc3nh6zmrCR6iO223WlbARWtd1HtSiLElHRuy8J
 nLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=QxgIYE04+DzMualVI8haw3vkO9QATkruFL6Qo/+cYfc=;
 b=Cs5XB1V5ZVHH2TJBf86jl+PEr2JIWWX1WAVmd+FBO2hPAJM+q7xDCK88ECqoBLpo1u
 4WuEQvY55xy/52RwBgB3k6CE42HjeFw728ZYjwG2bxSYIkTiDQHZF5VXjMFPlKb5kvEi
 UdY8p1EsOD6T7FRFjhvhaI3hW1qhEgFWIkOYz4hvew344kLxDoAHakf28oqVRd9UHYTa
 ropy1zYnPrmjyO55BgdkEcaBqZSFgHkijJL0/+DAh0/FjVe/eCVrcnCsF9EJpi9PpA88
 B/pdC8QVGBrR6tNSL7KCK+Tts24PoCHRkZ3SBuMKhZjB19ZwyndxO0I83bcO4Zq6qnZl
 4t9A==
X-Gm-Message-State: AO0yUKXIA18xuyjNvhULULZZpB6uah0SI3xBPew6JBv9bjqXsOYKIPCs
 t0gC2n1bDheA+IbN49JYWZo3pg==
X-Google-Smtp-Source: AK7set96jjqOthaNPZAVntcVidokokU2i9wFIeVg2UUI2S0ZkoC0+ePS/ayh3/OM4J9rVrQY9EIsww==
X-Received: by 2002:a05:622a:1190:b0:3b9:a441:37ed with SMTP id
 m16-20020a05622a119000b003b9a44137edmr50094783qtk.32.1676326446619; 
 Mon, 13 Feb 2023 14:14:06 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 c193-20020ae9edca000000b007389403f7e6sm10744831qkg.9.2023.02.13.14.14.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Feb 2023 14:14:06 -0800 (PST)
Date: Mon, 13 Feb 2023 16:14:00 -0600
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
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
X-List-Received-Date: Mon, 13 Feb 2023 22:14:11 -0000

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

Glenn

-------------------------------------------------------------------------
> And a noob question:
> 
> Is there a way to only run the iso9660_test with all surrounding code
> of "make check" being in effect ?
> (I looked into Makefile but got stuck when looking for the entrails of
> target "check-recursive".)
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

