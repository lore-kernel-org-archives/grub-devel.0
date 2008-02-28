Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUfwf-0004pY-MY
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUfwc-0004o7-JQ
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUfwW-0004lZ-SF
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUfwW-0004lT-H6
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:48 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JUfwW-0006Dn-68
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:48 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JUfwP-0007EU-GC; Thu, 28 Feb 2008 11:24:41 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JUfuk-0000JX-O4; Thu, 28 Feb 2008 11:22:58 +0100
Date: Thu, 28 Feb 2008 11:22:58 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080228102258.GE350@thorin>
References: <511f47f50802251806w6ed7e8f3wafd658a2de73cc18@mail.gmail.com>
	<20080225212127.ayy6mxrq80soscks@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080225212127.ayy6mxrq80soscks@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: shirish <shirishag75@gmail.com>
Subject: Re: grub2 doesn't parse .jpeg files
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
X-List-Received-Date: Thu, 28 Feb 2008 10:24:55 -0000

On Mon, Feb 25, 2008 at 09:21:27PM -0500, Pavel Roskin wrote:
> Quoting shirish <shirishag75@gmail.com>:
> 
> >I'm guessing this is the reason those are parsed while others are not.
> >And I can see all the other images in the browser.  Maybe there needs
> >to be svg.mod & jpg.mod . There are no modules with this name in the
> >/boot/grub/ directory.
> 
> jpeg.mod is there, and it needs to be loaded for JPEG files.  SVG is  
> not supported yet, I believe.

Known problem.  Next 05_debian_theme will be improved to correct this.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


