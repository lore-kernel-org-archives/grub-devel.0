Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JBo9x-0007yU-K2
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 04:20:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JBo9w-0007wu-Gg
	for grub-devel@gnu.org; Mon, 07 Jan 2008 04:20:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JBo9s-0007rT-FJ
	for grub-devel@gnu.org; Mon, 07 Jan 2008 04:20:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JBo9s-0007rB-9G
	for grub-devel@gnu.org; Mon, 07 Jan 2008 04:20:36 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JBo9s-0007Fo-2v
	for grub-devel@gnu.org; Mon, 07 Jan 2008 04:20:36 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JBo9n-0005fc-5v
	for grub-devel@gnu.org; Mon, 07 Jan 2008 10:20:32 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JBo8N-0006hi-6K
	for grub-devel@gnu.org; Mon, 07 Jan 2008 10:19:03 +0100
Date: Mon, 7 Jan 2008 10:19:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080107091903.GA25426@thorin>
References: <200710141556.22613.plr.vincent@gmail.com>
	<20080102222238.GA13898@thorin>
	<200801051141.17390.okuji@enbug.org>
	<200801070000.02943.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200801070000.02943.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [non-finalised patch] reiserfs handling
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
X-List-Received-Date: Mon, 07 Jan 2008 09:20:40 -0000

On Mon, Jan 07, 2008 at 12:00:02AM +0100, Yoshinori K. Okuji wrote:
> On Saturday 05 January 2008 11:41, Yoshinori K. Okuji wrote:
> > On Wednesday 02 January 2008 23:22, Robert Millan wrote:
> > > On Tue, Dec 25, 2007 at 12:51:35PM +0100, Yoshinori K. Okuji wrote:
> > > > On Sunday 14 October 2007 15:56, Vincent Pelletier wrote:
> > > > > Attached is my work on reiserfs handling.
> > > >
> > > > Has anybody tried his patch? If you have reiserfs, please test it and
> > > > let me know the result. I am willing to clean up his patch and commit
> > > > it.
> > >
> > > I installed a pristine Debian etch with reiserfs to test, and get
> > > "unaligned pointer" error followed by grub_abort().
> > >
> > > However, if it works for simple test cases I think it'd still be a good
> > > idea to clean it up and check it in.  This would encourage other people
> > > to debug and improve it.
> >
> > Thank you for your report. I will work on it.
> 
> So I have worked with Vincent on the reiserfs support today. Now it's somehow 
> working, although I didn't test it very much.

Great!  I see that you fixed the endianess issues.

I'll push this to Debian sid ASAP.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


