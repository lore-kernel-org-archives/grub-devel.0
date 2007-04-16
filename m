Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HdTN5-0007sh-2r
	for mharc-grub-devel@gnu.org; Mon, 16 Apr 2007 11:44:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HdTN3-0007rn-II
	for grub-devel@gnu.org; Mon, 16 Apr 2007 11:44:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HdTMz-0007oF-LU
	for grub-devel@gnu.org; Mon, 16 Apr 2007 11:44:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HdTMz-0007oC-Hl
	for grub-devel@gnu.org; Mon, 16 Apr 2007 11:43:57 -0400
Received: from orfeo.duckcorp.org ([195.5.254.194] helo=mx.duckcorp.org)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <duck@duckcorp.org>) id 1HdTIM-000515-7X
	for grub-devel@gnu.org; Mon, 16 Apr 2007 11:39:10 -0400
Received: from localhost (localhost [127.0.0.1])
	by mx.duckcorp.org (Postfix) with ESMTP id 4397A218E8
	for <grub-devel@gnu.org>; Mon, 16 Apr 2007 17:39:06 +0200 (CEST)
X-Virus-Scanned: by Amavis at DuckCorp
Received: from mx.duckcorp.org ([127.0.0.1])
	by localhost (smtp.duckcorp.org [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id ImcrH6E3YGEf for <grub-devel@gnu.org>;
	Mon, 16 Apr 2007 17:39:03 +0200 (CEST)
Received: from Orfeo.duckcorp.org (localhost [127.0.0.1])
	by mx.duckcorp.org (Postfix) with ESMTP id 054F7217DA
	for <grub-devel@gnu.org>; Mon, 16 Apr 2007 17:39:02 +0200 (CEST)
From: Marc =?iso-8859-15?Q?Dequ=E8nes?= (Duck) <duck@duckcorp.org>
To: grub-devel@gnu.org
Organization: DuckCorp
X-URL: https://www.duckcorp.org/
X-GnuPG-Key: 0x90267086
Date: Mon, 16 Apr 2007 17:38:59 +0200
Message-ID: <87zm581g8c.fsf@Orfeo.duckcorp.org>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/22.0.95 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Crash after welcome message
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
X-List-Received-Date: Mon, 16 Apr 2007 15:44:01 -0000

--=-=-=
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: quoted-printable


Coin,

I tried to use GRUB2 on a real system, but it reboots after the welcome
message. I'm using an IBM T43 laptop with XFS partitions (with no
separate /boot partition).

Then, i tried to debug using grub-emu and here is the traceback when
running with the "--root-device=3D'(hd0)'" option:
Program received signal SIGSEGV, Segmentation fault.
0x0805d290 in grub_device_open (name=3D0x0) at kern/device.c:39
39            if (*name =3D=3D '\0')
(gdb) bt
#0  0x0805d290 in grub_device_open (name=3D0x0) at kern/device.c:39
#1  0x08060630 in grub_file_open (name=3D0x807e060 "/boot/grub/grub.cfg")
at kern/file.c:74
#2  0x08068568 in read_config_file (config=3D0x807e060
"/boot/grub/grub.cfg") at normal/main.c:215
#3  0x08068a7b in grub_normal_execute (config=3D0x807e060
"/boot/grub/grub.cfg", nested=3D1) at normal/main.c:462
#4  0x08049a1c in grub_cmd_configfile (state=3D0x809bd38, argc=3D1,
args=3D0x809ce18) at commands/configfile.c:38
#5  0x080602ff in grub_script_execute_cmdline (cmd=3D0x809cde4) at
normal/execute.c:156
#6  0x0806000e in grub_script_execute_cmd (cmd=3D0x809cde4) at
normal/execute.c:34
#7  0x080603d8 in grub_script_execute_cmdblock (cmd=3D0x809cde4) at
normal/execute.c:185
#8  0x0806000e in grub_script_execute_cmd (cmd=3D0x809ce04) at
normal/execute.c:34
#9  0x08060505 in grub_script_execute (script=3D0x809bd98) at
normal/execute.c:249
#10 0x08066ff5 in grub_command_execute (cmdline=3D0x807cd60 "configfile
/boot/grub/grub.cfg", interactive=3D1) at normal/command.c:216
#11 0x080662ff in grub_cmdline_run (nested=3D0) at normal/cmdline.c:163
#12 0x08068ad7 in grub_normal_execute (config=3D0x809bcc8
"(hd0)/boot/grub/grub.cfg", nested=3D0) at normal/main.c:476
#13 0x080686bb in grub_enter_normal_mode (config=3D0x809bcc8
"(hd0)/boot/grub/grub.cfg") at normal/main.c:275
#14 0x08068b4c in grub_rescue_cmd_normal (argc=3D0, argv=3D0x0) at
normal/main.c:498
#15 0x08064f3c in attempt_normal_mode () at kern/rescue.c:600
#16 0x08064f5a in grub_enter_rescue_mode () at kern/rescue.c:620
#17 0x08061c3f in grub_main () at kern/main.c:134
#18 0x0806ebf7 in main (argc=3DCannot access memory at address 0x8d4
) at util/grub-emu.c:209

Hope this helps :-).

=2D-=20
Marc Dequ=E8nes (Duck)

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFGI5iWsczZcpAmcIYRAnHdAJ9ZSqtdP3ujYxCzKdYsiWX2jdZk2wCgi8G0
C6TrqesLwTFS5GDisxDpxB4=
=v/Ep
-----END PGP SIGNATURE-----
--=-=-=--


