Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwwFD-0002R0-5z
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2009 06:33:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwwFB-0002Ps-6l
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:33:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwwF9-0002PA-TY
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:33:24 -0400
Received: from [199.232.76.173] (port=33474 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwwF9-0002Oz-MR
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:33:23 -0400
Received: from [74.93.104.97] (port=36503 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LwwF8-0003xU-La
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:33:22 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 71C3C35C00A
	for <grub-devel@gnu.org>; Thu, 23 Apr 2009 03:33:14 -0700 (PDT)
Date: Thu, 23 Apr 2009 03:33:14 -0700 (PDT)
Message-Id: <20090423.033314.127066528.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH]: grub: Don't hold raw device open when iterating down into
 partitions.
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
X-List-Received-Date: Thu, 23 Apr 2009 10:33:25 -0000


This is the first part in fixing FS_UUID on sparc64.  As explained
in some of my previous patch descriptions, you cannot open the
same device node multiple times concurrently in OpenBoot.

The two cases in grub2 which cause this situation were module
dependency handling (already fixed by me a week or so ago) and
FS_UUID.

There are a few layers involved here to get this right.

The first part we handle here is making the core grub device iterator
make a list of partitions to iterate hooks over.  Once it builds the
list, it invokes the hook until non-zero is returned, freeing up
all the resources along the way.

2009-04-23  David S. Miller  <davem@davemloft.net>

	Avoiding openning same device multiple times in device iterator.

	* kern/device.c (grub_device_iterate): Define struct part_ent,
	and use it to build a list of partitions in interate_disk() and
	iterate_partition().
---
 kern/device.c |   58 ++++++++++++++++++++++++++++++++++++++++++--------------
 1 files changed, 43 insertions(+), 15 deletions(-)

diff --git a/kern/device.c b/kern/device.c
index 60f25c1..184c3a2 100644
--- a/kern/device.c
+++ b/kern/device.c
@@ -83,6 +83,12 @@ grub_device_iterate (int (*hook) (const char *name))
   auto int iterate_partition (grub_disk_t disk,
 			      const grub_partition_t partition);
   
+  struct part_ent
+  {
+    struct part_ent *next;
+    char *name;
+  } *ents = NULL;
+
   int iterate_disk (const char *disk_name)
     {
       grub_device_t dev;
@@ -95,11 +101,28 @@ grub_device_iterate (int (*hook) (const char *name))
 	return 0;
       
       if (dev->disk && dev->disk->has_partitions)
-	if (grub_partition_iterate (dev->disk, iterate_partition))
-	  {
-	    grub_device_close (dev);
-	    return 1;
-	  }
+	{
+	  struct part_ent *p;
+	  int ret = 0;
+
+	  (void) grub_partition_iterate (dev->disk, iterate_partition);
+	  grub_device_close (dev);
+
+	  p = ents;
+	  ents = NULL;
+	  while (p != NULL)
+	    {
+	      struct part_ent *next = p->next;
+
+	      if (!ret)
+		ret = hook (p->name);
+	      grub_free (p->name);
+	      grub_free (p);
+	      p = next;
+	    }
+
+	  return ret;
+	}
 
       grub_device_close (dev);
       return 0;
@@ -108,27 +131,32 @@ grub_device_iterate (int (*hook) (const char *name))
   int iterate_partition (grub_disk_t disk, const grub_partition_t partition)
     {
       char *partition_name;
-      char *device_name;
-      int ret;
+      struct part_ent *p;
       
       partition_name = grub_partition_get_name (partition);
       if (! partition_name)
 	return 1;
-      
-      device_name = grub_malloc (grub_strlen (disk->name) + 1
-				 + grub_strlen (partition_name) + 1);
-      if (! device_name)
+
+      p = grub_malloc (sizeof (*p));
+      if (!p)
+	return 1;
+
+      p->name = grub_malloc (grub_strlen (disk->name) + 1
+			     + grub_strlen (partition_name) + 1);
+      if (! p->name)
 	{
+	  grub_free (p);
 	  grub_free (partition_name);
 	  return 1;
 	}
 
-      grub_sprintf (device_name, "%s,%s", disk->name, partition_name);
+      grub_sprintf (p->name, "%s,%s", disk->name, partition_name);
       grub_free (partition_name);
 
-      ret = hook (device_name);
-      grub_free (device_name);
-      return ret;
+      p->next = ents;
+      ents = p;
+
+      return 0;
     }
 
   /* Only disk devices are supported at the moment.  */
-- 
1.6.2.4



