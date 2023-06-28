Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEcou-0007pZ-5r
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 17:35:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEcop-0007ob-BR
 for grub-devel@gnu.org; Wed, 28 Jun 2023 17:35:19 -0400
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEcol-0002Hv-P7
 for grub-devel@gnu.org; Wed, 28 Jun 2023 17:35:18 -0400
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-4718f761333so5612e0c.0
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 14:35:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687988113;
 x=1690580113; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=JGTYj8Ouzef2UuNogOsImB8sf8ltQviYBhHODMr2Zk8=;
 b=bXpm7gt2WCT2TzhnAASRBis6EBLoJOiFRYmrsX8eToWgypyp+FOr8CnZz4Ri/ZBr50
 CfI/arkRvJ3+sJilyiQ8bDNCL23xRZwXDW9dvrCaZpsYjhET0iCIsOQu8Z8t+JY7CXia
 cN4E1b+jAQKb7aeF81/IRhCdRwvMQ6Ceo+2h0iyA+hIrn7ru2KsiSALesbBR83Raku/h
 SE0RE2NHIWNvwmIKitseZxHshgJmgMNJspvE12VbqI8ucoy0oDbF/0SH8yFbRn7j0sEL
 KXQQVHBr77HMC6b1TjuHNkWPSWHmxPaFKvXMXkTHICg1o00PM9hFzQlM3tNh9TaFdy5b
 Y43Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687988113; x=1690580113;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=JGTYj8Ouzef2UuNogOsImB8sf8ltQviYBhHODMr2Zk8=;
 b=FU4wA1fEFW4I5LzoEG86ZkpvRNrIgAWaGVMzLbzvfbpUzLqP/6uTLXIMdRV+rrDQGf
 RW8HtmHbT4IbmyH2ZfvQvx9TLg4zI8gJisoHSVXhVCJ0B7Q7B0PuoDOAP6dganrO4dkz
 4xvmYc7CCp3WWo7/HeDBoIKyuGI3E/K+4TdEhtRsT2vYZV3c4dqJY2c7kqr+rXIwv0Ty
 ryZEgIGHFZlGXE5IosQbltDS+aYP1OvpOuUjbtHOzy9PZT6NiK6YQdxb641gM0s/UXP1
 7X7rwgLwrWFzCAiaPfXMkZsOZuTOTfrf3YJThaDEZTTgC/TI7BvAIkv7NW1UBrUQCwHB
 3/fQ==
X-Gm-Message-State: AC+VfDyx5bibks6mDxsXgGrQlKYKksoGPhbYDdr/YVgrKQDjedG9Ha6U
 wFvUAwkK1udSHkkOo1Goo7Y+PQ==
X-Google-Smtp-Source: ACHHUZ7aMLlNOGPHEHwHxeCsN8F6WnydWM4eggVf9U3ICg/0lIGb1WblZyK6Y1RBqa0beWj7zivbhw==
X-Received: by 2002:a1f:c843:0:b0:463:12f:d38e with SMTP id
 y64-20020a1fc843000000b00463012fd38emr19092175vkf.1.1687988113031; 
 Wed, 28 Jun 2023 14:35:13 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 145-20020a1f1997000000b0046e0437fc8dsm2093596vkz.30.2023.06.28.14.35.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 14:35:12 -0700 (PDT)
Date: Wed, 28 Jun 2023 16:35:03 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] luks2: Add support for LUKS2 in (proc)/luks_script
Message-ID: <20230628163503.34591ec9@crass-HP-ZBook-15-G2>
In-Reply-To: <20230208183919.j35aeujejlcurnhp@tomti.i.net-space.pl>
References: <20230205070531.1951868-1-development@efficientek.com>
 <20230208183919.j35aeujejlcurnhp@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2e;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2e.google.com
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
X-List-Received-Date: Wed, 28 Jun 2023 21:35:20 -0000

