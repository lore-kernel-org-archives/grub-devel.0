Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QwSb6-0001LY-Ne
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2011 01:35:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36864)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QwSb3-0001KJ-Nz
	for grub-devel@gnu.org; Thu, 25 Aug 2011 01:35:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QwSb2-0007vH-Tj
	for grub-devel@gnu.org; Thu, 25 Aug 2011 01:35:21 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:58428)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QwSb2-0007v5-Oi
	for grub-devel@gnu.org; Thu, 25 Aug 2011 01:35:20 -0400
Received: from rtcsinet22.oracle.com (rtcsinet22.oracle.com [66.248.204.30])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p7P5ZFUj015581
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 25 Aug 2011 05:35:17 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by rtcsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p7P5ZE6d017420
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 25 Aug 2011 05:35:15 GMT
Received: from abhmt108.oracle.com (abhmt108.oracle.com [141.146.116.60])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p7P5Z9Ke001638
	for <grub-devel@gnu.org>; Thu, 25 Aug 2011 00:35:09 -0500
Received: from [192.168.2.6] (/98.210.248.164)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 24 Aug 2011 22:35:09 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: getroot for ZFS without libzfs?
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <4E4D4648.1090102@gmail.com>
Date: Wed, 24 Aug 2011 22:35:08 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <8B5E58A1-B9DD-465D-BEFD-CD19E9C67DDE@oracle.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>	<CAOfDtXNKngwxUDVVX3QDY8W7gqJNYWOphhGXi2ABqVSWLPjseg@mail.gmail.com>	<BF30CF1B-0621-4355-8006-CBAD85C0CD88@gmail.com>	<CAOfDtXOhVxKFUFXYBQ7ZZrzLG1sj1Z0y+u9kPf0VtnP4_X+3tA@mail.gmail.com>
	<0C06B528-4EA9-48D4-820F-C6B408EC4CF0@gmail.com>
	<4E4D4648.1090102@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: rtcsinet22.oracle.com [66.248.204.30]
X-CT-RefId: str=0001.0A090208.4E55DF15.00F7,ss=1,re=0.000,fgs=0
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
X-List-Received-Date: Thu, 25 Aug 2011 05:35:22 -0000

Hi,

> @Seth: any comment on what Sun considers a public API?
>>>=20

  As far as I know, libzfs is not a publicly documented API.  I don't =
think I can give any assurances about its stability.

>>> Then I wouldn't use /dev/zfs.  The less stable and standard is the =
ZFS
>>> API GRUB uses, the more likely is that one can argue it doesn't fall
>>> under the "system library" exception.
> We don't need system library exception to read /dev/zfs. It's not a
> library but a way to speak with kernel which is definitely =
interprocess
> communication.

  My gut reaction to that would be that it would probably be easier for =
the ioctl interface to change than the libzfs interface, but that's my =
personal opinion :).

  If you do decide to make changes for other systems, it would be nice =
to leave in the libzfs code that exists for platforms that have it, if =
that's allowable/possible.

 --S


