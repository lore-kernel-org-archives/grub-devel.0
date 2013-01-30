Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U0eOd-0000pr-8U
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2013 15:36:39 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33676)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1U0eOX-0000kP-Oq
	for grub-devel@gnu.org; Wed, 30 Jan 2013 15:36:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1U0eOU-0004Qu-53
	for grub-devel@gnu.org; Wed, 30 Jan 2013 15:36:33 -0500
Received: from mail-ve0-f182.google.com ([209.85.128.182]:60708)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1U0eOU-0004Qo-0e
	for grub-devel@gnu.org; Wed, 30 Jan 2013 15:36:30 -0500
Received: by mail-ve0-f182.google.com with SMTP id ox1so582162veb.13
	for <grub-devel@gnu.org>; Wed, 30 Jan 2013 12:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:date:message-id:subject:from:to
	:content-type; bh=4R0CVx9UWcp8x0e/eISE8S65kaK7gnqjI/nadhtPRls=;
	b=ya9F+nKu4S/H5ch16gn31WxIyemUzoq5L2DuB4nWP6D16GnNlBqqFD6mbu/zrRsYIm
	tyBl1L0FXMKO7/l8JVyU6aiomp5IJyXzdRur6LBf0BXXM1PV5v67UypeFiwYU73G3WU7
	fUW6UQxwLyr/sAZ0Qe8wIj6kF9jMH1HBa6s+bB15a6y6+D1vd4gLjY+Z9NCmHZkGPX2Z
	EQ8YBn4fScbGxtqkANssCh8Vma4AwR5F1gJvlskk7WG+Ly6aBsanMQaBF4STDuvvvCnJ
	mDMrcBc84L+m4oZVvzmbXAj5yMvZci8C3vadhoaA7zPzCR1Pi0DoxtQVzcoibczlnjXM
	SLEg==
MIME-Version: 1.0
X-Received: by 10.52.95.37 with SMTP id dh5mr5422730vdb.26.1359578189232; Wed,
	30 Jan 2013 12:36:29 -0800 (PST)
Received: by 10.58.85.138 with HTTP; Wed, 30 Jan 2013 12:36:29 -0800 (PST)
Date: Wed, 30 Jan 2013 15:36:29 -0500
Message-ID: <CAEvUa7n+HBmh7VMRk5nTCFX0UQY4+Vg1X1zTaHQCd+f+agogEA@mail.gmail.com>
Subject: [PATCH/RFC] cpuid.c: Provide CPU model information
From: David Michael <fedora.dm0@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.128.182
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
X-List-Received-Date: Wed, 30 Jan 2013 20:36:36 -0000

Hi,

I have some disks that can be booted both physically and virtually,
and it is helpful to have different options depending on the type of
platform being used.  It's fine having different menu entries to
select at boot time, but I wanted to automate this in the
configuration.

I didn't find a solution through searching, so I modified a module to
supply sufficient information.  The CPU model name was unique enough
for my purpose of detecting whether it is a virtual machine (and I can
imagine additional use cases when GRUB2 is on a portable drive).  The
following patch can be used with configuration like this:

    insmod cpuid
    if [ "$cpuid_model_name" = "QEMU Virtual CPU ...

Would something like this be useful to have upstream?  Alternatively,
if there is a better way to get at various platform identifiers with
config scripts, can someone point me in the right direction?

Thanks.

David

=== modified file 'grub-core/commands/i386/cpuid.c'
--- grub-core/commands/i386/cpuid.c    2012-03-03 12:09:14 +0000
+++ grub-core/commands/i386/cpuid.c    2013-01-30 19:08:48 +0000
@@ -68,6 +68,8 @@
   unsigned int eax, ebx, ecx, edx;
   unsigned int max_level;
   unsigned int ext_level;
+  unsigned int vendor[4] = { 0 };
+  unsigned int model[12];

   /* See if we can use cpuid.  */
   asm volatile ("pushfl; pushfl; popl %0; movl %0,%1; xorl %2,%0;"
@@ -78,7 +80,10 @@
     goto done;

   /* Check the highest input value for eax.  */
-  cpuid (0, eax, ebx, ecx, edx);
+  cpuid (0, eax, vendor[0], vendor[2], vendor[1]);
+  /* Save the CPU vendor ID string. */
+  grub_env_set ("cpuid_vendor_id", (const char *)vendor);
+  grub_env_export ("cpuid_vendor_id");
   /* We only look at the first four characters.  */
   max_level = eax;
   if (max_level == 0)
@@ -91,6 +96,16 @@

   cpuid (0x80000001, eax, ebx, ecx, edx);
   grub_cpuid_has_longmode = !!(edx & bit_LM);
+
+  /* Assemble the CPU model name. */
+  if (ext_level >= 0x80000004)
+    {
+      cpuid(0x80000002, model[0], model[1], model[ 2], model[ 3]);
+      cpuid(0x80000003, model[4], model[5], model[ 6], model[ 7]);
+      cpuid(0x80000004, model[8], model[9], model[10], model[11]);
+      grub_env_set ("cpuid_model_name", (const char *)model);
+      grub_env_export ("cpuid_model_name");
+    }
 done:
 #endif

