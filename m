Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J6igc-0008Tx-LK
	for mharc-grub-devel@gnu.org; Mon, 24 Dec 2007 03:29:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J6igb-0008SF-Hp
	for grub-devel@gnu.org; Mon, 24 Dec 2007 03:29:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J6iga-0008Qc-Jg
	for grub-devel@gnu.org; Mon, 24 Dec 2007 03:29:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J6iga-0008QW-DW
	for grub-devel@gnu.org; Mon, 24 Dec 2007 03:29:20 -0500
Received: from py-out-1112.google.com ([64.233.166.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J6iga-0008QN-6M
	for grub-devel@gnu.org; Mon, 24 Dec 2007 03:29:20 -0500
Received: by py-out-1112.google.com with SMTP id a73so3184829pye.14
	for <grub-devel@gnu.org>; Mon, 24 Dec 2007 00:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=ON+mc351vGLAPoK7pRvqzXtkA85CkK7BUklcCGYKiWI=;
	b=SPToAlShHmMj/L6usd6iqT0Bffb5+//R2K90NflrkCqUdiyQFPR4ZQelAPEhFdYRi6H+hGqgNMOB+DEsJNah8IRHzIVNpvZDjkDj4aa6bYvMV05D28mQs26qRcaFSWn/lscQP3qHxSfOArTMxGTnZm1ahmW1kOL5Nvk6viPLA6o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Jxl/aeGZy6t40yJ+cVyrA4oMxjKY0z3f1u3EGS50PqePOxUwJZEcNNJxpPzWMUdOYOiObbLsrHWbuCSMOZbobILZsFy/7kf1KS4vFjlJdcMMA7dwfb789hSvfsL1Smdlu8ymoFuB7lsK4xA8xYrXOHa3VJc+LSDPuLjQ6T4+aME=
Received: by 10.35.82.16 with SMTP id j16mr5216465pyl.57.1198484959173;
	Mon, 24 Dec 2007 00:29:19 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Mon, 24 Dec 2007 00:29:19 -0800 (PST)
Message-ID: <ca0f59980712240029x20c6430dq9af0617064ecc912@mail.gmail.com>
Date: Mon, 24 Dec 2007 16:29:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071222121827.GA27503@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20071216153046.GA11912@thorin> <87prx5nwd5.fsf@xs4all.nl>
	<1197915991.2541.3.camel@dv> <20071220173607.GA20508@thorin>
	<8763ysyoyf.fsf@xs4all.nl> <20071221180405.GA14997@thorin>
	<20071221205431.GA31264@thorin>
	<ca0f59980712212028q7718e771y2ca2057c03bfdec8@mail.gmail.com>
	<20071222121827.GA27503@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: embedding filesystems in core image (Re: moving ata
	initialisation to a command)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Dec 2007 08:29:21 -0000

On Dec 22, 2007 8:18 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> Here's a new patch, with some cleanup.  The main difference is that memdisk.c
> doesn't include any arch-specific code.
>
> I've spotted a memory management problem.  The memdisk image, at the location
> that it's usually uncompressed, tends to collide with the payload loading
> region (grub_os_area_{addr,size}).
>
> I'm not sure what would be a good solution to this.  Perhaps we could copy it
> to dynamic memory in grub_memdisk_init() ?  However, if user plays with payload
> images without booting them, and then loads memdisk.mod manually, things could
> break.
>
> Although, embedding a memdisk image without embedding memdisk.mod is kind of
> silly;  perhaps grub-mkimage shouldn't allow it.
>
> What do you think?

 I think you can copy the memdisk to the end of memory, and in
grub_machine_init, make sure to exclude this area:

	grub_mm_init_region ((void *) (grub_os_area_addr + grub_os_area_size),
			     quarter);

->

	grub_mm_init_region ((void *) (grub_os_area_addr + grub_os_area_size),
			     quarter - memdisk_size);

I also recommend to add a variable grub_memdisk_image_base in
startup.S, normally, this value will be zero, but loader like
lnxboot.S can set it to the address of the external initrd image.

-- 
Bean


