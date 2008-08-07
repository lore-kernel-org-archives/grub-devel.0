Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR4nQ-0007z7-3m
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 08:40:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR4nN-0007yk-N9
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:40:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR4nK-0007y2-BX
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:40:45 -0400
Received: from [199.232.76.173] (port=56603 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR4nK-0007xp-1X
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:40:42 -0400
Received: from aybabtu.com ([69.60.117.155]:49991)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KR4nJ-0005P7-OV
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:40:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KR4fp-0003pA-59
	for grub-devel@gnu.org; Thu, 07 Aug 2008 14:32:57 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KR4mE-00031l-VI
	for grub-devel@gnu.org; Thu, 07 Aug 2008 14:39:35 +0200
Date: Thu, 7 Aug 2008 14:39:34 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080807123934.GA11577@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: equivalent of cvsignore?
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
X-List-Received-Date: Thu, 07 Aug 2008 12:40:45 -0000


Every time I run "svn st" on an unclean dir, I see something like:

?      10_windows
?      unicode.pff
?      40_custom
?      ascii.pff
?      grub-pe2elf

and the list keeps growing.  Apparently, the CVS migration converted existing
.cvsignore to something equivalent in SVN, and this doesn't affect new files.

Any idea what to do about them?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


