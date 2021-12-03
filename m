Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mtFjs-00044L-PY
	for mharc-grub-devel@gnu.org; Fri, 03 Dec 2021 16:05:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37404)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtFjf-00042x-Ft
 for grub-devel@gnu.org; Fri, 03 Dec 2021 16:04:57 -0500
Received: from [2607:f8b0:4864:20::82e] (port=37663
 helo=mail-qt1-x82e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtFja-0000DC-Cd
 for grub-devel@gnu.org; Fri, 03 Dec 2021 16:04:49 -0500
Received: by mail-qt1-x82e.google.com with SMTP id f20so4676931qtb.4
 for <grub-devel@gnu.org>; Fri, 03 Dec 2021 13:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Ldt2Uh5jhmDj9ttIR1PjTUw+lOJb0EQBAlJhvMRITh8=;
 b=qLoHQone92sCCy0V3D1rJeHvE5ZVK/jwfjsYLlYCbLkeXu2MleBl/8gPoRaXT3jwuh
 NC75Tue0RNVNUjGg+CmMsDdQuidnKsDxYyS39WUBvRughSmo74tv57tNxUtTJGq+ChB4
 U8a2Yy9SdRaugc23/IzxG366TEQ1yI7I/FqLIiK1TZ6LGc9sD4DW2H4y1u6AsahIUNhx
 RKqDk3F21Y14YY4ES8wnuLVVu0mmwBRmQtAKwnxTkyXTH9NEEiIu7iZADZ5frvp/zc9c
 LUmH+QpLnjxa3snK9IAxBtYZ94EhFKVwIkGxxLVZ28Ytt/oR2qxiCpk2cEGteS1f9Vzn
 Ti+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Ldt2Uh5jhmDj9ttIR1PjTUw+lOJb0EQBAlJhvMRITh8=;
 b=CX3L04eT99JvSSsZuJ6yNauw5k4w7na+MzSiFnYcQVtFd2eC18o4cy0xtlGDKBoStm
 cvoZw3D045ya8Meh68OFX5V8qFfJt8nvKVTtcEnrHy+W9Y9KWld4jB9VTt7I2l0GEclj
 55pfYVT9BXG7opB5QtFzVUOZPLCA3MxuN3iX6f6qpZUtyLKui1FGavkDzmJpIOJlqsJB
 nsYRoAKVMW8yy8bbxTpdI3VX6MYoOFPpapY3GRglOGdzrbV1iRYc3TjEOdVpgxfwzUUL
 imFGoBT1/Hod4+I5GERzNIRbiGqU6+qr5pObbZZxD0cWn3OWssRryfxcTKNb435KHQJF
 4QLw==
X-Gm-Message-State: AOAM530Gm96nin45lGgDIp2Ng+hGjjbb2ovWcGeszr0mHB5ZvAEDNLbj
 yA9Tq7fI1/mQ1BOx/Rk1fChtvK5Il/xR2g==
X-Google-Smtp-Source: ABdhPJypSkvc4DyMbOv64HUGMbdcxkgzxDq0x/HpkPjqSi3pOZAZVAfBBj8fcSY9cLlxZB7BNACBwg==
X-Received: by 2002:a05:622a:1055:: with SMTP id
 f21mr23025818qte.421.1638565482818; 
 Fri, 03 Dec 2021 13:04:42 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id k23sm2932184qtm.49.2021.12.03.13.04.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 03 Dec 2021 13:04:42 -0800 (PST)
Date: Fri, 3 Dec 2021 15:04:36 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v3 2/4] cryptodisk: Refactor password input out of
 crypto dev modules into cryptodisk
Message-ID: <20211203150436.3336812b@crass-HP-ZBook-15-G2>
In-Reply-To: <20211117191021.w5vyszykvidnhnbt@tomti.i.net-space.pl>
References: <cover.1634081029.git.development@efficientek.com>
 <65a18c5e8b6483833996b9264017c856c90c17a1.1634081029.git.development@efficientek.com>
 <20211117191021.w5vyszykvidnhnbt@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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
X-List-Received-Date: Fri, 03 Dec 2021 21:04:59 -0000

On Wed, 17 Nov 2021 20:10:21 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Oct 12, 2021 at 06:26:27PM -0500, Glenn Washburn wrote:
> > The crypto device modules should only be setting up the crypto devices and
> > not getting user input. This has the added benefit of simplifying the code
> > such that three essentially duplicate pieces of code are merged into one.
> 
> Mostly nitpicks below...
> 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 52 ++++++++++++++++++++++++++++++-------
> >  grub-core/disk/geli.c       | 26 ++++---------------
> >  grub-core/disk/luks.c       | 27 +++----------------
> >  grub-core/disk/luks2.c      | 26 ++++---------------
> >  include/grub/cryptodisk.h   |  1 +
> >  5 files changed, 57 insertions(+), 75 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 577942088..a5f7b860c 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -1001,9 +1001,11 @@ grub_cryptodisk_scan_device_real (const char *name,
> >  				  grub_disk_t source,
> >  				  grub_cryptomount_args_t cargs)
> >  {
> > -  grub_err_t err;
> > +  grub_err_t ret = GRUB_ERR_NONE;
> >    grub_cryptodisk_t dev;
> >    grub_cryptodisk_dev_t cr;
> > +  int askpass = 0;
> > +  char *part = NULL;
> >
> >    dev = grub_cryptodisk_get_by_source_disk (source);
> >
> > @@ -1017,21 +1019,51 @@ grub_cryptodisk_scan_device_real (const char *name,
> >        return grub_errno;
> >      if (!dev)
> >        continue;
> > -
> > -    err = cr->recover_key (source, dev, cargs);
> > -    if (err)
> > -    {
> > -      cryptodisk_close (dev);
> > -      return err;
> > -    }
> > +
> > +    if (cargs->key_len == 0)
> 
> I am OK with "if (!cargs->key_len)" for all kinds of numeric values...
> 
> > +      {
> > +	/* Get the passphrase from the user, if no key data. */
> > +	askpass = 1;
> > +	if (source->partition)
> 
> ...but not for the pointers and enums.
> 
> s/if (source->partition)/if (source->partition != NULL)/
> 
> > +	  part = grub_partition_get_name (source->partition);
> > +	grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> > +		     source->partition ? "," : "", part ? : "",
> 
> s/source->partition ? "," : ""/source->partition != NULL ? "," : ""/
> 
> s/part ? : ""/part != NULL ? part : "NO NAME"/?

For completeness, I missed a part of your suggestion in my original
response. I don't believe we should use "NO NAME" because a part ==
NULL means that the source device is not a partition (or that
grub_partition_get_name fails, which only happens if grub_malloc
fails). So the empty string is more appropriate. I could add an extra
tertiary operator to select "NO NAME" (or better "UNKNOWN"?) if
source->partition != NULL. I think this should be done in a different
patch though.

Glenn

