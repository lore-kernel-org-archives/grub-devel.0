Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TJ5Dh-00018r-AM
	for mharc-grub-devel@gnu.org; Tue, 02 Oct 2012 12:21:17 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60164)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TJ5De-00010A-El
	for grub-devel@gnu.org; Tue, 02 Oct 2012 12:21:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TJ5Dd-0008E6-A8
	for grub-devel@gnu.org; Tue, 02 Oct 2012 12:21:14 -0400
Received: from e36.co.us.ibm.com ([32.97.110.154]:35879)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TJ5Dd-0008Du-3A
	for grub-devel@gnu.org; Tue, 02 Oct 2012 12:21:13 -0400
Received: from /spool/local
	by e36.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Tue, 2 Oct 2012 10:21:00 -0600
Received: from d03dlp01.boulder.ibm.com (9.17.202.177)
	by e36.co.us.ibm.com (192.168.1.136) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 2 Oct 2012 10:19:10 -0600
Received: from d03relay03.boulder.ibm.com (d03relay03.boulder.ibm.com
	[9.17.195.228])
	by d03dlp01.boulder.ibm.com (Postfix) with ESMTP id B9F97C40001
	for <grub-devel@gnu.org>; Tue,  2 Oct 2012 10:19:03 -0600 (MDT)
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by d03relay03.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q92GIsCq121294
	for <grub-devel@gnu.org>; Tue, 2 Oct 2012 10:18:57 -0600
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP
	id q92GITJF007404
	for <grub-devel@gnu.org>; Tue, 2 Oct 2012 10:18:29 -0600
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d03av02.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q92GIT9I007375
	for <grub-devel@gnu.org>; Tue, 2 Oct 2012 10:18:29 -0600
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 82AF41602AE2; Tue,  2 Oct 2012 12:18:29 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.57]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Tue, 02 Oct 2012 12:18:29 -0400
Date: Tue, 02 Oct 2012 12:18:29 -0400
Message-ID: <20121002121829.Horde.DZBRD5ir309QaxPVHCSHBFA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] grub-install: Follow the symbolic link parameter added to
	the file command (powerpc-ieee1275)
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_aAO2JZir309QaxPVG-8nBFA"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12100216-7606-0000-0000-000004213E63
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.110.154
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
X-List-Received-Date: Tue, 02 Oct 2012 16:21:16 -0000

This message is in MIME format.

--=_aAO2JZir309QaxPVG-8nBFA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

For powerpc-ieee1275, if the given install device is a symlink, file  
cmd will follow the link to know the device type.

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group

--=_aAO2JZir309QaxPVG-8nBFA
Content-Type: text/x-patch; charset=us-ascii; name=file_follow_link.patch
Content-Disposition: attachment; filename=file_follow_link.patch; size=1168

=== modified file 'ChangeLog'
--- ChangeLog	2012-09-26 12:51:13 +0000
+++ ChangeLog	2012-10-02 14:36:55 +0000
@@ -1,3 +1,8 @@
+2012-10-02  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
+	* util/grub-install.in: Follow the symbolic link parameter added
+	to the file command.
+
 2012-09-26  Colin Watson  <cjwatson@ubuntu.com>
 
 	* Makefile.util.def (grub-mknetdir): Move to $prefix/bin.

=== modified file 'util/grub-install.in'
--- util/grub-install.in	2012-09-24 17:50:35 +0000
+++ util/grub-install.in	2012-10-02 14:33:18 +0000
@@ -750,7 +750,7 @@
 	       exit 1
         fi
 
-        if [ "$(file -s "${install_device}" -b | awk '{ print $1 }')" = ELF ] || [ x$("${grub_probe}" -m "${device_map}" -d "${install_device}" -t zero_check) = xtrue ]; then
+        if [ "$(file -s -b -L "${install_device}" | awk '{ print $1 }')" = ELF ] || [ x$("${grub_probe}" -m "${device_map}" -d "${install_device}" -t zero_check) = xtrue ]; then
 	        dd if="${grubdir}/${grub_modinfo_target_cpu}-$grub_modinfo_platform/core.${imgext}" of="${install_device}" status=noxfer || {
 	        gettext "Failed to copy Grub to the PReP partition." 1>&2
 	            echo 1>&2


--=_aAO2JZir309QaxPVG-8nBFA--


