Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kl9XE-00076w-N5
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 06:46:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45830)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kl9XD-00075C-0W
 for grub-devel@gnu.org; Fri, 04 Dec 2020 06:45:59 -0500
Received: from mail-lj1-x244.google.com ([2a00:1450:4864:20::244]:42204)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kl9XA-0007br-U7
 for grub-devel@gnu.org; Fri, 04 Dec 2020 06:45:58 -0500
Received: by mail-lj1-x244.google.com with SMTP id f18so6237612ljg.9
 for <grub-devel@gnu.org>; Fri, 04 Dec 2020 03:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=PJR2Go7bp+ltkgeI5lHMOdvYPU78yccDY3SZMKhvrPI=;
 b=WWI1QC1ZXFrlRfRrOHNUhDRi1m2wxLCAlbdzFMmkpXtvoBu+J76AAyOmyXAUZ9CL94
 /MFr5Kymje61daKptxyyKKsv9dmsUseNhf9vNOSTZcUXNxzYDK9WdIW43gX1EWiUkBIH
 8rztuzfBxfWqOAz45ULGGVWwAHRzSNvbiiGL6UX2BrkU9Qg4Gxh/72Ko6LcEkRZ0SGkD
 On5gEE74wQSumb345M5rGZcsutcp7WIYBjMoSUkjAUsLUhlO2swF2Z0sJ96ODlJ98hgS
 28glxNKMBSsDnk0pYOxe+Iw9y/wf95BRR/g1i1ELTdoXY6D0D3UzPbhAp8m0PWCSxHzt
 IpzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=PJR2Go7bp+ltkgeI5lHMOdvYPU78yccDY3SZMKhvrPI=;
 b=iQTOvje1uNlkaTlOih2+zPItuPjAyxjKa0ewrxHTzV2qSyGeD9LxOWcFf+efwjw+xH
 g0NW0O+GVOi3I2k8FyjdzNxwOPj3ZofK4ci/+Bo0quAXgdCudUySzRMwqe6kJpJuuGKT
 oqsipTk8Dm6vA0DIZC2wMfCQI9DeZOuL+oP0nWxe0FZDc+o+PaJV/maScn3RFHd3Rnp1
 sfjrxdJd+Jro4E820XB0oErtM+P3kQcNBhVm5wyvoFlpuEk2kOACHhhTFLeFVLjhGVJQ
 VXor2ncswxvp3k7u6jdQe4Xnrs1ladFNlgE8lrn9Xkndw2BrRq2aN3NhBKaODQw8f3Oz
 1Q4g==
X-Gm-Message-State: AOAM532I1s0JaFiwjRxHnbwt3jhOOJzyGEsI4Kt+h2AeXk7pCVlIMD0g
 MpL3OGr8l+1acR8CA3XOnPVUvg==
X-Google-Smtp-Source: ABdhPJwcUbp9Ym6INzEy06YFcC1FwIDaiu2H9hZt20FA756Zym6kXcBR4BHgm63T4gNWm2GK4RksnA==
X-Received: by 2002:a05:651c:1341:: with SMTP id
 j1mr3267723ljb.385.1607082351385; 
 Fri, 04 Dec 2020 03:45:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id f27sm1563201lfq.188.2020.12.04.03.45.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2020 03:45:51 -0800 (PST)
Date: Fri, 4 Dec 2020 05:45:37 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loopback: Do not automaticaly replace existing loopback
 dev, error instead
Message-ID: <20201204054537.4e21e896@crass-HP-ZBook-15-G2>
In-Reply-To: <20201202143606.iqbzfxk3ug6bvf23@tomti.i.net-space.pl>
References: <20201127083624.3482953-1-development@efficientek.com>
 <20201127083624.3482953-2-development@efficientek.com>
 <20201202143606.iqbzfxk3ug6bvf23@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::244;
 envelope-from=development@efficientek.com; helo=mail-lj1-x244.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2020 11:45:59 -0000

On Wed, 2 Dec 2020 15:36:06 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 27, 2020 at 02:36:24AM -0600, Glenn Washburn wrote:
> > If there is a loopback device with the same name as the one to be
> > created, instead of closing the old one and replacing it with the
> > new one, return an error instead. If the loopback device was
> > created, its probably being used by something and just replacing it
> > may cause grub to loop forever. This fixes obvious problems like
> > `loopback d (d)/somefile'. Its not too onerous to force the user to
> > delete the loopback first with the `-d' switch.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/loopback.c | 15 +++++----------
> >  1 file changed, 5 insertions(+), 10 deletions(-)
> >
> > diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
> > index 0f58d8622..d77584855 100644
> > --- a/grub-core/disk/loopback.c
> > +++ b/grub-core/disk/loopback.c
> > @@ -98,18 +98,13 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt,
> > int argc, char **args) if (! file)
> >      return grub_errno;
> >
> > -  /* First try to replace the old device.  */
> > +  /* Check that a device with requested name does not already
> > exist.  */ for (newdev = loopback_list; newdev; newdev =
> > newdev->next) if (grub_strcmp (newdev->devname, args[0]) == 0)
> 
> Could you move this check before grub_file_open() call? Then you do
> not need to open and close file for nothing.

Good idea.

> > -      break;
> > -
> > -  if (newdev)
> > -    {
> > -      grub_file_close (newdev->file);
> > -      newdev->file = file;
> > -
> > -      return 0;
> > -    }
> > +      {
> > +	ret = grub_error(GRUB_ERR_BAD_ARGUMENT, "device name
> > already exists");
> > +	goto fail;
> > +      }
> >
> >    /* Unable to replace it, make a new entry.  */
> >    newdev = grub_malloc (sizeof (struct grub_loopback));
> 
> Daniel

Glenn

