Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dxyjx-0002hm-VW
	for mharc-grub-devel@gnu.org; Fri, 29 Sep 2017 13:06:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49978)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dxyju-0002fa-5G
	for grub-devel@gnu.org; Fri, 29 Sep 2017 13:06:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dxyjq-0003No-UL
	for grub-devel@gnu.org; Fri, 29 Sep 2017 13:06:14 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:37147)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1dxyjq-0003Im-Li
	for grub-devel@gnu.org; Fri, 29 Sep 2017 13:06:10 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v8TH668G027110
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 29 Sep 2017 17:06:06 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v8TH65Ud015163
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 29 Sep 2017 17:06:06 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v8TH653E017861;
	Fri, 29 Sep 2017 17:06:05 GMT
Received: from olila.local.net-space.pl (/10.175.178.232)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 29 Sep 2017 10:06:04 -0700
Date: Fri, 29 Sep 2017 19:06:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	debian-sparc <debian-sparc@lists.debian.org>
Subject: Re: State of the SPARC patches for GRUB
Message-ID: <20170929170601.GK733@olila.local.net-space.pl>
References: <86437299-ef04-916e-01f6-9e95299768ca@physik.fu-berlin.de>
	<20170928204631.GA7201@router-fw-old.local.net-space.pl>
	<D6591904-4F85-44DA-A423-D4F7F97DB3B3@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <D6591904-4F85-44DA-A423-D4F7F97DB3B3@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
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
X-List-Received-Date: Fri, 29 Sep 2017 17:06:16 -0000

On Fri, Sep 29, 2017 at 09:02:51AM -0600, Eric Snowberg wrote:
> > On Sep 28, 2017, at 2:46 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> > Hi Adrian,
> >
> > On Thu, Sep 28, 2017 at 10:25:54AM +0200, John Paul Adrian Glaubitz wrote:
> >> Hi!
> >>
> >> Last year, Eric Snowberg from Oracle posted a number of patches [1] to
> >> improve SPARC support in GRUB. Unfortunately, most of the patches have
> >> not been merged as of today, so that users on SPARC are still stuck on
> >> SILO which is old and effectively unmaintained and lacks many of the
> >> convenience features of GRUB.
> >>
> >> Can anyone tell me what is currently preventing the patches from being
> >> merged? Eric is maintaining an external git repository [2] where he
> >> keeps rebasing the patches, so it shouldn't be too much of a problem to
> >> get the patches merged.
> >>
> >> We have already tested the patches in Debian in unofficial builds of
> >> the GRUB package and GRUB works as expected on modern SPARC machines.
> >>
> >> Would be great if we could finally get rid of SILO in Debian.
> >
> > If you are OK with rebasing and reposting relevant patches then
> > I am OK with reviewing them. Though please do not assume that I/we
> > will apply all/some of them at the first stab. Anyway, please do
> > not forget to CC me.
> >
>
> I started reposting a few of these patches after 2.02 was released
> and I'm awaiting a response:
>
> http://lists.gnu.org/archive/html/grub-devel/2017-05/msg00045.html
> http://lists.gnu.org/archive/html/grub-devel/2017-06/msg00019.html

Did you CC me on them? I have a feeling that no. Could you do that
in the future? Otherwise it is pretty good chance that I can miss
some stuff like above.

> How about starting where things left off with the two patches above?

I am OK with that. I will take a look at it next week.

Have a nice weekend,

Daniel

