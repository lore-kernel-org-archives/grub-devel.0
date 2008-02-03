Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLgG8-0006tJ-JB
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 09:55:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLgG5-0006sb-Ue
	for grub-devel@gnu.org; Sun, 03 Feb 2008 09:55:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLgG5-0006sN-7O
	for grub-devel@gnu.org; Sun, 03 Feb 2008 09:55:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLgG5-0006sG-2L
	for grub-devel@gnu.org; Sun, 03 Feb 2008 09:55:49 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLgG4-0003Y5-OK
	for grub-devel@gnu.org; Sun, 03 Feb 2008 09:55:48 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLgFv-00025f-Aa
	for grub-devel@gnu.org; Sun, 03 Feb 2008 15:55:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLgE2-0006ND-Po
	for grub-devel@gnu.org; Sun, 03 Feb 2008 15:53:42 +0100
Date: Sun, 3 Feb 2008 15:53:42 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080203145342.GA24436@thorin>
References: <20080202204400.GA346@thorin> <87r6fvcbw2.fsf@xs4all.nl>
	<20080202210714.GA7593@thorin>
	<ca0f59980802021905ndce3e3j5ef8ac84a13a1a18@mail.gmail.com>
	<20080203105506.GA19947@thorin>
	<ca0f59980802030505m636c4425x9c2e130788cf7d9@mail.gmail.com>
	<20080203132955.GA5989@thorin>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="ikeVEW9yuYc//A+q"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080203132955.GA5989@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.cfg parser still doesn't abort on error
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
X-List-Received-Date: Sun, 03 Feb 2008 14:55:50 -0000


--ikeVEW9yuYc//A+q
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Sun, Feb 03, 2008 at 02:29:55PM +0100, Robert Millan wrote:
> On Sun, Feb 03, 2008 at 09:05:38PM +0800, Bean wrote:
> > 
> > if font (xxx)/some-file.pff ; then
> >   # graphic mode setting
> > else
> >   # text mode setting
> > fi
> > 
> > i think this behavior is consistent with sh, an error code returned
> > from command should not cause the script to abort.
> 
> Urg, part of update-grub was written with the idea that this ought to be
> handled in "build" time.  I guess I'll have to overhaul some of it...

Well, it wasn't such a big change after all.  The sanity checks done at grub.cfg
generation time are worth keeping, IMHO, since they off-load GRUB from
performing them (and it is more practical to add logic in bash when possible).

This should address the problem.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)

--ikeVEW9yuYc//A+q
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="font_fallback.diff"


	* util/grub.d/00_header.in: Issue scripting commands for GRUB to
	only setup gfxterm when `font' command has succeeded.

diff -x CVS -x '*~' -x '*.mk' -urp ../grub2/util/grub.d/00_header.in ./util/grub.d/00_header.in
--- ../grub2/util/grub.d/00_header.in	2008-01-12 16:11:56.000000000 +0100
+++ ./util/grub.d/00_header.in	2008-02-03 15:50:58.000000000 +0100
@@ -42,15 +42,14 @@ if [ "x${GRUB_DRIVE}" = "x" ] ; then : ;
   echo "set root=${GRUB_DRIVE}"
 fi
 
-if [ "x${GRUB_FONT_PATH}" = "x" ] ; then : ; else
-  echo "font ${GRUB_FONT_PATH}"
-fi
-
 case ${platform}:${GRUB_TERMINAL} in
   pc:gfxterm) cat << EOF
-set gfxmode=640x480
-insmod gfxterm
-insmod vbe
+if font ${GRUB_FONT_PATH} ; then
+  set gfxmode=640x480
+  insmod gfxterm
+  insmod vbe
+  terminal gfxterm
+fi
 EOF
   ;;
   *:serial)
@@ -59,7 +58,9 @@ EOF
       GRUB_SERIAL_COMMAND=serial
     fi
     echo "${GRUB_SERIAL_COMMAND}"
+    echo "terminal serial"
+  ;;
+  *:*)
+    echo "terminal ${GRUB_TERMINAL}"
   ;;
 esac
-
-echo "terminal ${GRUB_TERMINAL}"

--ikeVEW9yuYc//A+q--


