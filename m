Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IN8VY-00047z-I7
	for mharc-grub-devel@gnu.org; Mon, 20 Aug 2007 10:45:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IN8VW-00044E-PT
	for grub-devel@gnu.org; Mon, 20 Aug 2007 10:45:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IN8VU-0003y0-2b
	for grub-devel@gnu.org; Mon, 20 Aug 2007 10:45:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IN8VT-0003xn-SK
	for grub-devel@gnu.org; Mon, 20 Aug 2007 10:45:27 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IN8VT-00014F-0x
	for grub-devel@gnu.org; Mon, 20 Aug 2007 10:45:27 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1IN8VR-0006CY-2r; Mon, 20 Aug 2007 16:45:25 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1IN8VJ-0000HJ-Bv; Mon, 20 Aug 2007 16:45:17 +0200
Date: Mon, 20 Aug 2007 16:45:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070820144517.GA950@aragorn>
References: <8c0c43de0708120914i6e759dbar83f286e826f02a48@mail.gmail.com>
	<87bqdb5o4s.fsf@xs4all.nl>
	<8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Cc: patrick@georgi-clan.de
Subject: Re: Using GRUB2 for booting from CD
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
X-List-Received-Date: Mon, 20 Aug 2007 14:45:31 -0000

On Mon, Aug 13, 2007 at 02:44:09PM -0400, Alex Roman wrote:
> On 13/08/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> > "Alex Roman" <alex.roman@gmail.com> writes:
> >
> > Does this mean you implemented IDE support, etc? :-)
> 
> Not yet :( but that's coming :)

I heard from Patrick Georgi on IRC (CCed) that he already has an ATAPI
implementation for GRUB as part of his LinuxBIOS work.  Maybe you should
coordinate with him so that the code can be shared with pc/bios targets.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


