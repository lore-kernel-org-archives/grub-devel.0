Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JnLFP-0000XA-Q1
	for mharc-grub-devel@gnu.org; Sat, 19 Apr 2008 18:09:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JnLFO-0000Vh-CO
	for grub-devel@gnu.org; Sat, 19 Apr 2008 18:09:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JnLFK-0000S3-Tl
	for grub-devel@gnu.org; Sat, 19 Apr 2008 18:09:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JnLFK-0000Rx-Qz
	for grub-devel@gnu.org; Sat, 19 Apr 2008 18:09:22 -0400
Received: from idcmail-mo1so.shaw.ca ([24.71.223.10]
	helo=pd2mo3so.prod.shaw.ca)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julian.salazar@shaw.ca>) id 1JnLFK-0007RT-MH
	for grub-devel@gnu.org; Sat, 19 Apr 2008 18:09:22 -0400
Received: from pd2mr3so.prod.shaw.ca
	(pd2mr3so-qfe3.prod.shaw.ca [10.0.141.108]) by l-daemon
	(Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15 2004))
	with ESMTP id <0JZL00LN6EVHLUD0@l-daemon> for grub-devel@gnu.org; Sat,
	19 Apr 2008 16:09:17 -0600 (MDT)
Received: from pn2ml9so.prod.shaw.ca ([10.0.121.7])
	by pd2mr3so.prod.shaw.ca (Sun Java System Messaging Server 6.2-7.05
	(built Sep
	5 2006)) with ESMTP id <0JZL00KUPEVHL730@pd2mr3so.prod.shaw.ca> for
	grub-devel@gnu.org; Sat, 19 Apr 2008 16:09:18 -0600 (MDT)
Received: from JerryPC ([68.144.163.175])
	by l-daemon (Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15
	2004))
	with ESMTP id <0JZL00MO9EVGB930@l-daemon> for grub-devel@gnu.org; Sat,
	19 Apr 2008 16:09:16 -0600 (MDT)
Date: Sat, 19 Apr 2008 16:09:15 -0600
From: Julian Salazar <julian.salazar@shaw.ca>
In-reply-to: <20080419213217.GG28507@fencepost.gnu.org>
To: 'The development of GRUB 2' <grub-devel@gnu.org>
Message-id: <5F1F44A7E1F44C4BAD769D5F4F7CE197@JerryPC>
MIME-version: 1.0
X-MIMEOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-Mailer: Microsoft Office Outlook 11
Content-type: multipart/mixed;
	boundary="----=_NextPart_000_0013_01C8A237.B6ED38C0"
Thread-index: AciiZOrQVXCwWMapTZ2GTwYABxVrQQABKtxA
References: <9749AF5472B1456697B81669920AE810@JerryPC>
	<20080419213217.GG28507@fencepost.gnu.org>
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: [PATCH] GRUB2 does not provide Multiboot Legacy memory map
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
X-List-Received-Date: Sat, 19 Apr 2008 22:09:26 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_0013_01C8A237.B6ED38C0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Attached is the patch. Since I'm not completely familiar with GRUB2's
internals, there might be a more efficient way of implementing this.

Thoughts/improvements?

> -----Original Message-----
> From: grub-devel-bounces+julian.salazar=shaw.ca@gnu.org [mailto:grub-
> devel-bounces+julian.salazar=shaw.ca@gnu.org] On Behalf Of Thomas Schwinge
> Sent: April-19-08 3:32 PM
> To: Julian Salazar
> Cc: grub-devel@gnu.org
> Subject: Re: [PATCH] GRUB2 does not provide Multiboot Legacy memory map
> 
> Hello!
> 
> On Sat, Apr 19, 2008 at 03:11:43PM -0600, Julian Salazar wrote:
> > I'm developing a small kernel and I've been using GRUB2 with the Legacy
> > Multiboot Specification for some time now. I've noticed that it does not
> > provide some of the things in the Multiboot Information structure that
> GRUB
> > Legacy does, like the memory map. So I've created a small patch which
> works
> > in QEMU and real hardware so that GRUB2 will pass the memory map to my
> > kernel or any multiboot-compliant kernel for the i386-pc.
> 
> Now this is interesting as I've just today seen an incompatibility
> between booting a multiboot kernel with GRUB legacy and GRUB2.  It might
> actually be the same issue, but I didn't fully investigate yet.
> Therefore I'm quite interested in seeing your patch.
> 
> 
> > Since I've never actually contributed code to a GNU project before, are
> 
> Welcome!
> 
> > there certain rules and regulations of some sort that I have to comply
> with
> 
> Your guessed right: sure there are :-).  See, for example, (parts of) the
> GNU Coding Standards, <http://www.gnu.org/prep/standards/html_node/>.
> Not everything is relevant in your case, though.
> 
> > before I can send my patch here?
> 
> Feel free to simply send it here and we'll tell you what needs to be
> changed.
> 
> 
> Regards,
>  Thomas

