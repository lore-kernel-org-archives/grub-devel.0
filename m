Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npYKf-0004PZ-1D
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 12:40:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34448)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYKe-0004N3-1E
 for grub-devel@gnu.org; Fri, 13 May 2022 12:40:00 -0400
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30]:39561)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYKb-0001CW-6F
 for grub-devel@gnu.org; Fri, 13 May 2022 12:39:59 -0400
Received: by mail-vs1-xe30.google.com with SMTP id u205so8946389vsu.6
 for <grub-devel@gnu.org>; Fri, 13 May 2022 09:39:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=YDYBPjIGmiAQTvE46Q84NA05giQNUwnZeLS4kVuBWH4=;
 b=LjQ077pMbzO9VspZqwxjUUGsgB9uQAV77inkIDXAc9C2kfJbT+yW/o4AScFTBonX68
 7+nw7V6LEmnKemcDlarqUguGKFwjWbw9M+9gH1jCdIMdX8suXg4AABKOqo3w2PXEQhTi
 vP5Fo7M/gd8D2e70tzyew5a3UYLlksGPxmQRlwBAK14lKZKIykrlFMYewaqLQSijcLsH
 RfMmInhK+LUBoqzLbTDkA++lFDSqb1/sPvIjz9Cz+g4lHT5LSiSmFCddJN/kEgNHI0E/
 M0GuhEpZoiFW8OYAEHZuwJq9uwj8iU3ujCHJeF0Xtp/tQjh1wu54Hq4weRxVnO/NNpm2
 WV/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=YDYBPjIGmiAQTvE46Q84NA05giQNUwnZeLS4kVuBWH4=;
 b=vj7YljJpY2Bje8sOxuBJybHlIM9EJOKgA3Z6tHx76ARvmNV88Dv3UVlp9megUx2Hii
 WSEQ9EoZGlDqS1XCTWu6rrKfFZ78/rZY9YckovIemtpgtENnjBCJU8Gy2upPi4AHE2I3
 kxJcBKXRz1W4dGeByvssdizTZv71lWuu7KmEXks5Lv2FacGZP7dXi17id30UP5qXoMnb
 nvAPkkmu37kHkYUWrmGTP23lLKENRdiEURFhwlAwf3rlj5636gMlltsVn/YLHMLKPgQe
 DvRBgilHEqtyvigOcOI/jmSZdi/MlxATjFp+vvfW5dtfLp6OSAvx7MDViLXiwmdQqTDh
 LJzQ==
X-Gm-Message-State: AOAM532rrKI2LUMUNdau1d0WxcPGPk+KRLEOjpVoxGhiVk8j4yhkTZDC
 MkxAnBVQLYpbBvZJr2oRXaAMeQ==
X-Google-Smtp-Source: ABdhPJzL2EnI1TgUBy5ldWdr4iE4RGbmvlyDfFOjFCfwx0R5jPYyF7O38wvOs1kVvmRA279lqqbmyw==
X-Received: by 2002:a05:6102:c16:b0:335:7ae5:a3ed with SMTP id
 x22-20020a0561020c1600b003357ae5a3edmr2838827vss.53.1652459995550; 
 Fri, 13 May 2022 09:39:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 d1-20020a056102222100b0032d275e6918sm358006vsb.24.2022.05.13.09.39.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 09:39:55 -0700 (PDT)
Date: Fri, 13 May 2022 11:39:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH 3/4] cryptodisk: Add options to cryptomount to support
 keyfiles
Message-ID: <20220513113948.7de4df80@crass-HP-ZBook-15-G2>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe30.google.com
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
X-List-Received-Date: Fri, 13 May 2022 16:40:00 -0000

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

I made them both unsigned long long because I wanted both using
grub_strtoull().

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

Ahh, now I see what you're getting at. I hadn't noticed the difference.
I meant to change the other one to grub_strtoull, but forgot. I'll do
that.

Glenn

