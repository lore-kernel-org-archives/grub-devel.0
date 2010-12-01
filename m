Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PNjrf-0000Le-A5
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2010 05:24:43 -0500
Received: from [140.186.70.92] (port=58492 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PNjra-0000K1-OK
	for grub-devel@gnu.org; Wed, 01 Dec 2010 05:24:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PNjrZ-0005tA-J9
	for grub-devel@gnu.org; Wed, 01 Dec 2010 05:24:38 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:34051)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PNjrZ-0005sY-EB
	for grub-devel@gnu.org; Wed, 01 Dec 2010 05:24:37 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PNjrT-0008U2-Lk
	for grub-devel@gnu.org; Wed, 01 Dec 2010 10:24:31 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PNjrS-0001p9-00; Wed, 01 Dec 2010 10:24:30 +0000
Date: Wed, 1 Dec 2010 10:24:30 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101201102429.GT21862@riva.ucam.org>
References: <AANLkTinu8RKBNaifcfQGYRmACg7rtEi+d=6O6itcgvB1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinu8RKBNaifcfQGYRmACg7rtEi+d=6O6itcgvB1@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: increasing grubenv file size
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
X-List-Received-Date: Wed, 01 Dec 2010 10:24:40 -0000

On Wed, Dec 01, 2010 at 10:45:15AM +0530, Gnanasekar Loganathan wrote:
> Is that possible to increase the size of grubenv file?
> if so, please share the steps/procedure to increase the size of the
> grubenv file.

It's currently fixed in code, although I think only the grub-editenv
utility actually cares.  Could you share what you're trying to do with
the environment block for which the default size of 1024 is inadequate?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

