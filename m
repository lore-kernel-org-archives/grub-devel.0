Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9olt-0000EW-D6
	for mharc-grub-devel@gnu.org; Sun, 15 Nov 2009 18:44:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9ols-0000EI-CD
	for grub-devel@gnu.org; Sun, 15 Nov 2009 18:44:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9oln-0000CY-PD
	for grub-devel@gnu.org; Sun, 15 Nov 2009 18:44:40 -0500
Received: from [199.232.76.173] (port=60460 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9oln-0000CP-L1
	for grub-devel@gnu.org; Sun, 15 Nov 2009 18:44:35 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:58648 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N9oln-0000Ye-9d
	for grub-devel@gnu.org; Sun, 15 Nov 2009 18:44:35 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N9olk-000080-6o; Mon, 16 Nov 2009 00:44:32 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N9olj-0003In-MU; Mon, 16 Nov 2009 00:44:31 +0100
Date: Mon, 16 Nov 2009 00:44:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091115234431.GA12649@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: opensolaris-code@opensolaris.org, port-i386@netbsd.org,
	coreboot@coreboot.org
Subject: Multiboot header license change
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
X-List-Received-Date: Sun, 15 Nov 2009 23:44:40 -0000


Hi,

This is to announce that, following approval from RMS, the header in
GRUB 2 that contains Multiboot declarations (multiboot.h) is now being
distributed under the X11 license in latest Bazaar trunk of GNU GRUB.

With this change, we expect make it easier for OS kernel developers
and implementors of Multiboot in general to adopt this specification.

The Multiboot specification aims to unify bootloading on x86 across
Operating Systems and firmware platforms.  With GNU GRUB being the
reference implementation, supporting Multiboot in your OS kernel
allows it to be run in a huge installed base of GRUB Legacy and GRUB 2
systems.

If you want to learn more about Multiboot, check the Multiboot manual,
currently being distributed as part of GRUB Legacy, or available online
at:

  http://www.gnu.org/software/grub/manual/multiboot/multiboot.html

Best regards

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


