Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFAto-000403-6T
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 12:46:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFAtl-0003vI-0Y
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:46:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFAti-0003pr-3e
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:46:06 -0400
Received: from [199.232.76.173] (port=40695 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFAth-0003pQ-E5
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:46:05 -0400
Received: from mx20.gnu.org ([199.232.41.8]:22319)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1KFAkP-0001jV-Uu
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:36:30 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1KF6w4-0004P4-Ou
	for grub-devel@gnu.org; Sat, 05 Jul 2008 08:32:17 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1KF6w1-0003FC-H0
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:32:13 +0000
Received: from 78.146.80.228 ([78.146.80.228])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 05 Jul 2008 12:32:13 +0000
Received: from sam by 78.146.80.228 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 05 Jul 2008 12:32:13 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Sam Morris <sam@robots.org.uk>
Date: Sat, 5 Jul 2008 12:32:05 +0000 (UTC)
Message-ID: <pan.2008.07.05.12.32.03@robots.org.uk>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 78.146.80.228
User-Agent: Pan/0.132 (Waxed in Black)
Sender: news <news@ger.gmane.org>
X-detected-kernel: by mx20.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Found two disks with the same number 0?!?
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
X-List-Received-Date: Sat, 05 Jul 2008 16:46:10 -0000
Message-ID: <20080705123205.vTHWJMVLy_DYhQtpEiu3ZGorWVPLBccR-IYV24Wsla0@z>

On my raid1-using system, I get the following error at boot:

  error: Found two disks with the number 0?!?

Robert Millan suggested I apply a patch to print out the two disks with 
this problem; they are (hd1,2) and (hd3,2).

If I comment out this check then I can boot normally. Robert things GRUB 
is being too conservative here; perhaps this check should be removed?

Index: disk/raid.c
===================================================================
--- disk/raid.c	(revision 1691)
+++ disk/raid.c	(working copy)
@@ -440,18 +440,6 @@
 
 	  return 0;
 	}
-  
-      if (array->device[sb.this_disk.number] != NULL)
-	{
-	  /* We found multiple devices with the same number. Again,
-	     this shouldn't happen.*/
-
-	  grub_error (GRUB_ERR_BAD_NUMBER,
-		      "Found two disks with the number %d?!?",
-		      sb.this_disk.number);
-
-	  return 0;
-	}
     }
 
   /* Add an array to the list if we didn't find any.  */


-- 
Sam Morris
http://robots.org.uk/
 
PGP key id 1024D/5EA01078
3412 EA18 1277 354B 991B  C869 B219 7FDB 5EA0 1078



