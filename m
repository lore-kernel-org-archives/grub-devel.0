Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ONSLJ-00045K-SU
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2010 11:09:53 -0400
Received: from [140.186.70.92] (port=43276 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ONSLE-00043a-Bn
	for grub-devel@gnu.org; Sat, 12 Jun 2010 11:09:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ONSJk-00017s-Co
	for grub-devel@gnu.org; Sat, 12 Jun 2010 11:08:18 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:47384)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1ONSJk-00017d-4C
	for grub-devel@gnu.org; Sat, 12 Jun 2010 11:08:16 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1ONSJi-0004Np-Qz
	for grub-devel@gnu.org; Sat, 12 Jun 2010 15:08:14 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1ONSJi-00079k-00; Sat, 12 Jun 2010 16:08:14 +0100
Date: Sat, 12 Jun 2010 16:08:13 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100612150813.GL21862@riva.ucam.org>
References: <20100607210904.GM21862@riva.ucam.org> <4C1396E4.9060608@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C1396E4.9060608@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Web site redesign
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 12 Jun 2010 15:09:50 -0000

On Sat, Jun 12, 2010 at 04:17:08PM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 06/07/2010 11:09 PM, Colin Watson wrote:
> > I just committed a couple of typo fixes to the website, and suddenly the
> > redesign you committed back in February went live, rather to my surprise
> > when the page I was editing vanished.  I guess the GNU admins fixed the
> > commit trigger!
> >
> > Now people are reporting some dead links.  I fixed up
> > http://www.gnu.org/software/grub/grub-legacy.en.html by restoring
> > grub-legacy-support.en.html, but Jordan Uggla reported a link to
> > grub-2.en.html on the front page which is now dead.  I wasn't actually
> > intending to get involved in a web site redesign.  Now that changes
> > appear to be going live in a timely fashion, do you think you could fix
> > this up?
> 
> Apparently Bruce is busy right now. Could you then revert the changes
> that broke website and send the patch of changes you reverted to ML?
> This way we keep a record of it but it doesn't stall you.

Bruce actually replied, but I see now that he only did so by private
mail and not to the list.  I'll respect his preferences and not copy his
mail back to the list, but he's made a couple of commits to fix some
broken links.  Doesn't look like there's any need to revert at this
point.

Cheers,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

