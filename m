Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYGP5-0000Tq-5z
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2010 06:38:27 -0400
Received: from [140.186.70.92] (port=58323 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYGP1-0000RN-5Y
	for grub-devel@gnu.org; Mon, 12 Jul 2010 06:38:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OYGOz-00065g-04
	for grub-devel@gnu.org; Mon, 12 Jul 2010 06:38:22 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:46140)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OYGOy-00065X-5i
	for grub-devel@gnu.org; Mon, 12 Jul 2010 06:38:20 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OYGOv-0001qI-FT; Mon, 12 Jul 2010 10:38:17 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OYGOu-00035g-00; Mon, 12 Jul 2010 11:38:16 +0100
Date: Mon, 12 Jul 2010 11:38:16 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Vadim Solomin <vadic052@gmail.com>, 554790@bugs.debian.org
Message-ID: <20100712103815.GA10414@riva.ucam.org>
References: <201007090801.12986.vadic052@gmail.com>
	<20100711232621.GQ12396@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100711232621.GQ12396@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: Bug#554790: This breaks device.map on upgrade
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
X-List-Received-Date: Mon, 12 Jul 2010 10:38:25 -0000

[Re-sending with full quoting and from my @ubuntu.com account so that it
doesn't get stuck in the grub-devel moderation queue.]

On Mon, Jul 12, 2010 at 12:26:21AM +0100, Colin Watson wrote:
> On Fri, Jul 09, 2010 at 08:01:12AM +0400, Vadim Solomin wrote:
> > This fix, at least in its current form, has a potential to break grub for 
> > users having more than one drive, unless they are careful enough to check and 
> > fix their device.map after upgrade.
> > 
> > Old mkdevicemaps assigned grub device numbers in the sort order of kernel 
> > device names, which was right more often than not. On the other hand, the sort 
> > order of (pretty much random) stable names, used by new version, is extremely 
> > unlikely to have any correlation to grub device order.
> > 
> > Included is a rough patch which preserves the kernel-name order for grub 
> > devices when generating device.map.
> 
> I like this idea; it seems that it ought to minimise the likelihood of
> upheaval due to the change in device.map generation.  I agree that
> nothing is particularly guaranteed here but it would be nice to try to
> minimise the chances of problems, if only to try to reduce the number of
> people who find they need to ask for help on #grub ...
> 
> Vladimir, would this patch need a copyright assignment?  Most of it
> seems pretty straightforward; in fact I doubt that it would come out
> very much different if I'd written it from scratch.

I've made a number of changes to this patch to fix up formatting and to
behave a bit closer to the way I expect; in particular it's necessary to
compare by ->stable if comparing by ->kernel returns zero, for the
reasons previously explained in a comment.

Vadim's original patch is quoted here, followed by my amended version
with a ChangeLog entry.

> > --- grub2-1.98+20100706/util/deviceiter.c	2010-07-06 20:57:30.000000000 +0400
> > +++ grub2-1.98+20100706-new/util/deviceiter.c	2010-07-09 07:33:16.135823063 +0400
> > @@ -467,14 +467,21 @@
> >  }
> >  
> >  #ifdef __linux__
> > +struct device
> > +{
> > +	char *stable;
> > +	char *kernel;
> > +};
> > +
> >  /* Like strcmp, but doesn't require a cast for use as a qsort comparator.  */
> >  static int
> >  compare_file_names (const void *a, const void *b)
> >  {
> > -  const char *left = *(const char **) a;
> > -  const char *right = *(const char **) b;
> > +  const char *left = ((const struct device *) a) -> kernel;
> > +  const char *right = ((const struct device *) b) -> kernel;
> >    return strcmp (left, right);
> >  }
> > +
> >  #endif /* __linux__ */
> >  
> >  void
> > @@ -507,10 +514,11 @@
> >      if (dir)
> >        {
> >  	struct dirent *entry;
> > -	char **names;
> > -	size_t names_len = 0, names_max = 1024, i;
> > +	struct device *devs;
> > +	size_t devs_len = 0, devs_max = 1024, i;
> > +	char *path = 0;
> >  
> > -	names = xmalloc (names_max * sizeof (*names));
> > +	devs = xmalloc (devs_max * sizeof (*devs));
> >  
> >  	/* Dump all the directory entries into names, resizing if
> >  	   necessary.  */
> > @@ -526,35 +534,39 @@
> >  	    /* Skip RAID entries; they are handled by upper layers.  */
> >  	    if (strncmp (entry->d_name, "md-", sizeof ("md-") - 1) == 0)
> >  	      continue;
> > -	    if (names_len >= names_max)
> > +	    if (devs_len >= devs_max)
> >  	      {
> > -		names_max *= 2;
> > -		names = xrealloc (names, names_max * sizeof (*names));
> > +		devs_max *= 2;
> > +		devs = xrealloc (devs, devs_max * sizeof (*devs));
> >  	      }
> > -	    names[names_len++] = xasprintf (entry->d_name);
> > +	    devs[devs_len].stable = xasprintf (entry->d_name);
> > +	    path = xasprintf("/dev/disk/by-id/%s", entry->d_name);
> > +	    devs[devs_len++].kernel = canonicalize_file_name(path);
> > +	    free(path);
> >  	  }
> >  
> >  	/* /dev/disk/by-id/ usually has a few alternative identifications of
> >  	   devices (e.g. ATA vs. SATA).  check_device_readable_unique will
> >  	   ensure that we only get one for any given disk, but sort the list
> >  	   so that the choice of which one we get is stable.  */
> > -	qsort (names, names_len, sizeof (*names), &compare_file_names);
> > +	qsort (devs, devs_len, sizeof (*devs), &compare_file_names);
> >  
> >  	closedir (dir);
> >  
> >  	/* Now add all the devices in sorted order.  */
> > -	for (i = 0; i < names_len; ++i)
> > +	for (i = 0; i < devs_len; ++i)
> >  	  {
> > -	    char *path = xasprintf ("/dev/disk/by-id/%s", names[i]);
> > +	    char *path = xasprintf ("/dev/disk/by-id/%s", devs[i].stable);
> >  	    if (check_device_readable_unique (path))
> >  	      {
> >  		if (hook (path, 0))
> >  		  goto out;
> >  	      }
> >  	    free (path);
> > -	    free (names[i]);
> > +	    free (devs[i].stable);
> > +	    free (devs[i].kernel);
> >  	  }
> > -	free (names);
> > +	free (devs);
> >        }
> >    }
> >  

