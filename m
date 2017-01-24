Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cW49e-0004sP-0q
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 11:41:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46246)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1cW49b-0004ra-8H
	for grub-devel@gnu.org; Tue, 24 Jan 2017 11:41:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1cW49X-0008Fc-1c
	for grub-devel@gnu.org; Tue, 24 Jan 2017 11:41:07 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:22357)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
	id 1cW49W-0008Ev-Ok
	for grub-devel@gnu.org; Tue, 24 Jan 2017 11:41:02 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v0OGexVM028138
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 16:41:00 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.14.4) with ESMTP id v0OGexiT002695
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 16:40:59 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v0OGewJE025701
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 16:40:59 GMT
Received: from char.us.oracle.com (/10.137.176.158)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 24 Jan 2017 08:40:58 -0800
Received: by char.us.oracle.com (Postfix, from userid 1000)
	id E2DDF6A09E7; Tue, 24 Jan 2017 11:40:57 -0500 (EST)
Date: Tue, 24 Jan 2017 11:40:57 -0500
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add fwconfig command
Message-ID: <20170124164057.GK19379@char.us.oracle.com>
References: <20170123234332.22379-1-mjg59@coreos.com>
	<20170124145235.GE17957@char.us.oracle.com>
	<20170124163603.GA973@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170124163603.GA973@riva.ucam.org>
User-Agent: Mutt/1.7.1 (2016-10-04)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Tue, 24 Jan 2017 16:41:08 -0000

On Tue, Jan 24, 2017 at 04:36:03PM +0000, Colin Watson wrote:
> On Tue, Jan 24, 2017 at 09:52:35AM -0500, Konrad Rzeszutek Wilk wrote:
> > On Mon, Jan 23, 2017 at 03:43:32PM -0800, Matthew Garrett wrote:
> > > + *  GRUB is free software: you can redistribute it and/or modify
> > > + *  it under the terms of the GNU General Public License as published by
> > > + *  the Free Software Foundation, either version 3 of the License, or
> > > + *  (at your option) any later version.
> > 
> > So what is your option here (see the 'at your option'). 
> 
> This language indicates that it's at the option of the person
> redistributing or modifying it whether they do so under the terms of
> version 3 or of some later version.  Matthew is not required to pick
> one.

I mean I am reading this and it sounds like that
too but then this is an legal aggreement and those seem to
operate on some weird rules.

Does FSF have an unqualified answer to this?

> 
> Also:
> 
>   <cjwatson@niejwein ~/src/gnu/grub2/git/grub (master=)>$ git grep 'at your option' | wc -l
>   1412

Which could mean that nobody reads that stuff and just copies
and pastes.

