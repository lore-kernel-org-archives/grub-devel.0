Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3rY8-0007WL-Ns
	for mharc-grub-devel@gnu.org; Sun, 16 Dec 2007 06:20:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3rY5-0007Uj-DB
	for grub-devel@gnu.org; Sun, 16 Dec 2007 06:20:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3rY0-0007Rs-CZ
	for grub-devel@gnu.org; Sun, 16 Dec 2007 06:20:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3rXz-0007R1-2w
	for grub-devel@gnu.org; Sun, 16 Dec 2007 06:20:39 -0500
Received: from pne-smtpout4-sn1.fre.skanova.net ([81.228.11.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1J3rXy-0000zY-O0
	for grub-devel@gnu.org; Sun, 16 Dec 2007 06:20:38 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn1.fre.skanova.net
	(7.3.129) id 474FD021000C86E4 for grub-devel@gnu.org;
	Sun, 16 Dec 2007 12:20:23 +0100
Message-ID: <47650A84.6010705@nic.fi>
Date: Sun, 16 Dec 2007 13:22:44 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.9 (Windows/20071031)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071206120123.GC13758@thorin>
	<20071215224317.GA5321@thorin>	<4764FD77.2090609@nic.fi>
	<20071216110235.GA7069@thorin> <20071216111454.GA7945@thorin>
In-Reply-To: <20071216111454.GA7945@thorin>
X-Enigmail-Version: 0.95.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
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
X-List-Received-Date: Sun, 16 Dec 2007 11:20:47 -0000

Robert Millan wrote:
> On Sun, Dec 16, 2007 at 12:02:35PM +0100, Robert Millan wrote:
>>>>   - The website still prompts to send GRUB 2 queries to grub-devel,
>>>>   should we adjust that to make them use the BTS?
>>> Yes. And for grub legacy users (and version info what is grub legacy)
>>> there should be note that these are no longer being processed or
>>> something like that.
>> Ok then.  I suggest that we move grub-legacy-bugs.en.html to
>> grub-2-bugs.en.html, and create a new grub-legacy-bugs.en.html prompting
>> reporters to try reproduce their problem in GRUB 2 (if they have a problem)
>> or update their patches to GRUB 2.
> 
> I propose the attached patch.  Don't pay much attention to the
> grub-2-bugs.en.html part;  it's simply copiing what we had in
> grub-legacy-bugs.en.html with a s/Legacy/2/g in the title.

There is also this page that needs a change:
https://savannah.gnu.org/bugs/?func=additem&group=grub


