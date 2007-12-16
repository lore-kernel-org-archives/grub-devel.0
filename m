Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3wNJ-0004Ze-Fa
	for mharc-grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3wNH-0004Xa-Ef
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3wNF-0004VI-Ly
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3wNF-0004Uz-H1
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:53 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J3wNE-00005w-Pt
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:53 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J3wN7-0003tL-MZ
	for grub-devel@gnu.org; Sun, 16 Dec 2007 17:29:51 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J3wMH-0004WV-8s
	for grub-devel@gnu.org; Sun, 16 Dec 2007 17:28:53 +0100
Date: Sun, 16 Dec 2007 17:28:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071216162853.GA12232@thorin>
References: <20071206120123.GC13758@thorin> <20071215224317.GA5321@thorin>
	<4764FD77.2090609@nic.fi> <20071216110235.GA7069@thorin>
	<20071216111454.GA7945@thorin> <47650A84.6010705@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47650A84.6010705@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: BTS for GRUB 2 (Re: BTS overhaul)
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
X-List-Received-Date: Sun, 16 Dec 2007 16:29:55 -0000

On Sun, Dec 16, 2007 at 01:22:44PM +0200, Vesa Jääskeläinen wrote:
> Robert Millan wrote:
> > On Sun, Dec 16, 2007 at 12:02:35PM +0100, Robert Millan wrote:
> >>>>   - The website still prompts to send GRUB 2 queries to grub-devel,
> >>>>   should we adjust that to make them use the BTS?
> >>> Yes. And for grub legacy users (and version info what is grub legacy)
> >>> there should be note that these are no longer being processed or
> >>> something like that.
> >> Ok then.  I suggest that we move grub-legacy-bugs.en.html to
> >> grub-2-bugs.en.html, and create a new grub-legacy-bugs.en.html prompting
> >> reporters to try reproduce their problem in GRUB 2 (if they have a problem)
> >> or update their patches to GRUB 2.
> > 
> > I propose the attached patch.  Don't pay much attention to the
> > grub-2-bugs.en.html part;  it's simply copiing what we had in
> > grub-legacy-bugs.en.html with a s/Legacy/2/g in the title.

Committed.

> There is also this page that needs a change:
> https://savannah.gnu.org/bugs/?func=additem&group=grub

Marco fixed that.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


