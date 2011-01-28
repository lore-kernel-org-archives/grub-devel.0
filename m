Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PirxW-000810-3Z
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2011 12:18:06 -0500
Received: from [140.186.70.92] (port=57683 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PirxS-0007yB-UA
	for grub-devel@gnu.org; Fri, 28 Jan 2011 12:18:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PirxR-0001p6-N1
	for grub-devel@gnu.org; Fri, 28 Jan 2011 12:18:02 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:36714)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PirxR-0001oT-Fk
	for grub-devel@gnu.org; Fri, 28 Jan 2011 12:18:01 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PirxP-00023x-Ho
	for grub-devel@gnu.org; Fri, 28 Jan 2011 17:17:59 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1PirxN-0003eg-GO
	for grub-devel@gnu.org; Fri, 28 Jan 2011 17:17:57 +0000
Date: Fri, 28 Jan 2011 17:17:56 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20110128171754.GW15515@riva.ucam.org>
References: <20110125021041.GA4161@pavo.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20110125021041.GA4161@pavo.local>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.140
Subject: Re: Documentation bug?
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
X-List-Received-Date: Fri, 28 Jan 2011 17:18:04 -0000

On Mon, Jan 24, 2011 at 09:10:41PM -0500, Chris Jones wrote:
> My understanding is that the correct procedure is described in section
> 3.2 of the above manual: Making a GRUB bootable CD-ROM.
> 
> The first step specifies the following:
> 
> | Copy the file stage2_eltorito:
> | 
> |  $ cp /usr/lib/grub/i386-pc/stage2_eltorito iso/boot/grub

Thanks for your report.  This is clearly out of date; my apologies.
I've updated it to describe the grub-mkrescue program in GRUB 2, and
updated the web-viewable copy of the documentation:

  http://www.gnu.org/software/grub/manual/grub.html#Making-a-GRUB-bootable-CD_002dROM

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

