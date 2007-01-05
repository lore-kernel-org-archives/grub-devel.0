Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H2qXN-0008Mu-9o
	for mharc-grub-devel@gnu.org; Fri, 05 Jan 2007 09:59:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H2qXL-0008Ma-WB
	for grub-devel@gnu.org; Fri, 05 Jan 2007 09:59:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H2qXL-0008MN-3g
	for grub-devel@gnu.org; Fri, 05 Jan 2007 09:59:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H2qXK-0008MK-Ti
	for grub-devel@gnu.org; Fri, 05 Jan 2007 09:59:14 -0500
Received: from [80.190.231.112] (helo=khepri.openbios.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1H2qXJ-0001fH-I6
	for grub-devel@gnu.org; Fri, 05 Jan 2007 09:59:14 -0500
Received: from stepan by khepri.openbios.org with local (Exim 4.63)
	(envelope-from <stepan@openbios.org>) id 1H2qXF-0004KZ-CF
	for grub-devel@gnu.org; Fri, 05 Jan 2007 15:59:09 +0100
Date: Fri, 5 Jan 2007 15:59:09 +0100
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070105145909.GA14648@coresystems.de>
References: <00de01c72fd9$984361f0$1b280a0a@IBM8430AC6AE12>
	<459D4758.20307@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <459D4758.20307@nic.fi>
X-Operating-System: Linux 2.6.18.2-4-default on an x86_64
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
Subject: Re: Does grub2 support background image?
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
X-List-Received-Date: Fri, 05 Jan 2007 14:59:16 -0000

* Vesa Jääskeläinen <chaac@nic.fi> [070104 19:28]:
> Yes, it will support it. All in time. I am currently waiting for my new
> ADSL connection to get online and then I could continue improving it.
> 
> Btw. I have a local version that supports background image, but I want
> (and perhaps others too) it to be more generic and allows better
> customization.
 
SUSE uses a couple of patches for GRUB legacy that allow all kinds of
fancy stuff, like implementing a graphical help system, adding boot
options and showing animations. I remember their implementation had a
couple of drawbacks, because it had to run in syslinux, too, for easier
maintenance. But something along that line would sure suit grub2 very
well.

Stefan

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


