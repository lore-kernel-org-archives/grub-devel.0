Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kgGIL-0008Dt-Ia
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2020 18:58:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kgGIJ-0008Dj-UF
 for grub-devel@gnu.org; Fri, 20 Nov 2020 18:58:23 -0500
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:38011)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kgGIH-0000IU-P1
 for grub-devel@gnu.org; Fri, 20 Nov 2020 18:58:23 -0500
Received: by mail-wr1-x443.google.com with SMTP id p8so12598571wrx.5
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 15:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=C/nSps6w5JDlda5aw4bvI+Sq5FjUQQFYWAdWriALfT8=;
 b=OFVsjlbIIrEmqdvL9IhWcDkByVzdBVDrHdZaYriFvT/0fnHjDp+xP4pGxCQKJ9sYzn
 D9FNqFrZ/88OAjDxcH6yWDCFHvl2sj7uxYi92Cj0LcWGVmmYXxIxx8IDKkUHJxBwklTv
 7caLVJb1OWDGH1mbduK2W7IHslfNTDSjnUMKwj+sh/WU/455WL9LLNzQDzn2AHJ2HL+h
 w0n7KlRIAM9IdHpLKYXZKI1OdK49bZCW0Q2HFMXRDLjBE9mpyf99ccV4Ypc3K2Al5bfL
 OOPGOoAvdxzYvow9WhZpzoaxLa9cXkcEZJYtGc2jpSmadGWgWsUT33U0hcuhecykIVYm
 wurg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=C/nSps6w5JDlda5aw4bvI+Sq5FjUQQFYWAdWriALfT8=;
 b=dV86cyJQs7ebVq/dD47tLLjHNhww+jLWAWO5P2n6e9wYG2QYMBQMoOjNXFCeFv/Kz7
 oPsfdLOt+Wp6p8v96onCcdE12LMsUWzdKH0OJPkBcKk7PRGS5ZVFC+yzDklk/o1C4wok
 66/G8kbehQ593PATJmffPHgoJrJB3n/OFZEHtSmuEHaHoBjRCh9gcb09m2UWr+jMfI8a
 IO6ILv6VlR9k543mtnxgL3vAWlcn5LRlkDoJEETH58u2TFYt7igFowcpc9r5JpxGHBNL
 SMesu6FyGLyLFl4nouI+2v47Ku5mMX+c1z2urJc9sQp1JE7hjP8KJy8jaQq/YzxeL4BL
 neSQ==
X-Gm-Message-State: AOAM533BX3HROfsHiRATQb92pMnGGvg5yQSSz86OmiurhKwCdcPym6iL
 PUCC/4+b/RWoxBBOEA6us37c5A==
X-Google-Smtp-Source: ABdhPJwY4Rls+ok1vIfQxvGR0u3TE6sLdISn3A56UsML6gbkM6YLSsWfHQ1rItyXccVC2k7Vrus7Cw==
X-Received: by 2002:adf:ea50:: with SMTP id j16mr18557513wrn.283.1605916699700; 
 Fri, 20 Nov 2020 15:58:19 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id o2sm6705756wrv.4.2020.11.20.15.58.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Nov 2020 15:58:19 -0800 (PST)
Date: Fri, 20 Nov 2020 17:58:06 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 14/15] luks2: Better error handling when setting up
 the cryptodisk.
Message-ID: <20201120175806.06587fbe@crass-HP-ZBook-15-G2>
In-Reply-To: <20201120202410.qyh2dxujffxwfosq@tomti.i.net-space.pl>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
 <f0758a06f033a49e19ecc0d862b668f1c748576b.1604723348.git.development@efficientek.com>
 <20201117142608.56ubfsgrfxlkkekg@tomti.i.net-space.pl>
 <20201120024453.795fde23@crass-HP-ZBook-15-G2>
 <20201120202410.qyh2dxujffxwfosq@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::443;
 envelope-from=development@efficientek.com; helo=mail-wr1-x443.google.com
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
X-List-Received-Date: Fri, 20 Nov 2020 23:58:24 -0000

