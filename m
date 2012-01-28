Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rr1RD-000098-UF
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2012 01:06:59 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Rr1R8-00007r-Pr
	for grub-devel@gnu.org; Sat, 28 Jan 2012 01:06:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Rr1R4-0003h4-Tw
	for grub-devel@gnu.org; Sat, 28 Jan 2012 01:06:54 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:44703)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Rr1R4-0003gg-No
	for grub-devel@gnu.org; Sat, 28 Jan 2012 01:06:50 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	q0S66jdc010256
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 28 Jan 2012 06:06:46 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q0S66iSx028199
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 28 Jan 2012 06:06:45 GMT
Received: from abhmt117.oracle.com (abhmt117.oracle.com [141.146.116.69])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q0S66itQ020760
	for <grub-devel@gnu.org>; Sat, 28 Jan 2012 00:06:44 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 27 Jan 2012 22:06:44 -0800
Date: Fri, 27 Jan 2012 22:04:48 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Subject: extract_legacy_entries_source hoses system when menu.lst can't be
	opened
Message-ID: <alpine.GSO.2.00.1201272129590.5183@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090201.4F239076.00A7,ss=1,re=0.000,fgs=0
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
X-List-Received-Date: Sat, 28 Jan 2012 06:06:58 -0000

Hi there,

   In grub_cmd_legacy_source, if the menu.lst file cannot opened in 
legacy_file(), grub_env_extractor_close() attempts to access memory at 
address 4, which could end up corrupting the entire menu.

  The easy fix is to check if the first call to grub_env_get_menu() returns 
NULL and bail out (after the grub_env_context_close() and 
grub_extractor_level--, of course), since there's no point trying to append 
menu entries to the prev menu (since there are none).

  --S


--- a/grub-core/normal/context.c	Fri Jan 27 18:33:26 2012 -0800
+++ b/grub-core/normal/context.c	Fri Jan 27 22:04:05 2012 -0800
@@ -159,7 +159,7 @@
      }
    err = grub_env_context_close ();

-  if (source)
+  if (source && menu)
      {
        grub_menu_t menu2;
        menu2 = grub_env_get_menu ();




