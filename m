Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npYaV-0007bn-5f
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 12:56:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38512)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYaS-0007Yf-FB
 for grub-devel@gnu.org; Fri, 13 May 2022 12:56:20 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36]:37449)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYaQ-00042j-7I
 for grub-devel@gnu.org; Fri, 13 May 2022 12:56:20 -0400
Received: by mail-vk1-xa36.google.com with SMTP id j14so4488620vkp.4
 for <grub-devel@gnu.org>; Fri, 13 May 2022 09:56:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=qd7BBrq1U7InaRr1Sq4zgnIyW+Xw6B3j8Wzvxz8nS3Q=;
 b=fhoW7C2ASdCGqVyI18TQHu56YXGzjdP4rDod3U5Ae/2XqdGMHgkWyMszQLXO8iYPZ1
 iTO8BPNp8BdARM26qkqofhWEHe3HoHs1F1W7iYY4Vf8USZBpfDCK7rRd8QPvi3tzrNhN
 U0yeflQVL6ywPB2uKzC6C0/gzbsq4tYgudbpdSDe3rcdGLJCmh/rmbVQXrQdqpQhmzKO
 3j+BjC0w3afFqSzKBwqz7km3n3WzWRRvwIWjEKzyOBUfHjhur8165p7HgIF8T/MkDuRn
 USD82CwQCX41ddqSRLMBPP2slGfBmnmBk54KspBqXwc9gpBFrrOpRC1lj8Ra99qmir3b
 Zerg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=qd7BBrq1U7InaRr1Sq4zgnIyW+Xw6B3j8Wzvxz8nS3Q=;
 b=lR6VWPjzBWvIVPiGD4X3pqAbNf0/RE4+mZ9vgvjuZ1WedPs/KB+me8s3Hh22sj5ioJ
 TgABtpMyn2IowQPHr45lfzefThYfoEf1iZnF+YePaDd0upKpJQte/q1R3l8HoTFcZAcb
 ecZEp5pamchlTZWpiSideWhKikUTcufv6de+QMcUEEU+ukNd+VPVSRzqg74xICeoNT0h
 U2TW5Fhrc5MPIlRq1r0/Zb58t/JrvBrCEaWdBfHQXfvPfpnDA+2flvEvrjldrFuwNz7Q
 59aiwJZUy2QRkJLqNWJuP1fmfsX5BfZzrq7+/R4+nfQPA9YWvZCH9Pao3i9qLYoVku3x
 bqnw==
X-Gm-Message-State: AOAM533ebeyo/V6a18xCLy1k3NWLFeFGk52clE6qP4d3pEB9vWjwfufu
 p+FCHQE76VZ0bYWsB434PY8wGA==
X-Google-Smtp-Source: ABdhPJzZaSJzQS+jbKTlm5BRQ38wszlbgpnO7SucstyfdyzeyTcwKui6EHfNcyzu/xWQz5r67jOPGg==
X-Received: by 2002:a05:6122:737:b0:34d:549f:6a4a with SMTP id
 55-20020a056122073700b0034d549f6a4amr2449849vki.8.1652460976946; 
 Fri, 13 May 2022 09:56:16 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 e20-20020a056102311400b0032d275e6905sm274842vsh.5.2022.05.13.09.56.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 09:56:16 -0700 (PDT)
Date: Fri, 13 May 2022 11:56:09 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH 3/4] cryptodisk: Add options to cryptomount to support
 keyfiles
Message-ID: <20220513115609.1833b6fc@crass-HP-ZBook-15-G2>
In-Reply-To: <20220513111235.ycooosp2zxi7kwom@tomti.i.net-space.pl>
References: <cover.1651825861.git.development@efficientek.com>
 <fe2fbf3e9cba2a1aaf6bd1ca1abb7859839db16b.1651825861.git.development@efficientek.com>
 <20220512174548.3t5nbfw4v4jcuwf6@tomti.i.net-space.pl>
 <20220512135331.76b7fe6e@crass-HP-ZBook-15-G2>
 <20220513111235.ycooosp2zxi7kwom@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa36.google.com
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
X-List-Received-Date: Fri, 13 May 2022 16:56:20 -0000

