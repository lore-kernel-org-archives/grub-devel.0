Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEc3u-0006XS-Bq
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2008 22:02:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEc3r-0006VC-MF
	for grub-devel@gnu.org; Mon, 14 Jan 2008 22:01:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEc3o-0006Tz-Vp
	for grub-devel@gnu.org; Mon, 14 Jan 2008 22:01:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEc3o-0006Ts-FM
	for grub-devel@gnu.org; Mon, 14 Jan 2008 22:01:56 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JEc3o-0002DU-1Q
	for grub-devel@gnu.org; Mon, 14 Jan 2008 22:01:56 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 14 Jan 2008 22:01:55 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 3115E618FE1;
	Mon, 14 Jan 2008 22:01:54 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Patrick Georgi <patrick@georgi-clan.de>
In-Reply-To: <fmavb2$kp5$3@ger.gmane.org>
References: <fmavb2$kp5$3@ger.gmane.org>
Content-Type: text/plain
Date: Mon, 14 Jan 2008 22:01:53 -0500
Message-Id: <1200366113.5206.1.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: Using GRUB2 with CoreBoot (formerly known as LinuxBIOS) 3/3:
	grub-mkimage should create streamable ELFs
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
X-List-Received-Date: Tue, 15 Jan 2008 03:02:00 -0000

Hello!

On Sat, 2008-01-12 at 18:02 +0000, Patrick Georgi wrote:
> Hi,
> 
> third installment in my mini-series - the fourth one vanished on the way.
> 
> Move segment table to the beginning of the ELF image, so it can be used 
> while parsing the rest. There was some patch for this on this list 
> already (http://www.mail-archive.com/grub-devel@gnu.org/msg03547.html), 
> which might help as inspiration.

Maybe you meant to attach a patch?

I'd be interested to try changes to grub-mkimage on PowerPC.

-- 
Regards,
Pavel Roskin


