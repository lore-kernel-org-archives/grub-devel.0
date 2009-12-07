Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHfCl-0004SZ-Ng
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 10:08:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHfCi-0004Oo-MO
	for grub-devel@gnu.org; Mon, 07 Dec 2009 10:08:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHfCd-0004JX-Kj
	for grub-devel@gnu.org; Mon, 07 Dec 2009 10:08:48 -0500
Received: from [199.232.76.173] (port=60267 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHfCd-0004JF-Gp
	for grub-devel@gnu.org; Mon, 07 Dec 2009 10:08:43 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46072 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NHfCb-0007dm-RB
	for grub-devel@gnu.org; Mon, 07 Dec 2009 10:08:42 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NHfCW-0002NH-73
	for grub-devel@gnu.org; Mon, 07 Dec 2009 16:08:37 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NHfCR-00027f-P0
	for grub-devel@gnu.org; Mon, 07 Dec 2009 16:08:31 +0100
Date: Mon, 7 Dec 2009 16:08:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091207150831.GA8047@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: my plan for Multiboot 2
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
X-List-Received-Date: Mon, 07 Dec 2009 15:08:49 -0000


Hi,

We have an obvious problem with the Multiboot 2 loader:  It's in
severe bitrot.  Nobody complains because nobody uses it, which is
understandable given that nobody programs for MB2, because it's not
ready (both in spec and in implementation), and we don't improve it
because nobody complains, etc.  You get the point :-)

I think the approach that was taken has proven wrong.  It might have
worked with more manpower, but our time resources are scarce and we have
other priorities.  In my opinion, as things stand now it is best if
Multiboot 2 is developed by piggybacking on Multiboot 1 rather than as an
isolated effort.  This idea is twofold: both in spec and in implementation.

Here's my plan for Multiboot:

  - Release Multiboot 1 as a standalone package, with no modifications.  I will
    do this soon when I find some free time (and I think Vladimir had some
    cleanup done to the package that isn't yet merged).

  - Release a new revision of Multiboot 1, with only modifications that don't
    alter the spec.  I.e. GRUB Legacy continues to be compliant, and we don't
    change the signature.  These modifications would basically cope with the
    fact that Multiboot 1 is also usable on non-BIOS platforms, take advantage
    of modern 64-bit types to define equivalent structures, resolve some
    ambiguities, etc.

  - Release a new version of Multiboot 1, with only the modifications necessary
    for it to support non-i386 CPUs.  In principle, it should be possible to do
    this without affecting the i386 definitions.  Hence GRUB Legacy continues
    to be compliant.

  - Make loader/i386/multiboot.c CPU-independant, to the extent that this is
    possible.  The idea is that the most amount of code that can be reasonably
    shared, should be.

  - Release a new version of Multiboot, based on Multiboot 1, this time
    contemplating changes that break compatibility.  Proposed changes must
    be accompanied with a patch for our loader before they're committed to
    the spec.  The Multiboot 2 draft in the wiki is a good source of ideas
    for improvements, although not necessarily the only one.

  - Repeat last step untill we're satisfied with the result and can dub it
    as "Multiboot 2".

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


