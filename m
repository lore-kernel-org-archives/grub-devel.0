Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSNf8-000124-II
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 00:06:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSNf7-00011z-D8
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:06:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSNf2-00011b-Uv
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:06:08 -0400
Received: from [199.232.76.173] (port=45007 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSNf2-00011Y-Ol
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:06:04 -0400
Received: from c60.cesmail.net ([216.154.195.49]:58875)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MSNf2-0001Ym-3X
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:06:04 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 19 Jul 2009 00:06:02 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 19 Jul 2009
	00:06:02 -0400
Message-ID: <20090719000602.k42q2e5k5wo4o8oo-cebfxv@webmail.spamcop.net>
Date: Sun, 19 Jul 2009 00:06:02 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <ca0f59980907171117m77ee8bb9x2607a95359811fff@mail.gmail.com>
In-Reply-To: <ca0f59980907171117m77ee8bb9x2607a95359811fff@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] xfs bug fix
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
X-List-Received-Date: Sun, 19 Jul 2009 04:06:09 -0000

Quoting Bean <bean123ch@gmail.com>:

> The current xfs driver uses fixed inode size (256), this patch should fix =
it.

I'm afraid this patch doesn't take something into account.  I tried =20
creating an image by

mkfs.xfs -i log=3D9 /root/tmp/xfs.img -f

Then I copied stgit sources on top of it (it's just a directory with =20
many files).

Then I ran

valgrind grub-fstest /root/tmp/xfs.img ls -al '/stgit'

It reported this problem:

=3D=3D11029=3D=3D Conditional jump or move depends on uninitialised value(s)
=3D=3D11029=3D=3D    at 0x403CAE: grub_disk_adjust_range (disk.c:373)
=3D=3D11029=3D=3D    by 0x403D6C: grub_disk_read (disk.c:392)
=3D=3D11029=3D=3D    by 0x41CB8C: grub_xfs_read_inode (xfs.c:222)
=3D=3D11029=3D=3D    by 0x41D217: call_hook.2830 (xfs.c:414)
=3D=3D11029=3D=3D    by 0x41D49C: grub_xfs_iterate_dir (xfs.c:469)
=3D=3D11029=3D=3D    by 0x41DA6B: grub_xfs_dir (xfs.c:655)
=3D=3D11029=3D=3D    by 0x408E72: grub_ls_list_files (ls.c:195)
=3D=3D11029=3D=3D    by 0x4093F8: grub_cmd_ls (ls.c:252)
=3D=3D11029=3D=3D    by 0x407CB8: grub_extcmd_dispatcher (extcmd.c:48)
=3D=3D11029=3D=3D    by 0x400EF1: execute_command (grub-fstest.c:74)
=3D=3D11029=3D=3D    by 0x4016AC: fstest (grub-fstest.c:300)
=3D=3D11029=3D=3D    by 0x401EBC: main (grub-fstest.c:550)

I tried to track it down, and it appears that line 465 in call_hook() =20
is responsible:

ino =3D *(grub_uint64_t *) inopos;

First inopos points to valid memory, but at some point it starts =20
pointing to invalid memory.  I don't get this problem if I omit "-i =20
log=3D9" from the mkfs.xfs arguments.

I got some interesting warnings from the RAID code too, which I =20
suppressed by this patch:

--- a/disk/raid.c
+++ b/disk/raid.c
@@ -613,6 +613,7 @@ grub_raid_scan_device (int head_only)

        for (p =3D grub_raid_list; p; p =3D p->next)
          {
+=09  grub_memset(&array, 0, sizeof(array));
            if (! p->detect (disk, &array))
              {
                if (! insert_array (disk, &array, p->name))


Let's fix errors first and then we can add improvements.

--=20
Regards,
Pavel Roskin