On Fri, 20 Nov 2020 21:24:10 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 20, 2020 at 02:44:53AM -0600, Glenn Washburn wrote:
> > On Tue, 17 Nov 2020 15:26:08 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > On Fri, Nov 06, 2020 at 10:44:34PM -0600, Glenn Washburn wrote:
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > ---
> > > >  grub-core/disk/luks2.c | 70
> > > > +++++++++++++++++++++++++++++++++++++++--- include/grub/misc.h
> > > >   | 2 ++ 2 files changed, 67 insertions(+), 5 deletions(-)
> > > >
> > > > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > > > index 4a4a0dec4..751b48d6a 100644
> > > > --- a/grub-core/disk/luks2.c
> > > > +++ b/grub-core/disk/luks2.c
> > > > @@ -600,9 +600,16 @@ luks2_recover_key (grub_disk_t source,
> > > >        goto err;
> > > >      }
> > > >
> > > > +  if (source->total_sectors == GRUB_DISK_SIZE_UNKNOWN)
> > > > +    {
> > > > +      ret = grub_error (GRUB_ERR_BUG, "not a luks2 device");
> > > > +      goto err;
> > > > +    }
> > > > +
> > > >    /* Try all keyslot */
> > > >    for (i = 0; i < size; i++)
> > > >      {
> > > > +      grub_errno = GRUB_ERR_NONE;
> > > >        ret = luks2_get_keyslot (&keyslot, &digest, &segment,
> > > > json, i); if (ret)
> > > >  	goto err;
> > > > @@ -617,13 +624,66 @@ luks2_recover_key (grub_disk_t source,
> > > >
> > > >        /* Set up disk according to keyslot's segment. */
> > > >        crypt->offset_sectors = grub_divmod64 (segment.offset,
> > > > segment.sector_size, NULL);
> > > > -      crypt->log_sector_size = sizeof (unsigned int) * 8
> > > > -		- __builtin_clz ((unsigned int)
> > > > segment.sector_size) - 1;
> > > > +      crypt->log_sector_size = grub_log2ull
> > > > (segment.sector_size);
> > >
> > > This change does not belong to this patch.
> >
> > I'll put it in a new patch.
> 
> Thanks!
> 
> > > >        if (grub_strcmp (segment.size, "dynamic") == 0)
> > > > -	crypt->total_sectors = (grub_disk_get_size (source) >>
> > > > (crypt->log_sector_size - source->log_sector_size))
> > > > -			       - crypt->offset_sectors;
> > > > +	{
> > > > +	  /* Convert source sized number of sectors to
> > > > cryptodisk sized sectors */
> > > > +	  crypt->total_sectors = source->total_sectors >>
> > > > (crypt->log_sector_size - source->log_sector_size);
> > >
> > > If you add the other checks could you also add the following
> > > check: crypt->log_sector_size >= source->log_sector_size ?
> >
> > Why should this be a constraint? I could add it, but I don't see the
> > problem when crypt->log_sector_size < source->log_sector_size.
> 
> Is it possible and supported? 

Why shouldn't it be possible?  LUKS doesn't care about the underlying
sector size of the disk its on.  What is the underlying sector size for
a LUKS volume in a file on a file system with 2k block size on a disk
with 4k sector sizes?  Its all just a stream of bytes to LUKS.  We use
the cryptodisks sector size to determine how to decrypt it, which is
why it matters for grub.  But the source disk sector size adds no
constraints on LUKS nor the cryptodisk.  We just have to translate
between the two occasionally.  Its certainly supported by the linux
implementation of LUKS.  This is a good candidate to add to my tests.

> If yes OK but then I think the result of
> (crypt->log_sector_size - source->log_sector_size) has limited set of
> values which do not overflow/underflow crypt->total_sectors.

Yes, that is problematic in the context of the bit shifts that are being
done, which do not work as desired when the right operand is negative.
I'm refactoring this patch to remove that constraint.

> [...]
> 
> > > By the way, may I ask you to stop adding full stop to the end of
> > > email subject?
> >
> > If I understand correctly, you dislike periods ('.') at the end of
> > the
> 
> Yep!
>
> > email subject line.  I can not add them.  What do you dislike about
> > them there? (extra superfluous character?)
> 
> Yeah, extra superfluous character which should not be there.
> 
> Daniel

I just got it, its really that there should be no periods at the end of
the first line of the commit message.  I'll take care of that.

Glenn

