Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IZRxT-0006ao-Fo
	for mharc-grub-devel@gnu.org; Sun, 23 Sep 2007 09:57:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IZRxR-0006aB-QY
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:57:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IZRxQ-0006ZU-71
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:57:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IZRxP-0006ZO-S5
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:57:11 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IZRxP-0007DT-Go
	for grub-devel@gnu.org; Sun, 23 Sep 2007 09:57:11 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1IZRxN-0006Ou-7u; Sun, 23 Sep 2007 15:57:10 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1IZRx6-0004GT-Gm; Sun, 23 Sep 2007 15:56:52 +0200
Date: Sun, 23 Sep 2007 15:56:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070923135652.GA12258@thorin>
References: <8a2a06bb0709170155i71784f9et582ee19e5bd0fdac@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a2a06bb0709170155i71784f9et582ee19e5bd0fdac@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Cc: Marcin Kurek <morgoth6@gmail.com>
Subject: Re: Grun and Efika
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
X-List-Received-Date: Sun, 23 Sep 2007 13:57:14 -0000

On Mon, Sep 17, 2007 at 10:55:07AM +0200, Marcin Kurek wrote:
> 2) It gives me "Out of memory" message on boot. I wonder why patch
> from http://lists.gnu.org/archive/html/grub-devel/2007-08/msg00031.html
> is not on cvs ? As it fixes grub on efika for me. I tired also a
> previous version, but it makes MorphOS unbootable using my ofboot
> hack.

Hi Marcin,

That patch wasn't meant to be applied in CVS.  Its purpose is to track the
regression (and provide a workaround).

I'll try to fix this soon;  there was already a proposed fix but I haven't
had time to implement it.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


