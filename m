Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S6q5U-0006Ac-5r
	for mharc-grub-devel@gnu.org; Sun, 11 Mar 2012 17:13:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1S6q59-000699-6F
	for grub-devel@gnu.org; Sun, 11 Mar 2012 17:13:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1S6q56-0007a7-N7
	for grub-devel@gnu.org; Sun, 11 Mar 2012 17:13:34 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:23630)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1S6q56-0007Zi-Gm
	for grub-devel@gnu.org; Sun, 11 Mar 2012 17:13:32 -0400
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by acsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q2BLDR4w020807
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sun, 11 Mar 2012 21:13:28 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q2BLDQQc000713
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 11 Mar 2012 21:13:27 GMT
Received: from abhmt120.oracle.com (abhmt120.oracle.com [141.146.116.72])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q2BLDQFP004539
	for <grub-devel@gnu.org>; Sun, 11 Mar 2012 16:13:26 -0500
Received: from [10.22.4.211] (/166.205.136.94)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 11 Mar 2012 14:13:26 -0700
Subject: Re: Grub version variable in shell
References: <4F5C10A0.1060802@googlemail.com> <4F5C1321.1050403@gmail.com>
	<4F5C920D.7070808@googlemail.com> <4F5C9ECF.5010707@gmail.com>
	<4F5CAEBE.3060905@googlemail.com> <4F5CB18D.9070506@gmail.com>
	<4F5CB3F3.1000806@googlemail.com> <4F5CB4C1.4070400@gmail.com>
	<4F5CBDB0.60903@anvo-it.de>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=utf-8
X-Mailer: iPhone Mail (9B179)
In-Reply-To: <4F5CBDB0.60903@anvo-it.de>
Message-Id: <CABC2003-1A5A-4B32-AC7E-B0E5F8289558@oracle.com>
Date: Sun, 11 Mar 2012 14:13:21 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090204.4F5D1578.0048,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Sun, 11 Mar 2012 21:13:55 -0000

If you're going to have a version string, perhaps more granularity over the m=
ajor.minor would be good to have, perhaps even using the bzr commit number. =
 It would make tracking bugs easier from users as well.

  --S

On Mar 11, 2012, at 7:58 AM, Andreas Vogel <Andreas.Vogel@anvo-it.de> wrote:=


> Am 11.03.2012 15:20, schrieb Vladimir '=CF=86-coder/phcoder' Serbinenko:
>> On 11.03.2012 15:17, Andreas Born wrote:
>>> Yes, that would be fine with me too. I thought about that too, but
>>> actually I didn't quite see the difference between this and
>>> grub_version or grub_version_min.
>>> Maybe there could be:
>>> - feature_200_release: or whatever the version is if somebody
>>> really only wants to test/support that one version
>>> - feature_20x_release: or whatever appropriate for a series of
>>> releases where it's possible to be backwards compatible
>>>=20
>> feature_*_release wouldn't be removed for the next release.
> The feature_* variables are great. Anyway I support Andreas suggestion
> having a GRUB version variable (like many other interpreters/shells are
> using it, e.g. BASH, Perl, TCL).
> BASH is using 2 variables for it: BASH_VERSION and BASH_VERSINFO. The
> second one provides an easy way to get the version, sub-version, etc.
> (and eliminates the problems with parsing Andreas was mentioning
> before). GRUB could provide something similar, but that's just a thought
> which came up right now.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

