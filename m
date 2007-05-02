Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HjFJb-0006qC-RK
	for mharc-grub-devel@gnu.org; Wed, 02 May 2007 09:56:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HjFJa-0006pj-Qt
	for grub-devel@gnu.org; Wed, 02 May 2007 09:56:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HjFJZ-0006p2-Hn
	for grub-devel@gnu.org; Wed, 02 May 2007 09:56:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HjFJZ-0006ow-FA
	for grub-devel@gnu.org; Wed, 02 May 2007 09:56:17 -0400
Received: from khepri.openbios.org ([80.190.231.112])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@openbios.org>) id 1HjFD9-0002Jf-8f
	for grub-devel@gnu.org; Wed, 02 May 2007 09:49:39 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.66)
	(envelope-from <stepan@openbios.org>) id 1HjFD5-0004Pj-1K
	for grub-devel@gnu.org; Wed, 02 May 2007 15:49:35 +0200
Date: Wed, 2 May 2007 15:49:35 +0200
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070502134934.GA14532@coresystems.de>
References: <20070501201001.GA21299@aragorn>
	<200705012301.26473.okuji@enbug.org>
	<20070502134221.GB29394@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20070502134221.GB29394@aragorn>
X-Operating-System: Linux 2.6.20.2-34-default on an x86_64
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: Linux 2.6 (newer, 1)
Subject: Re: EFI and binary distributors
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
X-List-Received-Date: Wed, 02 May 2007 13:56:19 -0000

* Robert Millan <rmh@aybabtu.com> [070502 15:42]:
> > >   - amd64 only has it on Intel-Macs, and will have it on more devices in
> > >     the future
> > 
> > Do Intel Mac have AMD processors, or do you mean EM64T? If you just
> > mean IA-32 architecture with 64-bit extensions (both Intel's and
> > AMD's), the canonical name in GNU is "x86_64".

Calling it IA-32 or i*86 is equally wrong when it comes down to x86
based CPUs ;-) Remember, AMD invented the AMD64 architecture, and Intel
started cloning that architecture. 

BTW: You are not supposed to call them EM64T without writing out the
full name Extended Memory 64 Technology (tm) first somewhere in the same
document. ;-)

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


