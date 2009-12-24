Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNunD-0002jJ-3m
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 16:00:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNunA-0002gE-PU
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:00:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNun5-0002Yz-Sm
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:00:16 -0500
Received: from [199.232.76.173] (port=47763 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNun5-0002Y9-8d
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:00:11 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:58457 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NNun4-0000Tk-Qf
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:00:11 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNun2-0008Rx-DO
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:00:08 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNun1-00039u-Qu
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:00:07 +0100
Date: Thu, 24 Dec 2009 22:00:07 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091224210007.GA12122@thorin>
References: <1257772954.2145.82.camel@lenovo> <4B2E8967.1050405@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B2E8967.1050405@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub EFI ia32 in QEMU using TianoCore EFI BIOS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Dec 2009 21:00:17 -0000

On Sun, Dec 20, 2009 at 09:30:31PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Colin Ian King wrote:
> > Hi,
> >         
> > I've noticed only just recently that an EFI BIOS has been ported to
> > QEMU http://www.qemu.org/efi-bios.tar.bz2 from the TianoCore EFI
> > sources.
> >   
> This file is quite old. Try this
> http://download.savannah.gnu.org/releases-noredirect/grub/phcoder/qemu-tianocore-x64.tar.lzma
> (note: it's 64-bit so you need qemu-system-x86_64)

If someone needs to link to this, please use the mirrored URL:

  http://download.savannah.gnu.org/releases/grub/phcoder/qemu-tianocore-x64.tar.lzma

-noredirect is mostly for mirrors to pull from.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


