Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dsogg-0004Yl-Oy
	for mharc-grub-devel@gnu.org; Fri, 15 Sep 2017 07:21:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57220)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1dsoge-0004XS-KQ
	for grub-devel@gnu.org; Fri, 15 Sep 2017 07:21:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1dsoga-0002C5-Mm
	for grub-devel@gnu.org; Fri, 15 Sep 2017 07:21:32 -0400
Received: from st13p35im-asmtp002.me.com ([17.164.199.65]:22545)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tsoome@me.com>) id 1dsoga-0002BA-FN
	for grub-devel@gnu.org; Fri, 15 Sep 2017 07:21:28 -0400
Received: from process-dkim-sign-daemon.st13p35im-asmtp002.me.com by
	st13p35im-asmtp002.me.com
	(Oracle Communications Messaging Server 8.0.1.2.20170607 64bit (built
	Jun 7 2017)) id <0OWB00800J8M9V00@st13p35im-asmtp002.me.com> for
	grub-devel@gnu.org; Fri, 15 Sep 2017 11:21:25 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=04042017;
	t=1505474485; bh=8OwGNoV3XTZLGL9nwRm3MgM2VoYkpQUnqsgqhgDdiaE=;
	h=From:Content-type:MIME-version:Subject:Message-id:Date:To;
	b=t1Fx3fz0fu0GenoVxb70yk9I1Az/ASAjETcllsd+O8Gi+3WT4RCTOaZU4a4W6Ztbl
	DmAtDoJYkFvFCybx3hQtkHttc8Z7heSbjfqqSQq/ejpmeDzOggTgpk5rROyDDLTgRh
	QYBUaH/xjgucg5UpYdJdpPqEKOD0uK84kO1jzuCM+R5RzIi/A0AZ6ggvCj0TKxCP8z
	6dRCFRg+siNMEQsmQjb7QkJ1oUKfiIp1oKabMPHBkwhiKsMirKVaBhcXLyzqVhoH3p
	jHk/8JneA2AXm3pNAtL6B9lR83fzgTjinDtOt6IMNjEONHAZqsxfmIurEIzhkBVwaX
	N+AU7Ry+jpEYQ==
Received: from icloud.com ([127.0.0.1]) by st13p35im-asmtp002.me.com
	(Oracle Communications Messaging Server 8.0.1.2.20170607 64bit (built
	Jun 7
	2017)) with ESMTPSA id <0OWB00NQVJJIGW20@st13p35im-asmtp002.me.com> for
	grub-devel@gnu.org; Fri, 15 Sep 2017 11:21:25 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2017-09-15_04:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1015 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1707230000 definitions=main-1709150169
From: Toomas Soome <tsoome@me.com>
Content-type: multipart/mixed;
	boundary="Apple-Mail=_F6EC2795-F7C6-4CAA-B937-F942E323AF72"
MIME-version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: help needed with zfs zol large_dnode feature
Message-id: <B91610FA-C2D6-4BA4-8731-511FE55BA89C@me.com>
Date: Fri, 15 Sep 2017 14:21:17 +0300
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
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
X-List-Received-Date: Fri, 15 Sep 2017 11:21:33 -0000


--Apple-Mail=_F6EC2795-F7C6-4CAA-B937-F942E323AF72
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

hi!

Since I do not have grub build setup/linux, I=E2=80=99m looking for help =
to verify the patch build and testing for zol large_dnode feature =
support. The patch is attached.

thanks,
toomas


--Apple-Mail=_F6EC2795-F7C6-4CAA-B937-F942E323AF72
Content-Disposition: attachment;
	filename=0001-grub-zfs-reader-should-support-large_dnode.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="0001-grub-zfs-reader-should-support-large_dnode.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=206e54750c2f6fc37e072849e954eb7ca95c077956=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Toomas=20Soome=20<tsoome@me.com>=0ADate:=20=
