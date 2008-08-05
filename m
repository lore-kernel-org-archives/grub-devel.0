Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQMic-0002fw-L7
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 09:36:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQMia-0002be-MD
	for grub-devel@gnu.org; Tue, 05 Aug 2008 09:36:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQMiY-0002Ww-PT
	for grub-devel@gnu.org; Tue, 05 Aug 2008 09:36:52 -0400
Received: from [199.232.76.173] (port=34822 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQMiY-0002Wm-KM
	for grub-devel@gnu.org; Tue, 05 Aug 2008 09:36:50 -0400
Received: from moutng.kundenserver.de ([212.227.126.183]:53989)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KQMiX-0001DQ-MY
	for grub-devel@gnu.org; Tue, 05 Aug 2008 09:36:50 -0400
Received: from [85.180.54.43] (e180054043.adsl.alicedsl.de [85.180.54.43])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KQMiW1jDg-0000jD; Tue, 05 Aug 2008 15:36:48 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1217941437.14610.17.camel@fz.local>
References: <1217445082.23034.22.camel@fz-deb.local>
	<20080801131201.GB12405@thorin> <1217603381.4354.9.camel@fz-deb.local>
	<1217610057.4354.22.camel@fz-deb.local>  <8763qfhibv.fsf@xs4all.nl>
	<1217941437.14610.17.camel@fz.local>
Content-Type: multipart/mixed; boundary="=-BMYbgyiBZa7C4i9OZsyB"
Date: Tue, 05 Aug 2008 15:36:55 +0200
Message-Id: <1217943415.20298.6.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX18jK3xS2Aa8LBfviFEVPW/I1aLqToOGB3JvAij
	tad1+TS90nLjrcJ5rgADh+tzirpHJ8OtCWnq48ZkzpeyfMRcs4
	tccn1bMb/md8rvuCJ4WJHFBhtAmzefn
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] Add support for /dev/md/N style mdraid devices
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
X-List-Received-Date: Tue, 05 Aug 2008 13:36:53 -0000


--=-BMYbgyiBZa7C4i9OZsyB
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Am Dienstag, den 05.08.2008, 15:03 +0200 schrieb Felix Zielcke:

> 
> I moved it now to include/util/misc.h so in the future it can be used
> for all utils.

I just recompiled it with an 'svn up' before and a full compile is
broken with that way.
I just include config.h now which defines this.



2008-08-05  Felix Zielcke  <fzielcke@z-51.de>

        * util/getroot.c: Include <config.h>.
        (grub_util_get_grub_dev): Rewritten.

--=-BMYbgyiBZa7C4i9OZsyB
Content-Disposition: attachment; filename=asprintf.diff
Content-Type: text/x-patch; name=asprintf.diff; charset=UTF-8
Content-Transfer-Encoding: 7bit

Index: util/getroot.c
===================================================================
--- util/getroot.c	(Revision 1777)
+++ util/getroot.c	(Arbeitskopie)
@@ -17,6 +17,7 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
 #include <sys/stat.h>
 #include <unistd.h>
 #include <string.h>
@@ -406,67 +407,40 @@
 
   switch (grub_util_get_dev_abstraction (os_dev))
     {
-    case GRUB_DEV_ABSTRACTION_LVM:
-      grub_dev = xmalloc (strlen (os_dev) - 12 + 1);
+      case GRUB_DEV_ABSTRACTION_LVM:
 
-      strcpy (grub_dev, os_dev + 12);
+        asprintf (&grub_dev, "%s", os_dev + sizeof ("/dev/mapper/") -1);
+        break;
 
-      break;
+      case GRUB_DEV_ABSTRACTION_RAID:
 
-    case GRUB_DEV_ABSTRACTION_RAID:
-      grub_dev = xmalloc (20);
+        if (os_dev[7] == '_' && os_dev[8] == 'd')
+	  {
+	    /* This a partitionable RAID device of the form /dev/md_dNNpMM. */
 
-      if (os_dev[7] == '_' && os_dev[8] == 'd')
-	{
-	  const char *p;
+	    char *p;
 
-	  /* This a partitionable RAID device of the form /dev/md_dNNpMM. */
-	  int i;
+	    p = strchr (os_dev, 'p');
+	    if (p)
+	      *p = ',';
 
-	  grub_dev[0] = 'm';
-	  grub_dev[1] = 'd';
-	  i = 2;
-	  
-	  p = os_dev + 9;
-	  while (*p >= '0' && *p <= '9')
-	    {
-	      grub_dev[i] = *p;
-	      i++;
-	      p++;
-	    }
+	    asprintf (grub_dev, "md%s", os_dev + sizeof ("/dev/md_d") -1);
+	  }
+        else if (os_dev[7] >= '0' && os_dev[7] <= '9')
+	  {
+	    asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md") -1);
+	  }
+        else if (os_dev[7] == '/' && os_dev[8] >= '0' && os_dev[8] <= '9')
+	  {
+	    asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md/") -1);
+	  }
+        else
+	  grub_util_error ("Unknown kind of RAID device `%s'", os_dev);
 
-	  if (*p == '\0')
-	    grub_dev[i] = '\0';
-	  else if (*p == 'p')
-	    {
-	      p++;
-	      grub_dev[i] = ',';
-	      i++;
+        break;
 
-	      while (*p >= '0' && *p <= '9')
-		{
-		  grub_dev[i] = *p;
-		  i++;
-		  p++;
-		}
-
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
-
-      break;
-
-    default:  /* GRUB_DEV_ABSTRACTION_NONE */
-      grub_dev = grub_util_biosdisk_get_grub_dev (os_dev);
+      default:  /* GRUB_DEV_ABSTRACTION_NONE */
+        grub_dev = grub_util_biosdisk_get_grub_dev (os_dev);
     }
 
   return grub_dev;

--=-BMYbgyiBZa7C4i9OZsyB--



