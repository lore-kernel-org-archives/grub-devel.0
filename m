Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxI7m-0004YX-By
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 06:27:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxI7k-0004WO-8t
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:27:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxI7e-0004T5-RJ
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:27:27 -0400
Received: from [199.232.76.173] (port=48714 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxI7e-0004Si-Bq
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:27:22 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:60490)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MxI7c-0000Kg-T4
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:27:21 -0400
Received: from [85.180.51.101] (e180051101.adsl.alicedsl.de [85.180.51.101])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MbtTu-1MgJCC0hZW-00Jde5; Mon, 12 Oct 2009 12:27:02 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AD2FD47.3050801@gmail.com>
References: <1255337746.3204.23.camel@fz.local>
	<20091012.020508.00113728.davem@davemloft.net>
	<4AD2FD47.3050801@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 12 Oct 2009 12:27:01 +0200
Message-Id: <1255343221.3204.41.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+5/KUPHUraAtckNJ8JA0ZzA0qoA5FwJw9sa1o
	VtiFGWaYfVwRCRgQUtlipVs5D0GBok+qpd7GjXOi+iRlwonpUg
	1vU/7swmRBi4vsDESWc7g==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Mon, 12 Oct 2009 10:27:28 -0000

Am Montag, den 12.10.2009, 11:56 +0200 schrieb Vladimir 'phcoder'
Serbinenko:
> How accurate is qemu-system-sparc64?

The qemu status page says `Dev only' in red.
Both Debian lenny and testing sparc isos don't boot. It hangs at
`Welcome to OpenBIOS'
With qemu-system-sparc the cd boots but then complains that only 64bit
sparc systems are now supported.

The OpenSolaris sparc CD directly goes to an OpenFirmware prompt with
-sparc64
With -sparc it prints some stuff and then `Unsupported image format'

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



