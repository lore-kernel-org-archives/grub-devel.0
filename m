Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bRzXH-0006iz-QJ
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2016 06:24:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bRzXF-0006ir-UE
	for grub-devel@gnu.org; Tue, 26 Jul 2016 06:24:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bRzXB-0002yY-LA
	for grub-devel@gnu.org; Tue, 26 Jul 2016 06:24:24 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:42338)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bRzXB-0002yS-Cj
	for grub-devel@gnu.org; Tue, 26 Jul 2016 06:24:21 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u6QAOKfZ012523
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 26 Jul 2016 10:24:20 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id u6QAOJnt027755
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 26 Jul 2016 10:24:20 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id u6QAOHjp010690;
	Tue, 26 Jul 2016 10:24:18 GMT
Received: from olila.local.net-space.pl (/10.175.254.182)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 26 Jul 2016 03:24:16 -0700
Date: Tue, 26 Jul 2016 12:24:13 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH 00/15] Add missing SPARC support
Message-ID: <20160726102413.GH11969@olila.local.net-space.pl>
References: <cover.1467232724.git.eric.snowberg@oracle.com>
	<20160701065211.GA920@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20160701065211.GA920@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Tue, 26 Jul 2016 10:24:27 -0000

On Fri, Jul 01, 2016 at 08:52:11AM +0200, Daniel Kiper wrote:
> On Wed, Jun 29, 2016 at 02:43:13PM -0700, Eric Snowberg wrote:
> > First set of patches to add sun4v SPARC support to grub.
> >
> > Major additions include:
> >
> > * Properly scan for both SAS and SCSI disks
> > * Increasing boot performance
> > * GPT support
> > * NVMe support
> > * Various bug fixes
> >
> > Before this patch, there isn???t a single SAS HBA that was enumerated correctly
> > on SPARC. I went back 10 years and believe I have added every HBA with OF
> > support.
> >
> > Without these patches, on larger systems, it took 15+ minutes to get
> > to the grub menu.  Now it takes about a second.
> >
> > This code has been tested on T1, T2, T4, T5, and T7 hardware.
>
> I will take a look at it in week or two.

It looks that I will do that in August. Currently I am
working on other important stuff and I wish to release
it before my vacation. Sorry for delay.

Daniel

