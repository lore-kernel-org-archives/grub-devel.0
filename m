Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSxPZ-0005CY-Fw
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 13:48:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSxPY-0005AS-71
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:48:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSxPT-000506-BP
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:48:43 -0500
Received: from [199.232.76.173] (port=40564 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSxPT-0004zq-79
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:48:39 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:49598 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NSxPS-0004Pm-OI
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:48:39 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxPR-0000z2-5B
	for grub-devel@gnu.org; Thu, 07 Jan 2010 19:48:37 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxPQ-0003Br-B9
	for grub-devel@gnu.org; Thu, 07 Jan 2010 19:48:36 +0100
Date: Thu, 7 Jan 2010 19:48:36 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107184836.GB12029@thorin>
References: <d019d53c0911102000ycbd0100ncdb495b1bccf650c@mail.gmail.com>
	<d019d53c0911120816x5f8e89cap915f262c4a30252f@mail.gmail.com>
	<1258058194.4779.6.camel@fz.local> <4AFDE128.6050408@gmail.com>
	<20091114153519.GA7084@thorin> <1258233091.2749.2.camel@fz.local>
	<20091115111024.GB25752@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091115111024.GB25752@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Re: Bug in read_handler_list (autoloading) ???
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
X-List-Received-Date: Thu, 07 Jan 2010 18:48:44 -0000

On Sun, Nov 15, 2009 at 12:10:24PM +0100, Robert Millan wrote:
> On Sat, Nov 14, 2009 at 10:11:31PM +0100, Felix Zielcke wrote:
> > Am Samstag, den 14.11.2009, 16:35 +0100 schrieb Robert Millan:
> > > On Fri, Nov 13, 2009 at 11:43:52PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > > > Why are all handlers are removed on normal.mod unload? If user e.g.
> > > > relies on special terminal he may lose terminal completely. I would say
> > > > it's better not to touch already loaded modules. I temporarily unmerged
> > > > it from experimental. We can remerge it once issues are fixed
> > > 
> > > Did you unmerge Felix' fix, or the original prefix move fix?
> > 
> > I didn't commit my fix.
> > He reverted your original merge of this.
> 
> Ok, then if there are no objections I'll remerge without the handler bits.

Merged into trunk now, without the handler bits and with command.lst fixes by
Vladimir.  Thanks to all for your feedback on resolving this.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


