Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dbAFK-0000DD-MM
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2017 14:44:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58347)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dbAFI-0008WQ-D0
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:44:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dbAFH-00088w-4U
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:44:20 -0400
Received: from mail-wr0-x22a.google.com ([2a00:1450:400c:c0c::22a]:37860)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dbAFG-00086j-QR
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:44:19 -0400
Received: by mail-wr0-x22a.google.com with SMTP id 33so101627882wrz.4
	for <grub-devel@gnu.org>; Fri, 28 Jul 2017 11:44:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=c2E0UbI4cEAq9SkV6kOu0CgeMI7o1Zx+jLUPUCo4JEs=;
	b=RSiqXIGgJg4MG+CT882UUSPZKBULQ0um4XVcoBJms1F9iH7FoMycjwqpuV1xShSpk4
	lIPX5e/T/ZbjJiKOVY/EfisNuvuKelWLID5aOn226llT/rS8BAbUQbULYqbVWENNBbBL
	yZjPWmRIVSSRT82w5JQLQ7MF8ZZ0puuh7d1fs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=c2E0UbI4cEAq9SkV6kOu0CgeMI7o1Zx+jLUPUCo4JEs=;
	b=nzDIP48rvGvjtqT+H0+iRYW9LJKq1iHltmWTc0nZdIPY2AVFEIW8esZO4hUvVwMD0p
	AvSeoSfcp16PKMhWd9ABysLBmxYMEPceQwfcZZycRugsZnm733F/miM0qt2PiIBM7wok
	ZjQUn6twL6vDDPgDgP1KhIa6w6vqCQWFQ2T+5RyNj99wNKA66FfO6hlbSINMrShnd4tc
	0o/vxjryL1zgg6jvdr4ZokDb0X70ZU1LvtS2eICOWkH6zPoUFDppJ01bClOFu4NfvbJ3
	x9c4kpZ9eGGY/JwAEjSkzp+zByPEidO2vSJwvnsKmj6ZHOWg9bByZrMsJWqKdVWQaXG2
	ZfmA==
X-Gm-Message-State: AIVw113zfr9JVPBpq3rKDI0UA7GT5VIN5WFqzzk79ByOW3JVwDCyHFx/
	TL2txi+b3qwEuXfd
X-Received: by 10.223.160.229 with SMTP id n34mr7756256wrn.117.1501267457550; 
	Fri, 28 Jul 2017 11:44:17 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	p27sm4989996wmf.23.2017.07.28.11.44.16
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Jul 2017 11:44:16 -0700 (PDT)
Date: Fri, 28 Jul 2017 19:44:15 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: phcoder@gmail.com, grub-devel@gnu.org, lersek@redhat.com,
	kraxel@redhat.com, agraf@suse.de, ard.biesheuvel@linaro.org
Subject: Re: [PATCH 6/7] efi: restrict arm/arm64 linux loader initrd placement
Message-ID: <20170728184415.GX1501@bivouac.eciton.net>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-7-leif.lindholm@linaro.org>
	<20170727151604.GH25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOiuQyeTcmPrwvHsh0UMSCBVSrjUp=NWm+w+KfuKBP2GQ@mail.gmail.com>
	<20170727154019.GK25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOF79iuRitCmQ9nMHRPpVf-3ZBuMbwh=kYVzsZObaA2Ng@mail.gmail.com>
	<20170727161242.GN25491@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170727161242.GN25491@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Jul 2017 18:44:21 -0000

