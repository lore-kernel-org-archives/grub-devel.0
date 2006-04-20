Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWYfs-0005Gi-Rn
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2006 08:54:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWYfr-0005Gd-MR
	for grub-devel@gnu.org; Thu, 20 Apr 2006 08:54:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWYfg-0005Fr-8B
	for grub-devel@gnu.org; Thu, 20 Apr 2006 08:54:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWYfg-0005Fo-2W
	for grub-devel@gnu.org; Thu, 20 Apr 2006 08:54:08 -0400
Received: from [62.81.186.14] (helo=smtp04.retemail.es)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWYh0-0002AW-3T
	for grub-devel@gnu.org; Thu, 20 Apr 2006 08:55:30 -0400
Received: from khazad.dyndns.org ([62.57.139.54]) by smtp04.retemail.es
	(InterMail vM.6.01.04.01 201-2131-118-101-20041129) with ESMTP
	id <20060420125406.HRDE15001.smtp04.retemail.es@khazad.dyndns.org>
	for <grub-devel@gnu.org>; Thu, 20 Apr 2006 14:54:06 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.61)
	(envelope-from <rmh@aybabtu.com>) id 1FWYfm-0003Ru-60
	for grub-devel@gnu.org; Thu, 20 Apr 2006 14:54:14 +0200
Date: Thu, 20 Apr 2006 14:54:13 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20060420125413.GA13195@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="azLHFNyN32YCQGCU"
Content-Disposition: inline
Sender: Robert Millan <rmh@aybabtu.com>
Organization: free as in freedom
User-Agent: Mutt/1.5.11+cvs20060403
Subject: [patch] fixes for kernel of FreeBSD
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
X-List-Received-Date: Thu, 20 Apr 2006 12:54:19 -0000


--azLHFNyN32YCQGCU
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: inline


Hi!

Please consider:

2006-04-20  Robert Millan  <robertmh@gnu.org>

	Fixes for kernel of FreeBSD:
	* grub/asmstub.c (get_diskinfo): Toggle "kern.geom.debugflags" sysctl
	before opening a device for writing.
	* util/grub-install.in: Devices don't have this "r" prefix anymore.

-- 
Robert Millan

--azLHFNyN32YCQGCU
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: attachment; filename="kfreebsd.diff"


2006-04-20  Robert Millan  <robertmh@gnu.org>

	Fixes for kernel of FreeBSD:
	* grub/asmstub.c (get_diskinfo): Toggle "kern.geom.debugflags" sysctl
	before opening a device for writing.
	* util/grub-install.in: Devices don't have this "r" prefix anymore.

Index: grub/asmstub.c
===================================================================
RCS file: /sources/grub/grub/grub/asmstub.c,v
retrieving revision 1.84
diff -u -r1.84 asmstub.c
--- grub/asmstub.c	16 Feb 2005 20:45:48 -0000	1.84
+++ grub/asmstub.c	20 Apr 2006 12:10:51 -0000
@@ -777,7 +777,34 @@
 
       /* Open read/write, or read-only if that failed. */
       if (! read_only)
-	disks[drive].flags = open (devname, O_RDWR);
+	{
+/* By default, kernel of FreeBSD does not allow overwriting MBR */
+#ifdef __FreeBSD_kernel__
+#define GEOM_SYSCTL	"kern.geom.debugflags"
+	  int old_flags, flags;
+	  size_t sizeof_int = sizeof (int);
+
+	  if (sysctlbyname (GEOM_SYSCTL, &old_flags, &sizeof_int, NULL, 0) != 0)
+	    grub_printf ("failed to get " GEOM_SYSCTL "sysctl: %s\n", strerror (errno));
+
+	  if ((old_flags & 0x10) == 0)
+	    {
+	      /* "allow foot shooting", see geom(4) */
+	      flags = old_flags | 0x10;
+
+	      if (sysctlbyname (GEOM_SYSCTL, NULL, NULL, &flags, sizeof (int)) != 0)
+	        grub_printf ("failed to set " GEOM_SYSCTL "sysctl: %s\n", strerror (errno));
+	    }
+#endif
+	  disks[drive].flags = open (devname, O_RDWR);
+#ifdef __FreeBSD_kernel__
+	  if (flags != old_flags)
+	    {
+	      if (sysctlbyname (GEOM_SYSCTL, NULL, NULL, &old_flags, sizeof (int)) != 0)
+	        grub_printf ("failed to set " GEOM_SYSCTL "sysctl: %s\n", strerror (errno));
+	    }
+#endif
+	}
 
       if (disks[drive].flags == -1)
 	{
Index: util/grub-install.in
===================================================================
RCS file: /sources/grub/grub/util/grub-install.in,v
retrieving revision 1.48
diff -u -r1.48 grub-install.in
--- util/grub-install.in	20 Jul 2004 19:30:24 -0000	1.48
+++ util/grub-install.in	20 Apr 2006 12:10:51 -0000
@@ -112,8 +112,8 @@
 	tmp_disk=`echo "$1" | sed 's%\([sh]d[0-9]*\).*%\1%'`
 	tmp_part=`echo "$1" | sed "s%$tmp_disk%%"` ;;
     freebsd* | kfreebsd*-gnu)
-	tmp_disk=`echo "$1" | sed 's%r\{0,1\}\([saw]d[0-9]*\).*$%r\1%' \
-			    | sed 's%r\{0,1\}\(da[0-9]*\).*$%r\1%'`
+	tmp_disk=`echo "$1" | sed 's%r\{0,1\}\([saw]d[0-9]*\).*$%\1%' \
+			    | sed 's%r\{0,1\}\(da[0-9]*\).*$%\1%'`
 	tmp_part=`echo "$1" \
 	    | sed "s%.*/r\{0,1\}[saw]d[0-9]\(s[0-9]*[a-h]\)%\1%" \
        	    | sed "s%.*/r\{0,1\}da[0-9]\(s[0-9]*[a-h]\)%\1%"`

--azLHFNyN32YCQGCU--


