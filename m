Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RO19r-0002vy-HS
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2011 00:57:11 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50333)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RO19p-0002vs-1m
	for grub-devel@gnu.org; Wed, 09 Nov 2011 00:57:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RO19o-0002cb-4I
	for grub-devel@gnu.org; Wed, 09 Nov 2011 00:57:09 -0500
Received: from acsinet15.oracle.com ([141.146.126.227]:43859)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RO19n-0002cU-Uh
	for grub-devel@gnu.org; Wed, 09 Nov 2011 00:57:08 -0500
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pA95v6JC015582
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 9 Nov 2011 05:57:06 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pA95v5ub005870
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 9 Nov 2011 05:57:06 GMT
Received: from abhmt116.oracle.com (abhmt116.oracle.com [141.146.116.68])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pA95v0HQ024173
	for <grub-devel@gnu.org>; Tue, 8 Nov 2011 23:57:00 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 08 Nov 2011 21:56:59 -0800
Date: Tue, 8 Nov 2011 21:55:39 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Subject: 64-bit UEFI build is broken
Message-ID: <alpine.GSO.2.00.1111082154140.9801@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090204.4EBA1632.010A,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Wed, 09 Nov 2011 05:57:09 -0000


  Latest trunk (Linux host, configured with "--target=x86_64 
--with-platform=efi") stops while building btrfs:

gcc -E -DGRUB_LST_GENERATOR -Dgrub_fs_register=FS_LIST_MARKER 
-Dgrub_video_register=VIDEO_LIST_MARKER 
-Dgrub_parttool_register=PARTTOOL_LIST_MARKER 
-Dgrub_partition_map_register=PARTMAP_LIST_MARKER 
'-Dgrub_term_register_input(...)=INPUT_TERMINAL_LIST_MARKER(__VA_ARGS__)' 
'-Dgrub_term_register_output(...)=OUTPUT_TERMINAL_LIST_MARKER(__VA_ARGS__)' 
'-Dgrub_register_command(...)=COMMAND_LIST_MARKER(__VA_ARGS__)' 
'-Dgrub_register_extcmd(...)=EXTCOMMAND_LIST_MARKER(__VA_ARGS__)' 
'-Dgrub_register_command_p1(...)=P1COMMAND_LIST_MARKER(__VA_ARGS__)' 
-DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W -I../../include 
-I../include  -DGRUB_MACHINE_EFI=1 -DGRUB_MACHINE=X86_64_EFI -nostdinc 
-isystem /usr/lib/gcc/i686-linux-gnu/4.6.1/include -DGRUB_FILE=\"fs/btrfs.c\" 
-I. -I../../grub-core -I.. -I../.. -I../../include -I../include 
-I../../grub-core/lib/posix_wrap -I../../grub-core/lib/minilzo 
-DMINILZO_HAVE_CONFIG_H   ../../grub-core/fs/btrfs.c ../../grub-core/lib/crc.c 
> btrfs.marker.new || (rm -f btrfs.marker; exit 1)
In file included from ../../grub-core/lib/minilzo/lzoconf.h:75:0,
                  from ../../grub-core/lib/minilzo/minilzo.h:60,
                  from ../../grub-core/fs/btrfs.c:29:
../../grub-core/lib/minilzo/lzodefs.h:849:6: error: #error "this should not 
happen"
make[3]: *** [btrfs.marker] Error 1


   It's not expecting sizeof(ulong_t) to exceed 32-bits.

  --S

