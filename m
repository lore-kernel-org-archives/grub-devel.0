Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQoHC-0007OI-8e
	for mharc-grub-devel@gnu.org; Fri, 01 Jan 2010 15:39:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQoH9-0007Ld-DK
	for grub-devel@gnu.org; Fri, 01 Jan 2010 15:39:11 -0500
Received: from [199.232.76.173] (port=39984 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQoH7-0007KW-UH
	for grub-devel@gnu.org; Fri, 01 Jan 2010 15:39:09 -0500
Received: from static-104-36.blueline.mg ([41.204.104.36]:35572
	helo=mail.blueline.mg) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mihamina@gulfsat.mg>) id 1NQoH7-00045n-6y
	for grub-devel@gnu.org; Fri, 01 Jan 2010 15:39:09 -0500
Received: from localhost (spamassassin.malagasy.com [41.204.104.47])
	by mail.blueline.mg (Postfix) with ESMTP id 6B2BBFA20
	for <grub-devel@gnu.org>; Fri,  1 Jan 2010 23:05:52 +0300 (EAT)
X-Virus-Scanned: par antivirus.malagasy.com
X-Spam-Score: -1.128
Received: from mail.blueline.mg ([41.204.104.38])
	by localhost (spamassassin.malagasy.com [41.204.104.47]) (amavisd-new,
	port 10024) with ESMTP id 1FjBJ2bbXfTs for <grub-devel@gnu.org>;
	Fri,  1 Jan 2010 23:09:38 +0300 (EAT)
Received: from pbmiha.malagasy.com (freedsl-1.blueline.mg [41.204.101.82])
	by mail.blueline.mg (Postfix) with ESMTP id 805B8FA1D
	for <grub-devel@gnu.org>; Fri,  1 Jan 2010 23:05:46 +0300 (EAT)
Received: from localhost ([127.0.0.1] helo=pbmiha.malagasy.com)
	by pbmiha.malagasy.com with esmtp (Exim 4.69)
	(envelope-from <mihamina@gulfsat.mg>) id 1NQnka-0005jo-27
	for grub-devel@gnu.org; Fri, 01 Jan 2010 23:05:32 +0300
Date: Fri, 1 Jan 2010 23:05:31 +0300
From: Mihamina Rakotomandimby <mihamina@gulfsat.mg>
To: grub-devel@gnu.org
Message-ID: <20100101230531.540b4f22@pbmiha.malagasy.com>
Organization: Gulfsat
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
X-Greylist: delayed 1990 seconds by postgrey-1.27 at monty-python;
	Fri, 01 Jan 2010 15:39:00 EST
Subject: revert in grub2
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
X-List-Received-Date: Fri, 01 Jan 2010 20:39:11 -0000

Manao ahoana, Hello, Bonjour,

How to reproduce the "revert" LILO feature with GRUB2?

I believe everyone here knows what it is, but a quick explanation for
those not knowing:
With LILO, I can setup a default image to boot on.
But, I also can setup the next entry to boot on, that may be different
to the default one.
After that first following boot, the default entry will be used.

What usage? 
It is usefull for me when testing a kernel on a remote
server. I set the default to a reliable boot image. I set the "revert"
to the testing one. I boot: it boots on the "revert" one.
If it ever doesnt boot, I initiate a hard reboot (electric cutoff) and
then it boots on the safe one.

I play with LILO just for that feature, I would like to switch to GRUB.

Misaotra, Thanks, Merci.

-- 
       Architecte Informatique chez Blueline/Gulfsat:
    Administration Systeme, Recherche & Developpement
                +261 34 29 155 34 / +261 33 11 207 36


