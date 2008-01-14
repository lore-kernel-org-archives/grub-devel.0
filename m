Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEQLt-0005bM-6B
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2008 09:31:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEQLs-0005ZW-19
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:31:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEQLq-0005WK-Ip
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:31:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEQLq-0005W9-FT
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:31:46 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEQLq-0007Qb-8D
	for grub-devel@gnu.org; Mon, 14 Jan 2008 09:31:46 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEQLo-0002tf-Uj
	for grub-devel@gnu.org; Mon, 14 Jan 2008 15:31:45 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEQKQ-0007O4-OS
	for grub-devel@gnu.org; Mon, 14 Jan 2008 15:30:18 +0100
Date: Mon, 14 Jan 2008 15:30:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080114143018.GA28183@thorin>
References: <20080113194543.GA20623@thorin> <1200320257.13534.1.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1200320257.13534.1.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] portable exit() in IEEE-1275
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
X-List-Received-Date: Mon, 14 Jan 2008 14:31:48 -0000

On Mon, Jan 14, 2008 at 09:17:37AM -0500, Pavel Roskin wrote:
> 
> On Sun, 2008-01-13 at 20:45 +0100, Robert Millan wrote:
> > This patch reimplements grub_exit() portably as a wrapper.  The exit
> > client service is defined in IEEE-1275.
> > 
> > Anyway, just to be sure: Please, can someone test my patch to check it
> > won't break on Apple, IBM... ?
> 
> Works fine on PowerMac G3.  Looks much better.  Instead of the scary
> trap message with addresses and registers, grub exits with "EXIT called
> ok".

Thanks.  I just checked that in.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


