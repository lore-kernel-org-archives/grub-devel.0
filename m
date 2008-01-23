Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHiVj-0008Am-IF
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 11:31:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHiVi-00089g-8W
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:31:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHiVh-00088n-M8
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:31:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHiVh-00088e-8h
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:31:33 -0500
Received: from rv-out-0910.google.com ([209.85.198.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHiVf-0002lm-Nj
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:31:33 -0500
Received: by rv-out-0910.google.com with SMTP id c27so4118990rvf.6
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 08:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=v5wyI5sH+D5BGQ1gtLjvogTtgqsiZuqjq4oqwmjjyDY=;
	b=EIb3+kUKv0HxO98LkKmhzHHZyAMUbYQ5MsPX+AkVMVES4ICYzeo1Y6ps8VMmRfi2hKRMdjuvg4l36FkcRhj0aTrCuHQxJCnjoEi4aCnbbeJu+iJs05vYE4mgd5XTiriyIrIsr+Xiilx+bLNwS0e59iy2bEX+gCL2dSl7sUGhmQg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=GiRfmO9oaPS1pe3RJz7rsmWOt2rTD4D1WRfttyWTrW29pFXh4XK38aAEfcS2NRttzAo51FEuAIqI4iaThckoX2mfEnPC9FkFIR7janisGrLSbnoY4cR24ON0hF9ImrqsfGt5FJeE6Lqy1DVdPrjdiCCzH1P7W73BMv4Y0Q8RC1A=
Received: by 10.140.251.1 with SMTP id y1mr6452394rvh.292.1201105889527;
	Wed, 23 Jan 2008 08:31:29 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Wed, 23 Jan 2008 08:31:29 -0800 (PST)
Message-ID: <ca0f59980801230831y118c9064hb394f264d49509db@mail.gmail.com>
Date: Thu, 24 Jan 2008 00:31:29 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fn7p5q$77r$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <20080119170105.GJ1341@kirkkit.kollasch.net>
	<fmtfdf$ano$1@ger.gmane.org>
	<ca0f59980801221058u7472148g236121871a0d40db@mail.gmail.com>
	<fn7p5q$77r$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: UFS (FFS) support seems broken in grub2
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
X-List-Received-Date: Wed, 23 Jan 2008 16:31:34 -0000

On Jan 24, 2008 12:15 AM, walt <wa1ter@myrealbox.com> wrote:
> Bean wrote:
> > This patch should fix the problem...
>
> Yes, thanks!  I had to use the -l flag before patch would use it,
> and even then the last hunk needed increased fuzz.
>
> Are you going to commit it today?

thanks for the testing, if you have ufs2, please check it as well.

this is the new patch after adding changelog:


=09* fs/ufs.c (GRUB_UFS_MAX_VOLLEN) : New constant.
=09(grub_ufs_sblock) : New member volume name.
=09(grub_ufs_find_file) : Fix string copy bug.
=09(grub_ufs_label) : Implement this function properly.


diff --git a/fs/ufs.c b/fs/ufs.c
index 917d9a2..a1fdcda 100644
--- a/fs/ufs.c
+++ b/fs/ufs.c
@@ -38,6 +38,8 @@

 #define GRUB_UFS_ATTR_DIR=09040000

+#define GRUB_UFS_MAX_VOLLEN=0932
+
 /* Calculate in which group the inode can be found.  */
 #define inode_group(inode,sblock) ()

@@ -86,7 +88,12 @@ struct grub_ufs_sblock
   /* The frags per cylinder group.  */
   grub_uint32_t frags_per_group;

-  grub_uint8_t unused7[1180];
+  grub_uint8_t unused7[488];
+
+  /* Volume name for UFS2.  */
+  grub_uint8_t volume_name[GRUB_UFS_MAX_VOLLEN];
+
+  grub_uint8_t unused8[660];

   /* Magic value to check if this is really a UFS filesystem.  */
   grub_uint32_t magic;
@@ -393,13 +400,13 @@ grub_ufs_lookup_symlink (struct grub_ufs_data
*data, int ino)
 static grub_err_t
 grub_ufs_find_file (struct grub_ufs_data *data, const char *path)
 {
-  char fpath[grub_strlen (path)];
+  char fpath[grub_strlen (path) + 1];
   char *name =3D fpath;
   char *next;
   unsigned int pos =3D 0;
   int dirino;

-  grub_strncpy (fpath, path, grub_strlen (path));
+  grub_strcpy (fpath, path);

   /* Skip the first slash.  */
   if (name[0] =3D=3D '/')
@@ -649,10 +656,30 @@ grub_ufs_close (grub_file_t file)


 static grub_err_t
-grub_ufs_label (grub_device_t device __attribute ((unused)),
-=09=09char **label __attribute ((unused)))
+grub_ufs_label (grub_device_t device, char **label)
 {
-  return GRUB_ERR_NONE;
+  struct grub_ufs_data *data =3D 0;
+
+#ifndef GRUB_UTIL
+  grub_dl_ref (my_mod);
+#endif
+
+  *label =3D 0;
+
+  data =3D grub_ufs_mount (device->disk);
+  if (data)
+    {
+      if (data->ufs_type =3D=3D UFS2)
+        *label =3D grub_strdup ((char *) data->sblock.volume_name);
+    }
+
+#ifndef GRUB_UTIL
+  grub_dl_unref (my_mod);
+#endif
+
+  grub_free (data);
+
+  return grub_errno;
 }

 =0C



--=20
Bean


