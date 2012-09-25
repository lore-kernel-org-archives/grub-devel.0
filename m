Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGdFK-00054a-5v
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 18:04:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40207)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdFC-00051g-KX
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:04:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdF8-0002tY-9m
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:04:42 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:57669)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdF7-0002t1-WD
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:04:38 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1TGdF5-0001ey-NX; Tue, 25 Sep 2012 23:04:35 +0100
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1TGdF4-0004Kb-F5; Tue, 25 Sep 2012 23:04:34 +0100
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id BA84C3E4511; 
	Tue, 25 Sep 2012 23:04:32 +0100 (BST)
Date: Tue, 25 Sep 2012 23:04:31 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Bug#688799: grub-common: grub-mknetdir does not need to be run
	by root -- move out of sbin?
Message-ID: <20120925220431.GE29365@riva.dynamic.greenend.org.uk>
References: <20120925180646.4941.35599.reportbug@stylus.lair.fifthhorseman.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120925180646.4941.35599.reportbug@stylus.lair.fifthhorseman.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
Cc: 688799-forwarded@bugs.debian.org,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>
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
X-List-Received-Date: Tue, 25 Sep 2012 22:04:48 -0000

On Tue, Sep 25, 2012 at 02:06:46PM -0400, Daniel Kahn Gillmor wrote:
> I observe that grub-mknetdir works fine as a non-privileged user.
> Making it an "administrator-only" tool by placing it in /usr/sbin/
> seems like it encourages people to update their tftp server
> directories as root, when they don't necessarily need extra privileges
> to do that.
> 
> Maybe it belongs in /usr/bin instead?
> 
> 0 dkg@stylus:~/tmp$ /usr/sbin/grub-mknetdir --net-directory=/home/dkg/netdir
> Netboot directory for i386-pc created. Configure your DHCP server to point to /boot/grub/i386-pc/core.0
> 0 dkg@stylus:~/tmp$ 

It's a reasonable argument, yes.  If we do this, I think it should be
upstream, as in the following patch.  What do folks on grub-devel think?

=== modified file 'Makefile.util.def'
--- Makefile.util.def	2012-09-22 20:19:58 +0000
+++ Makefile.util.def	2012-09-25 21:48:23 +0000
@@ -487,8 +487,8 @@ script = {
 };
 
 script = {
-  mansection = 8;
-  installdir = sbin;
+  mansection = 1;
+  installdir = bin;
   name = grub-mknetdir;
 
   common = util/grub-mknetdir.in;

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

