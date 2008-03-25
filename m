Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Je3yv-0005zk-FY
	for mharc-grub-devel@gnu.org; Tue, 25 Mar 2008 03:54:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Je3yt-0005xr-Hv
	for grub-devel@gnu.org; Tue, 25 Mar 2008 03:54:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Je3ys-0005wU-Jd
	for grub-devel@gnu.org; Tue, 25 Mar 2008 03:54:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Je3ys-0005w5-21
	for grub-devel@gnu.org; Tue, 25 Mar 2008 03:54:02 -0400
Received: from mx3.rz.ruhr-uni-bochum.de ([134.147.64.33])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <greffrath@leat.rub.de>) id 1Je3yr-0003pC-E0
	for grub-devel@gnu.org; Tue, 25 Mar 2008 03:54:01 -0400
X-Queued: (qmail 1140 invoked by uid 271); 25 Mar 2008 07:27:19 -0000
X-Qmailscanner: from 134.147.252.214 by mx3.rz.ruhr-uni-bochum.de
	(envelope-from <greffrath@leat.rub.de>,
	uid 80) with qmail-scanner-2.01 (sophie: 3.05/2.71/4.27.  
	Clear:RC:1(134.147.252.214):. 
	Processed in 0.035382 secs); 25 Mar 2008 07:27:19 -0000
Received: from router.leat.ruhr-uni-bochum.de (134.147.252.214)
	by mx3.rz.ruhr-uni-bochum.de with SMTP; 25 Mar 2008 07:27:19 -0000
Received: from [134.147.55.45] (frodo.leat.ruhr-uni-bochum.de [134.147.55.45])
	by router.leat.ruhr-uni-bochum.de (8.12.2/8.12.2/SuSE Linux 0.6)
	with ESMTP id m2P7YN1l013651; Tue, 25 Mar 2008 08:34:23 +0100
Message-ID: <47E8A979.8080009@leat.rub.de>
Date: Tue, 25 Mar 2008 08:27:53 +0100
From: Fabian Greffrath <greffrath@leat.rub.de>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080228104156.GJ350@thorin>
	<47C69F1D.9090405@leat.rub.de>	<20080228170738.GB26926@thorin>
	<47C7C349.6040303@leat.rub.de>	<20080303210656.GD22431@thorin>
	<47CE91CC.5010603@leat.rub.de>	<20080319143815.GA885@thorin>
	<47E12ED2.2000302@leat.rub.de>	<20080319161025.GA4572@thorin>
	<47E2363B.3020509@leat.rub.de> <20080320103626.GA10347@thorin>
In-Reply-To: <20080320103626.GA10347@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Re: [NEW PATCH] os-prober output parser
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
X-List-Received-Date: Tue, 25 Mar 2008 07:54:03 -0000

Robert Millan schrieb:
> and please include a ChangeLog entry.  As far as I'm concerned, there's nothing
> else missing.

Fine! However, should the script utilize the 'which' command or not?

-- 
Dipl.-Phys. Fabian Greffrath

Ruhr-Universität Bochum
Lehrstuhl für Energieanlagen und Energieprozesstechnik (LEAT)
Universitätsstr. 150, IB 3/134
D-44780 Bochum

Telefon: +49 (0)234 / 32-26334
Fax:     +49 (0)234 / 32-14227
E-Mail:  greffrath@leat.ruhr-uni-bochum.de


