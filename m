Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4Mun-00020v-UT
	for mharc-grub-devel@gnu.org; Thu, 05 Jun 2008 17:22:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4Mul-00020C-Ee
	for grub-devel@gnu.org; Thu, 05 Jun 2008 17:22:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4Mui-0001zu-Af
	for grub-devel@gnu.org; Thu, 05 Jun 2008 17:22:31 -0400
Received: from [199.232.76.173] (port=55831 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4Mui-0001zo-6T
	for grub-devel@gnu.org; Thu, 05 Jun 2008 17:22:28 -0400
Received: from khepri.openbios.org ([80.190.231.112]:55086)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@coresystems.de>) id 1K4Muh-00064d-TG
	for grub-devel@gnu.org; Thu, 05 Jun 2008 17:22:28 -0400
Received: from dslb-088-066-039-205.pools.arcor-ip.net ([88.66.39.205]
	helo=[192.168.0.27])
	by khepri.openbios.org with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.69) (envelope-from <stepan@coresystems.de>)
	id 1K4MuT-0006AZ-At
	for grub-devel@gnu.org; Thu, 05 Jun 2008 23:22:13 +0200
Message-ID: <48485910.8040504@coresystems.de>
Date: Thu, 05 Jun 2008 23:22:24 +0200
From: Stefan Reinauer <stepan@coresystems.de>
Organization: coresystems GmbH
User-Agent: Thunderbird 2.0.0.14 (Macintosh/20080421)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1212598032.15804.9.camel@dv>
	<4848025A.9010302@gmx.de>	<200806052201.42032.plr.vincent@gmail.com>
	<20080605205353.GA13515@thorin>
In-Reply-To: <20080605205353.GA13515@thorin>
X-Enigmail-Version: 0.95.6
OpenPGP: id=3134D111
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Floating point usage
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
X-List-Received-Date: Thu, 05 Jun 2008 21:22:32 -0000

Robert Millan wrote:
> Why would i386-linuxbios and i386-ieee1275 need libgcc but i386-pc don't?
> IIRC the tendency is that CISC platforms tend not to need libgcc for floating
> point but RISC ones do.  Did I make a mistake on these two ports?
>   
Those platforms require libgcc even for double precision integer
divisions. It's a bit nasty.


-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/
Registergericht: Amtsgericht Freiburg • HRB 7656
Geschäftsführer: Stefan Reinauer • Ust-IdNr.: DE245674866



