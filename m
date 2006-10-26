Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gd9CM-0001x0-W5
	for mharc-grub-devel@gnu.org; Thu, 26 Oct 2006 13:39:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gd9CK-0001wi-SH
	for grub-devel@gnu.org; Thu, 26 Oct 2006 13:39:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gd9CG-0001sU-2a
	for grub-devel@gnu.org; Thu, 26 Oct 2006 13:39:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gd9CF-0001sR-Uu
	for grub-devel@gnu.org; Thu, 26 Oct 2006 13:39:16 -0400
Received: from [80.190.231.112] (helo=khepri.openbios.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Gd9CF-00032X-T6
	for grub-devel@gnu.org; Thu, 26 Oct 2006 13:39:16 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.63)
	(envelope-from <stepan@openbios.org>) id 1Gd9CC-0002mm-1U
	for grub-devel@gnu.org; Thu, 26 Oct 2006 19:39:12 +0200
Date: Thu, 26 Oct 2006 19:39:12 +0200
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061026173911.GA9454@coresystems.de>
References: <1161796417.26235.28.camel@em2.my.own.domain>
	<87pscgwawa.fsf@xs4all.nl> <20061025193148.GA2897@saphi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20061025193148.GA2897@saphi>
X-Operating-System: Linux 2.6.18-rc5-1.5-default on an x86_64
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: [Fwd: Re: [LinuxBIOS] grub2 as payload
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
X-List-Received-Date: Thu, 26 Oct 2006 17:39:21 -0000

* Tristan Gingold <tgingold@free.fr> [061025 21:31]:
> > Right, it should not be that hard to add an IDE driver.  You only have
> > to focus on IDE driver development, not too much on integrating it
> > into GRUB.

> If you are interested, I have written an IDE driver for grub.  Not complete
> but working.

Is this available for download somewhere?

There's a pretty complete IDE driver written by Jens Axboe in OpenBIOS, but 
it would need porting to grub2.

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


