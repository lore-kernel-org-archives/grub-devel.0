Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2JuM-0005JD-EE
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 13:07:46 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46665)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andre.przywara@arm.com>) id 1h2JuK-0005F8-2P
	for grub-devel@gnu.org; Fri, 08 Mar 2019 13:07:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andre.przywara@arm.com>) id 1h2JuJ-0005I9-Dh
	for grub-devel@gnu.org; Fri, 08 Mar 2019 13:07:44 -0500
Received: from foss.arm.com ([217.140.101.70]:58498)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andre.przywara@arm.com>) id 1h2JuJ-0005Cn-5N
	for grub-devel@gnu.org; Fri, 08 Mar 2019 13:07:43 -0500
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3C5E280D;
	Fri,  8 Mar 2019 10:07:40 -0800 (PST)
Received: from donnerap.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com
	[10.72.51.249])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 081AA3F575;
	Fri,  8 Mar 2019 10:07:38 -0800 (PST)
Date: Fri, 8 Mar 2019 18:07:35 +0000
From: Andre Przywara <andre.przywara@arm.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, Vladimir Serbinenko
	<phcoder@gmail.com>, Andrei Borzenkov <arvidjaar@gmail.com>, Mark Rutland
	<mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3 00/10] net: bootp: add native DHCPv4 support
Message-ID: <20190308180735.670087ef@donnerap.cambridge.arm.com>
In-Reply-To: <20190308160334.lrw7554x2jqge745@tomti.i.net-space.pl>
References: <20190307151416.49014-1-andre.przywara@arm.com>
	<20190308160334.lrw7554x2jqge745@tomti.i.net-space.pl>
Organization: ARM
X-Mailer: Claws Mail 3.17.3 (GTK+ 2.24.32; aarch64-unknown-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.140.101.70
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
X-List-Received-Date: Fri, 08 Mar 2019 18:07:44 -0000

On Fri, 8 Mar 2019 17:03:34 +0100
Daniel Kiper <daniel.kiper@oracle.com> wrote:

Hi Daniel,

> On Thu, Mar 07, 2019 at 03:14:06PM +0000, Andre Przywara wrote:
> > A minor rework compared to v2, addressing Daniel's comments on the list.
> > The former patch 2/9 has been split up to first refactor the
> > parse_dhcp_vendor() function, then later introduce the OVERLOAD
> > functionality. The other minor nits should be fixed as well, also I
> > added Daniel's Reviewed-by: tags.
> > Again tested against a modern DHCP-only server and some legacy bootpd
> > version.  
> 
> Patchset LGTM. If there are no objections I will apply it next week.
> 
> Thank you for doing the work!

Many thanks to you for diligently reviewing the patches!
Looking forward to my next week's git pull ;-)

Cheers,
Andre.

