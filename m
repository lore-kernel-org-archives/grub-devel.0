Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CGiv6-0004oy-2B
	for mharc-grub-devel@gnu.org; Sun, 10 Oct 2004 14:59:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CGiv3-0004oM-LD
	for grub-devel@gnu.org; Sun, 10 Oct 2004 14:59:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CGiv2-0004nz-6L
	for grub-devel@gnu.org; Sun, 10 Oct 2004 14:59:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CGiv2-0004np-3J
	for grub-devel@gnu.org; Sun, 10 Oct 2004 14:59:44 -0400
Received: from [207.217.120.49] (helo=scaup.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CGinr-0001uq-KW
	for grub-devel@gnu.org; Sun, 10 Oct 2004 14:52:20 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[192.168.0.2])
	by scaup.mail.pas.earthlink.net with esmtp (Exim 3.33 #1)
	id 1CGinp-0002do-00
	for grub-devel@gnu.org; Sun, 10 Oct 2004 11:52:17 -0700
Date: Sun, 10 Oct 2004 13:54:35 -0500 (CDT)
From: Hollis Blanchard <hollis@penguinppc.org>
X-X-Sender: hollis@localhost.localdomain
To: grub-devel@gnu.org
Message-ID: <Pine.LNX.4.44.0410101348580.15447-100000@localhost.localdomain>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Subject: [ppc patch] grub_ieee1275_claim error checking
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
X-List-Received-Date: Sun, 10 Oct 2004 18:59:46 -0000

Calling "claim" could fail in two different ways:
1) the "claim" word did not exist
2) the address range overlapped with an existing claim

Right now grub_ieee1275_claim just checks for condition 1, leaving it up
to callers to check condition 2. (The only current caller,
grub_load_linux, does not in fact check condition 2.) This is a bit
awkward, so I think both checks should be done here. Ok?

2004-10-10  Hollis Blanchard  hollis@penguinppc.org

	* boot/powerpc/ieee1275/ieee1275.c (grub_ieee1275_claim):
	return -1 if args.base was -1.

Index: boot/powerpc/ieee1275/ieee1275.c
===================================================================
RCS file: /cvsroot/grub/grub2/boot/powerpc/ieee1275/ieee1275.c,v
retrieving revision 1.5
diff -u -r1.5 ieee1275.c
--- boot/powerpc/ieee1275/ieee1275.c	3 Oct 2004 09:19:10 -0000	1.5
+++ boot/powerpc/ieee1275/ieee1275.c	10 Oct 2004 18:46:44 -0000
@@ -420,6 +420,9 @@
   if (result)
     *result = args.base;
 
+  if (args.base == (grub_addr_t)-1)
+    return -1;
+
   return 0;
 }
 



