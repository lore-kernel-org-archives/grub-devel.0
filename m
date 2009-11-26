Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDdVr-0004gp-TP
	for mharc-grub-devel@gnu.org; Thu, 26 Nov 2009 07:31:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDdVp-0004gE-Es
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:31:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDdVj-0004fl-NV
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:31:52 -0500
Received: from [199.232.76.173] (port=40073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDdVj-0004fc-IV
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:31:47 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:33766)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NDdVj-000862-1q
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:31:47 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NDdVh-0000kC-Jj
	for grub-devel@gnu.org; Thu, 26 Nov 2009 12:31:45 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NDdVh-00085c-00; Thu, 26 Nov 2009 12:31:45 +0000
Date: Thu, 26 Nov 2009 12:31:45 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20091126123144.GL6439@riva.ucam.org>
References: <20091125223104.GA1032@pina.cat> <20091126015335.GB32241@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091126015335.GB32241@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: --no-hash in msgmft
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
X-List-Received-Date: Thu, 26 Nov 2009 12:31:53 -0000

On Thu, Nov 26, 2009 at 02:53:35AM +0100, Robert Millan wrote:
> Is it possible to strip the hash table when installing .mo files to
> /boot/grub ?

If nothing else, one could use something like 'msgunfmt - | msgfmt
--no-hash -'; but I'd expect that we'd want to generate separate .mo
files for /boot/grub anyway, since we don't need strings from util/ in
there.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


