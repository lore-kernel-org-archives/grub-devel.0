Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VixWQ-0004jC-Aa
	for mharc-grub-devel@gnu.org; Tue, 19 Nov 2013 21:28:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51234)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ehem@m5p.com>) id 1VixWN-0004fQ-F3
	for grub-devel@gnu.org; Tue, 19 Nov 2013 21:28:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ehem@m5p.com>) id 1VixWL-0002VQ-FG
	for grub-devel@gnu.org; Tue, 19 Nov 2013 21:28:03 -0500
Received: from ip-2-1-0-2.r03.asbnva02.us.ce.gin.ntt.net
	([2001:418:0:5000::16]:37809 helo=mailhost.m5p.com)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <ehem@m5p.com>)
	id 1VixWL-0002SI-9N
	for grub-devel@gnu.org; Tue, 19 Nov 2013 21:28:01 -0500
Received: from m5p.com (ssh.m5p.com [IPv6:2001:418:3fd::fb])
	by mailhost.m5p.com (8.14.5/8.14.5) with ESMTP id rAK1te9K004398
	for <grub-devel@gnu.org>; Tue, 19 Nov 2013 20:55:45 -0500 (EST)
	(envelope-from ehem@m5p.com)
Received: (from ehem@localhost)
	by m5p.com (8.14.5/8.13.7/Submit) id rAK1teG8035277
	for grub-devel@gnu.org; Tue, 19 Nov 2013 17:55:40 -0800 (PST)
Date: Tue, 19 Nov 2013 17:55:40 -0800
From: Elliott Mitchell <ehem+grub@m5p.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Keyfile Support for GRUBs LUKS
Message-ID: <20131120015540.GA35248@scollay.m5p.com>
References: <528BF7A9.8010702@ramses-pyramidenbau.de>
	<20131119193135.7b3b5d2f@crass-Ideapad-Z570>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20131119193135.7b3b5d2f@crass-Ideapad-Z570>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Scanned-By: MIMEDefang 2.73
X-Greylist: Sender passed SPF test, not delayed by milter-greylist-4.2.7
	(mailhost.m5p.com [IPv6:2001:418:3fd::f7]);
	Tue, 19 Nov 2013 20:55:45 -0500 (EST)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:418:0:5000::16
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Nov 2013 02:28:05 -0000

On Tue, Nov 19, 2013 at 07:31:35PM -0600, Glenn Washburn wrote:
> I've had this setup ever since grub had LUKS support, except for the
> signature checking.  I don't really see the point of checking
> signatures if the kernel and initrd are encrypted.

You're setting yourself up for a *lot* of pain then.  In places where
security is important, *always* check signatures.  Utilizing encryption
without checking signatures leaves you *wide-open* to attacks!  In a
case like this, by observing whether the system continues or halts the
attacker will be able to figuring out how the incoming stream was
handled.  While this may not allow them to figure out what the keys are,
it will allow them to easily break in.

Not checking signatures has repeatedly killed zillions of security
products.  If you worry about security, signatures are non-optional!


-- 
(\___(\___(\______          --=> 8-) EHM <=--          ______/)___/)___/)
 \BS (    |         EHeM+sigmsg@m5p.com  PGP 87145445         |    )   /
  \_CS\   |  _____  -O #include <stddisclaimer.h> O-   _____  |   /  _/
8A19\___\_|_/58D2 7E3D DDF4 7BA6 <-PGP-> 41D1 B375 37D0 8714\_|_/___/5445



