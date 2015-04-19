Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YjvIG-0005pK-Mv
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2015 15:54:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YjvIF-0005pD-4t
	for grub-devel@gnu.org; Sun, 19 Apr 2015 15:54:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YjvIB-0002XE-UQ
	for grub-devel@gnu.org; Sun, 19 Apr 2015 15:54:15 -0400
Received: from nk11p03mm-asmtp002.mac.com ([17.158.232.237]:39812)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YjvIB-0002Wr-Os
	for grub-devel@gnu.org; Sun, 19 Apr 2015 15:54:11 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp002.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NN200CFAKLBEM40@nk11p03mm-asmtp002.mac.com> for
	grub-devel@gnu.org; Sun, 19 Apr 2015 19:53:40 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-19_03:2015-04-17, 2015-04-19,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=8 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504190177
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH 5/5] zfs extensible_dataset and large_blocks feature
	support
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20150419224040.44ec3e70@opensuse.site>
Date: Sun, 19 Apr 2015 22:53:35 +0300
Content-transfer-encoding: quoted-printable
Message-id: <9505B405-2124-4FCC-9527-41C5BE5B045A@me.com>
References: <D4DEDCE6-A44A-4EBE-8ECB-DC5BA807D103@me.com>
	<20150419224040.44ec3e70@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.237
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
X-List-Received-Date: Sun, 19 Apr 2015 19:54:16 -0000


> On 19.04.2015, at 22:40, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Thu, 16 Apr 2015 08:24:38 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>=20
> Could you explain how these changes affect large block read? As far as
> I understand, this feature is basically "for free" - changes were
> needed to allow large block writes, but on disk format already
> supported them so reading should have just worked?
>=20


yes, large block is basically free, but, there are 2 conditions.=20

1. large blocks basically use extensible dataset feature, or to be =
exact, setting recordsize above 128k will trigger large_block feature to =
be enabled and storing such blocks is using feature extensible dataset. =
so the extensible dataset is prerequisite.

2. once large block is enabled, its listed in label as well, and =
therefore it should be listed in spa_feature_names, which is list of =
supported features.

but otherwise, reading large blocks does not require any other changes =
(assuming there is enough memory to read those blocks).

rgds,
toomas



>> ---
>> grub-core/fs/zfs/zfs.c |   18 +++++++++++-------
>> 1 file changed, 11 insertions(+), 7 deletions(-)
>>=20
>> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
>> index da44131..4a542e0 100644
>> --- a/grub-core/fs/zfs/zfs.c
>> +++ b/grub-core/fs/zfs/zfs.c
>> @@ -283,6 +283,8 @@ static const char *spa_feature_names[] =3D {
>>   "org.illumos:lz4_compress",
>>   "com.delphix:hole_birth",
>>   "com.delphix:embedded_data",
>> +  "com.delphix:extensible_dataset",
>> +  "org.open-zfs:large_blocks",
>>   NULL
>> };
>>=20
>> @@ -3080,7 +3082,7 @@ get_filesystem_dnode (dnode_end_t * mosmdn, =
char *fsname,
>>=20
>>   grub_dprintf ("zfs", "alive\n");
>>=20
>> -  err =3D dnode_get (mosmdn, objnum, DMU_OT_DSL_DIR, mdn, data);
>> +  err =3D dnode_get (mosmdn, objnum, 0, mdn, data);
>>   if (err)
>>     return err;
>>=20
>> @@ -3113,7 +3115,7 @@ get_filesystem_dnode (dnode_end_t * mosmdn, =
char *fsname,
>>       if (err)
>> 	return err;
>>=20
>> -      err =3D dnode_get (mosmdn, objnum, DMU_OT_DSL_DIR, mdn, data);
>> +      err =3D dnode_get (mosmdn, objnum, 0, mdn, data);
>>       if (err)
>> 	return err;
>>=20
>> @@ -3268,8 +3270,7 @@ dnode_get_fullpath (const char *fullpath, =
struct subvolume *subvol,
>>=20
>>   grub_dprintf ("zfs", "endian =3D %d\n", subvol->mdn.endian);
>>=20
>> -  err =3D dnode_get (&(data->mos), headobj, DMU_OT_DSL_DATASET, =
&subvol->mdn,
>> -		   data);
>> +  err =3D dnode_get (&(data->mos), headobj, 0, &subvol->mdn, data);
>>   if (err)
>>     {
>>       grub_free (fsname);
>> @@ -3665,8 +3666,11 @@ zfs_mount (grub_device_t dev)
>>   if (ub->ub_version >=3D SPA_VERSION_FEATURES &&
>>       check_mos_features(&((objset_phys_t *) =
osp)->os_meta_dnode,ub_endian,
>> 			 data) !=3D 0)
>> -    return NULL;
>> -=09
>> +    {
>> +      grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
>> +      return NULL;
>> +    }
>> +
>>   /* Got the MOS. Save it at the memory addr MOS. */
>>   grub_memmove (&(data->mos.dn), &((objset_phys_t *) =
osp)->os_meta_dnode,
>> 		DNODE_SIZE);
>> @@ -3963,7 +3967,7 @@ fill_fs_info (struct grub_dirhook_info *info,
>>     {
>>       headobj =3D grub_zfs_to_cpu64 (((dsl_dir_phys_t *) DN_BONUS =
(&mdn.dn))->dd_head_dataset_obj, mdn.endian);
>>=20
>> -      err =3D dnode_get (&(data->mos), headobj, DMU_OT_DSL_DATASET, =
&mdn, data);
>> +      err =3D dnode_get (&(data->mos), headobj, 0, &mdn, data);
>>       if (err)
>> 	{
>> 	  grub_dprintf ("zfs", "failed here\n");
>=20


