Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPVvf-0001Rx-Nw
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2013 06:37:31 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51107)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVva-0001R5-5I
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:37:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVvX-0002uy-6y
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:37:26 -0400
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:35600)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVvX-0002us-0y
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:37:23 -0400
Received: by mail-ea0-f171.google.com with SMTP id b15so2814171eae.16
	for <grub-devel@gnu.org>; Tue, 09 Apr 2013 03:37:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=kajaydOeTa06PV4QsMz+y9WLeeEZ4957sHCo0m4wJS8=;
	b=g+AqiU2RKkPVe3EZ56bL7cBHtHSxs1h8kQfOM//wq3K2FBSWOGld2FjYHUK6UhT7ET
	xSJ0QZOr8Fjkq7Bd3ejsnxXXTWzRXdx8e2l2odSU05ApFmHzaLGRfWXlLjIsLnOW6DdY
	UrMFJawBuUSVGfrrJHeDk/EX1f/2MKd1vCS7zNVXB138gUdfbXGObngHmCtJeKDSsgVL
	FJbGrw6cnln4OYWEazT8mHhwBqar9KlfgNGBHxupu75IcPI2L+8SaUtV/08jqGjq/lxS
	0XgJCMW9EYUAF/MRShZFK9nUWWIheSn+xTuQvWnPZPWVMD6/2M1yux+8DxlPphFupH6B
	19RQ==
X-Received: by 10.14.39.5 with SMTP id c5mr49946330eeb.27.1365503842160;
	Tue, 09 Apr 2013 03:37:22 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id bj2sm12387100eeb.1.2013.04.09.03.37.19
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Tue, 09 Apr 2013 03:37:21 -0700 (PDT)
Date: Tue, 9 Apr 2013 10:37:52 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Vladimir '??-coder/phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 3/7] Initial support for U-Boot platforms
Message-ID: <20130409103752.GW23069@rocoto.smurfnet.nu>
References: <CAF7UmSxMHnoT6fy7bMoAMxJVta=es2Ona_CfYOghncONg_dA4g@mail.gmail.com>
	<5158EC3B.8050504@gmail.com>
	<20130403161722.GJ23069@rocoto.smurfnet.nu>
	<5162A0AE.5040909@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5162A0AE.5040909@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQkZkY0vJVCTDMsCo2VJrYGTLF8dA/A303ThxdbFJEU43u9Afj4Z8iL4ItU3ikaQFRYYFywg
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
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
X-List-Received-Date: Tue, 09 Apr 2013 10:37:30 -0000

On Mon, Apr 08, 2013 at 12:49:18PM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> On 03.04.2013 18:17, Leif Lindholm wrote:
> 
> >>> +  disk->total_sectors = GRUB_DISK_SIZE_UNKNOWN;
> >> > 
> >> > Is there any way to get size from uboot?
> > Not that I've found. As in, not that can be relied on.
> >  
> 
> di_stor.block_count works perfectly on my raspberry pi.
> Any reason not to use it?

I did at one point have a platform reporting 0 here, but otherwise
functioning. This may have been platform initialisation issues though,
and something that you may consider should be resolved there rather than
dealt with in GRUB. I'm OK to include this.
 
> === modified file 'grub-core/disk/uboot/ubootdisk.c'
> --- grub-core/disk/uboot/ubootdisk.c	2013-04-07 00:41:07 +0000
> +++ grub-core/disk/uboot/ubootdisk.c	2013-04-08 08:34:08 +0000
> @@ -246,7 +246,7 @@
>    grub_dprintf ("ubootdisk", "(%s) blocksize=%d, log_sector_size=%d\n",
>  		disk->name, d->block_size, disk->log_sector_size);
>  
> -  disk->total_sectors = GRUB_DISK_SIZE_UNKNOWN;
> +  disk->total_sectors = devinfo->di_stor.block_count;
>    disk->data = d;
>  
>    return GRUB_ERR_NONE;

/
    Leif

