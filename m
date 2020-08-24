Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kA49E-0000Rx-Gv
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2020 00:31:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41968)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kA49C-0000RW-PC
 for grub-devel@gnu.org; Mon, 24 Aug 2020 00:31:54 -0400
Received: from mail-qv1-xf43.google.com ([2607:f8b0:4864:20::f43]:34449)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kA49A-000338-Gi
 for grub-devel@gnu.org; Mon, 24 Aug 2020 00:31:54 -0400
Received: by mail-qv1-xf43.google.com with SMTP id t6so3213694qvw.1
 for <grub-devel@gnu.org>; Sun, 23 Aug 2020 21:31:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=trkEG6zgSmfxwtZZDbBgwB2rLRqiNjS3Q00oSBE/xxM=;
 b=pQiBp8fbr8yIitxlg44yZ+EVyj0z4oTFvIZEq5p7WsU95bZmeBiNlJIdF5MG+5dtPn
 RPrg9Y3ficFXk4dn1sdjuMeH+0ETcwG0aLio0C+epXkNk+XDqA9ww+rIvQIheRtMrwYa
 yZw+yzcX+iratW6Bkea1N5GHNyzi8Jo45T6CPfrE9P11QA8tmdZhcST4/frY6WUR4pRt
 ihz+YroTJdaxd83ruNnm9OWU9YD5azS+xamyKHkdHjAkpteYxG6FqX0WD6NENYut6bZj
 ZlHaUXFQ5gqEgFbooYxo/NhGXULaXEmG8A/LkvCxVsi9JcwhPp3qHe/2AEbGfeewL26U
 47HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=trkEG6zgSmfxwtZZDbBgwB2rLRqiNjS3Q00oSBE/xxM=;
 b=bmpF5+j3yg9d78PScr8psqZm73zarihZPYEhcBUovo3VeNujbaGnpjOyl3soBeNcll
 KRwxmAK84sdfF0cIgRN4h9jurGpsnLnuVYuMsBHzPkLn4u6pPny2DzG4Lyji8FjqtpJY
 ugdzzXJXAqoq7msKCbVY6rDxm6i2TDQy6U5MphqYroSycEh6ezfvgI5QicwAZUhk8vDr
 A6Inc0DxeFE/HGabli0m2xNu/0fz3GtM3+PKT5SQMnDDb3yNBcZLzvRSw1dEmlbVm0e0
 NNUhC4DN8jSS6Fo2bK1qSfHzHqRenR9A5+K1Jlp1SFQ0n4wYSCJAkdL0AcONjAm8uj9K
 tCQg==
X-Gm-Message-State: AOAM533fhTjdQMlAEssHfZBFSyDhgqFfNdMzoiXmwsMvXWJDwweYXMaD
 MLKb76TsRGmJD7O6bAvP76pJXqOwuEherg==
X-Google-Smtp-Source: ABdhPJysP5mqrjcbR5iPRae5SavdAZkikoFH9QcecHFoOB0JrledJgdzh5vsthqlffat1GHE+ZejOQ==
X-Received: by 2002:a05:6214:542:: with SMTP id
 ci2mr3178862qvb.7.1598243511159; 
 Sun, 23 Aug 2020 21:31:51 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id x2sm5828036qki.46.2020.08.23.21.31.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 23 Aug 2020 21:31:51 -0700 (PDT)
Date: Sun, 23 Aug 2020 23:31:46 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [CRYPTO-LUKS v1 03/19] cryptodisk: Incorrect calculation of
 start sector for grub_disk_read in grub_cryptodisk_read.
Message-ID: <20200823233146.0ca4278f@crass-HP-ZBook-15-G2>
In-Reply-To: <20200823103903.GB100475@ncase.pks.im>
References: <cover.1596196383.git.development@efficientek.com>
 <87e472bcc95950cacefcf9ca60b1ae192d65b748.1596196383.git.development@efficientek.com>
 <20200823103903.GB100475@ncase.pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f43;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf43.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Mon, 24 Aug 2020 04:31:55 -0000

On Sun, 23 Aug 2020 12:39:03 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Fri, Jul 31, 2020 at 07:01:44AM -0500, Glenn Washburn wrote:
> > Here dev is a grub_cryptodisk_t and dev->offset is offset in
> > sectors of size native to the cryptodisk device. The sector is
> > correctly transformed into native grub sector size, but then added
> > to dev->offset which is not transformed. It would be nice if the
> > type system would help us with this.
> > 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> > 
> > diff --git a/grub-core/disk/cryptodisk.c
> > b/grub-core/disk/cryptodisk.c index d8f66e9ef..2791a4870 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -757,8 +757,8 @@ grub_cryptodisk_read (grub_disk_t disk,
> > grub_disk_addr_t sector, size, sector, dev->offset);
> >  
> >    err = grub_disk_read (dev->source_disk,
> > -			(sector << (disk->log_sector_size
> > -				   - GRUB_DISK_SECTOR_BITS)) +
> > dev->offset, 0,
> > +			((sector + dev->offset) <<
> > (disk->log_sector_size
> > +						   -
> > GRUB_DISK_SECTOR_BITS)), 0, size << disk->log_sector_size, buf);
> >    if (err)
> >      {
> 
> So for LUKS2, we initialize `crypt->offset` with `crypt->offset =
> grub_divmod64 (segment.offset, segment.sector_size, NULL)` where
> `segment.offset` is the offset in bytes and `segment.sector_size` is
> the sector size. So yup, it's in sectors.
> 
> For LUKS1, we do `newdev->offset = grub_be_to_cpu32
> (header.payloadOffset)`, which also is in sectors of 512 bytes.
> 
> So the fix does seem correct to me, but I think it's incomplete as
> we'd have to do the same for `grub_cryptodisk_write`.

Yep, good catch. I didn't even think to check for grub_cryptodisk_write
since I tend to think of grub as read-only.  I'm actually not sure how
to trigger a disk write in grub.  The only thing that comes to mind is
I think there's a way to set some partition flags.  

> Out of curiosity: did you test these changes?

Yes, these changes have definitely been tested.  In fact, I found these
bugs precisely because I was trying to get grub to decrypt my LUKS2
device which has a 4096 byte sector size.  Feeling like I wasn't
getting much traction on my patches, I wrote the CRYPTOMOUNT-TEST patch
series to allow independent verification of the bugs and my fixes.
There are a series of tests for block sizes 1024, 2048, and 4096 which
all are successful for me (all the sector size fixes are needed).

Now that I'm looking at grub_cryptodisk_read again, it looks like the
GRUB_UTIL part doesn't even take in to account the offset.  So that's
probably not working either.  I'm not exactly sure how to test that
code right yet either.

> The offset should always
> be a positive number, except with a detached header. So wouldn't we
> always have hit this bug if this behaviour was indeed wrong?

Yes, offset can only be zero in a detached header scenario.  The key
here to why this issue was never hit is because LUKS1 and grub
native disks have a hardcoded 512-byte sector size (ie.
disk->log_sector_size == GRUB_DISK_SECTOR_BITS == 9 ).  So
(disk->log_sector_size - GRUB_DISK_SECTOR_BITS) == 0 and x << 0 == x.
Effectively, the bit shift was always a noop and still is for 512-byte
sector cryptodisks, which is why the LUKS2 support also works in the
default sector-size case of 512-bytes.

Glenn


