Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAmA1-0007Tf-Ac
	for mharc-grub-devel@gnu.org; Fri, 04 Jan 2008 08:00:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAm9y-0007Qk-G8
	for grub-devel@gnu.org; Fri, 04 Jan 2008 08:00:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAm9s-0007KG-K3
	for grub-devel@gnu.org; Fri, 04 Jan 2008 08:00:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAm9r-0007Jo-VQ
	for grub-devel@gnu.org; Fri, 04 Jan 2008 08:00:20 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JAm9p-0002YD-CQ
	for grub-devel@gnu.org; Fri, 04 Jan 2008 08:00:19 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JAm7F-0000dR-JR
	for grub-devel@gnu.org; Fri, 04 Jan 2008 13:57:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JAm4e-000278-3g
	for grub-devel@gnu.org; Fri, 04 Jan 2008 13:54:56 +0100
Date: Fri, 4 Jan 2008 13:54:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080104125456.GA7996@thorin>
References: <1199140655.7332.15.camel@dv> <20071231233451.GA6782@thorin>
	<20080102014604.mokv4nr54w48kcg0@webmail.spamcop.net>
	<20080102103218.GB4295@thorin>
	<20080103030917.jl75lsuhkc8gk4w8@webmail.spamcop.net>
	<20080103121112.GB6169@thorin>
	<20080103102846.mhnl7v6xw4ksk48k@webmail.spamcop.net>
	<20080103155734.GA25410@thorin>
	<20080103112301.a1rs2lyk0oc8wsws@webmail.spamcop.net>
	<20080104123224.GA6657@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080104123224.GA6657@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Testing on PowerMac G4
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
X-List-Received-Date: Fri, 04 Jan 2008 13:00:27 -0000

On Fri, Jan 04, 2008 at 01:32:24PM +0100, Robert Millan wrote:
>   (we already work this out mostly by heuristics e.g. see my commit in
>   2007-10-07).

Erm sorry, this part is not accurate.  What I mean is that we use heuristics
when firmware is buggy and its /memory/available OFW path doesn't represent
actual memory availability.  This is probably the case here.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


