Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oev6p-0000A6-4N
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 15:19:07 -0400
Received: from [140.186.70.92] (port=38283 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oev6l-00009Y-No
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:19:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Oev6k-0008W9-JM
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:19:03 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:23295)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Oev6k-0008V5-Dq
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:19:02 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6UJIwkV014134
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 19:18:59 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6UFVItW023569
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 19:18:57 GMT
Received: from abhmt008.oracle.com by acsmt353.oracle.com
	with ESMTP id 472074851280517446; Fri, 30 Jul 2010 12:17:26 -0700
Received: from [192.168.2.230] (/99.103.3.187)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 30 Jul 2010 12:17:26 -0700
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPhone Mail (8A306)
In-Reply-To: <AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
Message-Id: <F95A8E8E-1C4B-48FF-9FE7-0D7783DFB5EA@oracle.com>
Date: Fri, 30 Jul 2010 12:16:56 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (iPhone Mail 8A306)
X-Source-IP: acsmt355.oracle.com [141.146.40.155]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090205.4C5325A2.0008:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Enable `grub-probe -t device' resolution on ZFS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Jul 2010 19:19:05 -0000

Don't forget to check the state of the device also.

On Jul 30, 2010, at 12:13 PM, Robert Millan <rmh@gnu.org> wrote:

> 2010/7/29, Seth Goldberg <seth.goldberg@oracle.com>:
>>=20
>>  This code will not handle a mirrored root pool.  See the Solaris
>> implementation of vdev_get_physpaths() and zpool_get_config_physpath().
>=20
> Thanks for the pointer.  I avoid reading libzfs source, but looking at the=
 dump
> from nvlist_print(), the problem seems obvious.  I'll adjust it to
> support a second
> layer.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

