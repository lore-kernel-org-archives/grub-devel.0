Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcfgi-0001AF-5i
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 17:26:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40717)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bcfgf-000187-1X
	for grub-devel@gnu.org; Wed, 24 Aug 2016 17:26:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bcfgZ-0006IZ-U0
	for grub-devel@gnu.org; Wed, 24 Aug 2016 17:26:15 -0400
Received: from st13p35im-asmtp002.me.com ([17.164.199.65]:41415)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bcfgZ-0006IN-Mr
	for grub-devel@gnu.org; Wed, 24 Aug 2016 17:26:11 -0400
Received: from process-dkim-sign-daemon.st13p35im-asmtp002.me.com by
	st13p35im-asmtp002.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	id <0OCF00000N1BQD00@st13p35im-asmtp002.me.com> for grub-devel@gnu.org;
	Wed, 24 Aug 2016 21:26:11 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=4d515a;
	t=1472073971; bh=zwm+UXDPkzOqH+oFg0y0T1hGKcZLrRKNbeX8r2Cgiug=;
	h=Content-type:MIME-version:Subject:From:Date:Message-id:To;
	b=XNd1yNg0EmY+m1I5/3OhLeGUeTwN9CToExxU+gaWN9NyjQ93N6M9Otoqvg4Pvl3gK
	+cH9S+OsnRhsAz9aVll/q+gT7g/Cc51ORt359nnGgs/db5DsDza38XwSq1UMx1X87B
	j12hlLzlFWVn2xSBSKcpjz9mfaR9OCf/MdArhfTaKwTqbT5CHy/LkTHhlvldjS0N52
	likwvLGAk8vRMvgozH++AVbIHnDOS0oQR5heE8KXZw1RG195Yvp8NBRIajOZGEhm12
	4oplh9b9vKUBqnPvH21im71cQjKUfJaciXcFbdd35USVYuqjxeTMpGg7ljJ3I2Yvi1
	33XjFwIdcN6XQ==
Received: from nazgul.lan (220-90-235-80.dyn.estpak.ee [80.235.90.220])
	by st13p35im-asmtp002.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	with ESMTPSA id <0OCF002E6NJJMB00@st13p35im-asmtp002.me.com>; Wed,
	24 Aug 2016 21:26:10 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-08-24_10:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1015 suspectscore=2 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1603290000 definitions=main-1608240227
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [bug #48885] zfs_mount fails with `org.zfsonlinux:large_dnode`
	enabled: Unsupported features in pool
From: Toomas Soome <tsoome@me.com>
In-reply-to: <14abee20-6157-76ec-d6c7-f2a6da73ab82@gmail.com>
Date: Thu, 25 Aug 2016 00:26:07 +0300
Cc: Brian Behlendorf <behlendorf1@llnl.gov>,
	The development of GNU GRUB <grub-devel@gnu.org>, Ned Bass <bass6@llnl.gov>
Content-transfer-encoding: quoted-printable
Message-id: <C6649701-6AB7-4F24-AB32-831213C42FA6@me.com>
References: <20160824-172152.sv105496.85466@savannah.gnu.org>
	<ef1558f8-5ad3-17ea-0669-93d7dd201fdf@gmail.com>
	<E036F096-7C34-41F0-849E-80E792642501@me.com> <57BDFF4C.60806@llnl.gov>
	<14abee20-6157-76ec-d6c7-f2a6da73ab82@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.3124)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 17.164.199.65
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
X-List-Received-Date: Wed, 24 Aug 2016 21:26:18 -0000


> On 25. aug 2016, at 0:04, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> 24.08.2016 23:10, Brian Behlendorf =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Thomas,
>>=20
>> You should be able to simply add 'org.zfsonlinux:large_dnode' to the
>> list of supported features.  As long as the dataset property =
dnodesize
>> is set to legacy there won't be any on-disk format changes.  The =
dnodes
>> on disk will still be 512 bytes in size and it will just leverage =
some
>> previously unused pad space in the dnode_phys_t.
>>=20
>> Since we were concerned about grub support the zfs command now =
prohibits
>> users from setting the dnodesize property to a non-legacy value for
>> datasets with the bootfs property set.
>>=20
>=20
> We have no way to restrict which filesystems users will access at boot
> time. Can we check value of this property in grub?

yes, this is exactly why the features for read list exist - if the pool =
is adding entry there and boot loader does not have matching entry in =
its implementation, you deny the access to pool. Which is exactly what =
did happen for this user.

>=20
>> It shouldn't be a huge amount of work to fully support large dnode in
>> grub but simply allowing the feature flag and checking the property
>> should be enough for the vast majority of use cases.
>>=20
>=20
> It sounds like simply allowing this feature may access filesystem with
> incompatible on-disk format. Either we need additional checks for =
legacy
> format or we need full support for new format.

sounds reasonable.=20

rgds,
toomas=

