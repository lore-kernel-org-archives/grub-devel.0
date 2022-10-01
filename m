Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oeVJM-0006qp-Nd
	for mharc-grub-devel@gnu.org; Sat, 01 Oct 2022 01:45:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40534)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oeVJG-0006qC-VX
 for grub-devel@gnu.org; Sat, 01 Oct 2022 01:45:15 -0400
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932]:33773)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oeVJE-0008GC-NG
 for grub-devel@gnu.org; Sat, 01 Oct 2022 01:45:10 -0400
Received: by mail-ua1-x932.google.com with SMTP id p4so232563uao.0
 for <grub-devel@gnu.org>; Fri, 30 Sep 2022 22:45:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date; bh=XnUP8kG+i45N0rXjWE+dnSVj1laj6vgPfsRHjw8oTyQ=;
 b=zTnZOTj0b+FvHHFJ3yPWBzrlMdx/9XqqgRBFqpqTe9SGE9V2J1B+WE361yIr91xrre
 fzyl5Habm6ExiDNaP1OWIBAd9mcszmtdDc1WOJU+9W4r14dx8ptxS9/MXLlscIyoAAlE
 DHEf2zgJV1l96D4EkYkN5rPihsEBlJuQap7Y3MmOqr7lAHccY1PcRKlJe1bUptLC5iYL
 aeBvGieiMrZbq4770ZPnqNmIc0puNHg8DqU0mWd0vqW0I4eI7mw5msLMQpLoJFX9gvQM
 2er6GD18svlPxEGdL80B0R5BaU7diAxAFJT6w2ZOZf+7YDb2ZPSD4vvxleci4OPKQXkd
 IoeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date;
 bh=XnUP8kG+i45N0rXjWE+dnSVj1laj6vgPfsRHjw8oTyQ=;
 b=sI5IqsOtFnCaj2X6auZVaXpkOhNwz4rm9fl+sq3Uiq50TrQXu4sS53XG2TYYrnmEWw
 H4oa6kSS7BYz74+NzqPuRkki5RkpsaBiTB8rVPOevbhZ4VW3l7CN4qXsishudD4qI+3F
 kBfi9fTWI26cxTX2TrkEl4Jpe7SoV4tccv1Yd2i8Wl0oqodlnWSgb36tmBeOmcQUejNe
 tdFc9F6AnOtSEu0R8laMrrSSeCS8pHKAJ3D1Bx9/RxutuxLe9jR3UsoSSbeJcYts6ymk
 VllKJn3j8EmQfO4VGDmMRNdLvrZ9GxPOuYbT4Z9nXKvMjJ5sybw28vj9FTCS8qw+dMw5
 ux9Q==
X-Gm-Message-State: ACrzQf3iHP8UNIMiUJ21qpE7pQpg+RLdAMo3tJhaa7yLJp27ugHwqoFb
 ASDQCUjaz749tvV6IttdYkD/qw==
X-Google-Smtp-Source: AMsMyM4uLL7orODgz8tEHzSNC7eIjbyvyAuXKGKI2Qa0T4ASSHOMGylwQHsUJ+cezTdav5h7RlVX7w==
X-Received: by 2002:a9f:29a3:0:b0:3d6:4c6f:9d92 with SMTP id
 s32-20020a9f29a3000000b003d64c6f9d92mr2661727uas.43.1664603106259; 
 Fri, 30 Sep 2022 22:45:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 r21-20020ab02095000000b00390ff194f21sm3029302uak.1.2022.09.30.22.45.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 30 Sep 2022 22:45:05 -0700 (PDT)
Date: Sat, 1 Oct 2022 00:44:50 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Li Gen <ligenlive@gmail.com>
Subject: Re: [PATCH] cmp: Only return success when both files have the same
 contents
Message-ID: <20221001004450.0429cf7c@crass-HP-ZBook-15-G2>
In-Reply-To: <20220929140059.uzmyupoezwx7vdkd@tomti.i.net-space.pl>
References: <20220826005629.360450-1-development@efficientek.com>
 <20220929140059.uzmyupoezwx7vdkd@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::932;
 envelope-from=development@efficientek.com; helo=mail-ua1-x932.google.com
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
X-List-Received-Date: Sat, 01 Oct 2022 05:45:15 -0000

On Thu, 29 Sep 2022 16:00:59 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Aug 25, 2022 at 07:56:29PM -0500, Glenn Washburn wrote:
> > From: Li Gen <ligenlive@gmail.com>
> >
> > This allows the cmp command to be used in GRUB scripts to conditionally
> > run commands based on whether two files are the same.
> >
> > Signed-off-by: Li Gen <ligenlive@gmail.com>
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/commands/cmp.c | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/commands/cmp.c b/grub-core/commands/cmp.c
> > index e9c3b25d34..e1665cf27b 100644
> > --- a/grub-core/commands/cmp.c
> > +++ b/grub-core/commands/cmp.c
> > @@ -38,6 +38,7 @@ grub_cmd_cmp (grub_command_t cmd __attribute__ ((unused)),
> >    grub_file_t file2 = 0;
> >    char *buf1 = 0;
> >    char *buf2 = 0;
> > +  grub_err_t err = GRUB_ERR_TEST_FAILURE;
> >
> >    if (argc != 2)
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments expected"));
> > @@ -91,6 +92,7 @@ grub_cmd_cmp (grub_command_t cmd __attribute__ ((unused)),
> >
> >        /* TRANSLATORS: it's always exactly 2 files.  */
> >        grub_printf_ (N_("The files are identical.\n"));
> 
> I think we should add a quite option to not switch video mode if it is
> not needed. And these new cmp features should be mentioned in doc.

To adding a quiet mode, I completely agree and thought about adding it.
I decided against it in this patch because it didn't seem related. I
might get around to doing it, but it could be a while. What do you
think about having instead a verbose mode, and the default being quiet?
Since doing some logic based on cmp output should not really be
happening, I don't think this should be a problem, only might cause
some people not to see expected output.

As for a documentation update, agreed. I try to find some time this
week to submit a v2 adding the documentation.

Glenn

