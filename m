Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o9yMF-0003Qs-GS
	for mharc-grub-devel@gnu.org; Fri, 08 Jul 2022 20:30:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57936)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o9yMB-0003QI-DZ
 for grub-devel@gnu.org; Fri, 08 Jul 2022 20:29:59 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a]:45054)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o9yM9-0005iE-BR
 for grub-devel@gnu.org; Fri, 08 Jul 2022 20:29:59 -0400
Received: by mail-qt1-x82a.google.com with SMTP id bs20so117506qtb.11
 for <grub-devel@gnu.org>; Fri, 08 Jul 2022 17:29:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=F2dNvMNos7BSEGdRTtLi+VxXRwDRR/eXwaHml/wuyqY=;
 b=LHcY40AL5/YoSJB7sEGmwmrOVA2bg/oc3Sl8MELEZxP3i8qTxFMraDx485sIbcB5nZ
 0DMEDjJwBjFViUQr8b7pU6KC63XqMvgYeQInaQQQtE2hgQf+rcWSroakpUxDvkngsrAK
 QyO3H79oWA9uOQ1Kh/l3EnQdcHZSPZIr4wh8hU6l2CKFil6vYvNiFo6u6Oz42acOh260
 C8vHrtespVODMclHFuSbydr4Tmw9TjQvC2todobmZ6C8kd6ltoftQD3W0r57otVTpFGE
 Ld6VjxIUEw7RXYa1rA9pDr2IDbeZeKNNguT/F97nhtSVjfaclRb6454Pztc/wrTgaIsv
 ziug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=F2dNvMNos7BSEGdRTtLi+VxXRwDRR/eXwaHml/wuyqY=;
 b=yUMG0uF0mI3Wn+gcRxbGM+fFeQSzPHfHd0LcINXFIcaC7UOAPjRuZd55z1TXUo9vc+
 SD19LoNklbtQpHlKq8Jtt8rwOgBoi1xt76At2tLf8TMV6X+K1AvnswlkzGP6AnmlX1Oz
 pKQLdo04D4CFhBLEQGXlPq1H6xJciEw5bIybQgO9UwnVYzaM8nnSQjgA5oVyRCarOp46
 lHhK5WHKcPO1mqNKf/sjNPQj6kmCE92GPoxTt1t+K5LucyOnxa0ox/0AZJiwPTRYzLGO
 fCGQY6u44FAdIwIGxmaHEtgnL/Hm2ZMK3JIQsimCiVWvGlQ7dnCRBRgkNj/FSrAPRFpc
 QXhQ==
X-Gm-Message-State: AJIora+WPFhXAeiw6KWRBGa71cuJU49wcFSqDcAm1J4GKDJo6a9PI9wj
 plQ7G7WHok+I8xop7ba/QE3oqG6zNTsqlg==
X-Google-Smtp-Source: AGRyM1sZ7LmScOZLXvka7FbHJYiCpMsakbpvu/EitBv3UOGJ7XdizhTfJAWvepwCvJTcP8vVPtHg6g==
X-Received: by 2002:ac8:5ad1:0:b0:31d:3386:a456 with SMTP id
 d17-20020ac85ad1000000b0031d3386a456mr5286329qtd.642.1657326595919; 
 Fri, 08 Jul 2022 17:29:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 x15-20020ac84d4f000000b00304df6f73f0sm281965qtv.0.2022.07.08.17.29.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Jul 2022 17:29:55 -0700 (PDT)
Date: Fri, 8 Jul 2022 19:29:51 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v2 2/2] docs: Document efitextmode command
Message-ID: <20220708192951.37c69f0a@crass-HP-ZBook-15-G2>
In-Reply-To: <20220705140104.bciz3xavchqhhzu3@tomti.i.net-space.pl>
References: <cover.1652464320.git.development@efficientek.com>
 <23f019b89ff5d8073b99a7df77c03b496a5477d6.1652464320.git.development@efficientek.com>
 <20220705140104.bciz3xavchqhhzu3@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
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
X-List-Received-Date: Sat, 09 Jul 2022 00:30:00 -0000

On Tue, 5 Jul 2022 16:01:04 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, May 13, 2022 at 12:54:12PM -0500, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> I think this patch should be merged with patch #1.
> 
> > ---
> >  docs/grub.texi | 26 ++++++++++++++++++++++++++
> >  1 file changed, 26 insertions(+)
> >
> > diff --git a/docs/grub.texi b/docs/grub.texi
> > index 5de94d062..178957096 100644
> > --- a/docs/grub.texi
> > +++ b/docs/grub.texi
> > @@ -4049,6 +4049,7 @@ you forget a command, you can run the command @command{help}
> >  * distrust::                    Remove a pubkey from trusted keys
> >  * drivemap::                    Map a drive to another
> >  * echo::                        Display a line of text
> > +* efitextmode::                 Set/Get text output mode resolution
> >  * eval::                        Evaluate agruments as GRUB commands
> >  * export::                      Export an environment variable
> >  * false::                       Do nothing, unsuccessfully
> > @@ -4505,6 +4506,31 @@ character will print that character.
> >  @end deffn
> >
> >
> > +@node efitextmode
> > +@subsection efitextmode
> > +
> > +@deffn Command efitextmode [min | max | mode_num]
> 
> s/mode_num/<mode_num>/?
> 
> After some thinking it seems to me this interface is not very convenient.
> My guess is that the same mode may have different <mode_num> on
> different implementations/platforms. I think EFI shell "mode" command
> "col" "row" approach is more universal/reliable. Though I think it makes
> sense to leave min and max as is...

Hmm, not convenient for who? in what scenario? Its more convenient for
someone at a grub prompt and wanting to set the mode (type less numbers
and when switching between modes easier to go to the next higher or
lower mode). It was more convenient for someone to remember which mode
they wanted when they want to put it in a grub config, which can take a
while because the OS generally needs to boot to edit the config.

The only way I can see specifying cols and rows as convenient is for
someone who wants to make sure that they are at a specific textmode
resolution. But what is the use case for that? Its also convenient for
someone reading a grub config file and wanting to know what resolution
is being requested (which may not be the resolution you get, if its not
supported). But again, who needs to do that? And this can be remedied
by a comment in the config file if desired.

How about keeping the mode number usage if one argument is supplied and
adding the cols/rows usage when two numbers are supplied?

Glenn

> > +When used with no arguments displays all available text output modes. The
> > +set mode determines the columns and rows of the text display when in
> > +text mode. An asterisk, @samp{*}, will be at the end of the line of the
> > +currently set mode.
> > +
> > +Otherwise the command only takes a single parameter, which can be
> > +@samp{min}, @samp{max}, or a mode number given by the listing when run
> > +with no arguments. These arguments set the mode to the minimum, maximum,
> > +and particular mode respectively.
> > +
> > +By default GRUB will start in whatever mode the EFI firmware defaults to.
> > +There are firmwares known to set up the default mode such that output
> > +behaves strangely, for example the cursor in the grub shell never reaches
> > +the bottom of the screen or, when typing characters at the prompt,
> > +characters from previous command output are overwritten. Setting the mode
> > +may fix this.
> > +
> > +Note: This command is only available on EFI platforms.
> 
> s/./ and is similar to EFI shell "mode" command./?
> 
> Daniel

