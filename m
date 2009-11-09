Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7V0D-0005pr-MD
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 09:13:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7V0B-0005or-Ce
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:13:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7V06-0005n3-Iq
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:13:50 -0500
Received: from [199.232.76.173] (port=54657 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7V06-0005n0-El
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:13:46 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:33266 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N7V04-0002dQ-Vs
	for grub-devel@gnu.org; Mon, 09 Nov 2009 09:13:45 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7Uzz-0007Fv-0U
	for grub-devel@gnu.org; Mon, 09 Nov 2009 15:13:39 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7Uzy-0006eE-8Q
	for grub-devel@gnu.org; Mon, 09 Nov 2009 15:13:38 +0100
Date: Mon, 9 Nov 2009 15:13:38 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091109141338.GB19358@thorin>
References: <COL111-W580589E568B8168F01DD22B0AD0@phx.gbl>
	<4AF6FB4D.8030501@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AF6FB4D.8030501@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: hdparm documentation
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
X-List-Received-Date: Mon, 09 Nov 2009 14:13:51 -0000

On Sun, Nov 08, 2009 at 06:09:33PM +0100, Christian Franke wrote:
>
> After 'insmod ata', loading of further modules typically fails because  
> the drive in the 'prefix' variable is no longer valid.

Actually, there's a bit more to it:  even if you reset prefix, it won't
use the new path.

I'm working on a fix for that right now.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


