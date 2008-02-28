Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUfzb-0006WR-KI
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 05:27:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUfza-0006W2-1l
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:27:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUfzX-0006VG-1U
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:27:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUfzW-0006VB-TN
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:27:54 -0500
Received: from mx3.rz.ruhr-uni-bochum.de ([134.147.64.33])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <greffrath@leat.rub.de>) id 1JUfzW-00072B-FC
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:27:54 -0500
X-Queued: (qmail 18671 invoked by uid 271); 28 Feb 2008 10:27:46 -0000
X-Qmailscanner: from 134.147.252.214 by mx3.rz.ruhr-uni-bochum.de
	(envelope-from <greffrath@leat.rub.de>,
	uid 80) with qmail-scanner-2.01 (sophie: 3.05/2.71/4.27.  
	Clear:RC:1(134.147.252.214):. 
	Processed in 0.050138 secs); 28 Feb 2008 10:27:46 -0000
Received: from router.leat.ruhr-uni-bochum.de (134.147.252.214)
	by mx3.rz.ruhr-uni-bochum.de with SMTP; 28 Feb 2008 10:27:46 -0000
Received: from [134.147.55.45] (frodo.leat.ruhr-uni-bochum.de [134.147.55.45])
	by router.leat.ruhr-uni-bochum.de (8.12.2/8.12.2/SuSE Linux 0.6)
	with ESMTP id m1SAXa1l002942
	for <grub-devel@gnu.org>; Thu, 28 Feb 2008 11:33:37 +0100
Message-ID: <47C68CBD.8020601@leat.rub.de>
Date: Thu, 28 Feb 2008 11:28:13 +0100
From: Fabian Greffrath <greffrath@leat.rub.de>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <47B32029.200@leat.rub.de>
	<20080213193534.GA28711@thorin>	<47B3FCEC.6020107@leat.rub.de>
	<20080217134219.GB15576@thorin>	<47BEDCE2.3000301@leat.rub.de>
	<47BEEC03.9050902@leat.rub.de>	<20080224152237.GB25984@thorin>
	<47C28F0D.7090703@leat.rub.de>	<20080225142009.GJ14597@thorin>
	<47C66239.9020709@leat.rub.de> <20080228101000.GA350@thorin>
In-Reply-To: <20080228101000.GA350@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: [NEW PATCH] Add option to grub-probe to accept system devices
 as arguments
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
X-List-Received-Date: Thu, 28 Feb 2008 10:27:58 -0000

Robert Millan schrieb:
> Committed.

Great, thanks!

Now let's get support for os-prober output parsing.


-- 
Dipl.-Phys. Fabian Greffrath

Ruhr-Universität Bochum
Lehrstuhl für Energieanlagen und Energieprozesstechnik (LEAT)
Universitätsstr. 150, IB 3/134
D-44780 Bochum

Telefon: +49 (0)234 / 32-26334
Fax:     +49 (0)234 / 32-14227
E-Mail:  greffrath@leat.ruhr-uni-bochum.de


