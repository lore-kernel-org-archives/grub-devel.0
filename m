Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZTwM0-0007Jo-3e
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2015 14:20:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54975)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZTwLx-0007Jb-TD
	for grub-devel@gnu.org; Mon, 24 Aug 2015 14:20:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZTwLu-0005Wh-O3
	for grub-devel@gnu.org; Mon, 24 Aug 2015 14:20:17 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:20118)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZTwLu-0005WI-I6
	for grub-devel@gnu.org; Mon, 24 Aug 2015 14:20:14 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t7OIKCxv007758
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 24 Aug 2015 18:20:13 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id t7OIKB2S003602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Mon, 24 Aug 2015 18:20:12 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by userv0122.oracle.com (8.13.8/8.13.8) with ESMTP id t7OIKBe5008679
	for <grub-devel@gnu.org>; Mon, 24 Aug 2015 18:20:11 GMT
Received: from l.oracle.com (/10.137.176.158)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 24 Aug 2015 11:20:10 -0700
Received: by l.oracle.com (Postfix, from userid 1000)
	id 2D3EE6A0317; Mon, 24 Aug 2015 14:20:10 -0400 (EDT)
Date: Mon, 24 Aug 2015 14:20:10 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB release schedule?
Message-ID: <20150824182010.GB19052@l.oracle.com>
References: <20150720182245.GC14894@redhat.com> <55D7585B.7090508@fb.com>
	<20150821171142.GM26663@l.oracle.com> <55D76CE1.6040204@gmail.com>
	<20150821184157.GB1948@l.oracle.com> <55D805AA.1070805@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <55D805AA.1070805@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
Content-Transfer-Encoding: quoted-printable
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Mon, 24 Aug 2015 18:20:19 -0000

On Sat, Aug 22, 2015 at 08:16:26AM +0300, Andrei Borzenkov wrote:
> 21.08.2015 21:41, Konrad Rzeszutek Wilk =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >
> >Lets start with a list of priorities:
> >  - What are the most important platforms after x86?
>=20
> I suppose distribution-wise they are ARM and PPC. This means 5 differen=
t
> GRUB builds. MIPS seems to be still in use, at least there are patches =
and
> bug reports.

x86-32 (BIOS)
x86-EFI
ARM-32
ARM-64
ARM-EFI ?

PPC-32
PPC-64
?

>=20
> >  - What are the most important tests that MUST PASS all the time?
>=20
> All of them actually. There is one test that unfortunately is bound to =
fail
> unless built in controlled environment.

Can the test be skipped if the environment is not controlled?

>=20
> >  - Which ones have been FAILing for years?
> >
>=20
> Hard to know, there are no published results.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

