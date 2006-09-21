Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQFaz-0003du-RB
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2006 23:51:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQFax-0003cP-PK
	for grub-devel@gnu.org; Wed, 20 Sep 2006 23:51:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQFau-0003ak-3H
	for grub-devel@gnu.org; Wed, 20 Sep 2006 23:51:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQFat-0003ah-Sf
	for grub-devel@gnu.org; Wed, 20 Sep 2006 23:51:23 -0400
Received: from [199.81.193.118] (helo=mx11.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GQFeK-0003bL-Db
	for grub-devel@gnu.org; Wed, 20 Sep 2006 23:54:56 -0400
Received: from inet05.prod.fedex.com (inet05.prod.fedex.com [199.81.10.63])
	by mx11.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k8L3pJJ5081248
	for <grub-devel@gnu.org>; Wed, 20 Sep 2006 22:51:20 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet05.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k8L3pEFF012398
	for <grub-devel@gnu.org>; Wed, 20 Sep 2006 22:51:17 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006092111511284:7812 ;
	Thu, 21 Sep 2006 11:51:12 +0800 
Received: from [155.161.112.218] ([155.161.112.218])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k8L3krp2018942
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 21 Sep 2006 11:46:54 +0800
Date: Thu, 21 Sep 2006 11:50:53 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200609210402.36773.okuji@enbug.org>
Message-ID: <Pine.LNX.4.64.0609211145130.9881@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0609201155110.19747@indiana.corp.fedex.com>
	<200609210402.36773.okuji@enbug.org>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 09/21/2006 11:51:12 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 09/21/2006 11:51:17 AM,
	Serialize complete at 09/21/2006 11:51:17 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: Re: how to increase commandline size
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
X-List-Received-Date: Thu, 21 Sep 2006 03:51:28 -0000


On Thu, 21 Sep 2006, Yoshinori K. Okuji wrote:

> The kernel command line is a null-terminated string currently up to
> 255 characters long, plus the final null.  A string that is too long
> will be automatically truncated by the kernel, a boot loader may allow
> a longer command line to be passed to permit future kernels to extend
> this limit.


I've been using the patch below to extend the command line to 2k, but 
grub2 can't handle it. "loadlin" works.

 	http://www.x86-64.org/lists/discuss/msg06192.html


Enlarge i386/x86-64 kernel command line to 2k

This is useful when the kernel command line is used to pass other
information to initrds or installers.

On i386 it was duplicated for unknown reasons.

Signed-off-by: Andi Kleen <ak@xxxxxxx>

Index: linux/include/asm-i386/setup.h
===================================================================
--- linux.orig/include/asm-i386/setup.h 2005-01-04 12:13:21.%N +0100
+++ linux/include/asm-i386/setup.h      2005-01-10 17:37:54.%N +0100
@@ -17,5 +17,5 @@
  #define PARAM_SIZE 4096
-#define COMMAND_LINE_SIZE 256
+#define COMMAND_LINE_SIZE 2048

  #define OLD_CL_MAGIC_ADDR      0x90020
  #define OLD_CL_MAGIC           0xA33F
Index: linux/include/asm-i386/param.h
===================================================================
--- linux.orig/include/asm-i386/param.h 2004-08-15 19:45:46.%N +0200
+++ linux/include/asm-i386/param.h      2005-01-10 17:38:16.%N +0100
@@ -18,6 +18,6 @@
  #endif

  #define MAXHOSTNAMELEN 64      /* max length of hostname */
-#define COMMAND_LINE_SIZE 256
+#define COMMAND_LINE_SIZE 2048

  #endif