2010-07-12  Vadim Solomin  <vadic052@gmail.com>
2010-07-12  Colin Watson  <cjwatson@ubuntu.com>

	Generate device.map in something closer to the old ordering.

	* util/deviceiter.c (struct device): New declaration.
	(compare_file_names): Rename to ...
	(compare_devices): ... this.  Sort by kernel name in preference
	to the stable by-id name, but keep the latter as a fallback
	comparison.  Update header comment.
	(grub_util_iterate_devices) [__linux__]: Construct and sort an
	array of `struct device' rather than of plain file names.

=== modified file 'util/deviceiter.c'
--- util/deviceiter.c	2010-07-06 14:10:36 +0000
+++ util/deviceiter.c	2010-07-12 10:34:16 +0000
@@ -467,13 +467,30 @@ clear_seen_devices (void)
 }
 
 #ifdef __linux__
-/* Like strcmp, but doesn't require a cast for use as a qsort comparator.  */
+struct device
+{
+	char *stable;
+	char *kernel;
+};
+
+/* Sort by the kernel name for preference since that most closely matches
+   older device.map files, but sort by stable by-id names as a fallback.
+   This is because /dev/disk/by-id/ usually has a few alternative
+   identifications of devices (e.g. ATA vs. SATA).
+   check_device_readable_unique will ensure that we only get one for any
+   given disk, but sort the list so that the choice of which one we get is
+   stable.  */
 static int
-compare_file_names (const void *a, const void *b)
+compare_devices (const void *a, const void *b)
 {
-  const char *left = *(const char **) a;
-  const char *right = *(const char **) b;
-  return strcmp (left, right);
+  const struct device *left = (const struct device *) a;
+  const struct device *right = (const struct device *) b;
+  int ret;
+  ret = strcmp (left->kernel, right->kernel);
+  if (ret)
+    return ret;
+  else
+    return strcmp (left->stable, right->stable);
 }
 #endif /* __linux__ */
 
@@ -507,10 +524,10 @@ grub_util_iterate_devices (int NESTED_FU
     if (dir)
       {
 	struct dirent *entry;
-	char **names;
-	size_t names_len = 0, names_max = 1024, i;
+	struct device *devs;
+	size_t devs_len = 0, devs_max = 1024, i;
 
-	names = xmalloc (names_max * sizeof (*names));
+	devs = xmalloc (devs_max * sizeof (*devs));
 
 	/* Dump all the directory entries into names, resizing if
 	   necessary.  */
@@ -526,35 +543,34 @@ grub_util_iterate_devices (int NESTED_FU
 	    /* Skip RAID entries; they are handled by upper layers.  */
 	    if (strncmp (entry->d_name, "md-", sizeof ("md-") - 1) == 0)
 	      continue;
-	    if (names_len >= names_max)
+	    if (devs_len >= devs_max)
 	      {
-		names_max *= 2;
-		names = xrealloc (names, names_max * sizeof (*names));
+		devs_max *= 2;
+		devs = xrealloc (devs, devs_max * sizeof (*devs));
 	      }
-	    names[names_len++] = xasprintf (entry->d_name);
+	    devs[devs_len].stable =
+	      xasprintf ("/dev/disk/by-id/%s", entry->d_name);
+	    devs[devs_len].kernel =
+	      canonicalize_file_name (devs[devs_len].stable);
+	    devs_len++;
 	  }
 
-	/* /dev/disk/by-id/ usually has a few alternative identifications of
-	   devices (e.g. ATA vs. SATA).  check_device_readable_unique will
-	   ensure that we only get one for any given disk, but sort the list
-	   so that the choice of which one we get is stable.  */
-	qsort (names, names_len, sizeof (*names), &compare_file_names);
+	qsort (devs, devs_len, sizeof (*devs), &compare_devices);
 
 	closedir (dir);
 
 	/* Now add all the devices in sorted order.  */
-	for (i = 0; i < names_len; ++i)
+	for (i = 0; i < devs_len; ++i)
 	  {
-	    char *path = xasprintf ("/dev/disk/by-id/%s", names[i]);
-	    if (check_device_readable_unique (path))
+	    if (check_device_readable_unique (devs[i].stable))
 	      {
-		if (hook (path, 0))
+		if (hook (devs[i].stable, 0))
 		  goto out;
 	      }
-	    free (path);
-	    free (names[i]);
+	    free (devs[i].stable);
+	    free (devs[i].kernel);
 	  }
-	free (names);
+	free (devs);
       }
   }
 

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