On Fri, 13 May 2022 13:12:35 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, May 12, 2022 at 01:53:31PM -0500, Glenn Washburn wrote:
> > On Thu, 12 May 2022 19:45:48 +0200
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > On Fri, May 06, 2022 at 03:45:59AM -0500, Glenn Washburn wrote:
> > > > From: John Lane <john@lane.uk.net>
> > > >
> > > > Add the options --key-file, --keyfile-offset, and --keyfile-size to
> > > > cryptomount and code to put read the requested key file data and pass
> > > > via the cargs struct. Note, key file data is for all intents and purposes
> > > > equivalent to a password given to cryptomount. So there is no need to
> > > > enable support for key files in the various crypto backends (eg. LUKS1)
> > > > because the key data is passed just as if it were a password.
> > > >
> > > > Signed-off-by: John Lane <john@lane.uk.net>
> > > > GNUtoo@cyberdimension.org: rebase, patch split, small fixes, commit message
> > > > Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
> > > > development@efficientek.com: rebase and rework to use cryptomount arg passing,
> > > >   minor fixes, improve commit message
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > ---
> > > >  grub-core/disk/cryptodisk.c | 86 ++++++++++++++++++++++++++++++++++++-
> > > >  include/grub/cryptodisk.h   |  2 +
> > > >  include/grub/file.h         |  2 +
> > > >  3 files changed, 89 insertions(+), 1 deletion(-)
> > > >
> > > > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > > > index 9f5dc7acb..19af4fa49 100644
> > > > --- a/grub-core/disk/cryptodisk.c
> > > > +++ b/grub-core/disk/cryptodisk.c
> > > > @@ -42,6 +42,9 @@ static const struct grub_arg_option options[] =
> > > >      {"all", 'a', 0, N_("Mount all."), 0, 0},
> > > >      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
> > > >      {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
> > > > +    {"key-file", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
> > > > +    {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
> > > > +    {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
> > > >      {0, 0, 0, 0, 0, 0}
> > > >    };
> > > >
> > > > @@ -1172,6 +1175,85 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> > > >        cargs.key_len = grub_strlen (state[3].arg);
> > > >      }
> > > >
> > > > +  if (state[4].set) /* keyfile */
> > > > +    {
> > > > +      const char *p = NULL;
> > > > +      grub_file_t keyfile;
> > > > +      unsigned long long keyfile_offset = 0, keyfile_size = 0;
> 
> I think keyfile_size should be "unsigned long" if you use grub_strtoul() below.
> 
> > > > +
> > > > +      if (state[5].set) /* keyfile-offset */
> > > > +	{
> > > > +	  keyfile_offset = grub_strtoull (state[5].arg, &p, 0);
> > >
> > > Hmmm... Could not you use grub_strtoul() instead of grub_strtoull()?
> >
> > I was thinking the allowing the largest possible offset might be useful
> > to allow for using unallocated space at the end of large block devices.
> > This could still be done with smaller offsets, by using the blocklist
> > syntax to create a "file" that starts near the end and then use a much
> > smaller offset. Why don't you like it as is?
> 
> I would not say I do not like it. I just want to understand discrepancy
> between this conversion and one below. If you need "unsigned long long"
> go ahead with it. Though I would suggest to check the value does not
> exceed maximum value of target type. I think GRUB_TYPE_U_MAX() can be
> useful here. Same applies to conversion below.

I sent the last response too hastily. In case its not clear, I'm using
unsigned long long because that is the return type of grub_strtoull().
Once I change from grub_strtoul() -> grub_strtoull(), I don't think need
the suggested check. I'll submit the updated code and see if you think
otherwise.

Glenn

