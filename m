Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLjZs-0002vw-Ui
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 13:28:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLjZq-0002t3-MG
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:28:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLjZp-0002rt-R8
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:28:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLjZp-0002rZ-JC
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:28:25 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLjZp-0005Kg-AL
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:28:25 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLjZo-0002QK-0S
	for grub-devel@gnu.org; Sun, 03 Feb 2008 19:28:24 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLjYJ-0004Rc-Q9
	for grub-devel@gnu.org; Sun, 03 Feb 2008 19:26:51 +0100
Date: Sun, 3 Feb 2008 19:26:51 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080203182651.GA16677@thorin>
References: <20080202204400.GA346@thorin> <87r6fvcbw2.fsf@xs4all.nl>
	<20080202210714.GA7593@thorin>
	<ca0f59980802021905ndce3e3j5ef8ac84a13a1a18@mail.gmail.com>
	<20080203105506.GA19947@thorin>
	<ca0f59980802030505m636c4425x9c2e130788cf7d9@mail.gmail.com>
	<20080203132955.GA5989@thorin> <20080203145342.GA24436@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080203145342.GA24436@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.cfg parser still doesn't abort on error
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
X-List-Received-Date: Sun, 03 Feb 2008 18:28:27 -0000

On Sun, Feb 03, 2008 at 03:53:42PM +0100, Robert Millan wrote:
> On Sun, Feb 03, 2008 at 02:29:55PM +0100, Robert Millan wrote:
> > On Sun, Feb 03, 2008 at 09:05:38PM +0800, Bean wrote:
> > > 
> > > if font (xxx)/some-file.pff ; then
> > >   # graphic mode setting
> > > else
> > >   # text mode setting
> > > fi
> > > 
> > > i think this behavior is consistent with sh, an error code returned
> > > from command should not cause the script to abort.
> > 
> > Urg, part of update-grub was written with the idea that this ought to be
> > handled in "build" time.  I guess I'll have to overhaul some of it...
> 
> Well, it wasn't such a big change after all.  The sanity checks done at grub.cfg
> generation time are worth keeping, IMHO, since they off-load GRUB from
> performing them (and it is more practical to add logic in bash when possible).
> 
> This should address the problem.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


