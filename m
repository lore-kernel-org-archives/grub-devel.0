Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFZ3R-0008T3-RF
	for mharc-grub-devel@gnu.org; Sun, 06 Jul 2008 14:33:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFZ3Q-0008Sm-4i
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:33:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFZ3P-0008SK-Dx
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:33:43 -0400
Received: from [199.232.76.173] (port=49549 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFZ3P-0008SH-9R
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:33:43 -0400
Received: from aybabtu.com ([69.60.117.155]:42344)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KFZ3O-0007qY-TS
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:33:43 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KFYzA-0005TV-7A
	for grub-devel@gnu.org; Sun, 06 Jul 2008 20:29:20 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KFZ2l-0005mP-1A
	for grub-devel@gnu.org; Sun, 06 Jul 2008 20:33:03 +0200
Date: Sun, 6 Jul 2008 20:33:03 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080706183303.GB22023@thorin>
References: <487002C8.3030307@isaac.cedarswampstudios.org>
	<1215300915.17114.31.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1215300915.17114.31.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: "GRUB Loading kernel..." message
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
X-List-Received-Date: Sun, 06 Jul 2008 18:33:44 -0000

On Sat, Jul 05, 2008 at 07:35:15PM -0400, Pavel Roskin wrote:
> On Sat, 2008-07-05 at 19:24 -0400, Isaac Dupree wrote:
> 
> > .  Although, looking at the files, boot/i386/pc/boot.S outputs "GRUB " 
> > and boot/i386/pc/diskboot.S outputs "Loading kernel", so the parts 
> > actually mean different things: maybe it's important that it prints 
> > "GRUB " first in case it never prints anything else?  perhaps there are 
> > other possible code-paths?  In any case, then maybe it should say
> > "GRUB Loading GRUB kernel", or, "GRUB Loading itself" :-)
> 
> Considering that diskboot.img is limited to 512 bytes,

But it currently fits, and we don't gain anything by saving space in that
sector.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


