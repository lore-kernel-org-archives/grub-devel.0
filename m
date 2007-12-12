Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J2Tba-0003NM-Bu
	for mharc-grub-devel@gnu.org; Wed, 12 Dec 2007 10:34:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J2TbX-0003MH-J4
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:34:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J2TbV-0003LQ-Qm
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:34:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J2TbV-0003LI-KK
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:34:33 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J2TbV-0007Vs-F1
	for grub-devel@gnu.org; Wed, 12 Dec 2007 10:34:33 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J2TbR-0003Y0-D0
	for grub-devel@gnu.org; Wed, 12 Dec 2007 16:34:29 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J2TbH-0002BN-2U
	for grub-devel@gnu.org; Wed, 12 Dec 2007 16:34:19 +0100
Date: Wed, 12 Dec 2007 16:34:19 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071212153419.GA7962@thorin>
References: <ca0f59980712010616p2791f2c0hb8e76ad9e9b9994e@mail.gmail.com>
	<20071206115646.GB13758@thorin>
	<ca0f59980712060813j54c94077s5b8e9d10b2ab2ed8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980712060813j54c94077s5b8e9d10b2ab2ed8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Convert grub2 kernel core.img to linux kernel format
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
X-List-Received-Date: Wed, 12 Dec 2007 15:34:35 -0000

On Fri, Dec 07, 2007 at 12:13:03AM +0800, Bean wrote:
> Hi,
> 
> Added a new file boot/i386/pc/lnxboot.S, which will compile into

Could you make this boot/i386/lnxboot.S ?  In principle, this should work on
other firmware (except maybe EFI).  It'd also be good to include it in the
makefile for at least i386-linuxbios.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


