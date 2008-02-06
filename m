Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMnzb-0004e0-R7
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2008 12:23:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMnzZ-0004cp-HJ
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:23:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMnzX-0004bQ-Ot
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:23:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMnzX-0004bJ-Ks
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:23:23 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JMnzW-0002Ut-Op
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:23:23 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JMnzT-0002Wa-J0
	for grub-devel@gnu.org; Wed, 06 Feb 2008 18:23:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JMnIi-0000nV-R7
	for grub-devel@gnu.org; Wed, 06 Feb 2008 17:39:08 +0100
Date: Wed, 6 Feb 2008 17:39:08 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080206163908.GA3027@thorin>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="gBBFr7Ir9EOA20Yy"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [PATCH] use debug=all in util/ to increase verbosity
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
X-List-Received-Date: Wed, 06 Feb 2008 17:23:25 -0000


--gBBFr7Ir9EOA20Yy
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit


What do you think of this?  It worked very well for me when I just wanted
to debug a problem with disk/raid.c.

Should we add the same to other util/ commands like grub-setup ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)

--gBBFr7Ir9EOA20Yy
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="verbose.diff"

diff -x configure -x config.h.in -x CVS -x '*~' -x '*.mk' -urp ../grub2/util/grub-probe.c ./util/grub-probe.c
--- ../grub2/util/grub-probe.c	2008-01-25 17:33:57.000000000 -0500
+++ ./util/grub-probe.c	2008-02-06 11:09:29.000000000 -0500
@@ -293,6 +286,9 @@ main (int argc, char *argv[])
 	  }
     }
 
+  if (verbosity > 1)
+    grub_env_set ("debug", "all");
+
   /* Obtain PATH.  */
   if (optind >= argc)
     {

--gBBFr7Ir9EOA20Yy--


