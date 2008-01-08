Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCO00-0003Wc-07
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 18:36:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCNzy-0003V5-OT
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:36:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCNzt-0003QT-Uu
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:36:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCNzt-0003QL-RS
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:36:41 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCNzt-0005rP-Hs
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:36:41 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCNzq-0002xo-Nu
	for grub-devel@gnu.org; Wed, 09 Jan 2008 00:36:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCNyJ-0002ml-Qh
	for grub-devel@gnu.org; Wed, 09 Jan 2008 00:35:03 +0100
Date: Wed, 9 Jan 2008 00:35:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108233503.GA10662@thorin>
References: <20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower>
	<20080108214449.GA630@thorin>
	<1199832777.7043.8.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199832777.7043.8.camel@localhost.localdomain>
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
X-List-Received-Date: Tue, 08 Jan 2008 23:36:47 -0000

On Tue, Jan 08, 2008 at 11:52:57PM +0100, Martin Braure de Calignon wrote:
> 
> With your second patch, executing :
> 
> grub-probe --target=type /usr/share/grub/unicode.pff 
> output :
> lvm
> 
> So it seems to gives correct output (but I have only unicode.pff not
> unifont.pff)
> 
> So I think it's great :-)

Great.  When I have a minute I'll polish that patch and eventually will
be checked in.

Thanks

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


