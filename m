Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJrnh-0000dl-4u
	for mharc-grub-devel@gnu.org; Thu, 25 Jun 2009 12:27:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJrnf-0000ct-5m
	for grub-devel@gnu.org; Thu, 25 Jun 2009 12:27:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJrna-0000bn-Sq
	for grub-devel@gnu.org; Thu, 25 Jun 2009 12:27:46 -0400
Received: from [199.232.76.173] (port=37887 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJrna-0000bk-NP
	for grub-devel@gnu.org; Thu, 25 Jun 2009 12:27:42 -0400
Received: from gateway08.websitewelcome.com ([69.56.236.29]:53803)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1MJrna-00021H-5n
	for grub-devel@gnu.org; Thu, 25 Jun 2009 12:27:42 -0400
Received: (qmail 1854 invoked from network); 25 Jun 2009 16:33:57 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway08.websitewelcome.com with SMTP; 25 Jun 2009 16:33:57 -0000
Received: from c-67-185-14-196.hsd1.wa.comcast.net ([67.185.14.196]:49149
	helo=svelte.localnet)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1MJrnZ-0007aU-6i; Thu, 25 Jun 2009 11:27:41 -0500
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Date: Thu, 25 Jun 2009 09:27:39 -0700
User-Agent: KMail/1.11.2 (Linux/2.6.28-11-generic; KDE/4.2.2; x86_64; ; )
References: <ca0f59980906242107w87a858se27f5964547a70fd@mail.gmail.com>
	<20090625142555.GB2457@thorin>
	<ca0f59980906250854s1b573c96nb686dc0598d0c110@mail.gmail.com>
In-Reply-To: <ca0f59980906250854s1b573c96nb686dc0598d0c110@mail.gmail.com>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200906250927.39285.colin@gibibit.com>
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Bean <bean123ch@gmail.com>
Subject: Re: [RFC] New menu design based on MVC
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
X-List-Received-Date: Thu, 25 Jun 2009 16:27:47 -0000

Bean wrote on Thursday 25 June 2009:
> On Thu, Jun 25, 2009 at 10:25 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Thu, Jun 25, 2009 at 06:50:55AM -0700, Colin D Bennett wrote:
> >> > Isn't Colin already working on a redesign of the menu?
> >>
> >> Yes, but I haven't drastically changed the design of the core menu
> >> system
> >
> > In general, I'm not happy with this kind of drastical changes specially
> > at this time.  We're supposed to be replacing GRUB Legacy with GRUB 2,
> > *that* is the reason we rewrote GRUB almost from scratch.
> >
> > This gives us plenty of room for newer/fancier stuff.  For example GRUB 2
> > is portable, and it's being ported to a number of platforms.  But we
> > haven't even finished exploiting the current design and we're already
> > discussing major changes to the GRUB core.  Isn't this something for GRUB
> > 3 ?
> >
> > Distributors want something which does the job and is first and foremost
> > stable and robust.
>
> Hi,
>
> Actually, the changes are not so dramatic, my main points are:
>
> Use xml to store data. With Colin's graphic menu path, we are already
> introducing a new file format - the theme file. But the current
> representation is a little awkward, for example, to write a label, it
> uses:
>
> +vbox{ +label{ text="Hello" } +label{ text="World" } }
>
> I think it would be more natural to write it like this:
>
> <vbox>
>   <label text="Hello" />
>   <label text="World" />
> </vox>

I think XML could be a viable format.  Personally, I think there are both 
positives and negatives to XML, but it is nice to have a standard which would 
make it much easier to create theme authoring tools--we could use standard XML 
libraries to implement tools to read/write theme files.  I'd like to convert 
some of my example theme files to a hypothetical XML format just to see if it 
looks like a good solution.

> Once the official version is out, people could start creating theme
> files, which make it more difficult to change the format. I think it'd
> be better if we can make it right the first time.

True, we should make sure we are happy with the theme format ASAP.

> Implement the menu viewer in lua. Colin's patch already make extensive
> use of lua, so perhaps we can just standardize the interface a little
> bit, and make it easier to write components using either c or lua.

My current patch does not use Lua at all.  I did make an *experimental* 
version of my patch that added Lua support along with letting themes include 
Lua scripts--my demo did an animated background all with Lua code calling GRUB 
video API functions.

During the GSoC'08, I was told that I couldn't depend on Lua for my project, 
so I figured maybe we'd revisit it down the road.

> Event model. This reduce code duplication among viewers. For example,
> instead of polling the keyboards, it just need to write a keyboard
> handler that get called when the a key is pressed. This model also
> make it easier to add new input device, such as mouse.

Will mouse support make sense for non-graphical menu viewers?

Regards,
Colin


