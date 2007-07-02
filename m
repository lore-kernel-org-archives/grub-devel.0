Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I5PPc-0000Rd-0Z
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2007 13:10:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I5PPa-0000QH-0k
	for grub-devel@gnu.org; Mon, 02 Jul 2007 13:10:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I5PPY-0000P5-2a
	for grub-devel@gnu.org; Mon, 02 Jul 2007 13:10:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I5PPX-0000Oi-Co
	for grub-devel@gnu.org; Mon, 02 Jul 2007 13:10:03 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I5PPW-00072P-US
	for grub-devel@gnu.org; Mon, 02 Jul 2007 13:10:03 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I5PPV-0003gJ-Fa
	for grub-devel@gnu.org; Mon, 02 Jul 2007 19:10:02 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I5PR0-0005SN-RL
	for grub-devel@gnu.org; Mon, 02 Jul 2007 19:11:34 +0200
Date: Mon, 2 Jul 2007 19:11:34 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070702171134.GA20920@aragorn>
References: <20070702150113.FEAX26699.aamtaout03-winn.ispmail.ntl.com@smtp.ntlworld.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070702150113.FEAX26699.aamtaout03-winn.ispmail.ntl.com@smtp.ntlworld.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: How to set "prefix" in grub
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
X-List-Received-Date: Mon, 02 Jul 2007 17:10:06 -0000

On Mon, Jul 02, 2007 at 03:01:13PM +0000, steve.platt@ntlworld.com wrote:
> Please excuse me if this query is off-topic.
> 
> I decided to try Grub2 under the mistaken impression that Grub "legacy" was a thing of the past and to be avoided ...

That's not mistaken, GRUB Legacy is indeed deprecated.  It's more stable, but
as of now it isn't being actively developed.

> prefix=(hd0,1)/boot/grub
> root=hd0,1
> 
> Should not these say hd1 and not hd0?

Yes.  Sounds like you have an old device.map that's messing things up.  Delete
it and re-install grub.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


