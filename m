Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JnWSc-00071C-4l
	for mharc-grub-devel@gnu.org; Sun, 20 Apr 2008 06:07:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JnWSZ-000713-R8
	for grub-devel@gnu.org; Sun, 20 Apr 2008 06:07:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JnWSY-00070D-8M
	for grub-devel@gnu.org; Sun, 20 Apr 2008 06:07:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JnWSY-00070A-1W
	for grub-devel@gnu.org; Sun, 20 Apr 2008 06:07:46 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JnWSX-0004eG-Hz
	for grub-devel@gnu.org; Sun, 20 Apr 2008 06:07:45 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JnWSV-0003RB-FP
	for grub-devel@gnu.org; Sun, 20 Apr 2008 12:07:44 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JnWS1-0004NY-4z
	for grub-devel@gnu.org; Sun, 20 Apr 2008 12:07:13 +0200
Date: Sun, 20 Apr 2008 12:07:13 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080420100713.GA16764@thorin>
References: <4807AA02.1020909@mail.berlios.de> <20080418132858.GH29226@thorin>
	<480A02F3.7000504@mail.berlios.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <480A02F3.7000504@mail.berlios.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe fails during grub2 update (Debian)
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
X-List-Received-Date: Sun, 20 Apr 2008 10:07:48 -0000

On Sat, Apr 19, 2008 at 04:34:27PM +0200, Stefan Weil wrote:
> >
> >Could you bring this up in grub-devel@gnu.org?  I'd like to have it
> >discussed in upstream.
> >
> 
> Hi,
> 
> see below a test scenario of a grub2 update failure
> which I had sent to Debian's bug tracking system
> (http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=467127).

Thanks Stefan.

I propose that if grub-probe can't find an entry in device.map to convert the
device it just found to a grub drive, it runs grub-mkdevicemap and tries again.

Other approaches would be to kill device.map completely and just pipe the
information from grub-mkdevicemap directly, but I think that might be too
radical.

What does everyone think?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


