Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D3Aig-00020q-3m
	for mharc-grub-devel@gnu.org; Mon, 21 Feb 2005 05:23:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D3Aib-0001x1-MU
	for grub-devel@gnu.org; Mon, 21 Feb 2005 05:23:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D3AiZ-0001v2-JQ
	for grub-devel@gnu.org; Mon, 21 Feb 2005 05:23:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D3AiY-0001un-9Q
	for grub-devel@gnu.org; Mon, 21 Feb 2005 05:23:07 -0500
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1D3AJp-00089D-AY
	for grub-devel@gnu.org; Mon, 21 Feb 2005 04:57:33 -0500
Received: (qmail 23793 invoked by uid 1000); 21 Feb 2005 09:58:04 -0000
Date: Mon, 21 Feb 2005 10:58:04 +0100
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050221095804.GO5801@schottelius.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="r/w8vo2lxBmCPGjQ"
Content-Disposition: inline
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.10
Subject: build error on ppc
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
X-List-Received-Date: Mon, 21 Feb 2005 10:23:11 -0000


--r/w8vo2lxBmCPGjQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Moin!

I just wanted to compile grub2/cvs, but configure fails:

[10:31] ei:grub2% ./configure --prefix=3D/usr/packages/grub2 && make
[...]
checking for objcopy... objcopy
checking whether objcopy works for absolute addresses... configure: error: =
gcc cann
ot link at address 2000
[10:31] ei:grub2%

Calling=20
[10:49] ei:grub2% autoconf && autoheader                         =20

does not fix that.

After commenting out=20

#grub_PROG_OBJCOPY_ABSOLUTE

in configure.ac, autoconf && autoheader, ./configure works fine.

But then make fails:

-- snip --

gcc -o grub-emu grub_emu-kern_main.o grub_emu-kern_device.o grub_emu-kern_d=
isk.o grub_emu-kern_dl.o grub_emu-kern_file.o grub_emu-kern_fs.o grub_emu-k=
ern_err.o grub_emu-kern_misc.o grub_emu-kern_loader.o grub_emu-kern_rescue.=
o grub_emu-kern_term.o grub_emu-partmap_amiga.o grub_emu-partmap_pc.o grub_=
emu-partmap_apple.o grub_emu-fs_fshelp.o grub_emu-util_i386_pc_biosdisk.o g=
rub_emu-fs_fat.o grub_emu-fs_ext2.o grub_emu-fs_ufs.o grub_emu-fs_minix.o g=
rub_emu-fs_hfs.o grub_emu-fs_jfs.o grub_emu-fs_iso9660.o grub_emu-normal_cm=
dline.o grub_emu-normal_command.o grub_emu-normal_main.o grub_emu-normal_me=
nu.o grub_emu-normal_arg.o grub_emu-kern_partition.o grub_emu-util_console.=
o grub_emu-util_grub_emu.o grub_emu-util_misc.o grub_emu-util_i386_pc_getro=
ot.o grub_emu-kern_env.o grub_emu-disk_loopback.o grub_emu-commands_ls.o gr=
ub_emu-commands_help.o grub_emu-commands_terminal.o grub_emu-commands_boot.=
o grub_emu-commands_cmp.o grub_emu-commands_cat.o  -lncurses
grub_emu-normal_menu.o(.text+0x944): In function `grub_menu_run':
normal/menu.c:296: undefined reference to `grub_menu_entry_run'
grub_emu-util_grub_emu.o(.text+0x414): In function `main':
util/grub-emu.c:191: undefined reference to `grub_halt_init'
grub_emu-util_grub_emu.o(.text+0x418):util/grub-emu.c:192: undefined refere=
nce to `grub_reboot_init'
grub_emu-util_grub_emu.o(.text+0x430):util/grub-emu.c:201: undefined refere=
nce to `grub_reboot_fini'
grub_emu-util_grub_emu.o(.text+0x434):util/grub-emu.c:202: undefined refere=
nce to `grub_halt_fini'
collect2: ld returned 1 exit status
make: *** [grub-emu] Error 1


-- snap --

I don't know wherefore grub_PROG_OBJCOPY_ABSOLUTE is needed, if it's only
needed on x86 or whatever.

When those bugs are fixed in cvs, I'll recheck and report.

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--r/w8vo2lxBmCPGjQ
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQIVAwUBQhmwqrOTBMvCUbrlAQKOJRAAiqrkU8O9NEGNYctxHdSPuclPS2tOhuOT
fsZGCRlN8IuEngNKFLqWgVjou7sJjVhOG25Wjd35+8/u4t6raLoWW7YkLt/3+Sis
0JjBi33NuPFcDGjeDEhcygXSPGXFJ2LOdnY2GF1wp+48d/tRwc9WJxNt9umq78/+
6qv14HX0SY5DNdPLEBbxicZcmCpAcYaIeQ+7vFYv6QAJO/oG8MDPpAVSlhKl/B0m
K14AWsa1iUfS2TRWXwFq0Qxgk0pzYRUo1yR3YjQ67ZOncuQWb/sa0bkvPWsFgpK8
pHLp6MS/IdSgpmXuA0L7YXF3vuBXB7gk1aGo5lztV+rGPw6ZDwYftNlofbUptW5e
VPdamAlccpb2iJaMh46D8YoJLKqyRk2f9kT0xZvLZd7NxGMwe4uUn/NO29zt2aLU
k0Lzrmy2kgVeyqxOvXUWskpeUSqXTK6qadKgA3P+wsJGc/eyIS1d1SF7zd7zTudD
As+M8A7B8lM6dGTDcqQ6BGdYqBm+9BR3CYp0CzfKZjLz400S3+kN96qxaHb5R6UF
KtvkZsxDy9Tktc8tMgYlGC/uB1dJs6h48jesqowrpOzZIzXgjUq+qJLHK8hFer49
susqGraz1uwet0zDFfsTPZp/WfN706cZlAODcV02d6UMuIKC7Rp3Ww6xVOMY/V8r
Hn9o6AvBdhM=
=fk9i
-----END PGP SIGNATURE-----

--r/w8vo2lxBmCPGjQ--


