Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NKAFO-0001kC-9T
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2009 07:41:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NKAFM-0001jR-Fh
	for grub-devel@gnu.org; Mon, 14 Dec 2009 07:41:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NKAFI-0001gL-Fs
	for grub-devel@gnu.org; Mon, 14 Dec 2009 07:41:52 -0500
Received: from [199.232.76.173] (port=54071 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NKAFI-0001g6-9u
	for grub-devel@gnu.org; Mon, 14 Dec 2009 07:41:48 -0500
Received: from moutng.kundenserver.de ([212.227.126.187]:53002)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NKAFH-0005d4-GO
	for grub-devel@gnu.org; Mon, 14 Dec 2009 07:41:47 -0500
Received: from [85.180.9.12] (e180009012.adsl.alicedsl.de [85.180.9.12])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0M1CM0-1ODNKM1aLg-00t2EZ; Mon, 14 Dec 2009 13:41:46 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <2009-12-14T13-23-22@devnull.michael-prokop.at>
References: <2009-12-13T20-58-44@devnull.michael-prokop.at>
	<20091214115621.GH5847@riva.ucam.org>
	<1260792691.2844.10.camel@fz.local>
	<2009-12-14T13-23-22@devnull.michael-prokop.at>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 14 Dec 2009 13:41:45 +0100
Message-ID: <1260794505.2844.11.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19nMkuqqHNnnTX2aGRIjGxC2ofnmMIyD6h2SJW
	fXH47cDBdrmST3c9vNcU6qmRckBrqXFvfz6gso/MkLBY9uwT0O
	NxwLTP+RWbgEM1BqEFC5A==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: execution of update-grub in chroots might fail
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
X-List-Received-Date: Mon, 14 Dec 2009 12:41:52 -0000

Am Montag, den 14.12.2009, 13:36 +0100 schrieb Michael Prokop:
> >> The simplest fix is to add '&& [ -e /boot/grub/grub.cfg ]' to the
> >> test in memtest86+; that is, if the configuration file hasn't
> >> been generated already, it shouldn't be updated. (This check is
> >> in the memtest86+ postinst in Ubuntu.) This accounts for the
> >> OpenVZ problem as well as for other reasons why GRUB might not
> >> actually be being used as a boot loader.
> 
> Is the memtest86+ maintainer of Debian aware of this (at least
> temporary but working) solution or should I ping him?
> 
> regards,
> -mika-

I doubt he is if that has not been mentioned in any memtest86 or
memtest86+ (He maintains both) bug reports.
-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



