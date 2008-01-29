Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJmQG-0004ma-5G
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 04:06:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJmQE-0004ks-Ox
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:06:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJmQA-0004e6-8u
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:06:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJmQA-0004e2-6h
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:06:22 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJmQ9-0002dP-FD
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:06:21 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJmQ6-00012F-Nj
	for grub-devel@gnu.org; Tue, 29 Jan 2008 10:06:20 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJmOP-0007uF-Oy
	for grub-devel@gnu.org; Tue, 29 Jan 2008 10:04:33 +0100
Date: Tue, 29 Jan 2008 10:04:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129090433.GC30048@thorin>
References: <1201592792.6241.17.camel@solid.paris.klabs.be>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201592792.6241.17.camel@solid.paris.klabs.be>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-emu screen is black.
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
X-List-Received-Date: Tue, 29 Jan 2008 09:06:27 -0000

On Tue, Jan 29, 2008 at 08:46:32AM +0100, Franklin PIAT wrote:
> Hello,
> 
> I'm not sure if you are aware of this behaviour when a grub.cfg is
> present : 
> 
> When I start grub-emu, only "GNU GRUB  version 1.95" is shown. The
> menu isn't displayed (I have to press "c" then "esc" twice).
> 
> Even worse, If I set "set color_normal=white/black", grub-emu is
> completely black  (I have to press "c" then "esc" twice).

Color support in our ncurses glue might not be complete.  Anyway, as long as
you can type commands I don't see it as a big problem.  Feel free to try
fixing it if you like (check the setcolor/getcolor support in util/).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


