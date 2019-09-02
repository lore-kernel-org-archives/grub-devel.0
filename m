Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i4j1y-0003pB-02
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2019 05:53:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52017)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <andre.przywara@arm.com>) id 1i4j1v-0003p1-Cw
 for grub-devel@gnu.org; Mon, 02 Sep 2019 05:53:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <andre.przywara@arm.com>) id 1i4j1t-0005tE-Ah
 for grub-devel@gnu.org; Mon, 02 Sep 2019 05:53:46 -0400
Received: from foss.arm.com ([217.140.110.172]:50012)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <andre.przywara@arm.com>) id 1i4j1t-0005sS-5Z
 for grub-devel@gnu.org; Mon, 02 Sep 2019 05:53:45 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9E8DC28;
 Mon,  2 Sep 2019 02:53:43 -0700 (PDT)
Received: from donnerap.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com
 [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E2BF73F246;
 Mon,  2 Sep 2019 02:53:42 -0700 (PDT)
Date: Mon, 2 Sep 2019 10:53:34 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, grub-devel@gnu.org, Andrei
 Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] docs: Document newly introduced  net_dhcp command
Message-ID: <20190902105334.1df29674@donnerap.cambridge.arm.com>
In-Reply-To: <20190830132019.fi25qw4pt2ij5iqv@tomti.i.net-space.pl>
References: <20190821155834.114424-1-andre.przywara@arm.com>
 <20190830132019.fi25qw4pt2ij5iqv@tomti.i.net-space.pl>
Organization: ARM
X-Mailer: Claws Mail 3.17.3 (GTK+ 2.24.32; aarch64-unknown-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.140.110.172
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
X-List-Received-Date: Mon, 02 Sep 2019 09:53:48 -0000

On Fri, 30 Aug 2019 15:20:19 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Wed, Aug 21, 2019 at 04:58:34PM +0100, Andre Przywara wrote:
> > Commit 5bc41db756c5 ("net/dhcp: Add explicit net_dhcp command")
> > introduced the new command "net_dhcp", which (for now) is an alias for
> > the existing "net_bootp". Unfortunately the TEXI documentation was not
> > adjusted accordingly.
> >
> > Rename the existing paragraph about net_bootp to read net_dhcp instead,
> > and make the net_bootp stanza point to this new command.
> >
> > On the way add the newly parsed TFTP_SERVER_NAME and BOOTFILE_NAME
> > packets to the list of supported DHCP options.
> >
> > Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> > Reported-by: Heinrich Schuchardt <xypron.glpk@gmx.de>  
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thanks!

> 
> Daniel
> 
> PS Sorry for late reply but I was on vacation and later traveling.

Please don't apologise for having a life ;-)

Cheers,
Andre.

>    Now I am back and will be clearing my grub-devel backlog.


