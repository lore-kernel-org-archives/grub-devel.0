Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMUBn-0002KY-8L
	for mharc-grub-devel@gnu.org; Mon, 12 Jan 2009 16:19:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMUBk-0002IY-Et
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:19:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMUBi-0002Ho-SK
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:19:11 -0500
Received: from [199.232.76.173] (port=53360 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMUBi-0002Hc-Hl
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:19:10 -0500
Received: from nanardon.zarb.org ([82.238.220.82]:51340)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <misc@mandriva.org>) id 1LMUBh-0000YC-QP
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:19:10 -0500
Received: by nanardon.zarb.org (Postfix, from userid 65534)
	id EFBCB2164EA; Mon, 12 Jan 2009 22:19:04 +0100 (CET)
Received: from jolrael.ephaone.org (sisay.home.nanardon.zarb.org
	[192.168.76.118])
	by nanardon.zarb.org (Postfix) with ESMTP id C8F61216468
	for <grub-devel@gnu.org>; Mon, 12 Jan 2009 22:19:04 +0100 (CET)
Message-Id: <1DBD6EAA-F8CB-40DA-A887-3DCACDB1F731@mandriva.org>
From: Michael Scherer <misc@mandriva.org>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=Apple-Mail-20-84867960
Mime-Version: 1.0 (Apple Message framework v930.3)
Date: Mon, 12 Jan 2009 22:18:58 +0100
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] fix case insensitiveness support for hfs+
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
X-List-Received-Date: Mon, 12 Jan 2009 21:19:13 -0000


--Apple-Mail-20-84867960
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: 7bit

Hi,

while testing grub2-svn on a macbook, I have just seen that grub2 do  
not treat
HFS+ as case insensitive ( and so it could not load the config file  
with my laptop,
because of a case problem ).

According to http://developer.apple.com/technotes/tn/tn1150.html :
"HFS Plus stores strings fully decomposed and in canonical order. HFS  
Plus compares strings
in a case-insensitive fashion. Strings may contain Unicode characters  
that must be ignored
by this comparison. For more details on these subtleties, see Unicode  
Subtleties."

I also have a second patch for the same problem on hfsx , send in a  
second mail.

-- 
Michael Scherer


--Apple-Mail-20-84867960
Content-Disposition: attachment;
	filename=grub.hfsplus.case_insensitive.diff
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="grub.hfsplus.case_insensitive.diff"
Content-Transfer-Encoding: 7bit

diff --git a/ChangeLog b/ChangeLog
index b77f438..ce33aa9 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,7 @@
+2009-01-12  Michael Scherer <misc@mandriva.org>
+
+	* fs/hfs.c: Treat hfs+ as case insensitive.
+
 2009-01-12  Christian Franke  <franke@computer.org>
 
 	* disk/ata.c (grub_ata_pciinit): Fix bit numbers of compatibility
diff --git a/fs/hfsplus.c b/fs/hfsplus.c
index e6493ce..6525eae 100644
--- a/fs/hfsplus.c
+++ b/fs/hfsplus.c
@@ -767,6 +767,9 @@ grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
       for (i = 0; i < grub_be_to_cpu16 (catkey->namelen); i++)
 	catkey->name[i] = grub_be_to_cpu16 (catkey->name[i]);
 
+      /* hfs+ is case insensitive */
+      type |= GRUB_FSHELP_CASE_INSENSITIVE;
+
       /* Only accept valid nodes.  */
       if (grub_strlen (filename) == grub_be_to_cpu16 (catkey->namelen))
 	{

--Apple-Mail-20-84867960
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit










--Apple-Mail-20-84867960--


