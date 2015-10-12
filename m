Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmqXq-0004UW-OE
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2015 17:58:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58371)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1Zlg8c-0004b7-Fv
	for grub-devel@gnu.org; Mon, 12 Oct 2015 12:39:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1Zlg8Y-00005L-Uv
	for grub-devel@gnu.org; Mon, 12 Oct 2015 12:39:50 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:49080)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1Zlg8Y-0008W6-L0
	for grub-devel@gnu.org; Mon, 12 Oct 2015 12:39:46 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1306311AbbJLQjj (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 12 Oct 2015 18:39:39 +0200
Date: Mon, 12 Oct 2015 18:39:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-lnstall option (UEFI) for chainloading
Message-ID: <20151012163939.GA17235@router-fw-old.local.net-space.pl>
References: <5517EBD8.8070901@zen.co.uk>
	<20150329161224.5192abb7@opensuse.site>
	<5519183F.2040509@gmail.com>
	<CAA91j0Vq6CZd4i-8HfZA--=tS6vDtHLVRHkc3wddLyB3kr8GeA@mail.gmail.com>
	<5571AA84.9060105@zen.co.uk>
	<20150606113831.44c54ebd@opensuse.site>
	<55EE0413.6010800@zen.co.uk>
	<CAA91j0WcnoPd-SOyH=r-DFnDhZimn=4MWNzThZB1RpwBzNmcrQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0WcnoPd-SOyH=r-DFnDhZimn=4MWNzThZB1RpwBzNmcrQ@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
Cc: arvidjaar@gmail.com, phcoder@gmail.com, daniel.kiper@oracle.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Oct 2015 16:39:51 -0000

On Mon, Oct 12, 2015 at 12:31:54PM +0300, Andrei Borzenkov wrote:
> On Tue, Sep 8, 2015 at 12:39 AM, Barry Jackson <zen25000@zen.co.uk> wrote:
> > On 06/06/15 09:38, Andrei Borzenkov wrote:
> >>
> >> ?? Fri, 05 Jun 2015 14:56:20 +0100
> >> Barry Jackson <zen25000@zen.co.uk> ??????????:
> >
> >
> >>> Any progress on this?
> >>>
> >>
> >>
> >> Not really, sorry. Do you have any suggestion how such option should be
> >> named?
> >>
> >
> > Sorry for delay - this got lost in the noise.
> >
> > Well something like --no-id-or-nvram ??
> >
> > Not really bothered about the name! :)
>
> I was about to suggest a patch when I realized that this probably is
> currently useless on EFI. I.e. to actually chainload grub on EFI it
> must reside on a partition accessible by firmware which practically
> means it should be ESP.
>
> Unless someone submits patch to make grub2 EFI core.img multiboot2
> compliant with tag to skip ExitBootServices.

Relevant patches waiting for review for months. I am working on v3.
If they are upstreamed I will be happy too.

Daniel

