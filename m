Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI5f0-0006G3-T1
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 12:14:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI5ez-0006EN-ED
	for grub-devel@gnu.org; Thu, 24 Jan 2008 12:14:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI5ey-0006DB-0D
	for grub-devel@gnu.org; Thu, 24 Jan 2008 12:14:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI5ex-0006Cw-Mw
	for grub-devel@gnu.org; Thu, 24 Jan 2008 12:14:39 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JI5ex-0003TN-Rd
	for grub-devel@gnu.org; Thu, 24 Jan 2008 12:14:40 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JI5ej-0007ys-V3
	for grub-devel@gnu.org; Thu, 24 Jan 2008 18:14:27 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JI5cU-000529-Qw
	for grub-devel@gnu.org; Thu, 24 Jan 2008 18:12:06 +0100
Date: Thu, 24 Jan 2008 18:12:06 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080124171206.GA1515@thorin>
References: <fmtfdf$ano$1@ger.gmane.org>
	<ca0f59980801221058u7472148g236121871a0d40db@mail.gmail.com>
	<fn7p5q$77r$1@ger.gmane.org>
	<ca0f59980801230831y118c9064hb394f264d49509db@mail.gmail.com>
	<fn8ga3$urg$1@ger.gmane.org> <87myqvzkqk.fsf@xs4all.nl>
	<fna6pi$jlr$1@ger.gmane.org> <20080124143306.GB8248@thorin>
	<20080124145317.GA9385@thorin> <1201193272.334.2.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201193272.334.2.camel@k9.localnet>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken in
	grub2)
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
X-List-Received-Date: Thu, 24 Jan 2008 17:14:41 -0000

On Thu, Jan 24, 2008 at 08:47:52AM -0800, walt wrote:
> 
> On Thu, 2008-01-24 at 15:53 +0100, Robert Millan wrote:
> > Btw, if you put that kernel image somewhere, chances are higher that someone
> > gives it a try...
> 
> http://rapidshare.com/files/86269193/netbsd.html

Ouch, what an horrid download site :-)

Here, I put it at debian webserver for the convenience of others:

  http://people.debian.org/~rmh/grub/multiboot_netbsd.gz

> grub2 will certainly get fixed faster if one of you does the fixing :o)

This issue in particular is not very high priority for me.  I'd like to look
at it, but other things go first in my list.  If noone else picks this up, it
means the fastest way is if you help us by providing a patch ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


