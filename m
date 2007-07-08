Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I7ZJf-0001Q8-JJ
	for mharc-grub-devel@gnu.org; Sun, 08 Jul 2007 12:08:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I7ZJe-0001Pn-9Z
	for grub-devel@gnu.org; Sun, 08 Jul 2007 12:08:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I7ZJc-0001PR-OM
	for grub-devel@gnu.org; Sun, 08 Jul 2007 12:08:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I7ZJc-0001PO-JE
	for grub-devel@gnu.org; Sun, 08 Jul 2007 12:08:52 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I7ZJc-0004gm-7h
	for grub-devel@gnu.org; Sun, 08 Jul 2007 12:08:52 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I7ZJa-00085h-O8
	for grub-devel@gnu.org; Sun, 08 Jul 2007 18:08:51 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I7ZLS-0007pz-Jg
	for grub-devel@gnu.org; Sun, 08 Jul 2007 18:10:46 +0200
Date: Sun, 8 Jul 2007 18:10:46 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070708161046.GA30053@aragorn>
References: <200707042140.15118.okuji@enbug.org>
	<20070707190649.GD18381@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070707190649.GD18381@aragorn>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: GPL version 3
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
X-List-Received-Date: Sun, 08 Jul 2007 16:08:54 -0000

On Sat, Jul 07, 2007 at 09:06:49PM +0200, Robert Millan wrote:
> On Wed, Jul 04, 2007 at 09:40:15PM +0200, Yoshinori K. Okuji wrote:
> > 
> > So what do you think?
> 
> As said in my other mails in this thread, I don't think it makes sense to
> switch to GPLv3 unless we do it all the way, including GRUB Legacy.
> 
> (and I'm all for switching rather than staying with GPLv2)

Oh, I'm sorry.  I missed the part of your mail that mentions GRUB Legacy
cannot easily migrate to GPLv3 because it uses GPLv2-only code.

In that case, I suggest we keep GRUB Legacy under GPLv2, but also make the
promise that GPLv3 code from GRUB 2 won't be relicensed to GPLv2 for use in
GRUB Legacy, because that makes GPLv3 useless.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


