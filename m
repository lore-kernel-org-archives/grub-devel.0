Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YikGR-0007ae-OS
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2015 09:55:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58230)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YibmY-00045o-AV
	for grub-devel@gnu.org; Thu, 16 Apr 2015 00:52:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YibmV-0008FG-46
	for grub-devel@gnu.org; Thu, 16 Apr 2015 00:52:06 -0400
Received: from nk11p03mm-asmtpout001.mac.com ([17.158.232.236]:58775
	helo=nk11p03mm-asmtp001.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YibmU-0008Eo-UH
	for grub-devel@gnu.org; Thu, 16 Apr 2015 00:52:03 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMV00C8DUUFEI00@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Thu, 16 Apr 2015 04:51:53 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-16_02:2015-04-15, 2015-04-16,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504160044
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH 2/2] lz4 overflow bug
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20150416072001.736b679a@opensuse.site>
Date: Thu, 16 Apr 2015 07:51:50 +0300
Content-transfer-encoding: quoted-printable
Message-id: <FD5FFE6F-3922-4BF3-9A04-C06A4CD9029A@me.com>
References: <8D975920-FC91-4FB5-8707-90A40BDB74B1@me.com>
	<20150416072001.736b679a@opensuse.site>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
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
X-List-Received-Date: Thu, 16 Apr 2015 04:52:07 -0000


> On 16.04.2015, at 7:20, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Wed, 15 Apr 2015 23:51:16 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> hi!
>>=20
>> yep, this old bug is not fixed in grub. cpy can (theoretically?) =
overflow.
>=20
> You mean "length"? Or do you really mean pointer overflow?
>=20
> Anyway in both cases it seems more reasonable to check when length is
> computed, not after overflow, when it is already too late.

integer overflow.  from 0xFFFFFFFF to 0x0.

>=20
>>=20
>> ---
>> grub-core/fs/zfs/zfs_lz4.c |    2 ++
>> 1 file changed, 2 insertions(+)
>>=20
>> diff --git a/grub-core/fs/zfs/zfs_lz4.c b/grub-core/fs/zfs/zfs_lz4.c
>> index 1212a89..ca6445d 100644
>> --- a/grub-core/fs/zfs/zfs_lz4.c
>> +++ b/grub-core/fs/zfs/zfs_lz4.c
>> @@ -185,6 +185,8 @@ LZ4_uncompress_unknownOutputSize(const char =
*source,
>> 		}
>> 		/* copy literals */
>> 		cpy =3D op + length;
>> +		if (cpy < op)
>> +			goto _output_error;
>> 		if ((cpy > oend - COPYLENGTH) ||
>> 		    (ip + length > iend - COPYLENGTH)) {
>> 			if (cpy > oend)
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


