Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmOAH-0004My-JL
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2015 11:40:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40220)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ZmO9E-0003Vx-5L
	for grub-devel@gnu.org; Wed, 14 Oct 2015 11:39:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ZmO9A-00060X-QU
	for grub-devel@gnu.org; Wed, 14 Oct 2015 11:39:24 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:24216)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ZmO9A-00060S-K8
	for grub-devel@gnu.org; Wed, 14 Oct 2015 11:39:20 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t9EFdEnE019039
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 14 Oct 2015 15:39:15 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id t9EFdEIm029037
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Wed, 14 Oct 2015 15:39:14 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by userv0122.oracle.com (8.13.8/8.13.8) with ESMTP id t9EFdEZR022488;
	Wed, 14 Oct 2015 15:39:14 GMT
Received: from [192.168.2.92] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 14 Oct 2015 08:39:14 -0700
Content-Type: text/plain;
	charset=us-ascii
Mime-Version: 1.0 (1.0)
Subject: Re: [edk2] [grub PATCH] efinet: disable MNP background polling
From: Seth Goldberg <seth.goldberg@oracle.com>
X-Mailer: iPhone Mail (13A452)
In-Reply-To: <20151014110847.GQ6226@olila.local.net-space.pl>
Date: Wed, 14 Oct 2015 08:39:12 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <1BAD7DA9-D60E-4743-9143-3327989DF6B6@oracle.com>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D1E07.3090902@redhat.com>
	<20151013214919.GA6140@router-fw-old.local.net-space.pl>
	<561D83E9.6050703@redhat.com>
	<BC0C045B0E2A584CA4575E779FA2C12A0A958734@SHSMSX104.ccr.corp.intel.com>
	<20151014110847.GQ6226@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: "Ye, Ting" <ting.ye@intel.com>, edk2-devel-01 <edk2-devel@ml01.01.org>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"glin@suse.com" <glin@suse.com>, Mark Salter <msalter@redhat.com>,
	Laszlo Ersek <lersek@redhat.com>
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
X-List-Received-Date: Wed, 14 Oct 2015 15:39:25 -0000



> On Oct 14, 2015, at 4:08 AM, Daniel Kiper <daniel.kiper@oracle.com> wrote:=

>=20
>> On Wed, Oct 14, 2015 at 05:19:32AM +0000, Ye, Ting wrote:
>> Hi all,
>>=20
>> If I understand the issue correctly, I don't quite agree that UEFI
>> spec is imprecise about SNP constraints described as following.
>> The "constraint" described here is that the grub should use attribute
>> "EXCLUSIVE" to open SNP protocol to gain exclusive access. This usage
>> is clearly described in page 184, chapter 6.3 EFI_BOOT_SERVICES.OpenProto=
col().
>>=20
>> EXCLUSIVE        Used by applications to gain exclusive access to a proto=
col interface.
>>            If any drivers have the protocol interface opened with an attr=
ibute of BY_DRIVER,
>>            then an attempt will be made to remove them by calling the dri=
ver's Stop() function.
>>=20
>> The grub code should not assume that the SNP is not occupied by other
>> drivers, instead, it should use EXCLUSIVE to open SNP protocol, or to
>> be more precise, use OpenProtocolInformation() to check whether SNP is
>> already opened by other driver, then decide whether need to use EXCLUSIVE=

>> to disconnect the other drivers. This is the typical usage for all UEFI
>> protocol, not particular constraints to SNP protocol.
>=20
> Looks good! Great! However, it looks that we still have a problem if someb=
ody
> opens SNP in EXCLUSIVE mode. Then GRUB2 SNP open will fail according to UE=
FI spec.
> Sadly we do not have a control on other stuff and one day our approach may=
 fail
> because somebody decided to open SNP in EXCLUSIVE mode in e.g. a driver. D=
oes
> it mean that migration to MNP is one sensible solution for our problems? A=
s I know
> this is huge overhaul, so, we should think twice before choosing that way.=



   Then it is fortunate that when I wrote the MNP implementation that we shi=
p with Oracle Solaris 11.2, that I tested it on many thousands of systems as=
 well as on new UEFI implementations at the UEFI Plugfest ;).

  --S



>=20
> Daniel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

