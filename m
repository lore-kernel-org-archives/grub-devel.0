Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqciE-0000M4-Ll
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 22:06:06 -0400
Received: from [140.186.70.92] (port=51981 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqciC-0000Lz-1N
	for grub-devel@gnu.org; Tue, 31 Aug 2010 22:06:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OqciA-0000PE-T6
	for grub-devel@gnu.org; Tue, 31 Aug 2010 22:06:03 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:24233)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OqciA-0000P8-L8
	for grub-devel@gnu.org; Tue, 31 Aug 2010 22:06:02 -0400
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o8125xub032111
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 1 Sep 2010 02:06:01 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o8125xp2012970 for <grub-devel@gnu.org>; Wed, 1 Sep 2010 02:05:59 GMT
Received: from abhmt003.oracle.com by acsmt355.oracle.com
	with ESMTP id 566101401283306740; Tue, 31 Aug 2010 19:05:40 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 31 Aug 2010 19:05:39 -0700
Date: Tue, 31 Aug 2010 19:03:50 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100831211952.GE21862@riva.ucam.org>
Message-ID: <alpine.GSO.2.00.1008311902510.716280@oretfbsg.ybpny>
References: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
	<4C7D674F.1060703@oracle.com>
	<20100831211952.GE21862@riva.ucam.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GRUB2 and libzfs on Solaris
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 Sep 2010 02:06:05 -0000

Hi,

   This fixes the emu build when libzfs is in use.  Note that changes to 
$top_srcdir/Makefile.util.def are also required -- effectively just inserting 
"$(LIBZFS) $(LIBNVPAIR)" to the ldadd lines of each util program.


=== modified file 'grub-core/Makefile.core.def'
--- grub-core/Makefile.core.def	2010-08-31 23:29:58 +0000
+++ grub-core/Makefile.core.def	2010-09-01 02:00:30 +0000
@@ -157,6 +157,7 @@

    emu = disk/host.c;
    emu = gnulib/progname.c;
+  emu = gnulib/error.c;
    emu = kern/emu/console.c;
    emu = kern/emu/getroot.c;
    emu = kern/emu/hostdisk.c;
@@ -180,7 +181,7 @@

    ldadd = 'kernel.img$(EXEEXT)';
    ldadd = '$(MODULE_FILES)';
-  ldadd = '$(LIBUTIL) $(LIBCURSES) $(LIBSDL) $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER)';
+  ldadd = '$(LIBUTIL) $(LIBCURSES) $(LIBSDL) $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)';

    enable = emu;
  };
@@ -193,7 +194,7 @@
    emu_nodist = symlist.c;

    ldadd = 'kernel.img$(EXEEXT)';
-  ldadd = '$(LIBUTIL) $(LIBCURSES) $(LIBSDL) $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER)';
+  ldadd = '$(LIBUTIL) $(LIBCURSES) $(LIBSDL) $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)';

    enable = emu;
  };


