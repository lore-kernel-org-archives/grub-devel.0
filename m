Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RbQgi-0004ZU-QU
	for mharc-grub-devel@gnu.org; Fri, 16 Dec 2011 00:50:32 -0500
Received: from eggs.gnu.org ([140.186.70.92]:42745)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RbQgg-0004ZO-OS
	for grub-devel@gnu.org; Fri, 16 Dec 2011 00:50:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RbQgf-0004O8-Lc
	for grub-devel@gnu.org; Fri, 16 Dec 2011 00:50:30 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:21327)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RbQgf-0004Nt-Fa
	for grub-devel@gnu.org; Fri, 16 Dec 2011 00:50:29 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pBG5oP1N001873
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 16 Dec 2011 05:50:26 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pBG5oOae019499
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 16 Dec 2011 05:50:25 GMT
Received: from abhmt110.oracle.com (abhmt110.oracle.com [141.146.116.62])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pBG5oOBc026895
	for <grub-devel@gnu.org>; Thu, 15 Dec 2011 23:50:24 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Dec 2011 21:50:24 -0800
Date: Thu, 15 Dec 2011 21:49:55 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Subject: lzma_decode.S moved causes make dist to fail
Message-ID: <alpine.GSO.2.00.1112152144120.717@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090209.4EEADC22.0137,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Fri, 16 Dec 2011 05:50:31 -0000

Hi there,

   In commit 3590, kern/i386/pc/lzma_decode.S was moved to 
boot/i386/pc/lzma_decode.S, but grub-core/Makefile.core.def was not updated. 
This causes make dist to choke.

=== modified file 'grub-core/Makefile.core.def'
--- grub-core/Makefile.core.def 2011-12-15 07:49:43 +0000
+++ grub-core/Makefile.core.def 2011-12-16 05:45:05 +0000
@@ -233,7 +233,7 @@

    extra_dist = kern/i386/int.S;
    extra_dist = kern/i386/realmode.S;
-  extra_dist = kern/i386/pc/lzma_decode.S;
+  extra_dist = boot/i386/pc/lzma_decode.S;
    extra_dist = kern/mips/cache_flush.S;
  };



   Fixes it.

  --S