On Wed, 8 Feb 2023 19:39:19 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sun, Feb 05, 2023 at 01:05:31AM -0600, Glenn Washburn wrote:
> > The sector size in bytes is added to each line and it is allowed to be 5
> > decimal digits long, which covers the most common cases of 512 and 4096
> > byte sectors with space for an additional digit as future-proofing. The
> > size allocation is updated to reflect this additional field, allow up to
> > 5 characters and 1 space added.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 28 ++++++++++++++++++++--------
> >  1 file changed, 20 insertions(+), 8 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 34b67a705f..f2c8c8d3fe 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -1478,12 +1478,22 @@ luks_script_get (grub_size_t *sz)
> >    *sz = 0;
> >
> >    for (i = cryptodisk_list; i != NULL; i = i->next)
> > -    if (grub_strcmp (i->modname, "luks") == 0)
> > +    if (grub_strcmp (i->modname, "luks") == 0 ||
> > +	grub_strcmp (i->modname, "luks2") == 0)
> >        {
> > -	size += sizeof ("luks_mount ");
> > +	size += grub_strlen (i->modname);
> > +	size += sizeof ("_mount");
> >  	size += grub_strlen (i->uuid);
> >  	size += grub_strlen (i->cipher->cipher->name);
> > -	size += 54;
> > +	/*
> > +	 * Add space in the line for (in order) spaces, cipher mode, cipher IV
> > +	 * mode, sector offset, sector size and the trailing newline. This is
> > +	 * an upper bound on the size of this data. There are 16 extra bytes
> > +	 * in an earlier version of this code that are unaccounted for. It is
> > +	 * left in the calculations in case it is needed. At worst, its short-
> > +	 * lived wasted space.
> > +	 */
> > +	size += 5 + 5 + 8 + 20 + 5 + 1 + 16;
> >  	if (i->essiv_hash)
> >  	  size += grub_strlen (i->essiv_hash->name);
> >  	size += i->keysize * 2;
> > @@ -1496,16 +1506,18 @@ luks_script_get (grub_size_t *sz)
> >    ptr = ret;
> >
> >    for (i = cryptodisk_list; i != NULL; i = i->next)
> > -    if (grub_strcmp (i->modname, "luks") == 0)
> > +    if (grub_strcmp (i->modname, "luks") == 0 ||
> > +	grub_strcmp (i->modname, "luks2") == 0)
> >        {
> >  	unsigned j;
> >  	const char *iptr;
> > -	ptr = grub_stpcpy (ptr, "luks_mount ");
> > +	ptr = grub_stpcpy (ptr, i->modname);
> > +	ptr = grub_stpcpy (ptr, "_mount ");
> >  	ptr = grub_stpcpy (ptr, i->uuid);
> >  	*ptr++ = ' ';
> > -	grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ", i->offset_sectors);
> > -	while (*ptr)
> > -	  ptr++;
> > +	ptr += grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ",
> > +			      i->offset_sectors);
> 
> You, OK not you :-), blindly assume offset_sectors is 64-bit long. Today
> it is but in the future it may not. May I ask you to define PRIuGRUB_DISK_ADDR,
> etc. properly and fix the problem here and in the other places if needed?

Ok, I've added this in a recent patch.

> 
> > +	ptr += grub_snprintf (ptr, 7, "%d ", 1 << i->log_sector_size);
> 
> Ugh... Simple "grep -Ir log_sector_size include" revealed we use
> different types in different places for log_sector_size. The most
> worrying for me are include/grub/disk.h and include/grub/cryptodisk.h.
> OK, probably it is not big problem here but I would prefer if we
> are consistent all over the place. I think it would be good to do
> "typedef grub_uint32_t grub_disk_secs_t" and use grub_disk_secs_t
> consistently everywhere. Could you do that? Of course it can be
> a separate patch set...

I agree consistency is a good thing. In this case, I don't see it
realistically posing any problems. Keeping in mind that what we are
talking about here is the log() base 2 of the sector size, a terabyte
sector size will have a log of 40. This fits in 6 bits. To have a log
sector size larger than 8 bits you're talking about an unbelievably
large number. And this is the sector size we're talking about here. So
we could have this be represented in an 8-bit char and not expect it to
be an issue for at least several centuries.

I'm don't quite see the point of "typedef grub_uint32_t
grub_disk_secs_t" with regards to the log sector size, unless you're
wanting it to be used in conjunction with (1 << log_sector_size). Are
you concerned with that shift overflowing the "%d"?

Glenn

