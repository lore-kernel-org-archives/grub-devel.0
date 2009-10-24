Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1heh-0008DU-IJ
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 10:31:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1hee-0008A1-39
	for grub-devel@gnu.org; Sat, 24 Oct 2009 10:31:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1heY-000847-Cp
	for grub-devel@gnu.org; Sat, 24 Oct 2009 10:31:38 -0400
Received: from [199.232.76.173] (port=39614 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1heY-00083t-36
	for grub-devel@gnu.org; Sat, 24 Oct 2009 10:31:34 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:40869)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1N1heX-0006mV-OE
	for grub-devel@gnu.org; Sat, 24 Oct 2009 10:31:33 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1N1heW-0003yT-EN
	for grub-devel@gnu.org; Sat, 24 Oct 2009 14:31:32 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1N1heV-000551-00; Sat, 24 Oct 2009 15:31:31 +0100
Date: Sat, 24 Oct 2009 15:31:30 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091024143127.GD28534@riva.ucam.org>
References: <20091024132025.GA29975@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091024132025.GA29975@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Personal branches in Bazaar repository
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
X-List-Received-Date: Sat, 24 Oct 2009 14:31:40 -0000

On Sat, Oct 24, 2009 at 03:20:25PM +0200, Robert Millan wrote:
>   bzr branch sftp://${username}@bzr.savannah.gnu.org/srv/bzr/grub/trunk/
>   # hack
>   bzr commit
>   bzr push --remember sftp://${username}@bzr.savannah.gnu.org/srv/bzr/grub/people/${username}
> 
> If they prefer a Subversion-like workflow (i.e. commit implies push), they can
> checkout the branch afterwards:
> 
>   bzr checkout sftp://${username}@bzr.savannah.gnu.org/srv/bzr/grub/people/${username}
> 
> and work basically the same as they would in Subversion.

Just another detail which may be useful: if you've done the former
(branch, push) and want to convert it into the latter (checkout) without
having to fetch the branch again from scratch, then you can do this:

  bzr bind :push

This converts the local branch into a checkout of the remembered push
location.


I would also generally recommend using bzr+ssh:// rather than sftp://
URLs. sftp:// involves copying all the metadata back and forward for a
number of operations. bzr+ssh:// runs a smart server on the remote
system and interacts with that, which is generally much faster. If you
do this, you'll need to drop /srv/bzr from the URL as well, so:

  bzr branch bzr+ssh://${username}@bzr.sv.gnu.org/grub/trunk


Although I'm not a Bazaar developer myself, I have a lot of experience
with using it, and am happy to offer assistance to any GRUB developers
who may run into problems.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


