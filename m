Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bSWzA-0007i9-JE
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2016 18:07:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48180)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1bSWz8-0007gG-3D
	for grub-devel@gnu.org; Wed, 27 Jul 2016 18:07:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1bSWz2-0001MC-Sx
	for grub-devel@gnu.org; Wed, 27 Jul 2016 18:07:25 -0400
Received: from smtp2.dds.nl ([83.96.147.103]:44820)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1bSWz2-0001M2-M5
	for grub-devel@gnu.org; Wed, 27 Jul 2016 18:07:20 -0400
Received: from webmail.dds.nl (app1.dds.nl [81.21.136.61])
	by smtp2.dds.nl (Postfix) with ESMTP id EF6A141A4618
	for <grub-devel@gnu.org>; Thu, 28 Jul 2016 00:07:22 +0200 (CEST)
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="=_8b21a8e5071a1a7feb3e127ee25b716f"
Date: Thu, 28 Jul 2016 00:07:17 +0200
From: Dryden Personalis <list@xenhideout.nl>
To: Grub devel <grub-devel@gnu.org>
Subject: my ongoing attempt...
Message-ID: <dbb857bb45083454e8060e1377f5c21f@dds.nl>
X-Sender: list@xenhideout.nl
User-Agent: Roundcube Webmail/1.2.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 83.96.147.103
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Jul 2016 22:07:27 -0000

--=_8b21a8e5071a1a7feb3e127ee25b716f
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=US-ASCII;
 format=flowed

I was checking out the patch attempt I had done in May and rebasing it 
on top of current Git.

There were lines in lvm.c I had thought about changing, just some 
housekeeping so to speak.

Turns out those very same things had already been changed by Andrei back 
in May 2015:

commit 5082ea618439fe59956d071777be0c9c74fbbcf5
Author: Andrei Borzenkov <arvidjaar@---.--->
Date:   Wed May 13 09:47:17 2015 +0300

     remove extra newlines in grub_util_* strings

     grub_util_{info,warn,error} already add trailing newlines, so remove
     them from format strings. Also trailing full stops are already 
added.



But Ubuntu (16.04) still ships with a version older than that, 
apparently.

I would never have fathomed such a thing, my apologies.


I also hope you don't mind me using a developer nick here. My real name 
has the initials of B.S., which is no problem in Dutch, but not so nice 
in English :P.

One of many reasons I guess.

Anyway I came across two minor things that should be no issue here:

=====================

diff --git a/include/grub/emu/hostdisk.h b/include/grub/emu/hostdisk.h
index e006f0b..2eb0f0c 100644
--- a/include/grub/emu/hostdisk.h
+++ b/include/grub/emu/hostdisk.h
@@ -1,4 +1,4 @@
-/* biosdisk.h - emulate biosdisk */
+/* hostdisk.h - emulate biosdisk */
  /*
   *  GRUB  --  GRand Unified Bootloader
   *  Copyright (C) 2002,2007  Free Software Foundation, Inc.
diff --git a/util/setup.c b/util/setup.c
index 8aa5a39..902e4a9 100644
--- a/util/setup.c
+++ b/util/setup.c
@@ -1,4 +1,4 @@
-/* grub-setup.c - make GRUB usable */
+/* setup.c - make GRUB usable */
  /*
   *  GRUB  --  GRand Unified Bootloader
   *  Copyright (C) 
1999,2000,2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,2011  Free 
Software Foundation, Inc.

=====================

But I don't know what "emulate biosdisk" should be ;-).

Regards.

--=_8b21a8e5071a1a7feb3e127ee25b716f
Content-Transfer-Encoding: base64
Content-Type: text/x-diff;
 name=namechanges.patch
Content-Disposition: attachment;
 filename=namechanges.patch;
 size=722

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lbXUvaG9zdGRpc2suaCBiL2luY2x1ZGUvZ3J1Yi9l
bXUvaG9zdGRpc2suaAppbmRleCBlMDA2ZjBiLi4yZWIwZjBjIDEwMDY0NAotLS0gYS9pbmNsdWRl
L2dydWIvZW11L2hvc3RkaXNrLmgKKysrIGIvaW5jbHVkZS9ncnViL2VtdS9ob3N0ZGlzay5oCkBA
IC0xLDQgKzEsNCBAQAotLyogYmlvc2Rpc2suaCAtIGVtdWxhdGUgYmlvc2Rpc2sgKi8KKy8qIGhv
c3RkaXNrLmggLSBlbXVsYXRlIGJpb3NkaXNrICovCiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKICAqICBDb3B5cmlnaHQgKEMpIDIwMDIsMjAwNyAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCmRpZmYgLS1naXQgYS91dGlsL3NldHVwLmMgYi91dGlsL3Nl
dHVwLmMKaW5kZXggOGFhNWEzOS4uOTAyZTRhOSAxMDA2NDQKLS0tIGEvdXRpbC9zZXR1cC5jCisr
KyBiL3V0aWwvc2V0dXAuYwpAQCAtMSw0ICsxLDQgQEAKLS8qIGdydWItc2V0dXAuYyAtIG1ha2Ug
R1JVQiB1c2FibGUgKi8KKy8qIHNldHVwLmMgLSBtYWtlIEdSVUIgdXNhYmxlICovCiAvKgogICog
IEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKICAqICBDb3B5cmlnaHQgKEMpIDE5
OTksMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIwMDUsMjAwNiwyMDA3LDIwMDgsMjAwOSwyMDEw
LDIwMTEgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo=
--=_8b21a8e5071a1a7feb3e127ee25b716f--

