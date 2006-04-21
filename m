Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWvnb-0004Ew-1Y
	for mharc-grub-devel@gnu.org; Fri, 21 Apr 2006 09:35:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWvnY-0004Ed-Kn
	for grub-devel@gnu.org; Fri, 21 Apr 2006 09:35:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWvnX-0004ER-5d
	for grub-devel@gnu.org; Fri, 21 Apr 2006 09:35:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWvnW-0004EO-W7
	for grub-devel@gnu.org; Fri, 21 Apr 2006 09:35:47 -0400
Received: from [62.81.186.14] (helo=smtp04.retemail.es)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWvp5-0007gk-O7
	for grub-devel@gnu.org; Fri, 21 Apr 2006 09:37:24 -0400
Received: from khazad.dyndns.org ([62.57.139.54]) by smtp04.retemail.es
	(InterMail vM.6.01.04.01 201-2131-118-101-20041129) with ESMTP
	id <20060421133545.BTJI15001.smtp04.retemail.es@khazad.dyndns.org>
	for <grub-devel@gnu.org>; Fri, 21 Apr 2006 15:35:45 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.61)
	(envelope-from <rmh@aybabtu.com>) id 1FWvnS-0005js-EJ
	for grub-devel@gnu.org; Fri, 21 Apr 2006 15:35:42 +0200
Date: Fri, 21 Apr 2006 15:35:41 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20060421133541.GA22053@khazad.dyndns.org>
References: <20060420125413.GA13195@khazad.dyndns.org>
	<20060421123322.GA21231@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: inline
In-Reply-To: <20060421123322.GA21231@khazad.dyndns.org>
Sender: Robert Millan <rmh@aybabtu.com>
Organization: free as in freedom
User-Agent: Mutt/1.5.11+cvs20060403
Subject: Re: [patch] fixes for kernel of FreeBSD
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
X-List-Received-Date: Fri, 21 Apr 2006 13:35:49 -0000


Or better this one instead.  Additionaly it avoids the third sysctl call when
the second one failed (i.e. we were unable to set the flags, therefore we don't
need to set them back).

2006-04-21  Robert Millan  <robertmh@gnu.org>

	* grub/asmstub.c (get_diskinfo): Optimize sysctl routine.

Index: grub/asmstub.c
===================================================================
RCS file: /sources/grub/grub/grub/asmstub.c,v
retrieving revision 1.85
diff -u -r1.85 asmstub.c
--- grub/asmstub.c	20 Apr 2006 13:46:45 -0000	1.85
+++ grub/asmstub.c	21 Apr 2006 13:28:26 -0000
@@ -797,8 +797,13 @@
 	      flags = old_flags | 0x10;
 
 	      if (sysctlbyname (GEOM_SYSCTL, NULL, NULL, &flags, sizeof (int)) != 0)
-	        grub_printf ("failed to set " GEOM_SYSCTL "sysctl: %s\n", strerror (errno));
+		{
+		  flags = old_flags;
+		  grub_printf ("failed to set " GEOM_SYSCTL "sysctl: %s\n", strerror (errno));
+		}
 	    }
+	  else
+	    flags = old_flags;
 #endif
 	  disks[drive].flags = open (devname, O_RDWR);
 #if defined(__FreeBSD_kernel__) || defined(__FreeBSD__)

-- 
Robert Millan


