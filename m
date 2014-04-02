Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVGpN-0003JQ-C9
	for mharc-grub-devel@gnu.org; Wed, 02 Apr 2014 04:47:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40924)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WVGpG-0003JF-Ce
	for grub-devel@gnu.org; Wed, 02 Apr 2014 04:47:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WVGpA-00081K-HC
	for grub-devel@gnu.org; Wed, 02 Apr 2014 04:47:14 -0400
Received: from mail-ob0-x22b.google.com ([2607:f8b0:4003:c01::22b]:34117)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WVGpA-00080t-2t
	for grub-devel@gnu.org; Wed, 02 Apr 2014 04:47:08 -0400
Received: by mail-ob0-f171.google.com with SMTP id wn1so12589088obc.30
	for <grub-devel@gnu.org>; Wed, 02 Apr 2014 01:47:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=KsDXP00N0yb2S5l/xlXE4MGvIkI6Z6hKDsk8P9bnsOs=;
	b=jDA4KoXQVHEhkm/V+p2b4k183KrwYJRsI5OYtbN7mOwtEC9w2ZOzfVdXW1NVbPbZDy
	Fb/KGdgBuJoL8Q2Yn3t1K4BjzI5aXXTQulTeY7hQa1a3+xLVhVL/ss8kvdkD/FFs6wru
	mSMhlU27qSkVBJvlHVDrjFLWNufy6xz4Ts7INSoneVdUS41cvhiqjTqKmt7WuPg6co7K
	wahJvT8YPeirPXosSLwo/1YIotam/LRwfP6ySQCYEASuvo2BzJF/gbV+llXWzI/xrN/A
	b69CtgUhD6ugrAdzOZ+I/zrMaSgivQzAAcjrCgvrMw2L1hOEEspufttBDYPG8syFb6UW
	6X/g==
X-Received: by 10.182.241.67 with SMTP id wg3mr33371876obc.16.1396428427230;
	Wed, 02 Apr 2014 01:47:07 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id zm8sm2329310obc.16.2014.04.02.01.47.03
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 02 Apr 2014 01:47:06 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Wed, 2 Apr 2014 16:43:30 +0800
From: Michael Chang <mchang@suse.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: pvgrub2 and old grub menu.lst
Message-ID: <20140402084330.GA6303@linux-dsax.tai.apac.novell.com>
References: <20140401074548.GB28903@linux-dsax.tai.apac.novell.com>
	<20140401200644.0fecf331@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20140401200644.0fecf331@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22b
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 02 Apr 2014 08:47:20 -0000

On Tue, Apr 01, 2014 at 08:06:44PM +0400, Andrey Borzenkov wrote:
> В Tue, 1 Apr 2014 15:46:22 +0800
> Michael Chang <mchang@suse.com> пишет:
> 
> > While trying to boot xen pv guest with old grub config (menu.lst),
> > the pvgrub2 loads it's menu successfully, but when you attemp to boot
> > the kernel it failed with the following message. 
> > 
> >   error: couldn't load file /boot/vmlinuz-3.0.76-0.11-xen.
> >   error: you need to load the kernel first.
> > 
> >   Press any key to continue..."
> > 
> > The kernel is there and boots fine with pygrub.
> > 
> > After some investigation, it boils down to the menu.lst has explicitly
> > set it's root device to (hd0,1) and therefore the root device is not
> > recognized by pvgrub2.
> > 
> > title Xen -- SUSE Linux Enterprise Server 11 SP3 - 3.0.76-0.11
> >   root (hd0,1)
> >   kernel /boot/vmlinuz-3.0.76-0.11-xen root=/dev/xvda2 resume=/dev/xvda1
> > splash=silent showopts initrd /boot/initrd-3.0.76-0.11.xen
> > 
> > I'd like to know whether old grub configuration is considered or planned
> > to work with pvgrub2 ? And is it a viable suggestion to have (hdX,Y) a
> > valid xen disk name because it's quite common in some existing configs ?
> > 
> 
> I believe this technically should work; but this needs someone who
> knows how Xen disks is mapped to hd number in legacy grub.
> 
> It would be something like (completely untested)

Thank you for the patch. I applied it and tried to test it. The
virtdisks[i].handle never matched with num as it's id of the disk (on
my system it is 51712).

Please pardon my ignorant, can num be the index to the virtdisks array
to get the mapped xen disk ?

Thanks,
Michael

> 
> From: Andrey Borzenkov <arvidjaar@gmail.com>
> Subject: [PATCH] accept also hdX as alias to native Xen disk name
> 
> This allows reusing legacy pvgrub menu.lst which is using hdX names.
> 
> Suggested-By: Michael Chang <mchang@suse.com>
> 
> ---
>  grub-core/disk/xen/xendisk.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/grub-core/disk/xen/xendisk.c b/grub-core/disk/xen/xendisk.c
> index 2b11c2a..c6c8ecc 100644
> --- a/grub-core/disk/xen/xendisk.c
> +++ b/grub-core/disk/xen/xendisk.c
> @@ -70,9 +70,20 @@ grub_virtdisk_open (const char *name, grub_disk_t disk)
>    grub_uint32_t secsize;
>    char fdir[200];
>    char *buf;
> +  int num = -1;
>  
> +  if (name[0] == 'h' && name[1] == 'd')
> +    {
> +      num = grub_strtoul (hd+2, 0, 10);
> +      if (grub_errno)
> +	{
> +	  grub_errno = 0;
> +	  num = -1;
> +	}
> +    }
>    for (i = 0; i < vdiskcnt; i++)
> -    if (grub_strcmp (name, virtdisks[i].fullname) == 0)
> +    if ((num != -1 && virtdisks[i].handle == num) ||
> +	 grub_strcmp (name, virtdisks[i].fullname) == 0)
>        break;
>    if (i == vdiskcnt)
>      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "not a virtdisk");
> -- 
> tg: (4afd010..) e/xen/hdX-compat (depends on: master)

