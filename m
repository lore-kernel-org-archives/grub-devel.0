Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IHGK1-0006r1-Qb
	for mharc-grub-devel@gnu.org; Sat, 04 Aug 2007 05:53:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IHGJy-0006qV-Iv
	for grub-devel@gnu.org; Sat, 04 Aug 2007 05:53:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IHGJu-0006pJ-16
	for grub-devel@gnu.org; Sat, 04 Aug 2007 05:53:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IHGJt-0006pE-Pr
	for grub-devel@gnu.org; Sat, 04 Aug 2007 05:53:13 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IHGJr-0002zq-OR
	for grub-devel@gnu.org; Sat, 04 Aug 2007 05:53:12 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IHGJg-0004xk-Q6
	for grub-devel@gnu.org; Sat, 04 Aug 2007 11:53:01 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IHGN9-0002Fy-DM
	for grub-devel@gnu.org; Sat, 04 Aug 2007 11:56:35 +0200
Date: Sat, 4 Aug 2007 11:56:35 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070804095635.GB8207@aragorn>
References: <DD7A36E575F74C108B4B32F1C72325CA@MediaDator>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="OXfL5xGRrasGEqWY"
Content-Disposition: inline
In-Reply-To: <DD7A36E575F74C108B4B32F1C72325CA@MediaDator>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: grub-setup Segmentation fault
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
X-List-Received-Date: Sat, 04 Aug 2007 09:53:18 -0000


--OXfL5xGRrasGEqWY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Aug 04, 2007 at 04:37:03AM +0200, Magnus Granberg wrote:
> Starting program: 
> /sbin/grub-setup --directory=/boot/grub --device-map=/boot/grub/device.map 
> /dev/md0
> 
> Program received signal SIGSEGV, Segmentation fault.
> grub_device_open (name=0x0) at kern/device.c:38
> 38            if (*name == '\0')
> (gdb) bt
> #0  grub_device_open (name=0x0) at kern/device.c:38
> #1  0x08049385 in setup (prefix=0x80670b0 "(md0)(vg-boot)/grub", 
> dir=0x8067008 "/boot/grub",
>    boot_file=<value optimized out>, core_file=0x805cb2a "core.img", 
> root=0x8067050 "vg-boot", dest=0x0, must_embed=1)
>    at util/i386/pc/grub-setup.c:223
> #2  0x0804a0bc in main (argc=Cannot access memory at address 0xb
> ) at util/i386/pc/grub-setup.c:733
> (gdb)

Could you try the attached patch?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.

--OXfL5xGRrasGEqWY
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="test.diff"

diff -ur grub2/util/i386/pc/grub-setup.c grub2.test/util/i386/pc/grub-setup.c
--- grub2/util/i386/pc/grub-setup.c	2007-08-02 22:42:19.000000000 +0200
+++ grub2.test/util/i386/pc/grub-setup.c	2007-08-04 11:55:14.000000000 +0200
@@ -685,6 +685,8 @@
     {
       char *tmp = get_device_name (root_dev);
 
+      grub_util_info ("1 root_dev = %s", root_dev);
+
       if (! tmp)
 	grub_util_error ("Invalid root device `%s'", root_dev);
       
@@ -703,6 +705,8 @@
 	}
     }
 
+  grub_util_info ("2 root_dev = %s", root_dev);
+
 #ifdef __linux__
   if (grub_util_lvm_isvolume (root_dev))
     {

--OXfL5xGRrasGEqWY--


