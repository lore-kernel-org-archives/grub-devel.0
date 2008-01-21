Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH3xM-0004wm-Mo
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 16:13:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH3xL-0004vd-Nf
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:13:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH3xK-0004u6-IF
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:13:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH3xK-0004tj-87
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:13:22 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JH3xJ-0006uh-PM
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:13:22 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JH3xI-0001Ch-Et
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:13:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JH3vn-00045V-Pd
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:11:47 +0100
Date: Mon, 21 Jan 2008 22:11:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080121211147.GE15119@thorin>
References: <94a0ccbc0801211259x60ad9640md7a0fbdc36edbc83@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <94a0ccbc0801211259x60ad9640md7a0fbdc36edbc83@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: gfxterm / font from grub.cfg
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
X-List-Received-Date: Mon, 21 Jan 2008 21:13:24 -0000

On Mon, Jan 21, 2008 at 08:59:35PM +0000, Oleg Strikov wrote:
> Good day!
> Can i use something like
> 
> font (hd0,1)/...
> set gfxmode=800x600
> terminal gfxterm
> 
> from my grub.cfg file?
> 
> When i do that i get empty menu without menuentries and :( gfxterm

What happens if you run those commands manually?  Do you see any error?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


