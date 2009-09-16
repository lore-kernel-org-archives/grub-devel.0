Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mo0OX-0002Zz-RK
	for mharc-grub-devel@gnu.org; Wed, 16 Sep 2009 15:42:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mo0OV-0002ZW-CX
	for grub-devel@gnu.org; Wed, 16 Sep 2009 15:42:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mo0OR-0002ZG-TT
	for grub-devel@gnu.org; Wed, 16 Sep 2009 15:42:23 -0400
Received: from [199.232.76.173] (port=54573 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mo0OR-0002ZD-Q6
	for grub-devel@gnu.org; Wed, 16 Sep 2009 15:42:19 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:57932 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mo0OQ-0001lR-VZ
	for grub-devel@gnu.org; Wed, 16 Sep 2009 15:42:19 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mo0OP-0005AX-B2
	for grub-devel@gnu.org; Wed, 16 Sep 2009 21:42:17 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mo0OM-0005pn-8W
	for grub-devel@gnu.org; Wed, 16 Sep 2009 21:42:14 +0200
Date: Wed, 16 Sep 2009 21:42:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20090916194214.GA22363@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: -Werror and --disable-werror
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
X-List-Received-Date: Wed, 16 Sep 2009 19:42:23 -0000


Hi,

-Werror is not in effect.  This will help ensuring that all new code is
checked to be warning-free before commit (incidentally, I found a newly
introduced bug thanks to this just minutes before enabling it).

Since -Werror may be a problem in some situations, I've added a
--disable-werror switch, which does the obvious thing.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


