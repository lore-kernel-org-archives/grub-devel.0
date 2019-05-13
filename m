Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQI7t-000112-1m
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 17:04:49 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQI7r-000104-8n
	for grub-devel@gnu.org; Mon, 13 May 2019 17:04:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQI7q-0000uu-8p
	for grub-devel@gnu.org; Mon, 13 May 2019 17:04:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45391)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hQI7p-0000tq-Um
	for grub-devel@gnu.org; Mon, 13 May 2019 17:04:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39604 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1898380AbfEMVEj (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 13 May 2019 23:04:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 13 May 2019 23:04:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, schierlm@gmx.de
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190513210436.wdtmjtrertczuwf7@tomti.i.net-space.pl>
References: <20190511191301.pgpmmpuyuavd3ock@pelzflorian.localdomain>
	<18486678566337361976@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18486678566337361976@scdbackup.webframe.org>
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
X-List-Received-Date: Mon, 13 May 2019 21:04:48 -0000

On Sat, May 11, 2019 at 10:39:25PM +0200, Thomas Schmitt wrote:
> Hi,
>
> Florian Pelz wrote:
> > I guess this is off-topic and we cannot learn anything about the
> > permissibility of mformat -k from Windows?
>
> Yes.
>
> The on-topic conclusion so far is that i cowardly propose to zeroize
> the MBR partition table in the mformat result before populating it
> by mcopy.
> (Code snippets from SYS_AREA_SPARC around line 855 could be transplanted
>  and adapted to zeroize bytes 446 to 509 of efiimgfat.)
>
> Exploring the other differences between mformat with and without -k is
> probably useless, because the big truck makes its own lane anyway.

The thread is long and I am a bit lost. So, may I ask you to write
a summary of your findings, what works and what does not and how the issue
should be fixed and why this fix should land in the upcoming release.

Daniel

