Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHeDO-0000IW-H0
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 09:05:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHeDM-0000Gc-Du
	for grub-devel@gnu.org; Mon, 07 Dec 2009 09:05:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHeDH-0000Cz-Hh
	for grub-devel@gnu.org; Mon, 07 Dec 2009 09:05:23 -0500
Received: from [199.232.76.173] (port=60109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHeDH-0000CX-BK
	for grub-devel@gnu.org; Mon, 07 Dec 2009 09:05:19 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43152 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NHeDH-0008Me-55
	for grub-devel@gnu.org; Mon, 07 Dec 2009 09:05:19 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NHeDF-0002Cs-3O; Mon, 07 Dec 2009 15:05:17 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NHeDE-0001zT-BV; Mon, 07 Dec 2009 15:05:16 +0100
Date: Mon, 7 Dec 2009 15:05:16 +0100
From: Robert Millan <rmh@aybabtu.com>
To: David Miller <davem@davemloft.net>
Message-ID: <20091207140516.GE5895@thorin>
References: <20091206.012146.124293458.davem@davemloft.net>
	<20091206131026.GA24598@thorin>
	<20091206.172252.144134315.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091206.172252.144134315.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: Broken common.rmk change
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
X-List-Received-Date: Mon, 07 Dec 2009 14:05:24 -0000

On Sun, Dec 06, 2009 at 05:22:52PM -0800, David Miller wrote:
> From: Robert Millan <rmh@aybabtu.com>
> Date: Sun, 6 Dec 2009 14:10:26 +0100
> 
> > grub-mkconfig generates a grub.cfg that relies on UUIDs instead
> > of hardcoding, etc.
> 
> Well, for one thing I don't use initrd's for my Linux kernels,
> therefore specifying root devices via UUIDs isn't going to work.

I was referring to use of UUIDs internally by GRUB (e.g. the search command
instances grub-mkconfig generates).

We also pass UUIDs to Linux, but this can be disabled in /etc/default/grub.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


