Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1pfN-0000uY-RX
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1pfL-0000tI-Mn
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1pfH-0000sK-BB
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:55 -0400
Received: from [199.232.76.173] (port=55496 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1pfH-0000s1-3Z
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:51 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:37198 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N1pfF-0002b2-QS
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:04:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1pfD-0002EX-Kf
	for grub-devel@gnu.org; Sun, 25 Oct 2009 01:04:47 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1pfD-0004oz-2r
	for grub-devel@gnu.org; Sun, 25 Oct 2009 01:04:47 +0200
Date: Sun, 25 Oct 2009 01:04:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091024230447.GA18233@thorin>
References: <20091021181301.GA4419@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091021181301.GA4419@const.famille.thibault.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH,HURD] Fix GNU/Hurd boot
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
X-List-Received-Date: Sat, 24 Oct 2009 23:04:56 -0000

On Wed, Oct 21, 2009 at 08:13:02PM +0200, Samuel Thibault wrote:
> Hello,
> 
> The patch compensates the behavior change in the module command: it
> repeats the module name since GNU Mach expects it in the command line.

Committed, thanks.  Btw please include a ChangeLog entry next time.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


