Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYY6M-0006b9-GR
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2016 06:59:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aYY6K-0006Xy-1V
	for grub-devel@gnu.org; Wed, 24 Feb 2016 06:59:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aYY6I-0006jP-UU
	for grub-devel@gnu.org; Wed, 24 Feb 2016 06:59:27 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:33083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aYY6I-0006jF-Mn
	for grub-devel@gnu.org; Wed, 24 Feb 2016 06:59:26 -0500
Received: by mail-wm0-x236.google.com with SMTP id g62so1636119wme.0
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 03:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=I4dkeeN5M8jYCeo7qMn3Y03c+MzudQpFkQmm9LFwoCE=;
	b=iXRvvrR735f3YWfPuabzqWBWcCf4ePIairdm0hqcPn+ZiftlrHciSmEtsHxHQqMQa6
	3KLH5dYsK3w2NaFrxZHAgGHO77rqNyD9GeuMAauRGMjaMy0r7db5A0YDSjL924xtSKhr
	O3LX8QSddm6wvMrer4rNpI7WsbtWpPcuL7XoE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=I4dkeeN5M8jYCeo7qMn3Y03c+MzudQpFkQmm9LFwoCE=;
	b=HVpL8JZdY8GDZqbLtyguFlzcspyjuJ8o9IeTcktLq0RixEScuCJ3ck/y6cGXCn7Voq
	gsDVikiJVi/dsaxEI8FsSYaKO6byTmp4isgAcgA3AkJ60jlZdd571QQ4KwqNb1ZZ1fsD
	BTH1Ul6T9NLmtNfmWDc/rK9PwCtjL7RkERCI3u4e84Pu6w+md8gx6Dke9XiLhz/TA5W2
	bhdZ0pS3DHSuka4PIznJ1rn9NKdnLx0tjg4J9C5qoq8J7/FismANxSMvCl7nWy1Q8ER/
	FffoLReWnQkQ8/MIAPZoX9bXyHu+D2vppunLW3eTFAdojXr4tkCdZWp2gEg8Hbx/nfBe
	BXaA==
X-Gm-Message-State: AG10YOQXNzc7WX4ENfZSHoiAsVj1yyIawAGXVPYBECNQ3erYTMVPNjg7A4p8whWAgO21476Z
X-Received: by 10.28.214.6 with SMTP id n6mr24341858wmg.49.1456315165756;
	Wed, 24 Feb 2016 03:59:25 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	cb2sm2711766wjc.16.2016.02.24.03.59.24 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 24 Feb 2016 03:59:24 -0800 (PST)
Date: Wed, 24 Feb 2016 11:59:21 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
Message-ID: <20160224115921.GU1159@bivouac.eciton.net>
References: <1455898714-25127-1-git-send-email-leif.lindholm@linaro.org>
	<1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CABF64.7020003@gmail.com>
	<20160222140255.GO1159@bivouac.eciton.net>
	<56CB3DB9.4050102@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <56CB3DB9.4050102@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Wed, 24 Feb 2016 11:59:29 -0000

On Mon, Feb 22, 2016 at 07:56:25PM +0300, Andrei Borzenkov wrote:
> 22.02.2016 17:02, Leif Lindholm пишет:
> > On Mon, Feb 22, 2016 at 10:57:24AM +0300, Andrei Borzenkov wrote:
> >> 19.02.2016 19:18, Leif Lindholm пишет:
> >>> Some disk types have allocation requirements beyond normal grub_malloc.
> >>> Add a function pointer to grub_disk_t and a wrapper function in
> >>> kern/disk.c making use of that function if available, to enable these
> >>> disk drivers to implement their own malloc.
> >>
> >> The problem is not (only) grub_disk_read_small(), but this part in
> >> grub_disk_read:
> >>
> >>       if (agglomerate)
> >>         {
> >>           grub_disk_addr_t i;
> >>
> >>           err = (disk->dev->read) (disk, transform_sector (disk, sector),
> >>                                    agglomerate << (GRUB_DISK_CACHE_BITS
> >>                                                    + GRUB_DISK_SECTOR_BITS
> >>                                                    - disk->log_sector_size),
> >>                                    buf);
> >>
> >> which reads directly into user supplied buffer. May be we can allocate
> >> contiguous cache block here but put pointers to multiple chunks inside
> >> it. Possible implementation is to have second layer of reference counted
> >> memory blocks with cache entries containing pointer + offset into them.
> > 
> > Whoops!
> > 
> > Understood.
> > 
> > So how about merging the two concepts?
> > Including a patch to go with (after) the previous two to catch any
> > remaining unaligned accesses in grub_efidisk_readwrite().
> > With this applied, I get no fixups from a normal Linux boot (linux +
> > initrd), but see them when exploring filesystems from the command
> > line.
> > 
> > Whilst a bit clunky, this seems much short-term preferable to going
> > back and redesigning the disk subsystem to understand that alignment
> > matters. Although given the number of exceptions we seem to be
> > amassing, that does not sound like a bad idea for future.
> > 
> 
> Could you test attached patch with your alignment fixes on top. This
> implements my idea of using shared buffers. Seems to work in naive testing.

Testing this with a grub-mkstandalone image, I get:

kern/dl.c:556: flushing 0x10f1 bytes at 0x9ffb5ac20
kern/dl.c:649: module name: tar
kern/dl.c:650: init function: 0x9ffb5b220
kern/disk.c:217: Opening `memdisk'...
kern/fs.c:56: Detecting tarfs...

And then spectacular crash in UEFI due to an EL2 translation fault.

Regards,

Leif


