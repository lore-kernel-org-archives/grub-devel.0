Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrVjT-0000Ii-6O
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 07:46:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrVjR-0000IP-1S
	for grub-devel@gnu.org; Sat, 26 Sep 2009 07:46:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrVjL-0000ID-ML
	for grub-devel@gnu.org; Sat, 26 Sep 2009 07:46:27 -0400
Received: from [199.232.76.173] (port=49771 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrVjL-0000IA-Gn
	for grub-devel@gnu.org; Sat, 26 Sep 2009 07:46:23 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46212 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MrVjK-0000fW-TB
	for grub-devel@gnu.org; Sat, 26 Sep 2009 07:46:23 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MrVjG-0004PC-9o
	for grub-devel@gnu.org; Sat, 26 Sep 2009 13:46:18 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MrVjE-0005Rl-Sy
	for grub-devel@gnu.org; Sat, 26 Sep 2009 13:46:16 +0200
Date: Sat, 26 Sep 2009 13:46:16 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20090926114616.GA20910@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: LUA is moving to grub-extras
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
X-List-Received-Date: Sat, 26 Sep 2009 11:46:29 -0000


Hi,

LUA support will soon be moved to grub-extras.  In general, grub-extras
is the place for extra functionality that relies on external libraries.

The official version of GRUB is meant to have a strong legal foundation,
so that the FSF can garantee that none of its users will be threatened by
copyright predators.  In the future, please take this into account when
proposing major code imports.

If any person with GRUB commit access is interested in obtaining access to
grub-extras for maintaining LUA (or LUA-based scripts) there, I'll be glad
to add him.  Please contact me directly.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


