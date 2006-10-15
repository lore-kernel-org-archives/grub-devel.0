Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GZ7xI-0008Jm-GO
	for mharc-grub-devel@gnu.org; Sun, 15 Oct 2006 11:31:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GZ7xH-0008HP-Ed
	for grub-devel@gnu.org; Sun, 15 Oct 2006 11:31:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GZ7xG-0008Ex-DR
	for grub-devel@gnu.org; Sun, 15 Oct 2006 11:31:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1GZ7xG-0008Ee-4d; Sun, 15 Oct 2006 11:31:10 -0400
Received: from [80.190.231.112] (helo=khepri.openbios.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52)
	id 1GZ86B-0007fr-0R; Sun, 15 Oct 2006 11:40:23 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.63)
	(envelope-from <stepan@openbios.org>)
	id 1GZ7xA-0003QJ-KO; Sun, 15 Oct 2006 17:31:04 +0200
Date: Sun, 15 Oct 2006 17:31:04 +0200
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061015153104.GA12994@coresystems.de>
References: <200610151651.32868.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200610151651.32868.okuji@enbug.org>
X-Operating-System: Linux 2.6.18-rc5-1.5-default on an x86_64
User-Agent: Mutt/1.5.13 (2006-08-11)
Cc: bug-grub@gnu.org
Subject: Re: GRUB 1.95 is released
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
X-List-Received-Date: Sun, 15 Oct 2006 15:31:11 -0000

* Yoshinori K. Okuji <okuji@enbug.org> [061015 16:51]:
> * Number partitions from 1 instead of 0. For instance, the first
>   partition of "hd0" is now "hd0,1" but not "hd0,0".
 
Hm. What's the reason for being inconsistent here?

If changing the partition naming scheme, I would have thought it'd
become hd1,1. But why is the first disk 0 and the first partition 1?

Using Linux style names might make sense as well... hda1,...

Regards,
Stefan

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


