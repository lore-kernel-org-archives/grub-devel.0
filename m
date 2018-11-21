Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPVUa-00059X-Rf
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 11:36:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVUW-00058g-Dj
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:36:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVUT-00068F-Pb
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:36:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:56510)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPVUT-00066h-E1
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:36:37 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57746 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1881576AbeKUQga (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 21 Nov 2018 17:36:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 17:36:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Andreas Schwab <schwab@suse.de>, grub-devel@gnu.org,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	"greentime @ andestech . com" <greentime@andestech.com>,
	Alexander Graf <agraf@suse.de>, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	"rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v3 10/10] fdt: Add device tree file type
Message-ID: <20181121163627.6aokgrz6dacbmq5s@tomti.i.net-space.pl>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-11-agraf@suse.de> <mvm8t1pe5s2.fsf@suse.de>
	<20181119175636.obhbutrc7idndcln@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181119175636.obhbutrc7idndcln@bivouac.eciton.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 21 Nov 2018 16:36:41 -0000

On Mon, Nov 19, 2018 at 05:56:36PM +0000, Leif Lindholm wrote:
> On Mon, Nov 19, 2018 at 11:11:09AM +0100, Andreas Schwab wrote:
> > On Nov 14 2018, Alexander Graf <agraf@suse.de> wrote:
> > 
> > > diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> > > index a4c6e8036..d8ebe648e 100644
> > > --- a/grub-core/loader/efi/fdt.c
> > > +++ b/grub-core/loader/efi/fdt.c
> > > @@ -123,7 +123,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__ ((unused)),
> > >        return GRUB_ERR_NONE;
> > >      }
> > >  
> > > -  dtb = grub_file_open (argv[0]);
> > > +  dtb = grub_file_open (argv[0], GRUB_FILE_TYPE_DEVICE_TREE);
> > >    if (!dtb)
> > >      goto out;
> > >  
> > 
> > Looks like this has been obsoleted by commit dfb1742aab?
> 
> Actually, that one does not do anything sensible in
> grub-core/commands/efi/shim_lock.c
> so that hunk would be worth considering including.
> 
> Treating DT and ACPI equally sounds sensible to me.

Yep, that make sense for me too.

Daniel

