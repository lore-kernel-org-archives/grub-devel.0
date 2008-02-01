Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKy67-00077V-V3
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 10:46:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKy66-00075h-CF
	for grub-devel@gnu.org; Fri, 01 Feb 2008 10:46:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKy64-00072q-Dh
	for grub-devel@gnu.org; Fri, 01 Feb 2008 10:46:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKy64-00072b-4b
	for grub-devel@gnu.org; Fri, 01 Feb 2008 10:46:32 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKy63-0005tP-Q4
	for grub-devel@gnu.org; Fri, 01 Feb 2008 10:46:31 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKy5x-0000It-Ec
	for grub-devel@gnu.org; Fri, 01 Feb 2008 16:46:25 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKy4U-0002AK-0l
	for grub-devel@gnu.org; Fri, 01 Feb 2008 16:44:54 +0100
Date: Fri, 1 Feb 2008 16:44:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080201154453.GA7784@thorin>
References: <20080130232646.GA25637@nubol.oskuro.net>
	<20080131105522.GD10889@thorin> <20080131191215.GA27276@thorin>
	<20080131210539.GA18986@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080131210539.GA18986@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: powerpc fixes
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
X-List-Received-Date: Fri, 01 Feb 2008 15:46:34 -0000

On Thu, Jan 31, 2008 at 10:05:39PM +0100, Robert Millan wrote:
> On Thu, Jan 31, 2008 at 08:12:15PM +0100, Robert Millan wrote:
> > On Thu, Jan 31, 2008 at 11:55:22AM +0100, Robert Millan wrote:
> > > > diff -Nuar grub2-1.95+20080128/conf/powerpc-ieee1275.mk buildd/grub2-1.95+20080128/conf/powerpc-ieee1275.mk
> > > > --- grub2-1.95+20080128/conf/powerpc-ieee1275.mk	2008-01-27 22:44:02.000000000 +0000
> > > > +++ buildd/grub2-1.95+20080128/conf/powerpc-ieee1275.mk	2008-01-30 22:45:59.000000000 +0000
> > 
> > This should handle the .rmk part of the problem.  It does also cleanup
> > some things and get rid of unused variables.
> > 
> > Please can you test?
> 
> New patch, hopefuly working for everyone now.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


