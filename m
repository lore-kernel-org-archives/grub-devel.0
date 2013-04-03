Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNQbh-00012x-B7
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2013 12:32:17 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQbd-0000wQ-1H
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:32:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQba-00024Z-55
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:32:12 -0400
Received: from mail-wi0-x22c.google.com ([2a00:1450:400c:c05::22c]:41757)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQbZ-00024E-Tw
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:32:10 -0400
Received: by mail-wi0-f172.google.com with SMTP id hr17so3831524wib.11
	for <grub-devel@gnu.org>; Wed, 03 Apr 2013 09:32:08 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=23Zmk0RRaF+QyKfVo+j1Iqe8N58ejpXHvxJ8Zej6ftQ=;
	b=Z6pRJd8liCQFgpraiv/598Gbv/e5n4h4twDBow9fsm71oAP0PcjvfnOgzKJM4uS4Kz
	JwEZy6BEKNz+tVw7irTX/M9t7+BPoNXHuuyGd8OoQzbk0JiuWUPPFmusrNayZag+R2KU
	Q+FF/gjh+FEogGGGlnR3k07qhLRc2QtmgbWbOoFvpEW8vQwn+Nj9e+r/hplTNJDzcMTT
	GvB+u9xuWiTBgEir2Ai2iBgLxDgo5h+YSJeW71Lupgd9sqbZilBsEfKYC2rXKjt9E3+a
	4fIPRH5auJMXIR9HNzl+IC0eR3xoAu81K57zJUpkCU+TA6hke/ocGlx87i+R/VQM2HJA
	bJew==
X-Received: by 10.194.89.169 with SMTP id bp9mr3874170wjb.57.1365006728697;
	Wed, 03 Apr 2013 09:32:08 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id ed6sm10222249wib.9.2013.04.03.09.32.06
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Wed, 03 Apr 2013 09:32:07 -0700 (PDT)
Date: Wed, 3 Apr 2013 16:32:38 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 4/7] Support for ARM/U-Boot platforms
Message-ID: <20130403163238.GL23069@rocoto.smurfnet.nu>
References: <CAF7UmSwm_MMp7Kw4+ozEt4TNQRNTydBFoG_FSA2GuK5ZMSjF2A@mail.gmail.com>
	<5158EDA7.2040906@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5158EDA7.2040906@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQl60IEycZdDj9vhvmvCSG0NjFxM9HHt77/QE/FuhINY7YFs4F+i00nLQNlqdg4uiJ2I8kCD
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22c
Cc: phcoder@gmail.com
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
X-List-Received-Date: Wed, 03 Apr 2013 16:32:16 -0000

On Mon, Apr 01, 2013 at 04:15:03AM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > +#define GRUB_KERNEL_MACHINE_STACK_SIZE 0x40000
> > +#define GRUB_KERNEL_MACHINE_HEAP_SIZE  (grub_size_t) (2 * 1024 * 1024)
> 
> Why so small heap?
 
I copied ieee1275 HEAP_MIN_SIZE to begin with, and it was always enough.
(Since U-Boot doesn't provide any memory mapping service, kernel and
initrd are not going on the heap.)
I could increase it?

> > === modified file 'util/grub-install.in'
> > --- util/grub-install.in	2013-01-27 15:17:21 +0000
> > +++ util/grub-install.in	2013-03-24 13:03:31 +0000
> > @@ -319,6 +319,8 @@
> >  		    target=i386-pc
> >  		fi
> >  		;;
> > +	    x"arm"*)
> > +		target="arm-uboot";;
> >  	    *)
> >  		gettext "Unable to determine your platform. Use --target." ;
> >  		echo	;;
> > @@ -338,7 +340,7 @@
> >      if [ x$disk_module = xunspecified ]; then
> >  	disk_module=biosdisk
> >      fi
> > -elif [ "${grub_modinfo_platform}" = "ieee1275" ] || [ "${grub_modinfo_platform}" = "efi" ] || [ "${grub_modinfo_platform}" = "arc" ] ; then
> > +elif [ "${grub_modinfo_platform}" = "ieee1275" ] || [ "${grub_modinfo_platform}" = "efi" ] || [ "${grub_modinfo_platform}" = "arc" ] || [ "${grub_modinfo_platform}" = "uboot" ] ; then
> >      disk_module=
> >  else
> >      disk_module=native
> > @@ -854,6 +856,14 @@
> >  		-L "$bootloader_id" -l "\\EFI\\$efi_distributor\\$efi_file"
> >  	fi
> >      fi
> > +elif [ x"${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = xarm-uboot ]; then
> > +    grub_imgname="${grubdir}/${grub_modinfo_target_cpu}-$grub_modinfo_platform/core.${imgext}"
> > +    raw_imgname="${uboot_imgname}.raw"
> 
> Where is uboot_imgname set?

*cough* that would be a typo then - should be grub_imgname.
 
> > +    mv "$grub_imgname" "$raw_imgname"
> > +    mkimage -T kernel -A ARM -O Linux -a 0x08000000 -e 0x08000000 -C none -d "$raw_imgname" "$grub_imgname"
> 
> Is it from uboot? You need to check for its availability
 
Yes.

/
    Leif

