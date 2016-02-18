Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWLi4-0006M4-Fw
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 05:21:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53934)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWLi1-0006JI-Ti
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:21:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWLhz-0004nS-Qo
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:21:17 -0500
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:35711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWLhz-0004mm-D9
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:21:15 -0500
Received: by mail-wm0-x22a.google.com with SMTP id c200so19168546wme.0
	for <grub-devel@gnu.org>; Thu, 18 Feb 2016 02:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=nStoD32unXXmUXzwq3sD2lGMi8t7cz5g2qPBtpjyXLg=;
	b=Dtyz489zdelPvC9KZL0gNvX+ob1mYztE13a5mjmUlrfdWc0xxLHRjxEUdgY/Exw9q3
	kI8MnZNX5+tpOymZ6eXtFcUzjWAQYlkCiZOpfHAMLUnUV3UQynXbpip70jzwJ1xuP7Xe
	Zg7rpzn2lHn0RRjoIJshs6/q9FTpaKKVLG9JI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=nStoD32unXXmUXzwq3sD2lGMi8t7cz5g2qPBtpjyXLg=;
	b=KjyqbfbfXGC6szTxGmN0iIZvsvCG+ZOaKFEUrV/5wpXB6KBjf9YyDShzqPtp2QySdA
	vQ4LMLfuCZSZp8OjJIC6ZKwSrZ17UT7ZlkoSWlntWqmDz44Of9K/wuVXhKNLjgsEFutV
	zuDXRCbb1fGOnHmt3YWSb/waaFMLqrMMS4P34tUeiGoS5Ra88YFg/cu4Pd6Ggel7d30C
	/reQo0aAX3j2KVnnYIMylxRihs+TQkkN6Q//vAk9kTAvfrFzPKUdra4Qf61I9OxptlzX
	5gQPGo0gn4fjbdv39zUoQwL/hZedi6QkwVnqpB3jKLoNFLg9mrhWHWe+IuvQw3u1mewE
	+5zw==
X-Gm-Message-State: AG10YOQNBeYcTmUwnxhcaLR5WLUq7TZVYQznJfWo58yOxREuz4AHZBGIBqGmp1bGufWMK7GI
X-Received: by 10.194.47.133 with SMTP id d5mr7158399wjn.87.1455790874469;
	Thu, 18 Feb 2016 02:21:14 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	g126sm2232349wmf.16.2016.02.18.02.21.13
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 18 Feb 2016 02:21:13 -0800 (PST)
Date: Thu, 18 Feb 2016 10:21:10 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efidisk: Respect block_io_protocol buffer alignment
Message-ID: <20160218102110.GF1159@bivouac.eciton.net>
References: <56C49E90.3070307@gmail.com>
	<1455738274-20469-1-git-send-email-leif.lindholm@linaro.org>
	<56C53C26.5000406@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <56C53C26.5000406@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
Cc: Jeremy Linton <jeremy.linton@arm.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2016 10:21:19 -0000

On Thu, Feb 18, 2016 at 06:36:06AM +0300, Andrei Borzenkov wrote:
> 17.02.2016 22:44, Leif Lindholm пишет:
> > Returned from the OpenProtocol operation, the grub_efi_block_io_media
> > structure contains the io_align field, specifying the minimum alignment
> > required for buffers used in any data transfers with the device.
> > 
> > Make grub_efidisk_readwrite() allocate a temporary buffer, aligned to
> > this boundary, if the buffer passed to it does not already meet the
> > requirements.
> > 
> > Reported-by: Jeremy Linton <jeremy.linton@arm.com>
> > ---
> > 
> > This modified version is contained entirely within the efidisk driver.
> > There is some excessive copying going on, but it removes the risk of
> > the changes interfering with other disk drivers.
> > 
> >  grub-core/disk/efi/efidisk.c | 37 ++++++++++++++++++++++++++++++++-----
> >  1 file changed, 32 insertions(+), 5 deletions(-)
> > 
> > diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> > index 1c00e3e..901133f 100644
> > --- a/grub-core/disk/efi/efidisk.c
> > +++ b/grub-core/disk/efi/efidisk.c
> > @@ -524,15 +524,42 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_disk_addr_t sector,
> >  {
> >    struct grub_efidisk_data *d;
> >    grub_efi_block_io_t *bio;
> > +  grub_efi_status_t status;
> > +  grub_size_t io_align, num_bytes;
> > +  char *aligned_buf;
> >  
> >    d = disk->data;
> >    bio = d->block_io;
> >  
> > -  return efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio,
> > -		     bio->media->media_id,
> > -		     (grub_efi_uint64_t) sector,
> > -		     (grub_efi_uintn_t) size << disk->log_sector_size,
> > -		     buf);
> > +  /* Set alignment to 1 if 0 specified */
> > +  io_align = bio->media->io_align ? bio->media->io_align : 1;
> 
> We probably should sanity check that it is power of two in
> grub_efidisk_open.

The UEFI specification says:
"IoAlign values of 0 and 1 mean that the buffer can be placed anywhere
in memory. Otherwise, IoAlign must be a power of 2, and the
requirement is that the start address of a buffer must be evenly
divisible by IoAlign with no remainder."

So we certainly could sanity check it, but what's the fallback if
firmware presents an invalid value? Scream loudly that things are
likely to break and then bail out, or silently round up to the
nearest power of two?

Of the two, the former seems more palatable.

> > +  num_bytes = size << disk->log_sector_size;
> > +
> > +  if ((unsigned long) buf & (io_align - 1))
> 
> grub_addr_t?

Yeah, sorry, got lost in refactoring.

> > +    {
> > +      aligned_buf = grub_memalign (io_align, num_bytes);
> > +      if (! aligned_buf)
> > +	return GRUB_EFI_OUT_OF_RESOURCES;
> > +      if (wr)
> > +	grub_memcpy (aligned_buf, buf, num_bytes);
> > +    }
> > +  else
> > +    {
> > +      aligned_buf = buf;
> > +    }
> > +
> > +  status =  efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio,
> > +			bio->media->media_id, (grub_efi_uint64_t) sector,
> > +			(grub_efi_uintn_t) num_bytes, aligned_buf);
> > +
> > +  if ((unsigned long) buf & (io_align - 1))
> > +    {
> > +      if (!wr)
> > +	grub_memcpy (buf, aligned_buf, num_bytes);
> > +      grub_free (aligned_buf);
> > +    }
> > +
> > +  return status;
> >  }
> >  
> >  static grub_err_t
> > 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

