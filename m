Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LqTV3-0006pI-LG
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2009 10:39:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LqTV1-0006oZ-N3
	for grub-devel@gnu.org; Sun, 05 Apr 2009 10:39:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LqTV1-0006oA-0b
	for grub-devel@gnu.org; Sun, 05 Apr 2009 10:39:03 -0400
Received: from [199.232.76.173] (port=56689 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LqTV0-0006o3-QN
	for grub-devel@gnu.org; Sun, 05 Apr 2009 10:39:02 -0400
Received: from mail.nexedi.com ([91.121.25.85]:50707 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LqTV0-00017N-5c
	for grub-devel@gnu.org; Sun, 05 Apr 2009 10:39:02 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 90C0C3D9EF
	for <grub-devel@gnu.org>; Sun,  5 Apr 2009 16:38:59 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 5 Apr 2009 23:38:56 +0900
User-Agent: KMail/1.9.10
References: <49AAB6E6.2080805@gmail.com> <49BC4D2C.7010804@gmail.com>
	<49D726A4.9040207@gmail.com>
In-Reply-To: <49D726A4.9040207@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904052338.56150.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] FAT, UFS and mtime
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 05 Apr 2009 14:39:04 -0000

On Saturday 04 April 2009 18:21:40 phcoder wrote:
> Can someone review this patch?

Looks good to me.

Thanks,
Okuji

> phcoder wrote:
> > mtime part
> > 2009-03-15  Vladimir Serbinenko  <phcoder@gmail.com>
> >
> >     Support for mtime and further expandability of dir command
> >
> >     * include/grub/lib/datetime.h: moved to ...
> >     * include/grub/datetime.h: ... moved here and added
> >     declaration of grub_unixtime2datetime. All users updated
> >     * include/grub/fs.h: new syntax for dir and mtime functionin
> >     struct grub_fs
> >     * include/grub/fshelp.h: new declarations of GRUB_FSHELP_TYPE_MASK
> >     and GRUB_FSHELP_FLAGS_MASK
> >     * commands/ls.c (grub_ls_list_files): Write mtime in long format
> >     * fs/ext2.c (grub_ext2_dir): use new dir syntax and supply mtime
> >     (grub_ext2_mtime): new function
> >     * fs/hfsplus.c (grub_hfsplus_dir): use new dir syntax and supply
> > mtime (grub_hfsplus_mtime): new function
> >     * fs/ufs.c (GRUB_UFS_ATTR_TYPE): new definition
> >     (GRUB_UFS_ATTR_FILE): likewise
> >     (GRUB_UFS_ATTR_LNK): likewise
> >     (struct grub_ufs_sblock): new fields mtime
> >     (grub_ufs_read_inode): new parameter to read inode to a separate
> > buffer all users updated
> >     (grub_ufs_dir): mtime support
> >     (grub_ufs_mtime): new function
> >     * fs/affs.c (grub_affs_dir): use new dir syntax
> >     * fs/afs.c (grub_afs_dir): likewise
> >     * fs/cpio.c (grub_cpio_dir): likewise
> >     * fs/fat.c (grub_fat_find_dir): likewise
> >     * fs/hfs.c (grub_hfs_dir): likewise
> >     * fs/iso9660.c (grub_iso9660_dir): likewise
> >     * fs/jfs.c (grub_jfs_dir): likewise
> >     * fs/minix.c (grub_minix_dir): likewise
> >     * fs/ntfs.c (grub_ntfs_dir): likewise
> >     * fs/reiserfs.c (grub_reiserfs_dir): likewise
> >     * fs/sfs.c (grub_sfs_dir): likewise
> >     * fs/xfs.c (grub_xfs_dir): likewise
> >     * util/hostfs.c (grub_hostfs_dir): likewise
> >     * lib/datetime.c: moved to ...
> >     * normal/datetime.c: ... moved here
> >     (grub_unixtime2datetime): new function
> >     * kern/rescue.c (grub_rescue_print_files): use new dir syntax
> >     * normal/completition.c (iterate_dir): use new dir syntax
> >     * normal/misc.c (grub_normal_print_device_info): tell the
> >     last modification time of a volume
> >     * kern/fs.c (grub_fs_probe): updated dummy function to use new syntax
> >     * conf/i386-coreboot.rmk: added normal/datetime.c to grub-emu
> >     and normal.mod. Removed lib/datetime.c from datetime.mod
> >     * conf/i386-efi.rmk: likewise
> >     * conf/i386-ieee1275.rmk: likewise
> >     * conf/i386-pc.rmk: likewise
> >     * conf/powerpc-ieee1275.rmk: likewise
> >     * conf/sparc64-ieee1275.rmk: likewise
> >     * conf/x86_64-efi.rmk: likewise
> >
> > Robert Millan wrote:
> >> On Sun, Mar 01, 2009 at 05:25:10PM +0100, phcoder wrote:
> >>> Hello all. It seems that gcc has trouble with -m32 when structure is
> >>> passed as argument. So I replaced that part by a pointer. Also I
> >>> made  some improvements to ufs code to support solaris branch of ufs.
> >>> I tested  it also with freebsd and netbsd's branch and it works fine
> >>> on it too.
> >>> As my 3 FS patches: mtime, FAT and UFS are interdependent I submit a
> >>> patch with all 3 features. If it's really necessary I can split them
> >>> but  it requires a lot of unnecessary work
> >>
> >> Please do.  It is definitely confusing to review patches that merge
> >> unrelated things.
> >>
> >> Also, please don't include the changelog entry in your patch, since
> >> those break too easily.  Just paste it at the top of your mail.




