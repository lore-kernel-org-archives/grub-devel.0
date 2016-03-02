Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ab7KU-0004NI-Kp
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 09:00:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56018)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ab7KO-0004IG-EK
	for grub-devel@gnu.org; Wed, 02 Mar 2016 09:00:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ab7KI-0003ax-IB
	for grub-devel@gnu.org; Wed, 02 Mar 2016 09:00:36 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:33672)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ab7KI-0003al-Bn
	for grub-devel@gnu.org; Wed, 02 Mar 2016 09:00:30 -0500
Received: by mail-wm0-x22e.google.com with SMTP id l68so81537482wml.0
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 06:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=4+N4lJdjtbgW1IOLndsuuZ9DVYY0GhpxwKkCHtWg2Uk=;
	b=d0raEGXg+rc0c0yQqwKXujiggCyIXg97s48zUxupX5CCwi+ox75DNxS2MjwVlcZLIY
	743+/4SPPTVgXiQubUWHNuMDATqtaQUsoui55a8vplMxtcCP2zJ8ThIPgVQk7254GzCz
	R50Ww8sF+NYcpLbWUGRAfTtNTwiRAvXI7XNT8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=4+N4lJdjtbgW1IOLndsuuZ9DVYY0GhpxwKkCHtWg2Uk=;
	b=mxfPvs8/ggY0juPXi7Ez3C/z2EpPa3tqtUjS7SbTK7N66x2H/yw6Nfx+ActN5siMel
	24+v/t+YXeAOvu1Lpf1MmW/5GEn8Q9FoT78Pt0uDjzWGyV4lSaUyAOucBZ0MWaZzIUhE
	RR8PlBlg3rUqQCdPUwv96UpOOfIZ9LbjoOIVbzCVax01CXoLHMQmwppdJpVMdZ5Pw035
	pLnHc2nhFCVb8b/sinrU2pJoFb0WEGUm6PRdatouSMwbQJpxaKR3b5WOQayyDFenNX4p
	v3JAqluZMGBDpqHvgWZ08CwkXpJZALqb69/cm8N9gDvfh1dzTNde8oAhrGmBsk0AFhqu
	PAbA==
X-Gm-Message-State: AD7BkJIH2VJhOffwIzH1e0kdXDH3YoKE93D0wH9cW2iLDHEHMRFFdafKonOCEDJZSNvnFWIN
X-Received: by 10.194.19.5 with SMTP id a5mr26803204wje.46.1456927229133;
	Wed, 02 Mar 2016 06:00:29 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	ls5sm35882773wjb.33.2016.03.02.06.00.28 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 02 Mar 2016 06:00:28 -0800 (PST)
Date: Wed, 2 Mar 2016 14:00:26 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 2/3] efidisk: implement alignment-respecting malloc
	function
Message-ID: <20160302140026.GI2904@bivouac.eciton.net>
References: <1456877652-19389-1-git-send-email-leif.lindholm@linaro.org>
	<1456877652-19389-3-git-send-email-leif.lindholm@linaro.org>
	<56D6622C.9030909@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <56D6622C.9030909@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Wed, 02 Mar 2016 14:00:40 -0000

On Wed, Mar 02, 2016 at 06:46:52AM +0300, Andrei Borzenkov wrote:
> 02.03.2016 03:14, Leif Lindholm пишет:
> > Implement a driver-specific malloc function that allocates a buffer
> > with the alignment specified by grub_efi_block_io_media structure.
> > ---
> >  grub-core/disk/efi/efidisk.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> > 
> > diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> > index 3b79f7b..ac99ea7 100644
> > --- a/grub-core/disk/efi/efidisk.c
> > +++ b/grub-core/disk/efi/efidisk.c
> > @@ -457,6 +457,13 @@ get_device (struct grub_efidisk_data *devices, int num)
> >    return 0;
> >  }
> >  
> > +static void *
> > +aligned_malloc (struct grub_disk *disk, grub_size_t size)
> > +{
> > +  struct grub_efidisk_data *d = disk->data;
> > +  return grub_memalign (d->block_io->media->io_align, size);
> > +}
> > +
> >  static grub_err_t
> >  grub_efidisk_open (const char *name, struct grub_disk *disk)
> >  {
> > @@ -512,6 +519,7 @@ grub_efidisk_open (const char *name, struct grub_disk *disk)
> >         (1U << disk->log_sector_size) < m->block_size;
> >         disk->log_sector_size++);
> >    disk->data = d;
> > +  disk->malloc = aligned_malloc;
> >  
> >    grub_dprintf ("efidisk", "opening %s succeeded\n", name);
> 
> Did you drop sanity check in grub_efidisk_open intentionally?

Not consiously, but my unconsious may well have done it intentionally.

Mmmno, I left it out because 51f375d688529b7c1819ba40188ee52b9333887c
already includes that.

/
    Leif

