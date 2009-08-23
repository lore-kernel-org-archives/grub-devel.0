Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfE6W-0005El-EZ
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 10:31:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfE6T-0005CT-Vj
	for grub-devel@gnu.org; Sun, 23 Aug 2009 10:31:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfE6P-00056o-3O
	for grub-devel@gnu.org; Sun, 23 Aug 2009 10:31:29 -0400
Received: from [199.232.76.173] (port=53699 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfE6O-00056g-Vp
	for grub-devel@gnu.org; Sun, 23 Aug 2009 10:31:25 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:46748)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MfE6O-00089k-L9
	for grub-devel@gnu.org; Sun, 23 Aug 2009 10:31:24 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MfE6J-00045k-T5
	for grub-devel@gnu.org; Sun, 23 Aug 2009 14:31:19 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MfE6J-0007PY-00; Sun, 23 Aug 2009 15:31:19 +0100
Date: Sun, 23 Aug 2009 15:31:19 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823143119.GZ11691@riva.ucam.org>
References: <20090708153823.GA7367@riva.ucam.org>
	<20090823125951.GC22272@thorin> <1251033761.3612.12.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1251033761.3612.12.camel@fz.local>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Configuration option to disable os-prober?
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
X-List-Received-Date: Sun, 23 Aug 2009 14:31:30 -0000

On Sun, Aug 23, 2009 at 03:22:41PM +0200, Felix Zielcke wrote:
> Doestn't grub-mkconfig need to export it so it's actually usable
> in /etc/default/grub?

Yes, that seems likely. Sorry about that.

2009-08-23  Colin Watson  <cjwatson@ubuntu.com>

	* util/grub-mkconfig.in: Export GRUB_DISABLE_OS_PROBER.

Index: util/grub-mkconfig.in
===================================================================
--- util/grub-mkconfig.in	(revision 2514)
+++ util/grub-mkconfig.in	(working copy)
@@ -205,7 +205,8 @@
   GRUB_SERIAL_COMMAND \
   GRUB_DISABLE_LINUX_UUID \
   GRUB_DISABLE_LINUX_RECOVERY \
-  GRUB_GFXMODE
+  GRUB_GFXMODE \
+  GRUB_DISABLE_OS_PROBER
 
 if test "x${grub_cfg}" != "x"; then
   rm -f ${grub_cfg}.new

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


