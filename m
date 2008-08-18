Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KV6TV-00047U-Pz
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 11:16:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KV6TT-00045J-Oz
	for grub-devel@gnu.org; Mon, 18 Aug 2008 11:16:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KV6TS-000447-PK
	for grub-devel@gnu.org; Mon, 18 Aug 2008 11:16:51 -0400
Received: from [199.232.76.173] (port=45772 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KV6TS-00043q-Iz
	for grub-devel@gnu.org; Mon, 18 Aug 2008 11:16:50 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:53663)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KV6TR-0004Q0-Vh
	for grub-devel@gnu.org; Mon, 18 Aug 2008 11:16:50 -0400
Received: from [85.180.25.71] (e180025071.adsl.alicedsl.de [85.180.25.71])
	by mrelayeu.kundenserver.de (node=mrelayeu7) with ESMTP (Nemesis)
	id 0ML2xA-1KV6TQ3gBd-0003My; Mon, 18 Aug 2008 17:16:49 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1219071926.4569.57.camel@fz.local>
References: <20080808202337.3440.57502.reportbug@sylvester.jejik.com.jejik.com>
	<1218277583.9301.6.camel@fz.local> <489EEAC5.4080209@jejik.com>
	<1218471512.6939.19.camel@fz.local> <1218735245.8950.10.camel@fz.local>
	<20080814180353.GC5614@thorin> <1218742324.10393.8.camel@fz.local>
	<20080814203856.GA23307@thorin>  <1218748505.10393.13.camel@fz.local>
	<1219071926.4569.57.camel@fz.local>
Content-Type: multipart/mixed; boundary="=-Nc7ikUCuDhi8kWbMWBEV"
Date: Mon, 18 Aug 2008 17:16:55 +0200
Message-Id: <1219072615.4569.59.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX18z8au1rrzOLaw9sQuXoBvUran64ko24pS3Yhs
	zWhfD4w2LfEqnycIKLfBng9vACc9GlWyvCp8k/lUGeXZ2N8zr3
	INzflsSYN3mhxEXF0enUATTeC1NDJrv
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] Grub2 cannot find LVM volume groups with a dash (-) in
	the name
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
X-List-Received-Date: Mon, 18 Aug 2008 15:16:52 -0000


--=-Nc7ikUCuDhi8kWbMWBEV
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Am Montag, den 18.08.2008, 17:05 +0200 schrieb Felix Zielcke:
> Am Donnerstag, den 14.08.2008, 23:15 +0200 schrieb Felix Zielcke:
> > So I made now the getroot.diff new without indenting the whole switch
> > block by 2 spaces.
> 
> Thanks to Marco and Emacs, I know now that the `case' on `switch' is a
> special case :)
> GCS isn't talking about this and I just assumed on seeing it that it's
> wrong without bothering to look at other code :)
> 
> Thanks to Robert for the idea to make one of the variables a macro.
> 
> So the difference between this and last are:
> 
> I used Emacs instead of vi :D
> j and k are swapped
> new k is now #define
> l is const
> 
> Changelog (in attached file) is still the same

/me screams load.
I even open the file again to put the changelog in it and then don't
notice that it's the old one :(
Well attached is now the right one.

--=-Nc7ikUCuDhi8kWbMWBEV
Content-Disposition: attachment; filename=getroot.diff
Content-Type: text/x-patch; name=getroot.diff; charset=UTF-8
Content-Transfer-Encoding: 7bit

2008-08-14  Felix Zielcke  <fzielcke@z-51.de>

	* util/getroot.c: Include <config.h>.
	(grub_util_get_grub_dev): Rewritten to use asprintf for mdraid devices,
	added support for /dev/md/N devices and handles LVM double dash
	escaping.

Index: util/getroot.c
===================================================================
--- util/getroot.c	(Revision 1820)
+++ util/getroot.c	(Arbeitskopie)
@@ -17,6 +17,7 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
 #include <sys/stat.h>
 #include <unistd.h>
 #include <string.h>
@@ -407,58 +408,47 @@ grub_util_get_grub_dev (const char *os_d
   switch (grub_util_get_dev_abstraction (os_dev))
     {
     case GRUB_DEV_ABSTRACTION_LVM:
-      grub_dev = xmalloc (strlen (os_dev) - 12 + 1);
 
-      strcpy (grub_dev, os_dev + 12);
+      {
+#define k sizeof ("/dev/mapper/") - 1
 
-      break;
+	unsigned char i, j;
+	const unsigend char l = strlen (os_dev) - j + 1;
 
-    case GRUB_DEV_ABSTRACTION_RAID:
-      grub_dev = xmalloc (20);
+	grub_dev = xmalloc (strlen (os_dev) - strlen ("/dev/mapper/") + 1);
+	  
+	for (i = 0, j = 0; i < l; i++)
+	  {
+	    grub_dev[j] = os_dev[k + i];
+	    j++;
+	    if (os_dev[k + i] == '-' && os_dev[k + i + 1] == '-')
+	      i++;
+	  }
+      }
+
+    break;
 
+    case GRUB_DEV_ABSTRACTION_RAID:
+      
       if (os_dev[7] == '_' && os_dev[8] == 'd')
 	{
-	  const char *p;
-
 	  /* This a partitionable RAID device of the form /dev/md_dNNpMM. */
-	  int i;
-
-	  grub_dev[0] = 'm';
-	  grub_dev[1] = 'd';
-	  i = 2;
 	  
-	  p = os_dev + 9;
-	  while (*p >= '0' && *p <= '9')
-	    {
-	      grub_dev[i] = *p;
-	      i++;
-	      p++;
-	    }
-
-	  if (*p == '\0')
-	    grub_dev[i] = '\0';
-	  else if (*p == 'p')
-	    {
-	      p++;
-	      grub_dev[i] = ',';
-	      i++;
-
-	      while (*p >= '0' && *p <= '9')
-		{
-		  grub_dev[i] = *p;
-		  i++;
-		  p++;
-		}
+	  char *p;
+	  
+	  p = strchr (os_dev, 'p');
+	  if (p)
+	    *p = ',';
 
-	      grub_dev[i] = '\0';
-	    }
-	  else
-	    grub_util_error ("Unknown kind of RAID device `%s'", os_dev);
+	  asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md_d") - 1);
 	}
       else if (os_dev[7] >= '0' && os_dev[7] <= '9')
 	{
-	  memcpy (grub_dev, os_dev + 5, 7);
-	  grub_dev[7] = '\0';
+	  asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md") - 1);
+	}
+      else if (os_dev[7] == '/' && os_dev[8] >= '0' && os_dev[8] <= '9')
+	{
+	  asprintf (&grub_dev, "md%s", os_dev + sizeof ("/dev/md/") - 1);
 	}
       else
 	grub_util_error ("Unknown kind of RAID device `%s'", os_dev);

--=-Nc7ikUCuDhi8kWbMWBEV--



