Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yjqf5-0000wh-UX
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2015 10:57:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46047)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yjqf3-0000wZ-9r
	for grub-devel@gnu.org; Sun, 19 Apr 2015 10:57:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yjqey-0002u9-FA
	for grub-devel@gnu.org; Sun, 19 Apr 2015 10:57:29 -0400
Received: from nk11p03mm-asmtpout001.mac.com ([17.158.232.236]:58326
	helo=nk11p03mm-asmtp001.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yjqey-0002u1-8w
	for grub-devel@gnu.org; Sun, 19 Apr 2015 10:57:24 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NN200EBQ6V5ZY20@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Sun, 19 Apr 2015 14:57:08 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-19_03:2015-04-17, 2015-04-19,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504190130
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH 3/5] zfs com.delphix:hole_birth feature support
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20150419175105.0e816053@opensuse.site>
Date: Sun, 19 Apr 2015 17:57:04 +0300
Content-transfer-encoding: quoted-printable
Message-id: <2CB0E10D-6AEF-4345-A3B4-5B62167E9987@me.com>
References: <35A91AA4-73E2-46D7-8E86-3323C3299DD1@me.com>
	<20150419171102.6433b4b4@opensuse.site>
	<D501B0BF-7CCC-4788-BC44-43F3DB2EBACC@me.com>
	<20150419175105.0e816053@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 19 Apr 2015 14:57:30 -0000


> On 19.04.2015, at 17:51, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Sun, 19 Apr 2015 17:40:16 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> the features in openzfs have different effects, some affect only =
writes and are therefore read only compatible - such feature does not =
need any changes for reads, this feature is not read only compatible and =
therefore, once this feature is enabled, reader code must be changed =
accordingly.
>>=20
>> so, what they did with hole_birth was they started to insert block =
birth timestamps for blocks being released to make it possible to track =
such blocks while doing zfs send (when block has birth time, you know =
its place on timeline of snapshots). as old reader code was relying on =
blk_birth =3D=3D 0 to detect an hole, after hole_birth is enabled, hole =
blk_birth is not 0 any more, so the solution is to check if DVA pointers =
are zero instead. and thats exactly what its about. =20
>=20
> And if hole_birth is *not* enabled on a filesystem we are reading?
> Should not old code be used in this case?


not really, as for holes, DVA pointers are  zero anyhow. I guess the =
original implementation used blk_birth to save extra compare - so the =
new read code is compatible with old data.


>=20
>>=20
>> reference:
>> =
https://github.com/illumos/illumos-gate/commit/43466aae47bfcd2ad9bf501faec=
8e75c08095e4f=20
>>=20
>>=20
>>=20
>>> On 19.04.2015, at 17:11, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>> =D0=92 Thu, 16 Apr 2015 08:22:08 +0300
>>> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>=20
>>> This really needs better explanation. Otherwise this looks like =
either
>>> old code was broken to start with and it is a bug fix or new code =
needs
>>> some conditionals on new feature.
>>>=20
>>>>=20
>>>> ---
>>>> grub-core/fs/zfs/zfs.c |    6 ++++--
>>>> include/grub/zfs/spa.h |    4 +++-
>>>> 2 files changed, 7 insertions(+), 3 deletions(-)
>>>>=20
>>>> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
>>>> index 2689986..a731c3d 100644
>>>> --- a/grub-core/fs/zfs/zfs.c
>>>> +++ b/grub-core/fs/zfs/zfs.c
>>>> @@ -280,7 +280,9 @@ grub_crypto_cipher_handle_t =
(*grub_zfs_load_key) (const struct grub_zfs_key *key
>>>> */
>>>> #define MAX_SUPPORTED_FEATURE_STRLEN 50
>>>> static const char *spa_feature_names[] =3D {
>>>> -  "org.illumos:lz4_compress",NULL
>>>> +  "org.illumos:lz4_compress",
>>>> +  "com.delphix:hole_birth",
>>>> +  NULL
>>>> };
>>>>=20
>>>> static int
>>>> @@ -1751,7 +1753,7 @@ zio_read_gang (blkptr_t * bp, =
grub_zfs_endian_t endian, dva_t * dva, void *buf,
>>>>=20
>>>>  for (i =3D 0; i < SPA_GBH_NBLKPTRS; i++)
>>>>    {
>>>> -      if (zio_gb->zg_blkptr[i].blk_birth =3D=3D 0)
>>>> +      if (BP_IS_HOLE(&zio_gb->zg_blkptr[i]))
>>>> 	continue;
>>>>=20
>>>>      err =3D zio_read_data (&zio_gb->zg_blkptr[i], endian, buf, =
data);
>>>> diff --git a/include/grub/zfs/spa.h b/include/grub/zfs/spa.h
>>>> index 7edb8ab..df43b6b 100644
>>>> --- a/include/grub/zfs/spa.h
>>>> +++ b/include/grub/zfs/spa.h
>>>> @@ -279,7 +279,9 @@ typedef struct blkptr {
>>>>=20
>>>> #define	BP_IDENTITY(bp)		(&(bp)->blk_dva[0])
>>>> #define	BP_IS_GANG(bp)		DVA_GET_GANG(BP_IDENTITY(bp))
>>>> -#define	BP_IS_HOLE(bp)		((bp)->blk_birth =3D=3D 0)
>>>> +#define	DVA_IS_EMPTY(dva)	((dva)->dva_word[0] =3D=3D 0ULL =
&& \
>>>> +				(dva)->dva_word[1] =3D=3D 0ULL)
>>>> +#define	BP_IS_HOLE(bp)		DVA_IS_EMPTY(BP_IDENTITY(bp))
>>>>=20
>>>> /* BP_IS_RAIDZ(bp) assumes no block compression */
>>>> #define	BP_IS_RAIDZ(bp)		=
(DVA_GET_ASIZE(&(bp)->blk_dva[0]) > \
>>>=20
>>>=20
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel


