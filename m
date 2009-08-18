Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdT3b-00058x-Sg
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 14:05:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdT3a-00058r-90
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:05:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdT3V-00058Z-Q3
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:05:13 -0400
Received: from [199.232.76.173] (port=59905 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdT3V-00058W-JO
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:05:09 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:36961 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1MdT3P-0000HA-ML; Tue, 18 Aug 2009 14:05:03 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MdT3J-000185-MW; Tue, 18 Aug 2009 20:04:57 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MdSwR-0002L6-P9; Tue, 18 Aug 2009 19:57:51 +0200
Date: Tue, 18 Aug 2009 19:57:51 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20090818175751.GA8971@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Pavel Roskin <proski@gnu.org>
Subject: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Tue, 18 Aug 2009 18:05:14 -0000


Hi,

As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg06210.html
I intend to prefix all partmap modules with "part_" and rename "pc" to
"part_msdos".

If anyone has an objection, please say it now.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


