Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GGngm-0006pB-3m
	for mharc-grub-devel@gnu.org; Fri, 25 Aug 2006 22:14:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GGngk-0006nx-L9
	for grub-devel@gnu.org; Fri, 25 Aug 2006 22:14:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GGngi-0006mE-UI
	for grub-devel@gnu.org; Fri, 25 Aug 2006 22:14:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GGngi-0006mA-Mp
	for grub-devel@gnu.org; Fri, 25 Aug 2006 22:14:20 -0400
Received: from [199.81.193.118] (helo=mx11.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GGnp7-00010i-Q7
	for grub-devel@gnu.org; Fri, 25 Aug 2006 22:23:02 -0400
Received: from inet09.prod.fedex.com (inet09.prod.fedex.com [199.81.10.230])
	by mx11.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k7Q2EEAC029002
	for <grub-devel@gnu.org>; Fri, 25 Aug 2006 21:14:14 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet09.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k7Q2EB2K005609
	for <grub-devel@gnu.org>; Fri, 25 Aug 2006 21:14:12 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006082610140944:13083 ;
	Sat, 26 Aug 2006 10:14:09 +0800 
Received: from indiana.corp.fedex.com (indiana.corp.fedex.com [155.161.156.89])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k7Q2Bmja029911
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 26 Aug 2006 10:11:48 +0800
Date: Sat, 26 Aug 2006 10:11:48 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@indiana.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.0608261005020.29817@indiana.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 08/26/2006 10:14:09 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 08/26/2006 10:14:12 AM,
	Serialize complete at 08/26/2006 10:14:12 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: include/grub/script.h:27:29: grub_script.tab.h: No such file or
 director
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
X-List-Received-Date: Sat, 26 Aug 2006 02:14:22 -0000


Just download the lastest CVS snapshot of grub2 and can't get past ...

gcc -o grub-setup grub_setup-util_i386_pc_grub_setup.o grub_setup-util_i386_pc_b iosdisk.o grub_setup-util_misc.o grub_setup-util_i386_pc_getroot.o grub_setup-kern_device.o grub_setup-kern_disk.o grub_setup-kern_err.o grub_setup-kern_misc.o grub_setup-fs_fat.o grub_setup-fs_ext2.o grub_setup-fs_xfs.o grub_setup-fs_affs.o grub_setup-fs_sfs.o grub_setup-kern_parser.o grub_setup-kern_partition.o grub_setup-partmap_pc.o grub_setup-fs_ufs.o grub_setup-fs_minix.o grub_setup-fs_hfs.o grub_setup-fs_jfs.o grub_setup-fs_hfsplus.o grub_setup-kern_file.o grub_setup-k ern_fs.o grub_setup-kern_env.o grub_setup-fs_fshelp.o gcc -Icommands -I./commands -I. -Iinclude -I./include -Wall -W -DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1 -MD -c -o grub_emu-commands_b oot.o commands/boot.c
In file included from include/grub/normal.h:28,
                  from commands/boot.c:21:
include/grub/script.h:27:29: grub_script.tab.h: No such file or directory
In file included from include/grub/normal.h:28,
                  from commands/boot.c:21:
include/grub/script.h:242: error: syntax error before '*' token
make: *** [grub_emu-commands_boot.o] Error 1


bison (GNU Bison) 2.3
flex version 2.5.4
gcc version 3.4.5

The last CVS dated June 14 2006 compiles fine.


Thanks,
Jeff


