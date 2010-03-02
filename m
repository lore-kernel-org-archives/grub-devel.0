Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmXUA-0000BD-8O
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2010 14:10:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmXU8-0000An-2B
	for grub-devel@gnu.org; Tue, 02 Mar 2010 14:10:24 -0500
Received: from [140.186.70.92] (port=54105 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmXU6-0000AT-Qa
	for grub-devel@gnu.org; Tue, 02 Mar 2010 14:10:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jordan.uggla@gmail.com>) id 1NmXU5-0003Va-Cr
	for grub-devel@gnu.org; Tue, 02 Mar 2010 14:10:22 -0500
Received: from mail-fx0-f222.google.com ([209.85.220.222]:63553)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jordan.uggla@gmail.com>) id 1NmXU5-0003VI-1R
	for grub-devel@gnu.org; Tue, 02 Mar 2010 14:10:21 -0500
Received: by fxm22 with SMTP id 22so667053fxm.26
	for <grub-devel@gnu.org>; Tue, 02 Mar 2010 11:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:content-type
	:date:message-id:mime-version:x-mailer;
	bh=VczxkOrPmL6CJJ4qCqFk5XJUAmH/zrTh4XF4OfxfhNE=;
	b=YptLBjLfM9E9pSRWafEdclTDcmtWBHTey1rfo3ygR28S+J2p9R7rMw1lalNS7w/IiI
	EEJHfM3mggOxXiu2ZA+/ot9+jbFYMZ4/UN/Nwnzd5Mnrxhx2Kd5Kwm4b1AEgIeOQnrJD
	qItfQT9gjiL3cJQWOjeiE0sU+snF5Zi/D7z48=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:content-type:date:message-id:mime-version:x-mailer;
	b=iyVwE9p+Vejx1UMLwC+0KNqvOY5H/k7WU9qCxHHoy92B2KVfr/83/0urE7i4yatoYC
	OD5suGubU8/cSsZPYlNPMikzk0iuCsqOFDbLfFMCAfaHKkJJcSBfH0IKHhraGgnvSFUI
	KX1UWuLj0HMk4Tl7VIK0Pevoaa32RSKF4bPpw=
Received: by 10.223.17.92 with SMTP id r28mr7079141faa.91.1267557019022;
	Tue, 02 Mar 2010 11:10:19 -0800 (PST)
Received: from ?192.168.1.2? (adsl-99-39-4-89.dsl.pltn13.sbcglobal.net
	[99.39.4.89])
	by mx.google.com with ESMTPS id f31sm7687515fkf.48.2010.03.02.11.10.17
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 02 Mar 2010 11:10:18 -0800 (PST)
From: Jordan Uggla <jordan.uggla@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="=-R9+2I+TQqoJGV0ASGM4q"
Date: Tue, 02 Mar 2010 11:10:14 -0800
Message-ID: <1267557014.2403.6.camel@jordan-desktop>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Add missing dependencies to INSTALL
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Mar 2010 19:10:24 -0000


--=-R9+2I+TQqoJGV0ASGM4q
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

Gettext and qemu ( for make-check ) are missing from INSTALL,
attached patch fixes this.

--
Jordan Uggla (Jordan_U on irc.freenode.net)

--=-R9+2I+TQqoJGV0ASGM4q
Content-Disposition: attachment; filename="install-dependancies.patch"
Content-Type: text/x-patch; name="install-dependancies.patch"; charset="UTF-8"
Content-Transfer-Encoding: 7bit

=== modified file 'ChangeLog'
--- ChangeLog	2010-03-01 20:00:02 +0000
+++ ChangeLog	2010-03-02 17:33:56 +0000
@@ -1,3 +1,8 @@
+2010-03-02  Jordan Uggla  <jordan.uggla@gmail.com>
+
+	* INSTALL: Add gettext as a dependency and add qemu to a new section,
+	"Prerequisites for make-check".
+
 2010-03-01  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* fs/ext2.c (grub_ext2_read_block): Fix an integer overflow.

=== modified file 'INSTALL'
--- INSTALL	2009-11-25 17:37:04 +0000
+++ INSTALL	2010-03-02 17:22:06 +0000
@@ -14,6 +14,7 @@
 * GCC 4.1.3 or later
 * GNU Make
 * GNU Bison 2.3 or later
+* GNU gettext 0.17 or later
 * GNU binutils 2.9.1.0.23 or later
 * Other standard GNU/Unix tools
 
@@ -25,6 +26,10 @@
 * Autoconf 2.60 or later
 * Automake 1.10.1 or later
 
+Prerequisites for make-check:
+
+* qemu, specifically the binary 'qemu-system-i386'
+
 Configuring the GRUB
 ====================
 


--=-R9+2I+TQqoJGV0ASGM4q--



