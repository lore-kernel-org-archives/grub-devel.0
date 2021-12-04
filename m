Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mtOxg-0007vJ-RS
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2021 01:55:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44436)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtOxW-0007sc-69
 for grub-devel@gnu.org; Sat, 04 Dec 2021 01:55:51 -0500
Received: from [2607:f8b0:4864:20::72e] (port=33530
 helo=mail-qk1-x72e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtOxT-0002mx-IL
 for grub-devel@gnu.org; Sat, 04 Dec 2021 01:55:45 -0500
Received: by mail-qk1-x72e.google.com with SMTP id de30so5968464qkb.0
 for <grub-devel@gnu.org>; Fri, 03 Dec 2021 22:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=rBFwrA0EUVBYNiwhsya6AJIQjkOqIvfd2I8OHu32uQs=;
 b=ZvGkZ+OYFgGIVUC0sRsLD7Ma2EmVOWcp9KPbHB4TReASKjqlhvQpaLi571vMwz4Pf0
 Kt97+lvOSYzu4kqVyWUWvvNfBkumwLOzuS8qc8+vEH3Y04de4LR/2Cw5sg0NrjzkBLK+
 sVR6ZpSdV7q+xI1ryA+DX2FWaNS4Mew0olnuk5RmWgO4Na+wOT3N+AGoWQ7tXOjj3Rv0
 N+8dzx5uFbsZiRgxemqb76u4wkETIo/21Dggnxy3DSnBPUC94F/S674gRGn5luOYPZdE
 P10LYjQVL5xFYWYxfs3wce5JPDJYpCqyisSN7WufAfgP0YVfCjJHM+47KmSBae2ac01D
 eiqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=rBFwrA0EUVBYNiwhsya6AJIQjkOqIvfd2I8OHu32uQs=;
 b=dJiBl/rXBy7VOCq88Mv8WnhgVvrWvPahtzqhAdy0ZlqRtdI1R8ZCcYLOackyW+A91b
 kfXPp8RViLQS41S4sjndc+UAZpynX/39jKA3kEFaYGckXrHNYKdYPnwvRSW8jjhERhpb
 w5F55F/tz/hydwzX6iJR880pC4oaYnvl/5WeLtJiMwUXjsvGBzreOAT65ItjvwTuHZrH
 UcLudaZvLWnoI4Dm6g7J9LrZ1ky+43NTrKWGalQ3ufx0BVBfp2U8MH572cnzml8nbQzj
 NS4+kU/FOfKM5Oef2+BKUjEg5/65zt6fMLPwcw3rY/xxWYEJN9+xy+7CurCSrXPpUUpO
 zZ2A==
X-Gm-Message-State: AOAM532pVkY7Kvc1663rZPUzq8MMD9+qnCWNE5+fZB21DL6rNPHc2NZE
 V9A+N4twEIBVfr6KepJXPcBSOKbrK/Vw3g==
X-Google-Smtp-Source: ABdhPJzGtCpGJk45ssG70eKX9IsTfZVb0Zls15KVwBL2Jif2lULZmv2gikFLVjRTlyvLx0zFh3l1Rw==
X-Received: by 2002:a05:620a:2995:: with SMTP id
 r21mr22070013qkp.100.1638600942499; 
 Fri, 03 Dec 2021 22:55:42 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id k16sm3995974qtx.92.2021.12.03.22.55.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 03 Dec 2021 22:55:42 -0800 (PST)
Date: Sat, 4 Dec 2021 00:55:31 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v3 2/4] cryptodisk: Refactor password input out of
 crypto dev modules into cryptodisk
Message-ID: <20211204005531.2873fc83@crass-HP-ZBook-15-G2>
In-Reply-To: <20211203213511.4ckb3btzlqvdiu2s@tomti.i.net-space.pl>
References: <cover.1634081029.git.development@efficientek.com>
 <65a18c5e8b6483833996b9264017c856c90c17a1.1634081029.git.development@efficientek.com>
 <20211117191021.w5vyszykvidnhnbt@tomti.i.net-space.pl>
 <20211203150436.3336812b@crass-HP-ZBook-15-G2>
 <20211203213511.4ckb3btzlqvdiu2s@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sat, 04 Dec 2021 06:55:52 -0000

