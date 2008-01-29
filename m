Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJnMD-0005ON-ME
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 05:06:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJnMB-0005O7-3z
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:06:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJnM9-0005Nj-0B
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:06:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJnM8-0005Ng-Q1
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:06:16 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJnM8-0008Lj-AT
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:06:16 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJnM3-000183-5q
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:06:15 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJnKL-0008Nw-13
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:04:25 +0100
Date: Tue, 29 Jan 2008 11:04:25 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129100425.GC31756@thorin>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<20080128093028.GA29689@thorin> <1201527891.15848.6.camel@dv>
	<20080128162900.GA9715@thorin> <877ihtc9h4.fsf@xs4all.nl>
	<20080129090610.GE30048@thorin> <87y7a99du3.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87y7a99du3.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB_MOD_GAP for non-ieee1275 ELF platforms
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
X-List-Received-Date: Tue, 29 Jan 2008 10:06:19 -0000

On Tue, Jan 29, 2008 at 10:32:36AM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > On Tue, Jan 29, 2008 at 09:38:31AM +0100, Marco Gerards wrote:
> >> Robert Millan <rmh@aybabtu.com> writes:
> >> 
> >> > On Mon, Jan 28, 2008 at 08:44:51AM -0500, Pavel Roskin wrote:
> >> >> > What do you suggest?
> >> >> 
> >> >> I would prefer to have GRUB_MOD_GAP is all headers.  Once it's not
> >> >> needed, it could be removed across the board.
> >> >
> >> > Ok, does this seem fine?
> >> 
> >> Am I missing something, or didn't you explain what GRUB_MOD_GAP is
> >> supposed to do...?  To be honest, I do not know what it is about.
> >
> > Pavel did.  Check previous mails.
> 
> I just see him raising his concerns.  Or do I have to look at some
> other thread?

"Testing on PowerMac G4" for the long explanation.  A short explanation was
committed in a C comment before GRUB_MOD_GAP definition.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


