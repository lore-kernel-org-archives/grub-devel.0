Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlkyE-000195-9G
	for mharc-grub-devel@gnu.org; Tue, 15 Apr 2008 09:13:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlkyA-00016x-Ds
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:13:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jlky8-00015L-Hz
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:13:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jlky8-000159-ET
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:13:04 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jlky7-0008Jo-Vj
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:13:04 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jlky0-0004l5-An
	for grub-devel@gnu.org; Tue, 15 Apr 2008 15:12:56 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jlkxg-0005eU-Ai
	for grub-devel@gnu.org; Tue, 15 Apr 2008 15:12:36 +0200
Date: Tue, 15 Apr 2008 15:12:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080415131236.GA21548@thorin>
References: <1JhPUa-0XNW4m0@fwd35.aul.t-online.de>
	<20080413103939.GB19533@thorin> <48026C18.1090106@t-online.de>
	<20080414120032.GA24443@thorin>
	<1JlOrY-1BZxNA0@fwd28.aul.t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1JlOrY-1BZxNA0@fwd28.aul.t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Tue, 15 Apr 2008 13:13:06 -0000

On Mon, Apr 14, 2008 at 03:36:48PM +0200, Christian Franke wrote:
> Robert Millan wrote:
> > 
> > Alternatively, why don't you convert PE to ELF somewhere in util/ or
> > so?  See how the EFI port handles the reverse conversion (the ia64
> > patch adds more of this).
> > 
> 
> I already have such a tool (based on objcopy with a small fix for
> PE->ELF added). See this thread:
> http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00174.html

I understand that it may be difficult to fix this in a way the binutils
maintainers will accept, but in your own words (from that thread), the
alternative of fixing it in GRUB is a workaround.

GRUB (and specially this part of GRUB) is very constrained in size.  A few
bytes can make the difference between safely embedding core.img in the post-MBR
area or jumping directly to a hard-coded offset in your filesystem.  I think
you should really try either fixing BFD or working around the problem somewhere
else (the runtime ELF loader seems like the worst of all the options to me).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


