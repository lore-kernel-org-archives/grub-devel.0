Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSa6X-00080N-BF
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 12:18:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSa6V-0007xQ-Mj
	for grub-devel@gnu.org; Mon, 11 Aug 2008 12:18:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSa6U-0007vC-FL
	for grub-devel@gnu.org; Mon, 11 Aug 2008 12:18:42 -0400
Received: from [199.232.76.173] (port=40454 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSa6U-0007us-9s
	for grub-devel@gnu.org; Mon, 11 Aug 2008 12:18:42 -0400
Received: from moutng.kundenserver.de ([212.227.126.183]:61501)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KSa6T-0006xv-Vc
	for grub-devel@gnu.org; Mon, 11 Aug 2008 12:18:42 -0400
Received: from [85.180.26.36] (e180026036.adsl.alicedsl.de [85.180.26.36])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KSa6H05Sm-0005Zr; Mon, 11 Aug 2008 18:18:29 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <489EEAC5.4080209@jejik.com>
References: <20080808202337.3440.57502.reportbug@sylvester.jejik.com.jejik.com>
	<1218277583.9301.6.camel@fz.local>  <489EEAC5.4080209@jejik.com>
Content-Type: multipart/mixed; boundary="=-oypehhIPuYMrKtmwohFX"
Date: Mon, 11 Aug 2008 18:18:32 +0200
Message-Id: <1218471512.6939.19.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX19m4bMguZ4506h6Ojw4bhEAHGYs5VjENaHgv8r
	BW4W6okwrwIERQ2F4KBK3WUrnzLsrR6TCbwDK7mwzWpyj9DG3y
	CvXtWpxadDtb4BTcG3yoxgpIdd99sMD
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: [PATCH] Grub2 cannot find LVM volume groups with a dash (-) in the
	name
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
X-List-Received-Date: Mon, 11 Aug 2008 16:18:44 -0000


--=-oypehhIPuYMrKtmwohFX
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

I still can't see any use in this `escape a dash with a dash because we
use a dash to seperate the vg part from the lv one' from LVM.
As I already wrote, grub-probe works fine if you remove that double
escaping from the file name and remount it.
LVM (lv* vg* commands) shouldn't use the filename to get the vg and lv
part ...

fz-vm:/dev# lvdisplay
  --- Logical volume ---
  LV Name                /dev/m-y--vg/l-vol--0
  VG Name                m-y--vg

lvdisplay is even showing the unescaped directory + symlink

Well attached is now my cute little asprintf patch with a very ugly LVM
part.

It works for

volumegroup: linuxvg
logicalvolume: lvol0
/dev/mapper/linuxvg-lvol0

volume group: m-y--vg
logical volume: l-vol--0
/dev/mapper/m--y----vg-l--vol----0


Please comment this, please give me hints how to make it better.
I don't like the code myself but it seems like we should handle this
double dash problem :(


--=-oypehhIPuYMrKtmwohFX
Content-Disposition: attachment; filename=getroot.diff
Content-Type: text/x-patch; name=getroot.diff; charset=UTF-8
Content-Transfer-Encoding: 7bit

Index: util/getroot.c
===================================================================
--- util/getroot.c	(Revision 1799)
+++ util/getroot.c	(Arbeitskopie)
@@ -17,6 +17,7 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
 #include <sys/stat.h>
 #include <unistd.h>
 #include <string.h>
@@ -406,67 +407,56 @@
 
   switch (grub_util_get_dev_abstraction (os_dev))
     {
-    case GRUB_DEV_ABSTRACTION_LVM:
-      grub_dev = xmalloc (strlen (os_dev) - 12 + 1);
-
-      strcpy (grub_dev, os_dev + 12);
-
-      break;
-
-    case GRUB_DEV_ABSTRACTION_RAID:
-      grub_dev = xmalloc (20);
-
-      if (os_dev[7] == '_' && os_dev[8] == 'd')
+      case GRUB_DEV_ABSTRACTION_LVM:
+	
 	{
-	  const char *p;
+	  unsigned char i, j, k, l;
 
-	  /* This a partitionable RAID device of the form /dev/md_dNNpMM. */
-	  int i;
+	  j = sizeof ("/dev/mapper/") -1;
+	  l = strlen (os_dev) - j + 1;
 
-	  grub_dev[0] = 'm';
-	  grub_dev[1] = 'd';
-	  i = 2;
-	  
-	  p = os_dev + 9;
-	  while (*p >= '0' && *p <= '9')
+	  grub_dev = xmalloc (strlen (os_dev) - strlen ("/dev/mapper/") + 1);
+	
+	  for (i = 0, k = 0; i < l; i++)
 	    {
-	      grub_dev[i] = *p;
-	      i++;
-	      p++;
+	       grub_dev[k] = os_dev[j + i];
+	       k++;
+	       if (os_dev[j + i] == '-' && os_dev[j + i + 1] == '-')
+		 i++;
 	    }
+	}
 
-	  if (*p == '\0')
-	    grub_dev[i] = '\0';
-	  else if (*p == 'p')
-	    {
-	      p++;
-	      grub_dev[i] = ',';
-	      i++;
+      break;
 
-	      while (*p >= '0' && *p <= '9')
-		{
-		  grub_dev[i] = *p;
-		  i++;
-		  p++;
-		}
+      case GRUB_DEV_ABSTRACTION_RAID:
 
-	      grub_dev[i] = '\0';
-	    }
-	  else
-	    grub_util_error ("Unknown kind of RAID device `%s'", os_dev);
-	}
-      else if (os_dev[7] >= '0' && os_dev[7] <= '9')
-	{
-	  memcpy (grub_dev, os_dev + 5, 7);
-	  grub_dev[7] = '\0';
-	}
-      else
-	grub_util_error ("Unknown kind of RAID device `%s'", os_dev);
+	if (os_dev[7] == '_' && os_dev[8] == 'd')
+	  {
+	    /* This a partitionable RAID device of the form /dev/md_dNNpMM. */
 
-      break;
+	    char *p;
 
-    default:  /* GRUB_DEV_ABSTRACTION_NONE */
-      grub_dev = grub_util_biosdisk_get_grub_dev (os_dev);
+	    p = strchr (os_dev, 'p');
+	    if (p)
+	      *p = ',';
+
+	    asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md_d") - 1);
+	  }
+	else if (os_dev[7] >= '0' && os_dev[7] <= '9')
+	  {
+	    asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md") - 1);
+	  }
+	else if (os_dev[7] == '/' && os_dev[8] >= '0' && os_dev[8] <= '9')
+	  {
+	    asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md/") - 1);
+	  }
+	else
+	  grub_util_error ("Unknown kind of RAID device `%s'", os_dev);
+
+	break;
+
+      default:  /* GRUB_DEV_ABSTRACTION_NONE */
+	grub_dev = grub_util_biosdisk_get_grub_dev (os_dev);
     }
 
   return grub_dev;

--=-oypehhIPuYMrKtmwohFX--



