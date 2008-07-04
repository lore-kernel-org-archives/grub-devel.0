Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEmDB-0000gq-Bs
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 10:24:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEmDA-0000gO-4w
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:24:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEmD9-0000fq-21
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:24:31 -0400
Received: from [199.232.76.173] (port=53008 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEmD8-0000fn-RS
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:24:30 -0400
Received: from aybabtu.com ([69.60.117.155]:43654)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KEmD8-0002Fo-Gx
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:24:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KEm97-0001Oh-GY
	for grub-devel@gnu.org; Fri, 04 Jul 2008 16:20:21 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KEmCW-0000uw-Gc
	for grub-devel@gnu.org; Fri, 04 Jul 2008 16:23:52 +0200
Date: Fri, 4 Jul 2008 16:23:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080704142352.GD2663@thorin>
References: <1214954927.9353.91.camel@localhost>
	<20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost>
	<20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost>
	<ca0f59980807032349w600fba75ncf58f8302d0052cd@mail.gmail.com>
	<1215167690.26019.78.camel@localhost>
	<20080704140456.GA2663@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080704140456.GA2663@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Fri, 04 Jul 2008 14:24:32 -0000

On Fri, Jul 04, 2008 at 04:04:56PM +0200, Robert Millan wrote:
> 
> If this is really to be considered a problem, we might as well be conservative
> in both grub-probe and real GRUB, and reject unknown flags.  Not a big deal,
> since unknown flags aren't really going to use their "experimental" status
> untill mainstream distributions support them, and this includes GRUB.

I meant "to lose" rather than "to use"

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