On Fri, 3 Dec 2021 22:35:11 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Dec 03, 2021 at 03:04:36PM -0600, Glenn Washburn wrote:
> > On Wed, 17 Nov 2021 20:10:21 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > On Tue, Oct 12, 2021 at 06:26:27PM -0500, Glenn Washburn wrote:
> > > > The crypto device modules should only be setting up the crypto devices and
> > > > not getting user input. This has the added benefit of simplifying the code
> > > > such that three essentially duplicate pieces of code are merged into one.
> > >
> > > Mostly nitpicks below...
> > >
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > ---
> > > >  grub-core/disk/cryptodisk.c | 52 ++++++++++++++++++++++++++++++-------
> > > >  grub-core/disk/geli.c       | 26 ++++---------------
> > > >  grub-core/disk/luks.c       | 27 +++----------------
> > > >  grub-core/disk/luks2.c      | 26 ++++---------------
> > > >  include/grub/cryptodisk.h   |  1 +
> > > >  5 files changed, 57 insertions(+), 75 deletions(-)
> > > >
> > > > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > > > index 577942088..a5f7b860c 100644
> > > > --- a/grub-core/disk/cryptodisk.c
> > > > +++ b/grub-core/disk/cryptodisk.c
> > > > @@ -1001,9 +1001,11 @@ grub_cryptodisk_scan_device_real (const char *name,
> > > >  				  grub_disk_t source,
> > > >  				  grub_cryptomount_args_t cargs)
> > > >  {
> > > > -  grub_err_t err;
> > > > +  grub_err_t ret = GRUB_ERR_NONE;
> > > >    grub_cryptodisk_t dev;
> > > >    grub_cryptodisk_dev_t cr;
> > > > +  int askpass = 0;
> > > > +  char *part = NULL;
> > > >
> > > >    dev = grub_cryptodisk_get_by_source_disk (source);
> > > >
> > > > @@ -1017,21 +1019,51 @@ grub_cryptodisk_scan_device_real (const char *name,
> > > >        return grub_errno;
> > > >      if (!dev)
> > > >        continue;
> > > > -
> > > > -    err = cr->recover_key (source, dev, cargs);
> > > > -    if (err)
> > > > -    {
> > > > -      cryptodisk_close (dev);
> > > > -      return err;
> > > > -    }
> > > > +
> > > > +    if (cargs->key_len == 0)
> > >
> > > I am OK with "if (!cargs->key_len)" for all kinds of numeric values...
> > >
> > > > +      {
> > > > +	/* Get the passphrase from the user, if no key data. */
> > > > +	askpass = 1;
> > > > +	if (source->partition)
> > >
> > > ...but not for the pointers and enums.
> > >
> > > s/if (source->partition)/if (source->partition != NULL)/
> > >
> > > > +	  part = grub_partition_get_name (source->partition);
> > > > +	grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> > > > +		     source->partition ? "," : "", part ? : "",
> > >
> > > s/source->partition ? "," : ""/source->partition != NULL ? "," : ""/
> > >
> > > s/part ? : ""/part != NULL ? part : "NO NAME"/?
> >
> > For completeness, I missed a part of your suggestion in my original
> > response. I don't believe we should use "NO NAME" because a part ==
> > NULL means that the source device is not a partition (or that
> > grub_partition_get_name fails, which only happens if grub_malloc
> > fails). So the empty string is more appropriate. I could add an extra
> 
> ... but the problem with empty string is it is invisible for the user.
> That is why I do not like it.

That's the whole point though. For the majority of cases where part ==
NULL a whole disk is being attempted to be decrypted, so there is no
partition. In this case, you want the third %s to be empty. Only in the
extremely rare case that a partition is being attempted and we have a
grub_malloc failure in grub_partition_get_name does the empty string
for the third %s become undesirable.

Anyway, the next version will address this.

> > tertiary operator to select "NO NAME" (or better "UNKNOWN"?) if
> 
> I concur.
> 
> > source->partition != NULL. I think this should be done in a different
> > patch though.
> 
> If you wish go ahead.
> 
> Daniel

Glenn

