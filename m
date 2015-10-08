Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkFqv-0007xh-BI
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 14:23:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40644)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZkFp6-0006Se-TC
	for grub-devel@gnu.org; Thu, 08 Oct 2015 14:21:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZkFp3-00051W-JB
	for grub-devel@gnu.org; Thu, 08 Oct 2015 14:21:48 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:41209)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZkFp3-000519-CM
	for grub-devel@gnu.org; Thu, 08 Oct 2015 14:21:45 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t98ILhvq023414
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 8 Oct 2015 18:21:43 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id t98ILh51020073
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Thu, 8 Oct 2015 18:21:43 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id t98ILgak027373
	for <grub-devel@gnu.org>; Thu, 8 Oct 2015 18:21:43 GMT
Received: from x230.dumpdata.com (/209.6.196.81)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 08 Oct 2015 11:21:42 -0700
Date: Thu, 8 Oct 2015 14:21:37 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GNU GRUB maintenance
Message-ID: <20151008182137.GA32633@x230.dumpdata.com>
References: <56158B2B.6040205@gmail.com>
	<CAKCeAn99_1P6=PX_MjUGmfJmDgk_2_RB4BELeFDMsc75aNZH6Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAKCeAn99_1P6=PX_MjUGmfJmDgk_2_RB4BELeFDMsc75aNZH6Q@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp1040.oracle.com id
	t98ILhvq023414
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Thu, 08 Oct 2015 18:21:49 -0000

On Wed, Oct 07, 2015 at 05:36:49PM -0400, SevenBits wrote:
> On Wednesday, October 7, 2015, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko <
> phcoder@gmail.com> wrote:
>=20
> > Hello, all. I'm sorry for not being available to do enough maintenanc=
e
> > for GRUB in last time but I was overbooked. Yet there is a good news.=
 At
> > Google there is a 20% project and GRUB has been approved as 20% proje=
ct
> > for me. The goal is to have 2.02 released before the end of this year.
> > Other than the raw lack of time there is another issue which makes
> > maintenance difficult: inefficient VCS. It requires me or someone wit=
h
> > privileges manually copy the patch. What other systems would be ok? I=
t

What do you mean by 'copy the patch'? git am -s works nice?

> > obviously has to be a free software and hosted on free software-frien=
dly
> > hosting. It also has to have an efficient 1-click merge (so that some=
one
> > with privileges can get any patch submitted to the system merged in
> > couple of clicks).
>=20
>=20
>=20
> I know that git is pretty popular...

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


