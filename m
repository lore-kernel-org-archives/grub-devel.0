Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHiu5-0007JD-O1
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 11:56:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHiu4-0007I0-Lp
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:56:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHiu3-0007GA-58
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:56:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHiu2-0007Fq-NC
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:56:42 -0500
Received: from nz-out-0506.google.com ([64.233.162.227])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHiu2-0000lK-HI
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:56:42 -0500
Received: by nz-out-0506.google.com with SMTP id f1so1758147nzc.21
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 08:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Yp6gDQ8y0lZxXLCq/+aWVTosf+rqJQW39/JIz5JUjq0=;
	b=X74j2fwnn04lzuZDMyUXnU9Z3A16LGR8ANs3rnh8ei2DXY/QxVhCjJbLGVpmkgHkmAUaXTZ2+cWj9oXrgClhZ6alDuGOJ/KtneTVTFq+LfKhNM8CNKlbdIjbnwN304puba4bSxlkXUWFglJKestPJm2Np5X9olxCCLOaOi/FGxU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CvRxj5LXz7QBRHW8pb/Sc+j/JHHlwUC9z1irLP3juJ1sCPabfWZIxYao9bfyglDf2INWmqUsNq6uGkatuW9BDW1O7P3va5TQXkUT7gpesGNguaah1H5jgWh71zlrmHx9VWJN9M+kiDx2mU0r4NMJ1Ta/sGHdfQv1KRUaCO7YvQw=
Received: by 10.141.132.8 with SMTP id j8mr6507461rvn.7.1201107400913;
	Wed, 23 Jan 2008 08:56:40 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Wed, 23 Jan 2008 08:56:40 -0800 (PST)
Message-ID: <ca0f59980801230856i5882577v4bd23dd1d95c882@mail.gmail.com>
Date: Thu, 24 Jan 2008 00:56:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87tzl4syoq.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1200443894.16148.16.camel@dv>
	<ca0f59980801182312h1c275f2m44ca7ce88cef73ca@mail.gmail.com>
	<874pd7xy3b.fsf@xs4all.nl>
	<ca0f59980801220239k4dd301d1jcd63bd8c6335cc67@mail.gmail.com>
	<87tzl4syoq.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: hfs breakage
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
X-List-Received-Date: Wed, 23 Jan 2008 16:56:44 -0000

On Jan 23, 2008 5:01 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> > On Jan 21, 2008 6:38 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> >> Bean <bean123ch@gmail.com> writes:
> >>
> >> Hi Bean,
> >>
> >> Thanks for picking this one up!
> >>
> >> [...]
> >>
> >> >> Moreover, if I mount the image as loop in Linux and remove files "grub"
> >> >> and "grub.cfg", "ls" in grub-emu will go into infinite loop and print
> >> >> "ofboot.b pc.mod raid.mod reboot.mod reiserfs.mod search.mod sfs.mod
> >> >> sun.mod suspend.mod terminal.mod" over and over again.
> >> >
> >> > I think i figure out the problem, please try the following patch.
> >> >
> >> >       * fs/hfs.c : Add magic values for cnid
> >>
> >> Did you forget the function name?
> >
> > perhaps i should use a name for the enum, something like hfs_cnid_t.
>
> That might help :-)
>
> Otherwise you have to list all the values in the changelog entry...
>
> >> >       (grub_hfs_find_node): Replace recursive function call with loop.
> >> >       (grub_hfs_iterate_dir): Replace recursive function call with loop.
> >>
> >> :-)
> >>
> >> I guess this code sucked a bit ;-)
> >
> > is the fix ok ?
>
> Yes, it seems so to me at least.  I was talking about my code :-)

ok then, i just revert to the original code. however, there is still a
small bug in grub_hfs_find_node. please see the new patch below.

> >> What was the problem here?
> >
> > extents file and catalog file uses special file number, 3 and 4,
> > respectively. for example, in sda.img, sector 5:
> >
> > 00 00 00 00 00 00 00 00 FF 01 00 01 00 00 07 00
> > 00 00 00 04 00 2D 04 C3 00 0F 00 00 00 00 00 00
> >
> > this is the first extent of catalog file that's not stored in super
> > block, you can see that it use 4 as the file number.
>
> This applies in general?  I do not have a working mac around ATM to
> test with...

i guess so, but i don't have mac to test on, maybe someone can verify it.

	* fs/hfs.c (grub_hfs_cnid_t): Add magic values for cnid
	(grub_hfs_iterate_records): Use the correct file number for extents
	and catalog file. Fix problem in next index calculation.
	(grub_hfs_find_node): Fix a bug that can cause the function to return
	1 even if no match is found.


diff --git a/fs/hfs.c b/fs/hfs.c
index e8e9c3e..f2afa8a 100644
--- a/fs/hfs.c
+++ b/fs/hfs.c
@@ -43,6 +43,16 @@ enum
     GRUB_HFS_FILETYPE_FILE = 2
   };

+/* Catalog node ID (CNID).  */
+enum
+  {
+    GRUB_HFS_CNID_ROOT_PARENT = 1,
+    GRUB_HFS_CNID_ROOT = 2,
+    GRUB_HFS_CNID_EXT = 3,
+    GRUB_HFS_CNID_CAT = 4,
+    GRUB_HFS_CNID_BAD = 5
+  } grub_hfs_cnid_t;
+
 /* A node descriptor.  This is the header of every node.  */
 struct grub_hfs_node
 {
@@ -447,7 +457,8 @@ grub_hfs_iterate_records (struct grub_hfs_data
*data, int type, int idx,

       /* Read the node into memory.  */
       blk = grub_hfs_block (data, dat,
-			    0, idx / (data->blksz / nodesize), 0);
+                            (type == 0) ? GRUB_HFS_CNID_CAT :
GRUB_HFS_CNID_EXT,
+			    idx / (data->blksz / nodesize), 0);
       blk += (idx % (data->blksz / nodesize));
       if (grub_errno)
 	return grub_errno;
@@ -481,10 +492,7 @@ grub_hfs_iterate_records (struct grub_hfs_data
*data, int type, int idx,
 	    return 0;
 	}

-      if (idx % (data->blksz / nodesize) == 0)
-	idx = grub_be_to_cpu32 (node.node.next);
-      else
-	idx++;
+      idx = grub_be_to_cpu32 (node.node.next);
     } while (idx && this);

   return 0;
@@ -501,6 +509,7 @@ grub_hfs_find_node (struct grub_hfs_data *data, char *key,
 {
   int found = -1;
   int isleaf = 0;
+  int done = 0;

   auto int node_found (struct grub_hfs_node *, struct grub_hfs_record *);

@@ -532,6 +541,8 @@ grub_hfs_find_node (struct grub_hfs_data *data, char *key,
 	  /* Found it!!!!  */
 	  if (cmp == 0)
 	    {
+              done = 1;
+
 	      grub_memcpy (datar, rec->data,
 			   rec->datalen < datalen ? rec->datalen : datalen);
 	      return 1;
@@ -548,7 +559,7 @@ grub_hfs_find_node (struct grub_hfs_data *data, char *key,
     return 0;

   if (isleaf)
-    return 1;
+    return done;

   return grub_hfs_find_node (data, key, found, type, datar, datalen);
 }


-- 
Bean