On Thu, Jul 27, 2017 at 06:12:42PM +0200, Daniel Kiper wrote:
> On Thu, Jul 27, 2017 at 03:41:25PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> > On Thu, Jul 27, 2017, 17:40 Daniel Kiper <dkiper@net-space.pl> wrote:
> > > On Thu, Jul 27, 2017 at 03:18:16PM +0000, Vladimir 'phcoder' Serbinenko
> > > wrote:
> > > > On Thu, Jul 27, 2017, 17:16 Daniel Kiper <dkiper@net-space.pl> wrote:
> > > > > On Mon, Jun 12, 2017 at 03:53:40PM +0100, Leif Lindholm wrote:
> > > > > > The 32-bit arm Linux kernel is built as a zImage, which
> > > self-decompresses
> > > > > > down to near start of RAM. In order for an initrd/initramfs to be
> > > > > > accessible, it needs to be placed within the first ~768MB of RAM.
> > > > > > The initrd loader built into the kernel EFI stub restricts this down
> > > to
> > > > > > 512MB for simplicity - so enable the same restriction in grub.
> > > > > >
> > > > > > For arm64, the requirement is within a 1GB aligned 32GB window also
> > > > > > covering the (runtime) kernel image. Since the EFI stub loader itself
> > > > > > will attempt to relocate to near start of RAM, force initrd to be
> > > loaded
> > > > > > completely within the first 32GB of RAM.
> > > > > >
> > > > > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > > > > ---
> > > > > >  grub-core/loader/arm64/linux.c | 39
> > > > > ++++++++++++++++++++++++++++++++++++++-
> > > > > >  1 file changed, 38 insertions(+), 1 deletion(-)
> > > > > >
> > > > > > diff --git a/grub-core/loader/arm64/linux.c
> > > > > b/grub-core/loader/arm64/linux.c
> > > > > > index 8cd44230d..7e989c2b9 100644
> > > > > > --- a/grub-core/loader/arm64/linux.c
> > > > > > +++ b/grub-core/loader/arm64/linux.c
> > > > > > @@ -35,6 +35,23 @@
> > > > > >
> > > > > >  GRUB_MOD_LICENSE ("GPLv3+");
> > > > > >
> > > > > > +/*
> > > > > > + * As per linux/Documentation/arm/Booting
> > > > > > + * ARM initrd needs to be covered by kernel linear mapping,
> > > > > > + * so place it in the first 512MB of DRAM.
> > > > > > + *
> > > > > > + * As per linux/Documentation/arm64/booting.txt
> > > > > > + * ARM64 initrd needs to be contained entirely within a 1GB aligned
> > > > > window
> > > > > > + * of up to 32GB of size that covers the kernel image as well.
> > > > > > + * Since the EFI stub loader will attempt to load the kernel near
> > > start
> > > > > of
> > > > > > + * RAM, place the buffer in the first 32GB of RAM.
> > > > > > + */
> > > > > > +#ifdef __arm__
> > > > > > +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> > > > > > +#else /* __aarch64__ */
> > > > > > +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> > > > > > +#endif
> > > > > > +
> > > > > >  static grub_dl_t my_mod;
> > > > > >  static int loaded;
> > > > > >
> > > > > > @@ -194,6 +211,25 @@ grub_linux_unload (void)
> > > > > >    return GRUB_ERR_NONE;
> > > > > >  }
> > > > > >
> > > > > > +/*
> > > > > > + * This function returns a pointer to a legally allocated initrd
> > > buffer,
> > > > > > + * or NULL if unsuccessful
> > > > > > + */
> > > > > > +static void *
> > > > > > +allocate_initrd_mem (int initrd_pages)
> > > > > > +{
> > > > > > +  grub_addr_t max_addr;
> > > > > > +
> > > > > > +  if (grub_efi_get_dram_base (&max_addr) != GRUB_ERR_NONE)
> > > > > > +    return NULL;
> > > > > > +
> > > > > > +  max_addr += INITRD_MAX_ADDRESS_OFFSET - 1;
> > > > >
> > > > > I do not understand this. Why do not pass simply
> > > INITRD_MAX_ADDRESS_OFFSET
> > > > > instead of max_addr to grub_efi_allocate_pages_real()?
> > > > >
> > > > On ARM it's common for RAM to start at address different from 0
> > >
> > > OK, but, AIUI we have to load initrd no higher than
> > > INITRD_MAX_ADDRESS_OFFSET.
> > > So, we do not care where the region starts. We care where region ends.
> > > Am I missing something?
> > >
> > The limit is relative to the start of RAM.
> 
> OK, then it make sense. Thanks for clarification. I would just
> ask for a comment to avoid reader confusion.

Would moving this function next to the comment block this patch adds
to the top of the file be sufficient?

/
    Leif

