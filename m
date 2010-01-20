Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXk0n-0005Me-OF
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 18:30:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXk0k-0005GR-DR
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:30:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXk0f-00057f-10
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:30:53 -0500
Received: from [199.232.76.173] (port=49398 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXk0e-00057S-TH
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:30:48 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:40054
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NXk0e-0002gk-6c
	for grub-devel@gnu.org; Wed, 20 Jan 2010 18:30:48 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id BA84F288F2FA0
	for <grub-devel@gnu.org>; Thu, 21 Jan 2010 00:30:44 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 0543D15113; Thu, 21 Jan 2010 00:30:42 +0100 (CET)
Date: Wed, 20 Jan 2010 23:30:42 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20100120233042.GA4749@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: handling "/"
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
X-List-Received-Date: Wed, 20 Jan 2010 23:30:54 -0000


Hi,

I've seen a couple of patches about handling "/".

In Linux (I think that it's up to Linux, but maybe is libc?) things like
///bin///// are valid. Or things like /var/tmp//

Is this not everywhere? I've not verified if POSIX paths says this, but
would avoid the things that has been patching and unpatching today.

Just asking/commenting to know.

-- 
Carles Pina i Estany
	http://pinux.info


