Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MhpqB-0006yn-A8
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2009 15:13:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MhpqA-0006yc-4M
	for grub-devel@gnu.org; Sun, 30 Aug 2009 15:13:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mhpq8-0006xS-Hd
	for grub-devel@gnu.org; Sun, 30 Aug 2009 15:13:25 -0400
Received: from [199.232.76.173] (port=51450 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mhpq8-0006xD-98
	for grub-devel@gnu.org; Sun, 30 Aug 2009 15:13:24 -0400
Received: from hall.aurel32.net ([88.191.82.174]:50673)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <aurelien@aurel32.net>)
	id 1Mhpq7-0002Mf-SO
	for grub-devel@gnu.org; Sun, 30 Aug 2009 15:13:24 -0400
Received: from aurel32 by hall.aurel32.net with local (Exim 4.69)
	(envelope-from <aurelien@aurel32.net>) id 1Mhpq6-0006nq-LX
	for grub-devel@gnu.org; Sun, 30 Aug 2009 21:13:22 +0200
Date: Sun, 30 Aug 2009 21:13:22 +0200
From: Aurelien Jarno <aurelien@aurel32.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090830191322.GW11236@hall.aurel32.net>
References: <Pine.LNX.4.62.0908301619030.7550@sci.felk.cvut.cz>
	<20090830155113.GA11236@hall.aurel32.net>
	<d7ead6de0908300955m4c445e4fof7ef754f388098e0@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: inline
In-Reply-To: <d7ead6de0908300955m4c445e4fof7ef754f388098e0@mail.gmail.com>
X-Mailer: Mutt 1.5.18 (2008-05-17)
User-Agent: Mutt/1.5.18 (2008-05-17)
Sender: Aurelien Jarno <aurelien@aurel32.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Bug#544305: load of some acpi.ko leads to panic on GNU/kFreeBSD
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
X-List-Received-Date: Sun, 30 Aug 2009 19:13:26 -0000

On Sun, Aug 30, 2009 at 06:55:24PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> diff --git a/ChangeLog b/ChangeLog
> index 217a433..9e562a0 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,3 +1,8 @@
> +2009-08-30  Vladimir Serbinenko  <phcoder@gmail.com>
> +
> +	* loader/i386/bsdXX.c (SUFFIX (grub_freebsd_load_elfmodule)): Fix
> +	loading of headers in some cases.
> +

I confirm it works, thanks a lot!

-- 
Aurelien Jarno	                        GPG: 1024D/F1BCDB73
aurelien@aurel32.net                 http://www.aurel32.net


