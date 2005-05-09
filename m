Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DUxgz-00062f-Uj
	for mharc-grub-devel@gnu.org; Sun, 08 May 2005 22:08:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DUxgo-0005va-AT
	for grub-devel@gnu.org; Sun, 08 May 2005 22:08:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DUxgi-0005s0-OF
	for grub-devel@gnu.org; Sun, 08 May 2005 22:08:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DUxgh-0005r4-VG
	for grub-devel@gnu.org; Sun, 08 May 2005 22:08:04 -0400
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DUxlI-0001lS-Uo
	for grub-devel@gnu.org; Sun, 08 May 2005 22:12:49 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DUxfR-0005dl-Va
	for grub-devel@gnu.org; Sun, 08 May 2005 22:06:46 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <425E7979.101@yahoo.fr>
References: <421A4CEA.5030603@yahoo.fr>	<421F118C.5000504@yahoo.fr>	<5118c6fb99a015e564cf60860935ce8d@penguinppc.org>	<200502251812.04315.okuji@enbug.org>	<a6f3036e78c2b3459321f524ec84b59a@penguinppc.org>
	<425E181C.1000908@yahoo.fr> <425E7979.101@yahoo.fr>
Content-Type: multipart/mixed; boundary=Apple-Mail-3--141749012
Message-Id: <9429eee4780698b08e7c662d8067dd3b@penguinppc.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 8 May 2005 21:06:44 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec793de353b7a3cad1e0b8ad4dc1e61b5cc2350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PATCHv2] dprintf implementation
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
X-List-Received-Date: Mon, 09 May 2005 02:08:14 -0000


--Apple-Mail-3--141749012
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

On Apr 14, 2005, at 9:08 AM, Vincent Pelletier wrote:

> Here is a clean diff with that new grub_strword version.

Thanks Vincent! I've just checked this in (with a slight tweak: needed 
to add ## to the macro to allow passing no arguments).

Now what do we think of this patch? It adds output like this:

grub> set debug=loader
grub> linux (hda,0)/zImage.chrp
../loader/powerpc/ieee1275/linux.c,207 : Loading segment 0 at 0x400060, 
size 0xe1000
grub> boot
../loader/powerpc/ieee1275/linux.c,59 : entry point: 0x400060
../loader/powerpc/ieee1275/linux.c,60 : initrd at: 0xc0000000, size 0x0
../loader/powerpc/ieee1275/linux.c,62 : /chosen/bootargs:
../loader/powerpc/ieee1275/linux.c,63 : jumping to Linux...

Are we happy with that formatting?

-Hollis

--Apple-Mail-3--141749012
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	x-unix-mode=0644;
	name="dprintf-loader.txt"
Content-Disposition: attachment;
	filename=dprintf-loader.txt

Index: loader/powerpc/ieee1275/linux.c
===================================================================
RCS file: /cvsroot/grub/grub2/loader/powerpc/ieee1275/linux.c,v
retrieving revision 1.6
diff -u -p -w -r1.6 linux.c
--- loader/powerpc/ieee1275/linux.c	14 Feb 2005 18:41:33 -0000	1.6
+++ loader/powerpc/ieee1275/linux.c	9 May 2005 02:03:46 -0000
@@ -56,6 +56,12 @@ grub_linux_boot (void)
   grub_ieee1275_set_property (chosen, "bootargs", linux_args,
 			      grub_strlen (linux_args) + 1, &actual);
   
+  grub_dprintf ("loader", "entry point: 0x%x\n", linux_addr);
+  grub_dprintf ("loader", "initrd at: 0x%x, size 0x%x\n", initrd_addr,
+		initrd_size);
+  grub_dprintf ("loader", "/chosen/bootargs: %s\n", linux_args);
+  grub_dprintf ("loader", "jumping to Linux...\n");
+
   /* Boot the kernel.  */
   linuxmain = (kernel_entry_t) linux_addr;
   linuxmain ((void *) initrd_addr, initrd_size, grub_ieee1275_entry_fn, 0, 0);
@@ -188,13 +194,18 @@ grub_rescue_cmd_linux (int argc, char *a
 
       if (phdr->p_type == PT_LOAD)
 	{
+	  void *segment_addr = ((char *) entry) + offset;
+
 	  if (grub_file_seek (file, phdr->p_offset) == -1)
 	    {
 	      grub_error (GRUB_ERR_BAD_OS, "Invalid offset in program header");
 	      goto fail;
 	    }
 	  
-	  if (grub_file_read (file, (void *) (((char *) entry) + offset) , phdr->p_filesz) 
+	  grub_dprintf ("loader", "Loading segment %d at %p, size 0x%x\n", i,
+			segment_addr, phdr->p_filesz);
+
+	  if (grub_file_read (file, segment_addr , phdr->p_filesz) 
 	      != (grub_ssize_t) phdr->p_filesz)
 	    goto fail;
 	  
@@ -275,6 +286,8 @@ grub_rescue_cmd_initrd (int argc, char *
       goto fail;
     }
   
+  grub_dprintf ("loader", "Loading initrd at 0x%x, size 0x%x\n", addr, size);
+
   if (grub_file_read (file, (void *) addr, size) != size)
     {
       grub_ieee1275_release (addr, size);

--Apple-Mail-3--141749012--



