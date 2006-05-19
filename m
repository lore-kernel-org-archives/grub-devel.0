Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fh22g-0007Hx-0s
	for mharc-grub-devel@gnu.org; Fri, 19 May 2006 06:17:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fh22f-0007Hr-Fo
	for grub-devel@gnu.org; Fri, 19 May 2006 06:17:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fh22b-0007Ha-Oz
	for grub-devel@gnu.org; Fri, 19 May 2006 06:17:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fh22b-0007HX-MC
	for grub-devel@gnu.org; Fri, 19 May 2006 06:17:05 -0400
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fh25t-0007aU-RN
	for grub-devel@gnu.org; Fri, 19 May 2006 06:20:30 -0400
Received: by meta.morph.sk (Postfix, from userid 1018)
	id D6E95731; Fri, 19 May 2006 12:16:58 +0200 (CEST)
Date: Fri, 19 May 2006 12:16:58 +0200
From: Lubomir Kundrak <lkundrak@skosi.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060519101658.GC60590@meta.morph.sk>
Mail-Followup-To: Lubomir Kundrak <lkundrak@skosi.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
References: <20060512132007.GA88582@meta.morph.sk>
	<200605130638.26578.okuji@enbug.org>
	<20060518122702.GA60590@meta.morph.sk>
	<1147959325.23666.3.camel@diesel>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1147959325.23666.3.camel@diesel>
User-Agent: Mutt/1.4.2.1i
Subject: Re: Debugging GRUB2 with GDB and QEMU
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
X-List-Received-Date: Fri, 19 May 2006 10:17:09 -0000

On Thu, May 18, 2006 at 08:35:25AM -0500, Hollis Blanchard wrote:
> 
> On Thu, 2006-05-18 at 14:27 +0200, Lubomir Kundrak wrote:
> > On Sat, May 13, 2006 at 06:38:26AM +0200, Yoshinori K. Okuji wrote:
> > 
> > On i386 GCC generates full stack frames even with -O optizations.
> > It only omits frame pointer on architectures on which it doesn't
> > interfere with debugging.
> > 
> > I started a small HOWTO recently, so here is it: [1]. Enjoy :o)
> > [1] http://NetBSD.sk/~lkundrak/misc/grub2-gdb/howto.html
> 
> This looks like very interesting stuff, but wouldn't it be better to put
> this in the wiki? Please see http://grub.enbug.org.
> 
> -Hollis

Yeah, I thought about it, but I don't have Internet connection at home,
so I am unable to edit it in wiki when offline, so it's easier for me
to have it as a standalone file. If anyone wants to change anything,
I will accept a patch for that hapilly.

-- 
  o	Lubomir Kundrak
 *O*	<lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)	SKOSI -- Slovak OpenSource Initiative


