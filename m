Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfCzt-0002xY-Un
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 09:20:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfCzp-0002sj-8w
	for grub-devel@gnu.org; Sun, 23 Aug 2009 09:20:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfCzj-0002ot-EV
	for grub-devel@gnu.org; Sun, 23 Aug 2009 09:20:32 -0400
Received: from [199.232.76.173] (port=55344 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfCzj-0002od-2W
	for grub-devel@gnu.org; Sun, 23 Aug 2009 09:20:27 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43274 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfCzi-0002d4-M4
	for grub-devel@gnu.org; Sun, 23 Aug 2009 09:20:26 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfCzg-0008Px-FT
	for grub-devel@gnu.org; Sun, 23 Aug 2009 15:20:24 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfCzd-0005sG-J5
	for grub-devel@gnu.org; Sun, 23 Aug 2009 15:20:21 +0200
Date: Sun, 23 Aug 2009 15:20:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823132021.GG22272@thorin>
References: <d7ead6de0908220730j772db7d3t17f0184eab86a4ba@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908220730j772db7d3t17f0184eab86a4ba@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Eliminate script line length limit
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
X-List-Received-Date: Sun, 23 Aug 2009 13:20:34 -0000

On Sat, Aug 22, 2009 at 04:30:08PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Making GNU GRUB more GNU ;)

Good!  But please could you use NULL for pointers?  :-)

Also, remember to include a ChangeLog entry.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


