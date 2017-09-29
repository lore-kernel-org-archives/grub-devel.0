Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dxwom-0003HF-0T
	for mharc-grub-devel@gnu.org; Fri, 29 Sep 2017 11:03:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49184)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1dxwog-0003H4-QP
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:03:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1dxwod-00056D-Mt
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:03:02 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:51292)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1dxwod-00054m-Dq
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:02:59 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v8TF2rkn027386
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 29 Sep 2017 15:02:53 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v8TF2rcQ007413
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 29 Sep 2017 15:02:53 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v8TF2qqv014311;
	Fri, 29 Sep 2017 15:02:52 GMT
Received: from dhcp-amer-vpn-adc-anyconnect-10-154-139-183.vpn.oracle.com
	(/10.154.139.183) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 29 Sep 2017 08:02:51 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: State of the SPARC patches for GRUB
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20170928204631.GA7201@router-fw-old.local.net-space.pl>
Date: Fri, 29 Sep 2017 09:02:51 -0600
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	debian-sparc <debian-sparc@lists.debian.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <D6591904-4F85-44DA-A423-D4F7F97DB3B3@oracle.com>
References: <86437299-ef04-916e-01f6-9e95299768ca@physik.fu-berlin.de>
	<20170928204631.GA7201@router-fw-old.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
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
X-List-Received-Date: Fri, 29 Sep 2017 15:03:07 -0000


> On Sep 28, 2017, at 2:46 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> Hi Adrian,
>=20
> On Thu, Sep 28, 2017 at 10:25:54AM +0200, John Paul Adrian Glaubitz =
wrote:
>> Hi!
>>=20
>> Last year, Eric Snowberg from Oracle posted a number of patches [1] =
to
>> improve SPARC support in GRUB. Unfortunately, most of the patches =
have
>> not been merged as of today, so that users on SPARC are still stuck =
on
>> SILO which is old and effectively unmaintained and lacks many of the
>> convenience features of GRUB.
>>=20
>> Can anyone tell me what is currently preventing the patches from =
being
>> merged? Eric is maintaining an external git repository [2] where he
>> keeps rebasing the patches, so it shouldn't be too much of a problem =
to
>> get the patches merged.
>>=20
>> We have already tested the patches in Debian in unofficial builds of
>> the GRUB package and GRUB works as expected on modern SPARC machines.
>>=20
>> Would be great if we could finally get rid of SILO in Debian.
>=20
> If you are OK with rebasing and reposting relevant patches then
> I am OK with reviewing them. Though please do not assume that I/we
> will apply all/some of them at the first stab. Anyway, please do
> not forget to CC me.
>=20

I started reposting a few of these patches after 2.02 was released and =
I'm awaiting a response:

http://lists.gnu.org/archive/html/grub-devel/2017-05/msg00045.html
http://lists.gnu.org/archive/html/grub-devel/2017-06/msg00019.html

How about starting where things left off with the two patches above?=

