Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NkE6O-0001ym-2k
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2010 05:04:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NkE6L-0001ye-NJ
	for grub-devel@gnu.org; Wed, 24 Feb 2010 05:04:17 -0500
Received: from [140.186.70.92] (port=45905 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NkE6K-0001yW-SQ
	for grub-devel@gnu.org; Wed, 24 Feb 2010 05:04:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NkE6J-0006Sr-Qf
	for grub-devel@gnu.org; Wed, 24 Feb 2010 05:04:16 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:60407)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NkE6J-0006Sm-L1
	for grub-devel@gnu.org; Wed, 24 Feb 2010 05:04:15 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1NkE6G-0003yO-Lc; Wed, 24 Feb 2010 10:04:12 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1NkE6G-0003Ix-00; Wed, 24 Feb 2010 10:04:12 +0000
Date: Wed, 24 Feb 2010 10:04:11 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100224100411.GE4409@riva.ucam.org>
References: <cone.1266972732.446054.3486.1000@toolshiner.phx1.kidfixit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cone.1266972732.446054.3486.1000@toolshiner.phx1.kidfixit.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: mrabran@br.ibm.com
Subject: Re: [PATCH] fix build breakage by ieee1275 ofconsole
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
X-List-Received-Date: Wed, 24 Feb 2010 10:04:17 -0000

On Tue, Feb 23, 2010 at 05:52:12PM -0700, Joey Korkames wrote:
> A recent trunk commit (r2213) prevents me from building grub2 (Debian 
> Lenny amd64): here's my fix. I have no idea what the end result is (and 
> have no PPC equipment to test with), so maybe someone who understands 
> this code can clarify things.

Thanks for your patch.  This is clearly a correct change regardless of
the exact behaviour of the code, so I went ahead and applied it to
trunk.

(I wrote a ChangeLog entry for you, though for future changes it's good
if you can supply one.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


