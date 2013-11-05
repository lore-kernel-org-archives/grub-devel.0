Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VduVw-0005rs-6x
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2013 23:14:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33587)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vdm66-0007VW-LA
	for grub-devel@gnu.org; Tue, 05 Nov 2013 14:15:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vdm60-0002dU-O4
	for grub-devel@gnu.org; Tue, 05 Nov 2013 14:15:30 -0500
Received: from mail-ea0-f181.google.com ([209.85.215.181]:65373)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vdm60-0002cz-Eh
	for grub-devel@gnu.org; Tue, 05 Nov 2013 14:15:24 -0500
Received: by mail-ea0-f181.google.com with SMTP id d10so4458512eaj.12
	for <grub-devel@gnu.org>; Tue, 05 Nov 2013 11:15:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=0TK5Pj+mGZxz85+ZRi+P7iuscwNGeyPBdhw1CBJlpNc=;
	b=b2FR3crKLYOIUYqAftAsx4JoBzcWxtukwGnDfDRSyK2ac/H27uIynRMtdxhvS3Y7c8
	MadHuMWWWWZvNKlQ/iK7eqU0xA6x7DnTSbxmAA3LkQtcWEAI1XITf0qI6KraZoImonlN
	Cpfq2KsSVhOHlnglRN6bcGJuCgADmObwJEfMNqIJSDS6AIb9SFLdhmrHO48TuKwKw1UA
	0wDvz1ARCrhiJb3tJ1+bU4K6tjQGXT+f6eFv166IrGKN5ZRRFhIj0hi+mD2KV/JlRpYZ
	BkW+KK7FR65Xzxm0pqKfhGpc2irVM9+U4fqF2SQLRGGfBPM/O/PACz/Z/QJa4uMCKUNK
	qkDw==
X-Gm-Message-State: ALoCoQk7pJOyMuzzBE4jSYIfQDV2re9SpBpd97Q+S/wzF97wOjGlGtFQgqgXDNGreHrOGTm7PhyA
X-Received: by 10.14.102.66 with SMTP id c42mr15274295eeg.47.1383678923254;
	Tue, 05 Nov 2013 11:15:23 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id d7sm63838753eem.8.2013.11.05.11.15.18
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 05 Nov 2013 11:15:22 -0800 (PST)
Date: Tue, 5 Nov 2013 20:15:28 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Is: Wrap-up Was: Re: EFI and multiboot2 devlopment work for Xen
Message-ID: <20131105191528.GN1557@rocoto.smurfnet.nu>
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<526599A8.9090501@gmail.com> <52663D54.2020800@gmail.com>
	<20131028162603.GA4716@phenom.dumpdata.com>
	<526EA686.70008@gmail.com>
	<526F7FC402000078000FD7BA@nat28.tlf.novell.com>
	<20131030111924.GE3425@debian70-amd64.local.net-space.pl>
	<alpine.DEB.2.02.1311042027420.26077@kaball.uk.xensource.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.DEB.2.02.1311042027420.26077@kaball.uk.xensource.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.181
X-Mailman-Approved-At: Tue, 05 Nov 2013 23:14:43 -0500
Cc: mjg59@srcf.ucam.org, andre.przywara@calxeda.com, keir@xen.org,
	david.woodhouse@intel.com, stefano.stabellini@eu.citrix.com,
	arvidjaar@gmail.com,
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, Daniel Kiper <daniel.kiper@oracle.com>,
	linux-kernel@vger.kernel.org, shidokht.yadegari@oracle.com,
	ross.philipson@citrix.com, neal.pollack@oracle.com,
	mchang@suse.com, seth.goldberg@oracle.com,
	Jan Beulich <JBeulich@suse.com>, grant.likely@linaro.org,
	boris.ostrovsky@oracle.com, xen-devel@lists.xen.org,
	mchang.novell@gmail.com, richard.l.maliszewski@intel.com,
	Ian Campbell <ian.campbell@citrix.com>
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
X-List-Received-Date: Tue, 05 Nov 2013 19:15:35 -0000

On Mon, Nov 04, 2013 at 08:41:11PM +0000, Stefano Stabellini wrote:
> > 
> > multiboot2 protocol requires some more changes. However, about 80% of code
> > is ready. In this case Xen and modules are loaded by GRUB2 itself. It means
> > that all images could be placed on any filesystem recognized by GRUB2. Options
> > for Xen and modules are passed separately which simplifies command line editing
> > in boot loader and parsing. multiboot2 protocol is very flexible and could be
> > easily extended in the future if a need arises. Support for secure boot and
> > shim loader could be added. However, it was not implemented yet. Probably
> > linuxefi module could be used as a reference or even as a base for development.
> > However, I do not know are there plans to support such solution by GRUB2
> > community. Currently, support for native PE images signatures and GPG signatures
> > is under development for GRUB2 upstream.
> 
> FYI on ARM it is possible to load a kernel as PE but at the same time
> passing additional info as where the initrd or other additional binaries
> have been loaded or even command line arguments. These info are passed
> from the bootloader to the kernel via Device Tree.  Grant (CC'ed) might
> be able to add additional details on where the code actually lives.
 
The code currently lives in unclean form in my development tree on
git.linaro.org. We had a few items on the kernel boot protocol to sort
out at last week's Linaro Connect, and if I hadn't been struck down
with conference flu, I would probably have sent out the basic arm64
support by now.

The method used (for the curious) is to simply register an FDT as a
configuration table, and then look for that in the stub.

That code should be trivially portable to 32-bit ARM.

I did start out from the linuxefi code, but that was quite x86 specific,
and was also dependent on the shim, so I ended up changing most of it
(for now). I would still like to see a unified (upstream) linuxefi
module for loading the kernel as the UEFI stub
(with architecture-specific bits extracted out under loader/<arch>).

The UEFI stub loader will then call ExitBootServices(), not GRUB.

/
    Leif

