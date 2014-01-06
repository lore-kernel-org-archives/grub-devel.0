Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W0DOY-0004jJ-Qf
	for mharc-grub-devel@gnu.org; Mon, 06 Jan 2014 11:51:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35082)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W0DOP-0004iI-HP
	for grub-devel@gnu.org; Mon, 06 Jan 2014 11:51:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W0DOI-0007dP-3T
	for grub-devel@gnu.org; Mon, 06 Jan 2014 11:51:09 -0500
Received: from mail-wg0-f52.google.com ([74.125.82.52]:45117)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W0DOH-0007d9-TX
	for grub-devel@gnu.org; Mon, 06 Jan 2014 11:51:02 -0500
Received: by mail-wg0-f52.google.com with SMTP id x13so16062601wgg.19
	for <grub-devel@gnu.org>; Mon, 06 Jan 2014 08:51:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=QgnYH2Ou/57bFU+vYXe1fUoYUDpTdCg8cB2nNtjL/VQ=;
	b=JocZeVzb3d3yp2QX7xd7SBXyrUVj6X6t4CjupMfDFCxrXylumBan/KhrFksbh/cN8x
	6CGbClBsoHvytHq4Xzkg17i67zcOjtGrBvO5yEP6R+fHV9OTa+iJZ7OeECrF1bzcuWfu
	8DckK7AZ1Alngo3HhsowMtZYRTTiRTjhciq8rRxzf8Mh6HMXVTrFQ7ESgxqr0e6M7lRJ
	L81wxtqaGr7A2kRThTWWyqS2+C37kCRLipwWnRGCdQGGxErrMDStbCCON/XZTr8jZG6O
	4zpkeZAkroHFwtScE+ozVSd5cki3AQKbnaLjaQnzXBZzoSQVDLnpIzLExOoKluFYFmNm
	uaGQ==
X-Gm-Message-State: ALoCoQkNP+LfnYM9iZ9cL0XeNcfINnPtaC/amDxsvgttQqnLgv/QTKtkkwlMgVSw8+8bmgoRTkix
X-Received: by 10.180.21.204 with SMTP id x12mr13156442wie.45.1389027060598;
	Mon, 06 Jan 2014 08:51:00 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net. [46.235.226.95])
	by mx.google.com with ESMTPSA id dm2sm8700679wib.8.2014.01.06.08.50.59
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 06 Jan 2014 08:50:59 -0800 (PST)
Date: Mon, 6 Jan 2014 16:51:15 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fix name of default boot image on AArch64
Message-ID: <20140106165113.GH29433@bivouac.eciton.net>
References: <1388566476-1312-1-git-send-email-arvidjaar@gmail.com>
	<20140106113425.GG29433@bivouac.eciton.net>
	<1389025771.918.202.camel@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1389025771.918.202.camel@opensuse.site>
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
X-List-Received-Date: Mon, 06 Jan 2014 16:51:16 -0000

On Mon, Jan 06, 2014 at 08:29:31PM +0400, Andrey Borzenkov wrote:
> > >  	    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> > > -	      efi_file = "BOOTAARCH64.EFI";
> > > +	      efi_file = "BOOTAA64.EFI";
> > >  	      break;
> > >  	    default:
> > >  	      grub_util_error ("%s", _("You've found a bug"));
> > > -- 
> > > tg: (668add2..) u/aarch64-default-boot (depends on: master)
> > 
> > Oops - muscle memory override.
> > My only excuse is that current Tianocore Bds for arm* is not conformant
> > to the removable media boot behaviour, so this could not currently be
> > tested. Fixing this is on my to-do list for Q1.
> > Could this be applied please?
> 
> Should not grubarm64 be changed into grubaa64 as well, even to just fit
> into 8+3 name? Having them consistent makes life easier. And now is just
> the right point in time before name is set in stone.

It would be more consistent, and if the intent is to match the
removable media loader filename, the correct thing to do.

/
    Leif