Fri,=2015=20Sep=202017=2014:00:56=20+0300=0ASubject:=20[PATCH]=20grub=20=
zfs=20reader=20should=20support=20large_dnode=0A=0A---=0A=20=
grub-core/fs/zfs/zfs.c=20=20=20|=20=209=20++++----=0A=20=
include/grub/zfs/dnode.h=20|=2054=20=
+++++++++++++++++++++++++++++++++++++++++-------=0A=202=20files=20=
changed,=2052=20insertions(+),=2011=20deletions(-)=0A=0Adiff=20--git=20=
a/grub-core/fs/zfs/zfs.c=20b/grub-core/fs/zfs/zfs.c=0Aindex=20=
6e1fff9e9..f058c19dd=20100644=0A---=20a/grub-core/fs/zfs/zfs.c=0A+++=20=
b/grub-core/fs/zfs/zfs.c=0A@@=20-285,6=20+285,7=20@@=20static=20const=20=
char=20*spa_feature_names[]=20=3D=20{=0A=20=20=20=
"com.delphix:embedded_data",=0A=20=20=20=
"com.delphix:extensible_dataset",=0A=20=20=20=
"org.open-zfs:large_blocks",=0A+=20=20"org.zfsonlinux:large_dnode",=0A=20=
=20=20NULL=0A=20};=0A=20=0A@@=20-2936,7=20+2937,7=20@@=20dnode_get_path=20=
(struct=20subvolume=20*subvol,=20const=20char=20*path_in,=20dnode_end_t=20=
*dn,=0A=20=09=20=20=20=20}=0A=20=09=20=20else=20if=20=
(dnode_path->dn.dn.dn_flags=20&=20DNODE_FLAG_SPILL_BLKPTR)=0A=20=09=20=20=
=20=20{=0A-=09=20=20=20=20=20=20blkptr_t=20*bp=20=3D=20=
&dnode_path->dn.dn.dn_spill;=0A+=09=20=20=20=20=20=20blkptr_t=20*bp=20=3D=20=
DN_SPILL_BLKPTR(&dnode_path->dn.dn);=0A=20=09=20=20=20=20=20=20=0A=20=09=20=
=20=20=20=20=20err=20=3D=20zio_read=20(bp,=20dnode_path->dn.endian,=20=
&sahdrp,=20NULL,=20data);=0A=20=09=20=20=20=20=20=20if=20(err)=0A@@=20=
-3819,7=20+3820,7=20@@=20grub_zfs_open=20(struct=20grub_file=20*file,=20=
const=20char=20*fsfilename)=0A=20=09}=0A=20=20=20=20=20=20=20else=20if=20=
(data->dnode.dn.dn_flags=20&=20DNODE_FLAG_SPILL_BLKPTR)=0A=20=09{=0A-=09=20=
=20blkptr_t=20*bp=20=3D=20&data->dnode.dn.dn_spill;=0A+=09=20=20blkptr_t=20=
*bp=20=3D=20DN_SPILL_BLKPTR(&data->dnode.dn);=0A=20=0A=20=09=20=20err=20=
=3D=20zio_read=20(bp,=20data->dnode.endian,=20&sahdrp,=20NULL,=20data);=0A=
=20=09=20=20if=20(err)=0A@@=20-4015,7=20+4016,7=20@@=20fill_fs_info=20=
(struct=20grub_dirhook_info=20*info,=0A=20=09}=0A=20=20=20=20=20=20=20=
else=20if=20(dn.dn.dn_flags=20&=20DNODE_FLAG_SPILL_BLKPTR)=0A=20=09{=0A-=09=
=20=20blkptr_t=20*bp=20=3D=20&dn.dn.dn_spill;=0A+=09=20=20blkptr_t=20*bp=20=
=3D=20DN_SPILL_BLKPTR(&dn.dn);=0A=20=0A=20=09=20=20err=20=3D=20zio_read=20=
(bp,=20dn.endian,=20&sahdrp,=20NULL,=20data);=0A=20=09=20=20if=20(err)=0A=
@@=20-4068,7=20+4069,7=20@@=20iterate_zap=20(const=20char=20*name,=20=
grub_uint64_t=20val,=20struct=20grub_zfs_dir_ctx=20*ctx)=0A=20=09}=0A=20=20=
=20=20=20=20=20else=20if=20(dn.dn.dn_flags=20&=20=
DNODE_FLAG_SPILL_BLKPTR)=0A=20=09{=0A-=09=20=20blkptr_t=20*bp=20=3D=20=
&dn.dn.dn_spill;=0A+=09=20=20blkptr_t=20*bp=20=3D=20=
DN_SPILL_BLKPTR(&dn.dn);=0A=20=0A=20=09=20=20err=20=3D=20zio_read=20(bp,=20=
dn.endian,=20&sahdrp,=20NULL,=20ctx->data);=0A=20=09=20=20if=20(err)=0A=
diff=20--git=20a/include/grub/zfs/dnode.h=20b/include/grub/zfs/dnode.h=0A=
index=20e4993df1e..fb2fd7329=20100644=0A---=20a/include/grub/zfs/dnode.h=0A=
+++=20b/include/grub/zfs/dnode.h=0A@@=20-35,9=20+35,19=20@@=0A=20/*=0A=20=
=20*=20Derived=20constants.=0A=20=20*/=0A-#define=09DNODE_SIZE=09(1=20<<=20=
DNODE_SHIFT)=0A-#define=09DN_MAX_NBLKPTR=09((DNODE_SIZE=20-=20=
DNODE_CORE_SIZE)=20>>=20SPA_BLKPTRSHIFT)=0A-#define=09DN_MAX_BONUSLEN=09=
(DNODE_SIZE=20-=20DNODE_CORE_SIZE=20-=20(1=20<<=20SPA_BLKPTRSHIFT))=0A=
+#define=09DNODE_MIN_SIZE=09=09(1=20<<=20DNODE_SHIFT)=0A+#define=09=
DNODE_MAX_SIZE=09=09(1=20<<=20DNODE_BLOCK_SHIFT)=0A+#define=09=
DNODE_BLOCK_SIZE=09(1=20<<=20DNODE_BLOCK_SHIFT)=0A+#define=09=
DNODE_MIN_SLOTS=09=09(DNODE_MIN_SIZE=20>>=20DNODE_SHIFT)=0A+#define=09=
DNODE_MAX_SLOTS=09=09(DNODE_MAX_SIZE=20>>=20DNODE_SHIFT)=0A+#define=09=
DN_BONUS_SIZE(dnsize)=09((dnsize)=20-=20DNODE_CORE_SIZE=20-=20\=0A+=09(1=20=
<<=20SPA_BLKPTRSHIFT))=0A+#define=09DN_SLOTS_TO_BONUSLEN(slots)=09=
DN_BONUS_SIZE((slots)=20<<=20DNODE_SHIFT)=0A+#define=09=
DN_OLD_MAX_BONUSLEN=09(DN_BONUS_SIZE(DNODE_MIN_SIZE))=0A+#define=09=
DN_MAX_NBLKPTR=09=09((DNODE_MIN_SIZE=20-=20DNODE_CORE_SIZE)=20>>=20\=0A+=09=
SPA_BLKPTRSHIFT)=0A+#define=09DN_MAX_OBJECT=09=09(1ULL=20<<=20=
DN_MAX_OBJECT_SHIFT)=0A+#define=09DN_ZERO_BONUSLEN=09=
(DN_BONUS_SIZE(DNODE_MAX_SIZE)=20+=201)=0A=20=0A=20#define=09=
DNODES_PER_BLOCK_SHIFT=09(DNODE_BLOCK_SHIFT=20-=20DNODE_SHIFT)=0A=20=
#define=09DNODES_PER_BLOCK=09(1ULL=20<<=20DNODES_PER_BLOCK_SHIFT)=0A@@=20=
-58,7=20+68,8=20@@=20typedef=20struct=20dnode_phys=20{=0A=20=09=
grub_uint8_t=20dn_flags;=09=09/*=20DNODE_FLAG_*=20*/=0A=20=09=
grub_uint16_t=20dn_datablkszsec;=09/*=20data=20block=20size=20in=20512b=20=
sectors=20*/=0A=20=09grub_uint16_t=20dn_bonuslen;=09=09/*=20length=20of=20=
dn_bonus=20*/=0A-=09grub_uint8_t=20dn_pad2[4];=0A+=09grub_uint8_t=20=
dn_extra_slots;=09/*=20#=20of=20subsequent=20slots=20consumed=20*/=0A+=09=
grub_uint8_t=20dn_pad2[3];=0A=20=0A=20=09/*=20accounting=20is=20=
protected=20by=20dn_dirty_mtx=20*/=0A=20=09grub_uint64_t=20dn_maxblkid;=09=
=09/*=20largest=20allocated=20block=20ID=20*/=0A@@=20-66,9=20+77,38=20@@=20=
typedef=20struct=20dnode_phys=20{=0A=20=0A=20=09grub_uint64_t=20=
dn_pad3[4];=0A=20=0A-=09blkptr_t=20dn_blkptr[1];=0A-=09grub_uint8_t=20=
dn_bonus[DN_MAX_BONUSLEN=20-=20sizeof=20(blkptr_t)];=0A-=09blkptr_t=20=
dn_spill;=0A+=09/*=0A+=09=20*=20The=20tail=20region=20is=20448=20bytes=20=
for=20a=20512=20byte=20dnode,=20and=0A+=09=20*=20correspondingly=20=
larger=20for=20larger=20dnode=20sizes.=20The=20spill=0A+=09=20*=20block=20=
pointer,=20when=20present,=20is=20always=20at=20the=20end=20of=20the=20=
tail=0A+=09=20*=20region.=20There=20are=20three=20ways=20this=20space=20=
may=20be=20used,=20using=0A+=09=20*=20a=20512=20byte=20dnode=20for=20=
this=20diagram:=0A+=09=20*=0A+=09=20*=200=20=20=20=20=20=20=2064=20=20=20=
=20=20=20128=20=20=20=20=20192=20=20=20=20=20256=20=20=20=20=20320=20=20=20=
=20=20384=20=20=20=20=20448=20(offset)=0A+=09=20*=20=
+---------------+---------------+---------------+-------+=0A+=09=20*=20|=20=
dn_blkptr[0]=20=20|=20dn_blkptr[1]=20=20|=20dn_blkptr[2]=20=20|=20/=20=20=
=20=20=20|=0A+=09=20*=20=
+---------------+---------------+---------------+-------+=0A+=09=20*=20|=20=
dn_blkptr[0]=20=20|=20dn_bonus[0..319]=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20|=0A+=09=20*=20=
+---------------+-----------------------+---------------+=0A+=09=20*=20|=20=
dn_blkptr[0]=20=20|=20dn_bonus[0..191]=20=20=20=20=20=20|=20dn_spill=20=20=
=20=20=20=20|=0A+=09=20*=20=
+---------------+-----------------------+---------------+=0A+=09*/=0A+=09=
union=20{=0A+=09=09blkptr_t=20dn_blkptr[1+DN_OLD_MAX_BONUSLEN/sizeof=20=
(blkptr_t)];=0A+=09=09struct=20{=0A+=09=09=09blkptr_t=20__dn_ignore1;=0A=
+=09=09=09uint8_t=20dn_bonus[DN_OLD_MAX_BONUSLEN];=0A+=09=09};=0A+=09=09=
struct=20{=0A+=09=09blkptr_t=20__dn_ignore2;=0A+=09=09uint8_t=20=
__dn_ignore3[DN_OLD_MAX_BONUSLEN=20-=0A+=09=09sizeof=20(blkptr_t)];=0A+=09=
=09=09blkptr_t=20dn_spill;=0A+=09=09};=0A+=09};=0A=20}=20dnode_phys_t;=0A=
=20=0A+#define=09DN_SPILL_BLKPTR(dnp)=09(blkptr_t=20*)((char=20*)(dnp)=20=
+=20\=0A+=09(((dnp)->dn_extra_slots=20+=201)=20<<=20DNODE_SHIFT)=20-=20=
(1=20<<=20SPA_BLKPTRSHIFT))=0A+=0A=20#endif=09/*=20_SYS_DNODE_H=20*/=0A=
--=20=0A2.13.5=0A=0A=

--Apple-Mail=_F6EC2795-F7C6-4CAA-B937-F942E323AF72--

