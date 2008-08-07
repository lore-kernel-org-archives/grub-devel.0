Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR4sM-0001BO-Uw
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 08:45:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR4sL-0001B3-CN
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:45:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR4sI-0001AG-7q
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:45:53 -0400
Received: from [199.232.76.173] (port=52064 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR4sI-0001AD-1H
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:45:50 -0400
Received: from khepri.openbios.org ([80.190.231.112]:59918)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@coresystems.de>) id 1KR4sH-0006CM-CO
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:45:49 -0400
Received: from dslb-088-066-005-233.pools.arcor-ip.net ([88.66.5.233]
	helo=[192.168.0.27])
	by khepri.openbios.org with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.69) (envelope-from <stepan@coresystems.de>)
	id 1KR4re-0005iI-Lm
	for grub-devel@gnu.org; Thu, 07 Aug 2008 14:45:10 +0200
Message-ID: <489AEE76.4020801@coresystems.de>
Date: Thu, 07 Aug 2008 14:45:42 +0200
From: Stefan Reinauer <stepan@coresystems.de>
Organization: coresystems GmbH
User-Agent: Thunderbird 2.0.0.16 (Macintosh/20080707)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080807123934.GA11577@thorin>
In-Reply-To: <20080807123934.GA11577@thorin>
X-Enigmail-Version: 0.95.6
OpenPGP: id=3134D111
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: equivalent of cvsignore?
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
X-List-Received-Date: Thu, 07 Aug 2008 12:45:53 -0000

Robert Millan wrote:
> Every time I run "svn st" on an unclean dir, I see something like:
>
> ?      10_windows
> ?      unicode.pff
> ?      40_custom
> ?      ascii.pff
> ?      grub-pe2elf
>
> and the list keeps growing.  Apparently, the CVS migration converted existing
> .cvsignore to something equivalent in SVN, and this doesn't affect new files.
>
> Any idea what to do about them?
>
>   
You need to do this via the svn property svn:ignore. See
http://svnbook.red-bean.com/nightly/de/svn.advanced.props.html


-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/
Registergericht: Amtsgericht Freiburg • HRB 7656
Geschäftsführer: Stefan Reinauer • Ust-IdNr.: DE245674866



