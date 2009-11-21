Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NByM0-0002Yq-Hw
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 17:22:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NByLy-0002Yg-Mv
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:22:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NByLt-0002Xu-7w
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:22:50 -0500
Received: from [199.232.76.173] (port=35563 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NByLt-0002Xr-3V
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:22:45 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:48017 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NByLs-0004jO-NY
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:22:44 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NByLr-0002S9-2x
	for grub-devel@gnu.org; Sat, 21 Nov 2009 23:22:43 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NByLq-0007gw-4I
	for grub-devel@gnu.org; Sat, 21 Nov 2009 23:22:42 +0100
Date: Sat, 21 Nov 2009 23:22:42 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091121222242.GA29558@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: people vs branches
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
X-List-Received-Date: Sat, 21 Nov 2009 22:22:51 -0000


Hi,

Just a few quick notes about people and branches directories:

  - people is for private stuff you don't want anyone else to touch.

  - branches is for shared trees you'd like other developers to collaborate
    with.

  - they're not mutually exclussive.  it might make sense to branch off
    branches/ to people/ for a given change, or to branch someone's people/
    branch into branches/ so you can modify something, and so on.

  - everyone is welcome to add stuff in branches/, no need to ask for
    permission.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


