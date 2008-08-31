Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZntW-00036d-BL
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 10:27:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZntU-00036R-Th
	for grub-devel@gnu.org; Sun, 31 Aug 2008 10:27:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZntT-000361-2E
	for grub-devel@gnu.org; Sun, 31 Aug 2008 10:27:08 -0400
Received: from [199.232.76.173] (port=44934 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZntS-00035y-Ti
	for grub-devel@gnu.org; Sun, 31 Aug 2008 10:27:06 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:58496)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KZntS-00072a-FW
	for grub-devel@gnu.org; Sun, 31 Aug 2008 10:27:06 -0400
Received: from [85.180.1.203] (e180001203.adsl.alicedsl.de [85.180.1.203])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KZntR02Z4-0006F8; Sun, 31 Aug 2008 16:27:05 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080831134746.GD2688@thorin>
References: <1220127336.21696.30.camel@fz.local> <20080831134746.GD2688@thorin>
Content-Type: multipart/mixed; boundary="=-4g7a2YiB+//f/h7gPR36"
Date: Sun, 31 Aug 2008 16:27:04 +0200
Message-Id: <1220192824.4354.11.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX1+axl4FaO1h6DlFgWCknaCjfLrRFT7GDP0/GQn
	XT6l21QCkkvEDSgDLga+hxBS+xBPc/XKq+i/kMwb7rUdl97JLi
	fQMXXdJDXYlgdCrkSpmJwyx/E8xi7UF
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] iso9660 UUID support by using the creation date/time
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
X-List-Received-Date: Sun, 31 Aug 2008 14:27:09 -0000


--=-4g7a2YiB+//f/h7gPR36
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello list,

Am Sonntag, den 31.08.2008, 15:47 +0200 schrieb Robert Millan:

> Nice work :-)

By the way the TAB key on emacs is really nice you even don't need to
care about moving the cursor to the beginning of the line :)

> > The specs say that it's allowed to contain only zeros but I think this
> > shouldn't be a big problem.
> 
> I think this could indeed be a problem if it leads to collisions.  If "all
> zeroes" is detected, one could rise an error in uuid() function to prevent the
> caller from taking the value into consideration.

I have now used grub_error (GRUB_ERR_BAD_NUMBER)

But maybe it would be better to make a new type for this, though I don't
have yet an idea how to call it.
Suggestions please :)


> Since the string contains human-readable information, may I suggest separating
> it with dashes to make it easier to comprehend?

Good idea, I should have done that first that would make it even for me a bit easier.
I did it now even more human-readable for the `sizeof ()' 

-- 
Felix Zielcke

--=-4g7a2YiB+//f/h7gPR36
Content-Disposition: attachment; filename=iso9660_uuid.patch.3
Content-Type: text/plain; name=iso9660_uuid.patch.3; charset=UTF-8
Content-Transfer-Encoding: 7bit

2008-08-31  Felix Zielcke  <fzielcke@z-51.de>

	* fs/iso9660.c (grub_iso9660_date): New structure.
	(grub_iso9660_primary_voldesc): Add `grub_iso9660_date' member.
	(grub_iso9660_uuid): New function.


Index: fs/iso9660.c
===================================================================
--- fs/iso9660.c	(Revision 1839)
+++ fs/iso9660.c	(Arbeitskopie)
@@ -67,6 +67,18 @@ struct grub_iso9660_dir
   grub_uint8_t namelen;
 } __attribute__ ((packed));
 
+struct grub_iso9660_date
+{
+  grub_uint8_t year[4];
+  grub_uint8_t month[2];
+  grub_uint8_t day[2];
+  grub_uint8_t hour[2];
+  grub_uint8_t minute[2];
+  grub_uint8_t second[2];
+  grub_uint8_t hundredth[2];
+  grub_uint8_t offset;
+}__attribute__ ((packed));
+
 /* The primary volume descriptor.  Only little endian is used.  */
 struct grub_iso9660_primary_voldesc
 {
@@ -81,6 +93,8 @@ struct grub_iso9660_primary_voldesc
   grub_uint32_t path_table;
   grub_uint8_t unused5[12];
   struct grub_iso9660_dir rootdir;
+  grub_uint8_t unused6[641];
+  struct grub_iso9660_date created;
 } __attribute__ ((packed));
 
 /* A single entry in the path table.  */
@@ -812,8 +826,59 @@ grub_iso9660_label (grub_device_t device
   return grub_errno;
 }
 
-
 
+static grub_err_t
+grub_iso9660_uuid (grub_device_t device, char **uuid)
+{
+  struct grub_iso9660_data *data;
+  grub_disk_t disk = device->disk;
+
+#ifndef GRUB_UTIL
+  grub_dl_ref (my_mod);
+#endif
+
+  data = grub_iso9660_mount (disk);
+  if (data)
+    {
+      if (! data->voldesc.created.year[0] && ! data->voldesc.created.year[1]
+	  && ! data->voldesc.created.year[2] && ! data->voldesc.created.year[3]
+	  && ! data->voldesc.created.month[0] && ! data->voldesc.created.month[1]
+	  && ! data->voldesc.created.day[0] && ! data->voldesc.created.day[1]
+	  && ! data->voldesc.created.hour[0] && ! data->voldesc.created.hour[1]
+	  && ! data->voldesc.created.minute[0] && ! data->voldesc.created.minute[1]
+	  && ! data->voldesc.created.second[0] && ! data->voldesc.created.second[1]
+	  && ! data->voldesc.created.hundredth[0] && ! data->voldesc.created.hundredth[1])
+	{
+	  grub_error (GRUB_ERR_BAD_NUMBER, "No creation date in filesystem to generate UUID.");
+	  *uuid = NULL;
+	}
+      else 
+	{
+	  *uuid = grub_malloc (sizeof ("YYYY-MM-DD-HH-mm-ss-hh") + sizeof ('\0'));
+	  grub_sprintf (*uuid, "%c%c%c%c-%c%c-%c%c-%c%c-%c%c-%c%c-%c%c",
+			data->voldesc.created.year[0], data->voldesc.created.year[1], 
+			data->voldesc.created.year[2], data->voldesc.created.year[3],
+			data->voldesc.created.month[0], data->voldesc.created.month[1],
+			data->voldesc.created.day[0], data->voldesc.created.day[1],
+			data->voldesc.created.hour[0], data->voldesc.created.hour[1],
+			data->voldesc.created.minute[0], data->voldesc.created.minute[1],
+			data->voldesc.created.second[0], data->voldesc.created.second[1],
+			data->voldesc.created.hundredth[0], data->voldesc.created.hundredth[1]);
+	}
+    }
+  else
+    *uuid = NULL;
+
+#ifndef GRUB_UTIL
+	grub_dl_unref (my_mod);
+#endif
+
+  grub_free (data);
+
+  return grub_errno;
+}
+
+
 static struct grub_fs grub_iso9660_fs =
   {
     .name = "iso9660",
@@ -822,6 +887,7 @@ static struct grub_fs grub_iso9660_fs =
     .read = grub_iso9660_read,
     .close = grub_iso9660_close,
     .label = grub_iso9660_label,
+    .uuid = grub_iso9660_uuid,
     .next = 0
   };
 

--=-4g7a2YiB+//f/h7gPR36--



