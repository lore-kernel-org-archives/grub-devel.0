Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iCO4h-0007UG-JO
	for mharc-grub-devel@gnu.org; Mon, 23 Sep 2019 09:08:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54464)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iCO4e-0007TT-Qn
 for grub-devel@gnu.org; Mon, 23 Sep 2019 09:08:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iCO4d-0005K7-Iz
 for grub-devel@gnu.org; Mon, 23 Sep 2019 09:08:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51003)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iCO4d-0005Fa-8Q
 for grub-devel@gnu.org; Mon, 23 Sep 2019 09:08:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40500 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1919159AbfIWNEx (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 23 Sep 2019 15:04:53 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 23 Sep 2019 15:04:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, grub-devel@gnu.org
Subject: Re: [PATCH] docs: Document newly introduced  net_dhcp command
Message-ID: <20190923130450.yw6b4bv72zxghyfb@tomti.i.net-space.pl>
References: <20190821155834.114424-1-andre.przywara@arm.com>
 <20190830132019.fi25qw4pt2ij5iqv@tomti.i.net-space.pl>
 <20190902105334.1df29674@donnerap.cambridge.arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190902105334.1df29674@donnerap.cambridge.arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Sep 2019 13:08:17 -0000

On Mon, Sep 02, 2019 at 10:53:34AM +0100, Andre Przywara wrote:
> On Fri, 30 Aug 2019 15:20:19 +0200 Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Wed, Aug 21, 2019 at 04:58:34PM +0100, Andre Przywara wrote:
> > > Commit 5bc41db756c5 ("net/dhcp: Add explicit net_dhcp command")
> > > introduced the new command "net_dhcp", which (for now) is an alias for
> > > the existing "net_bootp". Unfortunately the TEXI documentation was not
> > > adjusted accordingly.
> > >
> > > Rename the existing paragraph about net_bootp to read net_dhcp instead,
> > > and make the net_bootp stanza point to this new command.
> > >
> > > On the way add the newly parsed TFTP_SERVER_NAME and BOOTFILE_NAME
> > > packets to the list of supported DHCP options.
> > >
> > > Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> > > Reported-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Thanks!

Pushed together with other patches...

> > Daniel
> >
> > PS Sorry for late reply but I was on vacation and later traveling.
>
> Please don't apologise for having a life ;-)

...and this time I will not apologise for having a life and travel... :-)))

Daniel