------=_NextPart_000_0013_01C8A237.B6ED38C0
Content-Type: application/octet-stream;
	name="multiboot_memmap.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="multiboot_memmap.patch"

Index: loader/i386/pc/multiboot.c=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0A=
RCS file: /sources/grub/grub2/loader/i386/pc/multiboot.c,v=0A=
retrieving revision 1.19=0A=
diff -u -p -r1.19 multiboot.c=0A=
--- loader/i386/pc/multiboot.c	5 Mar 2008 05:09:35 -0000	1.19=0A=
+++ loader/i386/pc/multiboot.c	19 Apr 2008 20:36:54 -0000=0A=
@@ -24,7 +24,6 @@=0A=
  *  - a.out support=0A=
  *  - boot device=0A=
  *  - symbol table=0A=
- *  - memory map=0A=
  *  - drives table=0A=
  *  - ROM configuration table=0A=
  *  - APM table=0A=
@@ -74,6 +73,7 @@ grub_multiboot_unload (void)=0A=
 	}=0A=
       grub_free ((void *) mbi->mods_addr);=0A=
       grub_free ((void *) mbi->cmdline);=0A=
+      grub_free ((void *) mbi->mmap_addr);=0A=
       grub_free (mbi);=0A=
     }=0A=
 =0A=
@@ -314,6 +314,10 @@ grub_multiboot (int argc, char *argv[])=0A=
   char buffer[MULTIBOOT_SEARCH], *cmdline =3D 0, *p;=0A=
   struct grub_multiboot_header *header;=0A=
   grub_ssize_t len;=0A=
+  struct grub_machine_mmap_entry *mmap_entry=0A=
+    =3D (struct grub_machine_mmap_entry *) =
GRUB_MEMORY_MACHINE_SCRATCH_ADDR;=0A=
+  struct grub_machine_mmap_entry *mmap;=0A=
+  grub_uint32_t cont;=0A=
   int i;=0A=
 =0A=
   grub_loader_unset ();=0A=
@@ -411,6 +415,26 @@ grub_multiboot (int argc, char *argv[])=0A=
   mbi->flags |=3D MULTIBOOT_INFO_CMDLINE;=0A=
   mbi->cmdline =3D (grub_uint32_t) cmdline;=0A=
 =0A=
+  /* Create memory map */=0A=
+  cont =3D grub_get_mmap_entry (mmap_entry, 0);=0A=
+=0A=
+  if (mmap_entry->size)=0A=
+    {=0A=
+      /* Allocate space for 32 memory map entries */=0A=
+      mmap =3D grub_malloc (sizeof (struct grub_machine_mmap_entry) * =
32);=0A=
+      if (! mmap)=0A=
+        goto fail;=0A=
+      mmap[0] =3D *mmap_entry;=0A=
+      for (i =3D 1; cont; i++)=0A=
+        {=0A=
+          cont =3D grub_get_mmap_entry (mmap_entry, cont);=0A=
+          mmap[i] =3D *mmap_entry;=0A=
+        }=0A=
+      mbi->flags |=3D MULTIBOOT_INFO_MEM_MAP;=0A=
+      mbi->mmap_length =3D sizeof (struct grub_machine_mmap_entry) * i;=0A=
+      mbi->mmap_addr =3D (grub_uint32_t) mmap;=0A=
+    }=0A=
+=0A=
   mbi->flags |=3D MULTIBOOT_INFO_BOOT_LOADER_NAME;=0A=
   mbi->boot_loader_name =3D (grub_uint32_t) grub_strdup =
(PACKAGE_STRING);=0A=
 =0A=
@@ -426,6 +450,8 @@ grub_multiboot (int argc, char *argv[])=0A=
   if (grub_errno !=3D GRUB_ERR_NONE)=0A=
     {=0A=
       grub_free (cmdline);=0A=
+      if (mbi->flags & MULTIBOOT_INFO_MEM_MAP)=0A=
+        grub_free (mmap);=0A=
       grub_free (mbi);=0A=
       grub_dl_unref (my_mod);=0A=
     }=0A=

------=_NextPart_000_0013_01C8A237.B6ED38C0--



