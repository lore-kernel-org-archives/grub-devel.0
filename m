Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZ4SB-0002yH-4s
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 10:32:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZ4S9-0002wn-Cf
	for grub-devel@gnu.org; Sun, 24 Jan 2010 10:32:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZ4S4-0002sM-6L
	for grub-devel@gnu.org; Sun, 24 Jan 2010 10:32:40 -0500
Received: from [199.232.76.173] (port=51310 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZ4S3-0002s8-Ry
	for grub-devel@gnu.org; Sun, 24 Jan 2010 10:32:35 -0500
Received: from sif.is.scarlet.be ([193.74.71.28]:55220)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <rubisher@scarlet.be>) id 1NZ4S3-0006sK-4f
	for grub-devel@gnu.org; Sun, 24 Jan 2010 10:32:35 -0500
Received: from [213.49.125.38] (ip-213-49-125-38.dsl.scarlet.be
	[213.49.125.38]) (authenticated bits=0)
	by sif.is.scarlet.be (8.14.2/8.14.2) with ESMTP id o0OFWM9X023136;
	Sun, 24 Jan 2010 16:32:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=scarlet.be; s=scarlet;
	t=1264347143; bh=BvBhDSB5mt+q+zmQ6VrMJI/YRXlAkNXbu4FbbH4/N0A=;
	h=Message-ID:Date:From:MIME-Version:To:Subject:Content-Type:
	Content-Transfer-Encoding;
	b=mboF2rAJJUp4Nojlyj8KpdjFtU4rjjJewQY7J4dqxf+EADAxvNF4Kr8/AHj7WiFaj
	mRRJgjUy1429YgTLjlx980GGIXt0ChUyxfwxcjLUYj2k7g/fBjzRcwk4DgzRniC7x9
	EX/DrZN09fqeCSIuHo6YuVj089gl5JheQAnVg4rU=
Message-ID: <4B5C6804.7080205@scarlet.be>
Date: Sun, 24 Jan 2010 15:32:20 +0000
From: rubisher <rubisher@scarlet.be>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-DCC-scarlet.be-Metrics: sif 20001; Body=2 Fuz1=2 Fuz2=2
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: May I suggest some grub.cfg backup to grub-mkconfig?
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
X-List-Received-Date: Sun, 24 Jan 2010 15:32:41 -0000

Hello all,

I like to keep some backup of my grub.cfg between each change.

I could obvioulsy do it manualy but may be something like:
# diff -Nau grub-mkconfig.orig grub-mkconfig
--- grub-mkconfig.orig	2010-01-24 14:43:52.000000000 +0000
+++ grub-mkconfig	2010-01-24 14:48:16.000000000 +0000
@@ -263,6 +263,23 @@

  if test "x${grub_cfg}" != "x" ; then
    # none of the children aborted with error, install the new grub.cfg
+  # backup first old ones
+  for i in 5 4 3 2 1
+  do
+    prev=$(( $i -1 ))
+    if [ $prev != 0 ]
+    then
+      if [ -f "${grub_cfg}.${prev}" ]
+      then
+        cp -p "${grub_cfg}.${prev}" "${grub_cfg}.${i}"
+      fi
+    else
+      if [ -f "${grub_cfg}" ]
+      then
+        cp -p "${grub_cfg}" "${grub_cfg}.${i}"
+      fi
+    fi
+  done
    mv -f ${grub_cfg}.new ${grub_cfg}
  fi

=== <> ===

would do it automaticaly?

Tia,
	J.


