Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZqeR-0000k7-QL
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 13:23:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZqeP-0000i9-KN
	for grub-devel@gnu.org; Sun, 31 Aug 2008 13:23:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZqeO-0000hZ-65
	for grub-devel@gnu.org; Sun, 31 Aug 2008 13:23:45 -0400
Received: from [199.232.76.173] (port=47138 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZqeN-0000hV-Sc
	for grub-devel@gnu.org; Sun, 31 Aug 2008 13:23:43 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:52937)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KZqeN-00028z-OD
	for grub-devel@gnu.org; Sun, 31 Aug 2008 13:23:44 -0400
Received: from [85.180.1.203] (e180001203.adsl.alicedsl.de [85.180.1.203])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KZqeM0tvX-0005IA; Sun, 31 Aug 2008 19:23:42 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080831165647.GA32241@thorin>
References: <1220127336.21696.30.camel@fz.local>
	<20080831134746.GD2688@thorin> <1220192824.4354.11.camel@fz.local>
	<20080831165647.GA32241@thorin>
Content-Type: multipart/mixed; boundary="=-NvYY7ozhxfKCQTjFdHYw"
Date: Sun, 31 Aug 2008 19:23:41 +0200
Message-Id: <1220203421.4354.34.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX1/DPyG7rK5gWYlGNDZXu6ZYssPh+Jey82oqduN
	08r/BbmEsyH3xc39MNg4MkWnAa18mtczNaLvvju0V0DYdJT5Pc
	I6vsvp+5lX3WFiGmIDgE8LE3MUCtWZV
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
X-List-Received-Date: Sun, 31 Aug 2008 17:23:46 -0000


--=-NvYY7ozhxfKCQTjFdHYw
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Am Sonntag, den 31.08.2008, 18:56 +0200 schrieb Robert Millan:
> Some more things I overlooked..

> > +}__attribute__ ((packed));
>     ^
> 
> Please add a space here

Right.

> > @@ -812,8 +826,59 @@ grub_iso9660_label (grub_device_t device
> >    return grub_errno;
> >  }
> >  
> > -
> 
> Please don't remove the ^Ls.

It was moved to down, but I forgot an empty line so diff choose to - and + it.
Fixed now in the attached one it's only once shown now without - or + :)

Bean hopefully comments on this too because he did the iso9660 module.
I leaved now the errno to BAD_NUMBER.
 
-- 
Felix Zielcke

--=-NvYY7ozhxfKCQTjFdHYw
Content-Disposition: attachment; filename=iso9660_uuid.patch.4
Content-Type: text/plain; name=iso9660_uuid.patch.4; charset=UTF-8
Content-Transfer-Encoding: 7bit

2008-08-31  Felix Zielcke  <fzielcke@z-51.de>

	* fs/iso9660.c (grub_iso9660_date): New structure.
	(grub_iso9660_primary_voldesc): Add `grub_iso9660_date' member.
	(grub_iso9660_uuid): New function.

Index: fs/iso9660.c
===================================================================
--- fs/iso9660.c	(Revision 1840)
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
+} __attribute__ ((packed));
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
@@ -812,6 +826,58 @@ grub_iso9660_label (grub_device_t device
   return grub_errno;
 }
 
+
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
 
 
 static struct grub_fs grub_iso9660_fs =
@@ -822,6 +888,7 @@ static struct grub_fs grub_iso9660_fs =
     .read = grub_iso9660_read,
     .close = grub_iso9660_close,
     .label = grub_iso9660_label,
+    .uuid = grub_iso9660_uuid,
     .next = 0
   };
 

--=-NvYY7ozhxfKCQTjFdHYw--



