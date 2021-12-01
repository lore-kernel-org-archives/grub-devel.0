Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msXlZ-0007ww-GJ
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2021 17:07:53 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52078)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msXlY-0007wm-L3
 for grub-devel@gnu.org; Wed, 01 Dec 2021 17:07:52 -0500
Received: from [2607:f8b0:4864:20::72c] (port=39759
 helo=mail-qk1-x72c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msXlT-0006DQ-G3
 for grub-devel@gnu.org; Wed, 01 Dec 2021 17:07:52 -0500
Received: by mail-qk1-x72c.google.com with SMTP id b67so32679155qkg.6
 for <grub-devel@gnu.org>; Wed, 01 Dec 2021 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=PeuyIxe7jrX+o5DO0VFwv83oYfM0QwfHepUuUO+H8s0=;
 b=xNP8E1iUsyT28MTlQBQDxUgIO4YH0+mQe+VYSfpPNfE7OVFrgxLzVZxVwsX0eiihq0
 /Y84A8KcqOUBtpItegYfnzKOdpd7fvxKYhB0UuhInKJ74+wHRcoYRkKiXHFCeHJIpugq
 mOpeNADK1KOXnQMDl3M5ixCqrifAvPFs35jVm9BdQBJ3x2PYaReZZSC1XXjrk80kktuw
 pAqaVZ1mRPKdVLW4rjmfGG75IWmfqYYSl9MxiSY2p5jg2zJyH1MfdF8Eg1o/dXhHkZrr
 W+TyH2EeAT5mtxCrAf7oCtGikEU5lytendph1LmVyTmZVuZEbExKqyWnBcWAGxeP3Ujo
 hQKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=PeuyIxe7jrX+o5DO0VFwv83oYfM0QwfHepUuUO+H8s0=;
 b=XZ1kd26stpVDRC83CEth5I2Drqmd5AFmN8QgnfyWOvn2PoOG/f/LIFVfFadSuPx9X6
 bPxIOlcMLiszFyaY8u7mf7VbyioxHHjSc47vZgO6FIrkmflVuePVkcYxHuuWwbHXUo9z
 B0jo5W0N0cGbuU4plwr7BqfxGGbkcaOsZXShBei4kHQ5pZYFyOvIxjgka+PJ8k7pO9T8
 6nsi68kiBz8PvgQYS8VhPwhEa0DXLKf+WNryb76kp0AXT6P7joNuPGlW11YC6w3Ko3Wz
 nKINA2XysWnDMZWeXbR2Ug7x1wUD9mR8en6p7McnI3ynFRKjUH8qEXH44vSi4vNbZNO0
 42BA==
X-Gm-Message-State: AOAM533XD0WcFX++2xOFjPtXl0JZ/6jl+btBfK79AA8S7I82mfVyJY8Y
 qq7A+Z3Gf2SS+nzf0gETPoTcAo6N8lde5Q==
X-Google-Smtp-Source: ABdhPJy7sukCNo4LX10vSIpbBGhC+6EQWtBaF1eDYgHeyGT2eH5ZHW/PvKA1HlGm6oh0u8ujvqmF1A==
X-Received: by 2002:a05:620a:d95:: with SMTP id
 q21mr8991160qkl.178.1638396466282; 
 Wed, 01 Dec 2021 14:07:46 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id m20sm591527qtx.39.2021.12.01.14.07.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Dec 2021 14:07:46 -0800 (PST)
Date: Wed, 1 Dec 2021 16:07:39 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, Denis 'GNUtoo'
 Carikli <GNUtoo@cyberdimension.org>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v3 3/4] cryptodisk: Move global variables into
 grub_cryptomount_args struct
Message-ID: <20211201160739.67478a2c@crass-HP-ZBook-15-G2>
In-Reply-To: <YZDdP9mTMC3XalkB@ncase>
References: <cover.1634081029.git.development@efficientek.com>
 <fed38b3dc76fdbc70d4d0907715211c30aa9bc06.1634081029.git.development@efficientek.com>
 <YZDdP9mTMC3XalkB@ncase>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72c
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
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
X-List-Received-Date: Wed, 01 Dec 2021 22:07:52 -0000

On Sun, 14 Nov 2021 10:56:15 +0100
Patrick Steinhardt <ps@pks.im> wrote:

> On Tue, Oct 12, 2021 at 06:26:28PM -0500, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 26 +++++++++-----------------
> >  grub-core/disk/geli.c       |  9 ++++-----
> >  grub-core/disk/luks.c       | 11 +++++------
> >  grub-core/disk/luks2.c      |  6 +++---
> >  include/grub/cryptodisk.h   | 10 ++++++++--
> >  5 files changed, 29 insertions(+), 33 deletions(-)
> > 
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index a5f7b860c..5b38606ed 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -984,9 +984,6 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
> >  
> >  #endif
> >  
> > -static int check_boot, have_it;
> > -static char *search_uuid;
> > -
> >  static void
> >  cryptodisk_close (grub_cryptodisk_t dev)
> >  {
> > @@ -1014,7 +1011,7 @@ grub_cryptodisk_scan_device_real (const char *name,
> >  
> >    FOR_CRYPTODISK_DEVS (cr)
> >    {
> > -    dev = cr->scan (source, search_uuid, check_boot);
> > +    dev = cr->scan (source, cargs);
> >      if (grub_errno)
> >        return grub_errno;
> >      if (!dev)
> > @@ -1049,7 +1046,7 @@ grub_cryptodisk_scan_device_real (const char *name,
> >  
> >      grub_cryptodisk_insert (dev, name, source);
> >  
> > -    have_it = 1;
> > +    cargs->found_uuid = 1;
> >  
> >      goto cleanup;
> >    }
> > @@ -1091,7 +1088,7 @@ grub_cryptodisk_cheat_mount (const char *sourcedev, const char *cheat)
> >  
> >    FOR_CRYPTODISK_DEVS (cr)
> >    {
> > -    dev = cr->scan (source, search_uuid, check_boot);
> > +    dev = cr->scan (source, NULL);
> 
> If I didn't get this wrong, then all scan implementations
> unconditionally dereference the `grub_cryptomount_args_t` pointer.
> So why does this work, and shouldn't we pass down a struct which has the
> `search_uuid` and `check_boot` parameters properly set up?

I'm not sure that this does work, good catch. I don't have a setup to
test GRUB utils in conjunction with cryptodisk. If you do (or anyone
else does), testing would be greatly appreciated. Regardless, I believe
this is an issue.

My reading of the previous code is that search_uuid and check_boot are
not explicitly initialized here. The only reasonable conclusion I come
to is that they are initialized to zero by default by the compiler. So
I'll create a cargs struct with all fields initalized to zero and pass
that in. Does this sound good?

Glenn

