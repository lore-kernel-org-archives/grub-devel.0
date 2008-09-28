Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kk2b4-0007c0-Df
	for mharc-grub-devel@gnu.org; Sun, 28 Sep 2008 16:10:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kk2b2-0007bh-AC
	for grub-devel@gnu.org; Sun, 28 Sep 2008 16:10:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kk2b0-0007bJ-QC
	for grub-devel@gnu.org; Sun, 28 Sep 2008 16:10:23 -0400
Received: from [199.232.76.173] (port=44229 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kk2b0-0007bG-LG
	for grub-devel@gnu.org; Sun, 28 Sep 2008 16:10:22 -0400
Received: from aybabtu.com ([69.60.117.155]:57782)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Kk2az-0006ie-6R
	for grub-devel@gnu.org; Sun, 28 Sep 2008 16:10:21 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Kk2O4-0003VQ-E7
	for grub-devel@gnu.org; Sun, 28 Sep 2008 21:57:01 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Kk2Yw-0005Rb-CU
	for grub-devel@gnu.org; Sun, 28 Sep 2008 22:08:14 +0200
Date: Sun, 28 Sep 2008 22:08:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080928200814.GA20816@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: strange iso9660 bug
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
X-List-Received-Date: Sun, 28 Sep 2008 20:10:24 -0000


Hi,

I was having a look at this iso9660 image:

  http://syllable.info/Syllable-0.6.4-LiveCD-1.1.iso.bz2

and GRUB seems to behave strangely with it.  When its contents are listed by
Linux, GRUB Legacy or isoinfo, you get a long list (the "real" data), but
when they're listed by GRUB 2, you get a short list with only 3 files:

  - autorun.inf
  - some *.ico file
  - readme.txt

which are obviously aimed at MS-Windows users.

I wonder if someone more knowledgeable than me about iso9660 has a clue on
what's going on.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


