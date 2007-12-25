Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J77ma-0007iF-5p
	for mharc-grub-devel@gnu.org; Tue, 25 Dec 2007 06:17:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J77mX-0007hX-PW
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:17:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J77mW-0007h3-S0
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:17:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J77mW-0007h0-PP
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:17:08 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J77mW-0003LW-Cp
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:17:08 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J77mU-0005nL-Ou
	for grub-devel@gnu.org; Tue, 25 Dec 2007 12:17:07 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J77mB-0006d4-EP
	for grub-devel@gnu.org; Tue, 25 Dec 2007 12:16:47 +0100
Date: Tue, 25 Dec 2007 12:16:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071225111647.GB22389@thorin>
References: <20071223210936.GA27776@thorin>
	<200712242046.29638.okuji@enbug.org>
	<20071225092618.GB10985@thorin>
	<200712251127.56197.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200712251127.56197.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] colored menu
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
X-List-Received-Date: Tue, 25 Dec 2007 11:17:10 -0000

On Tue, Dec 25, 2007 at 11:27:56AM +0100, Yoshinori K. Okuji wrote:
> > > Anyway, this will be a temporary hack, right?
> >
> > No, not really.  That patch will be necessary when colors can be modified
> > in grub.cfg, too.  The only difference will be that it'll only act based on
> > user input.
> >
> > I plan to implement user input too, just not right now.  In the meantime
> > it'd be nice to have this feature in CVS.  If you like 0x07 / 0x70 more
> > than 0x13 / 0x1f, we can have that as default so that distributors (/me
> > puts debian hat) can change it easily?
> 
> It is okay for me.

Ok, committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


