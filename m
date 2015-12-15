Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a8dVe-00031F-QQ
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2015 19:30:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49701)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jaegeuk@kernel.org>) id 1a8dVb-00030x-Bm
	for grub-devel@gnu.org; Mon, 14 Dec 2015 19:30:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jaegeuk@kernel.org>) id 1a8dVX-0006K8-3E
	for grub-devel@gnu.org; Mon, 14 Dec 2015 19:30:27 -0500
Received: from mail.kernel.org ([198.145.29.136]:40447)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jaegeuk@kernel.org>) id 1a8dVW-0006K0-Ra
	for grub-devel@gnu.org; Mon, 14 Dec 2015 19:30:23 -0500
Received: from mail.kernel.org (localhost [127.0.0.1])
	by mail.kernel.org (Postfix) with ESMTP id 7594F20351;
	Tue, 15 Dec 2015 00:30:20 +0000 (UTC)
Received: from localhost (107-1-141-74-ip-static.hfc.comcastbusiness.net
	[107.1.141.74])
	(using TLSv1.2 with cipher AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by mail.kernel.org (Postfix) with ESMTPSA id 6E152202BE;
	Tue, 15 Dec 2015 00:30:19 +0000 (UTC)
Date: Mon, 14 Dec 2015 16:30:18 -0800
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [f2fs-dev] [PATCH v3] F2FS support
Message-ID: <20151215003018.GC48918@jaegeuk.local>
References: <1427185140-41120-1-git-send-email-jaegeuk@kernel.org>
	<20150403224908.GB25673@jaegeuk-mac02.mot.com>
	<20151119212824.GA11666@jaegeuk.local> <566E7DAA.4010202@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <566E7DAA.4010202@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 198.145.29.136
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	linux-f2fs-devel@lists.sourceforge.net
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
X-List-Received-Date: Tue, 15 Dec 2015 00:30:29 -0000

Thank you for the review.

On Mon, Dec 14, 2015 at 11:28:26AM +0300, Andrei Borzenkov wrote:
> 20.11.2015 00:28, Jaegeuk Kim =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Hello,
> >=20
> > Change log from v2:
> >  o Enhance the code quality suggested by Andrei
> >=20
> > Sorry for the long delay.
> > Could you please check this patch?
> >=20
> > Thank you so much,
> >=20
>=20
> Thank you for continuing to work on it!
>=20
> ...
>=20
> > +
> > +static inline int
> > +grub_generic_test_bit (int nr, const grub_uint32_t *addr)
> > +{
> > +  return 1UL & (addr[nr / 32] >> (nr & 31));
> > +}
> > +
>=20
> As already discussed this code is wrong on big-endian platform. On-disk
> bitmap is little-endian and kernel explicitly uses test_bit_le() here.

Got it.

>=20
> > +static inline char *
> > +__inline_addr (struct grub_f2fs_inode *inode)
> > +{
> > +  return (char *)&inode->i_addr[1];
> > +}
> > +
> > +static inline grub_uint64_t
> > +grub_f2fs_file_size (struct grub_f2fs_inode *inode)
> > +{
> > +  return grub_le_to_cpu64 (inode->i_size);
> > +}
> > +
> > +static inline grub_uint32_t
> > +__start_cp_addr (struct grub_f2fs_data *data)
> > +{
> > +  struct grub_f2fs_checkpoint *ckpt =3D &data->ckpt;
> > +  grub_uint64_t ckpt_version =3D grub_le_to_cpu64 (ckpt->checkpoint_=
ver);
> > +  grub_uint32_t start_addr =3D data->cp_blkaddr;
> > +
> > +  if (!(ckpt_version & 1))
>=20
> This can use grub_cpu_to_le64_compile_time (1)

Done.

>=20
> ...
>=20
> > +static inline int
> > +grub_f2fs_test_bit (grub_uint32_t nr, const char *p)
> > +{
> > +  int mask;
> > +
> > +  p +=3D (nr >> 3);
> > +  mask =3D 1 << (7 - (nr & 0x07));
> > +  return (mask & *p) !=3D 0;
>=20
> This is really just "return mask & *p".

Okay.

>=20
> > +}
> > +
> > +static int
> > +grub_f2fs_sanity_check_sb (struct grub_f2fs_superblock *sb)
> > +{
> > +  grub_uint32_t log_sectorsize, log_sectors_per_block;
> > +
> > +  if (sb->magic !=3D grub_cpu_to_le32_compile_time (F2FS_SUPER_MAGIC=
))
> > +    return -1;
> > +
> > +  if (sb->log_blocksize !=3D grub_cpu_to_le32_compile_time (F2FS_BLK=
_BITS))
> > +    return -1;
> > +
> > +  log_sectorsize =3D grub_le_to_cpu32 (sb->log_sectorsize);
> > +  log_sectors_per_block =3D grub_le_to_cpu32 (sb->log_sectors_per_bl=
ock);
> > +
> > +  if (log_sectorsize > F2FS_MAX_LOG_SECTOR_SIZE)
> > +    return -1;
> > +
> > +  if (log_sectorsize < F2FS_MIN_LOG_SECTOR_SIZE)
> > +    return -1;
> > +
> > +  if (log_sectors_per_block + log_sectorsize !=3D F2FS_MAX_LOG_SECTO=
R_SIZE)
>=20
> This sounds like it should actually be F2FS_BLK_BITS; at least assuming
> that F2FS_MAX_LOG_SECTOR_SIZE may differ from F2FS_BLK_BITS.
>=20

Yup. In order to avoid confusion, I removed F2FS_MAX_LOG_SECTOR_SIZE.

> ...
>=20
> > +
> > +static grub_ssize_t
> > +grub_f2fs_read_file (grub_fshelp_node_t node,
> > +		grub_disk_read_hook_t read_hook, void *read_hook_data,
> > +		grub_off_t pos, grub_size_t len, char *buf)
> > +{
> > +  struct grub_f2fs_inode *inode =3D &node->inode.i;
> > +  grub_off_t filesize =3D grub_f2fs_file_size (inode);
> > +  char *inline_addr =3D __inline_addr (inode);
> > +
> > +  if (inode->i_inline & F2FS_INLINE_DATA)
> > +    {
> > +      if (pos > filesize || filesize > MAX_INLINE_DATA)
> > +        {
> > +          grub_error (GRUB_ERR_BAD_FS, "corrupted inline_data: need =
fsck");
>=20
>=20
> Sorry for confusion, my fault. pos > filesize was OK, but filesize >
> MAX_INLINE_DATA not.

If filesize is over MAX_INLINE_DATA, this file is corrupted as well.
It will cause boundary violation during memcpy below.

>=20
> ...
>=20
> > +
> > +/* TODO: mkfs.f2fs stores label in a wrong way. Should be fixed. */
> > +static void
> > +grub_f2fs_unicode_to_ascii (grub_uint8_t *out_buf, grub_uint16_t *in=
_buf)
> > +{
> > +  grub_uint16_t *pchTempPtr =3D in_buf;
> > +  grub_uint8_t *pwTempPtr =3D out_buf;
> > +
> > +  while (*pchTempPtr !=3D '\0')
> > +    {
> > +      *pwTempPtr =3D (grub_uint8_t) *pchTempPtr;
> > +      pchTempPtr++;
> > +      pwTempPtr++;
> > +    }
> > +  *pwTempPtr =3D '\0';
> > +  return;
> > +}
>=20
> Sorry, I do not see how it can work on both big and little endian
> platforms. What byte order is used for on-disk label? Why cannot you us=
e
> grub_utf16_to_utf8 as I asked last time?
>=20
> Also please add bundary check, do not rely on correct content.

Got it. I refactored this here and in f2fs-tools as well.
Could you check v4?

Thanks,

>=20
>=20
>=20
> -----------------------------------------------------------------------=
-------
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

