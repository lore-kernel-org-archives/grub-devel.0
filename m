Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vgyt1-00040o-B4
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 10:31:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38712)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vgysu-00040U-Py
	for grub-devel@gnu.org; Thu, 14 Nov 2013 10:31:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vgysn-0001zj-EM
	for grub-devel@gnu.org; Thu, 14 Nov 2013 10:31:08 -0500
Received: from mail-wg0-f52.google.com ([74.125.82.52]:54184)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vgysn-0001zI-8H
	for grub-devel@gnu.org; Thu, 14 Nov 2013 10:31:01 -0500
Received: by mail-wg0-f52.google.com with SMTP id z12so2157400wgg.7
	for <grub-devel@gnu.org>; Thu, 14 Nov 2013 07:31:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=ozPvWsuvq4skUCkvluJAoI1TGkpdKED1v09nF18L4kI=;
	b=hDrSNJ2A1+/fBWSFqM+xTRHIjGUCNmDt1kucgGJDL4AfIUmdodskHEjwDtUWBh02ML
	9NSUf54fpZk4oQ7n/8c8LgHwPzwCoaDl/thXAVaM6yhfKwkpl3aI5l8ZsahBV/mJEF5s
	ciwo/brfSJSl+mN1cO/6o40lBsHG7S4ZcXB7ZPbFDd/4Vvz2Y1+JQkQsMgRmkcN8CsDN
	rGMzJlyQ7kiimqWH5YtE5CrewDWzXuPTreZkS3sXzR4s9ZoP8L1V7iYxcr3BBOQnbL0Q
	YYIOTY6wCay3QpP5RiiX1VWZfHKly3k7oHDOp9LiKBiJfoCvFYPaYmX9ADUIzdR6RxvI
	ej8w==
X-Gm-Message-State: ALoCoQnzqG7ohboMgS/i1kl3IeKTNJeXNIY7oadSA+gqNq/2A5CTF3Kldgyh2Vg9NVUpcjkjNywP
X-Received: by 10.180.24.137 with SMTP id u9mr3354222wif.5.1384443060338;
	Thu, 14 Nov 2013 07:31:00 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id u46sm541559eep.17.2013.11.14.07.30.58
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Thu, 14 Nov 2013 07:30:59 -0800 (PST)
Date: Thu, 14 Nov 2013 16:31:12 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] New port to arm64-efi
Message-ID: <20131114153112.GH13408@rocoto.smurfnet.nu>
References: <1384432539-7696-1-git-send-email-leif.lindholm@linaro.org>
	<5284D8E1.3000504@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5284D8E1.3000504@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.52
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
X-List-Received-Date: Thu, 14 Nov 2013 15:31:14 -0000

On Thu, Nov 14, 2013 at 03:06:25PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Good work. Few minor problems:
> On 14.11.2013 13:35, Leif Lindholm wrote:
> > +
> > +  grub_arch_sync_caches_real (address, len);
> Why not do alignment here? You could align for both dcache and icache,
> this simplifies asm part and makes it a bit more robust.
> > +  grub_uint32_t insword, insmask;
> > +  grub_ssize_t offset, offset_low, offset_high;
> > +
> > +  insword = grub_le_to_cpu32 (*place);
> > +  insmask = 0xfc000000;
> > +
> > +  offset_low = -(1 << 27);
> > +  offset_high = (1 << 27) - 1;
> > +
> Should be declared as const.
 
Good point.

> > +int grub_setjmp (grub_jmp_buf env) __attribute__ ((returns_twice));
> We have a macro for returns_twice.

Ah, I missed when that was introduced. Will fix.

> > +/* Unaligned accesses only supported if MMU enabled */
> > +#define GRUB_HAVE_UNALIGNED_ACCESS 1
> > +
> Feels like it shouldn't be defined:
> #undef GRUB_HAVE_UNALIGNED_ACCESS
> Not defining those does no harm unless there is some weird unaligned device.

Ok.
MMU is always enabled with UEFI though.

> > diff --git a/util/grub-install.in b/util/grub-install.in
> > index 4cddf5e..a882acf 100644
> > --- a/util/grub-install.in
> > +++ b/util/grub-install.in
> > @@ -280,6 +280,8 @@ if [ x$source_directory = x ]; then
> >  		;;
> >  	    x"arm"*)
> >  		target="arm-uboot";;
> > +	    x"aarch64"*)
> > +		target="arm64-efi";;
> >  	    *)
> >  		gettext "Unable to determine your platform. Use --target." ;
> >  		echo	;;
> > @@ -434,6 +436,8 @@ if [ x"$grub_modinfo_platform" = xefi ]; then
> >  		    efi_file=BOOTIA64.EFI ;;
> >  		arm)
> >  		    efi_file=BOOTARM.EFI ;;
> > +		arm64)
> > +		    efi_file=BOOTAARCH64.EFI ;;
> >  	    esac
> >  	else
> >  	    # It is convenient for each architecture to have a different
> > @@ -450,6 +454,8 @@ if [ x"$grub_modinfo_platform" = xefi ]; then
> >  		    efi_file=grubia64.efi ;;
> >  		arm)
> >  		    efi_file=grubarm.efi ;;
> > +		arm64)
> > +		    efi_file=grubarm64.efi ;;
> >  		*)
> >  		    efi_file=grub.efi ;;
> >  	    esac
> I'l need to merge those into install_c. Will you be available to test it?

Sure.

/
    Leif

