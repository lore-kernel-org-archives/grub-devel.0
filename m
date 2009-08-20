Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeBjI-0008CP-Qa
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 13:47:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeBjF-0008Au-Qi
	for grub-devel@gnu.org; Thu, 20 Aug 2009 13:47:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeBjB-00088O-2a
	for grub-devel@gnu.org; Thu, 20 Aug 2009 13:47:13 -0400
Received: from [199.232.76.173] (port=39181 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeBjA-00088H-QQ
	for grub-devel@gnu.org; Thu, 20 Aug 2009 13:47:08 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46978 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MeBjA-0007El-Df
	for grub-devel@gnu.org; Thu, 20 Aug 2009 13:47:08 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeBj7-000363-W5
	for grub-devel@gnu.org; Thu, 20 Aug 2009 19:47:06 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeBj7-0004mv-EJ
	for grub-devel@gnu.org; Thu, 20 Aug 2009 19:47:05 +0200
Date: Thu, 20 Aug 2009 19:47:05 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090820174705.GA18371@thorin>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201008.01687.michael@gorven.za.net>
	<a5d587fb0908200120u631f3ae7o8819e12fad3aa042@mail.gmail.com>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
	<4A8D7A47.90704@duboucher.eu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4A8D7A47.90704@duboucher.eu>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: about smartcards (Re: TPM support status ?)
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
X-List-Received-Date: Thu, 20 Aug 2009 17:47:14 -0000

On Thu, Aug 20, 2009 at 06:31:03PM +0200, Duboucher Thomas wrote:
> Also, TPM can do the same operations that a SmartCard can; the only
> difference being that one object is a small SmartCard, and the other is
> a computer (or any device, laptop, cellphone, PPA, ...).

I've been asked about this elsewhere, so just to make it clear: there's no
problem at all with SmartCards.  Even the FSF distributes some themselves.

The reason we object to TPMs is that they can be used to prevent people
from using free software in their general-purpose computers (nowadays
this includes laptops, cellphones and whatnot) to interact with the outside
world.

SmartCards are a single-purpose device.  Users don't install software in them,
and they don't have any user interface (other than a button or so) that could
be used to implement DRM, so it's not an issue if their owners can't modify
their firmware (which could even be in a ROM).

Whether SmartCards can be used for something unethical is outside our scope.
We're in the free software bussiness, not in the "free authentication" one.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


