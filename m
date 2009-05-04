Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M14o3-0004Xs-My
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 16:30:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M14o2-0004XC-8F
	for grub-devel@gnu.org; Mon, 04 May 2009 16:30:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M14nx-0004Tq-Dn
	for grub-devel@gnu.org; Mon, 04 May 2009 16:30:29 -0400
Received: from [199.232.76.173] (port=36249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M14nx-0004Tk-9g
	for grub-devel@gnu.org; Mon, 04 May 2009 16:30:25 -0400
Received: from aybabtu.com ([69.60.117.155]:44104)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M14nw-0003C8-OS
	for grub-devel@gnu.org; Mon, 04 May 2009 16:30:25 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M14aS-0000k7-Lo
	for grub-devel@gnu.org; Mon, 04 May 2009 22:16:29 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M14nt-0001jQ-NU
	for grub-devel@gnu.org; Mon, 04 May 2009 22:30:21 +0200
Date: Mon, 4 May 2009 22:30:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090504203021.GA6649@thorin>
References: <1239032043.8986.27.camel@mj> <20090413141657.GE12170@thorin>
	<20090413144558.GA22165@thorin> <1239637296.3549.9.camel@mj>
	<20090413190546.GB24072@thorin> <1239664820.13208.50.camel@mj>
	<20090502113114.GA28362@thorin> <20090502153201.GI28362@thorin>
	<49FCDF4B.6050100@earthlink.net> <20090503155359.GB21659@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090503155359.GB21659@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Video mode fixes in linux loader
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
X-List-Received-Date: Mon, 04 May 2009 20:30:30 -0000


Btw, I increased the mode list considerably (using documented modes from
Wikipedia).  Chances that your ultra-weird mode of choice is supported are
much greater now.

There's still no fuzzy matching, though.  I'm not sure if we'd want to do
that at all for vga= modes, since we already do it properly in our video
subsystem.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


