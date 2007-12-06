Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0FQi-0000uf-LG
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2007 07:02:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0FQh-0000sx-It
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:02:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0FQg-0000q2-0w
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:02:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0FQf-0000pg-S1
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:02:09 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J0FQf-0006EL-2u
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:02:09 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J0FQd-0007to-PG
	for grub-devel@gnu.org; Thu, 06 Dec 2007 13:02:08 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J0FPv-0003hA-Sl
	for grub-devel@gnu.org; Thu, 06 Dec 2007 13:01:23 +0100
Date: Thu, 6 Dec 2007 13:01:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20071206120123.GC13758@thorin>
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
Subject: BTS overhaul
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
X-List-Received-Date: Thu, 06 Dec 2007 12:02:11 -0000


Hi!

I'd like to overhaul the GRUB BTS in Savannah so that it can be used to
track bugs in (or feature requests for) GRUB 2.

What I propose to do is review all bugs, and:

  - If the bug is obviously specific to GRUB Legacy, close it.
  - If the bug was found in GRUB Legacy, but might apply to GRUB 2,
    prompt the submitter to reproduce it there (and close it).

I don't think the BTS in its current state is any useful to us; patches
and bug reports are currently overwhelming the mailing list, which make
it less useful for actual discussion.

Comments?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


