Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCLTt-0002nJ-Bu
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 15:55:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCLTr-0002mb-Ho
	for grub-devel@gnu.org; Tue, 08 Jan 2008 15:55:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCLTm-0002kh-5u
	for grub-devel@gnu.org; Tue, 08 Jan 2008 15:55:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCLTm-0002kZ-0P
	for grub-devel@gnu.org; Tue, 08 Jan 2008 15:55:22 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCLTl-0006aG-Qv
	for grub-devel@gnu.org; Tue, 08 Jan 2008 15:55:22 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCLTh-0002fh-HA
	for grub-devel@gnu.org; Tue, 08 Jan 2008 21:55:18 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCLSH-0006KI-Aw
	for grub-devel@gnu.org; Tue, 08 Jan 2008 21:53:49 +0100
Date: Tue, 8 Jan 2008 21:53:49 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108205349.GA24202@thorin>
References: <1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin>
	<1199808430.7970.2.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199808430.7970.2.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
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
X-List-Received-Date: Tue, 08 Jan 2008 20:55:27 -0000

On Tue, Jan 08, 2008 at 05:07:10PM +0100, Martin Braure de Calignon wrote:
> > 
> > Please try attached patch and report (note: this is unrelated to the parser
> > error Bean fixed;  the parser error simply makes the real problem in your
> > setup go away unnoticed).
> 
> my previous post was for this patch testing

Good.  Could you also try the other one and run:

  grub-probe --target=type /usr/...../unifont.pff ?

It should tell you that you need lvm.  update-grub can use that to add
conditional "insmod lvm" calls.  I think that'd be the right way to solve it.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


