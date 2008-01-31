Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKY8K-00028k-Vz
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 07:03:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKY8J-00027Z-S8
	for grub-devel@gnu.org; Thu, 31 Jan 2008 07:03:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKY8F-00022a-4x
	for grub-devel@gnu.org; Thu, 31 Jan 2008 07:03:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKY8E-00022Q-WD
	for grub-devel@gnu.org; Thu, 31 Jan 2008 07:03:03 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKY8F-0004ZM-3S
	for grub-devel@gnu.org; Thu, 31 Jan 2008 07:03:03 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JKY7k-00065c-Nb; Thu, 31 Jan 2008 13:02:33 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JKY4F-0003f3-FG; Thu, 31 Jan 2008 12:58:55 +0100
Date: Thu, 31 Jan 2008 12:58:55 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Fabian Greffrath <greffrath@leat.rub.de>
Message-ID: <20080131115855.GA13960@thorin>
References: <479450A9.90601@leat.rub.de> <20080121112448.GD7378@thorin>
	<47948422.8000208@leat.rub.de> <20080121121828.GA9244@thorin>
	<4795B435.20102@leat.rub.de> <20080122124642.GC2017@thorin>
	<4795EC4D.5020207@leat.rub.de> <47A05477.5030300@leat.rub.de>
	<20080130194854.GA2143@thorin> <47A1877D.7020009@leat.rub.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47A1877D.7020009@leat.rub.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>, 462218@bugs.debian.org,
	Otavio Salvador <otavio@debian.org>
Subject: Re: Bug#461442: detection of other OSes in update-grub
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
X-List-Received-Date: Thu, 31 Jan 2008 12:03:08 -0000

On Thu, Jan 31, 2008 at 09:31:57AM +0100, Fabian Greffrath wrote:
> Robert Millan schrieb:
> >Suggestions?
> 
> For the time being I could duplicate the convert() function from 
> Debian's grub-installer to convert the device names.
> 
> However, I believe that there are plenty of cases in which you could use 
> a generic device name conversion tool...

Sorry, I got confused.  The generic linux-device / grub-drive conversion tool
is no problem.  I think it's fine to add it.

The problem is if you need grub-probe to work with an input different than
a filesystem path.

If you want the former, feel free to send a patch to grub-devel.  For the
latter, look at my questions and send some feedback.

Or, if nobody wants to send feedback, I guess I'll have to propose something
myself.  But I prefer if this is discussed (given that we have time).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


