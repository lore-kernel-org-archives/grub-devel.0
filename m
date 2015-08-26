Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZUduv-0006oB-35
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2015 12:51:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54748)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1ZUdus-0006kX-6c
	for grub-devel@gnu.org; Wed, 26 Aug 2015 12:51:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1ZUdur-0004eo-7W
	for grub-devel@gnu.org; Wed, 26 Aug 2015 12:51:14 -0400
Received: from mail-io0-x22f.google.com ([2607:f8b0:4001:c06::22f]:33510)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1ZUdur-0004eF-2z
	for grub-devel@gnu.org; Wed, 26 Aug 2015 12:51:13 -0400
Received: by iods203 with SMTP id s203so26164693iod.0
	for <grub-devel@gnu.org>; Wed, 26 Aug 2015 09:51:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=1BfetWOHnuKUY52vweET8sZCXGIQu0/4hvsXBxrFcwM=;
	b=PsmbepWwUskVXwSwJL7Ef5kI/ekvrZkJYSUf/9veOnN/ZI7Z+1CjRDsedyGlUP0OqL
	WkGQD4HOd5DC1Gi+jjNrIac3qtDO0dQsy0TEG5FQ9fmu7qSME6eOKfds5Im3iOA+eCrN
	HInvurdF6jj/sRV7xsAjnbuS6GykRXpChwt3QnNwaRG16AOItlsDiGAFSZYmLJun5NEr
	LIa0xXEgabEEzVGJlFWabMviwwgQSemMAhI+8XcUW5TzjYdLVjgAPJkqFXXa+CbR+fJH
	EloB4YWZ3cFJ1GqU0Dw+jDzcHlzg1ZQ6rWdRNv9S/FtL/rRUMh0Hz9jFacCuTprQz8lR
	3EtA==
MIME-Version: 1.0
X-Received: by 10.107.156.73 with SMTP id f70mr4892084ioe.165.1440607872172;
	Wed, 26 Aug 2015 09:51:12 -0700 (PDT)
Received: by 10.107.10.167 with HTTP; Wed, 26 Aug 2015 09:51:12 -0700 (PDT)
In-Reply-To: <20150817193138.GS10728@bivouac.eciton.net>
References: <87a8tsnf2n.fsf@gmail.com>
	<20150817193138.GS10728@bivouac.eciton.net>
Date: Wed, 26 Aug 2015 12:51:12 -0400
Message-ID: <CAEvUa7nRfRdF42j821auV+xVy7aGkD_Jiu76wZyn+ATnwJodUQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] Add support for SMBIOS3 entry point structures
From: David Michael <fedora.dm0@gmail.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c06::22f
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Aug 2015 16:51:15 -0000

On Mon, Aug 17, 2015 at 3:31 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> I can confirm that with these patches, and a recent EDK2 build of
> "ArmVirtPkg" for arm64, your example command line works:
> grub> smbios --type 1 --get-string 4
> QEMU
> grub>
>
> GRUB also finds both the SMBIOS and SMBIOS3 entry points.

Thanks for testing this on ARM.  I've added an SMBIOS3 EPS to SeaBIOS
to test it on non-EFI platforms, which seems to work.  I think that
covers all the platforms that build the module now.

The SeaBIOS patch for testing is pasted below.

David

--- src/fw/biostables.c
+++ src/fw/biostables.c
@@ -268,6 +268,31 @@
     return prev;
 }

+static void
+copy_smbios_to_smbios3(struct smbios_entry_point *ep)
+{
+    struct smbios3_entry_point ep3;
+    memset(&ep3, 0, sizeof(ep3));
+    memcpy(ep3.signature, "_SM3_", 5);
+    ep3.length = 0x18;
+    ep3.entry_point_revision = 1;
+
+    ep3.smbios_major_version = ep->smbios_major_version;
+    ep3.smbios_minor_version = ep->smbios_minor_version;
+    ep3.structure_table_maximum_size = (u32)ep->structure_table_length;
+    ep3.structure_table_address = (u64)ep->structure_table_address;
+
+    ep3.checksum -= checksum(&ep3, ep3.length);
+
+    struct smbios3_entry_point *newep3 = malloc_fseg(ep3.length);
+    if (!newep3) {
+        warn_noalloc();
+        return;
+    }
+    dprintf(1, "Building SMBIOS3 entry point from %p to %p\n", ep, newep3);
+    memcpy(newep3, &ep, ep3.length);
+}
+
 struct smbios_entry_point *SMBiosAddr;

 void
@@ -291,6 +316,7 @@
     }
     dprintf(1, "Copying SMBIOS entry point from %p to %p\n", pos, newpos);
     memcpy(newpos, pos, p->length);
+    copy_smbios_to_smbios3(newpos);
     SMBiosAddr = newpos;
 }

--- src/std/smbios.h
+++ src/std/smbios.h
@@ -25,6 +25,19 @@
     u8 smbios_bcd_revision;
 } PACKED;

+struct smbios3_entry_point {
+    u8 signature[5]; // "_SM3_"
+    u8 checksum;
+    u8 length;
+    u8 smbios_major_version;
+    u8 smbios_minor_version;
+    u8 smbios_docrev;
+    u8 entry_point_revision;
+    u8 reserved;
+    u32 structure_table_maximum_size;
+    u64 structure_table_address;
+} PACKED;
+
 /* This goes at the beginning of every SMBIOS structure. */
 struct smbios_structure_header {
     u8 type;

