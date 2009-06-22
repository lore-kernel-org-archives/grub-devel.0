Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIhG0-0003qs-6g
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 07:00:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIhFx-0003or-Pk
	for grub-devel@gnu.org; Mon, 22 Jun 2009 07:00:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIhFs-0003kb-E5
	for grub-devel@gnu.org; Mon, 22 Jun 2009 07:00:08 -0400
Received: from [199.232.76.173] (port=54814 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIhFs-0003kW-7J
	for grub-devel@gnu.org; Mon, 22 Jun 2009 07:00:04 -0400
Received: from aybabtu.com ([69.60.117.155]:39092)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIhFr-0000Ck-6R
	for grub-devel@gnu.org; Mon, 22 Jun 2009 07:00:03 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIgCs-0007Mo-09
	for grub-devel@gnu.org; Mon, 22 Jun 2009 11:52:54 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIhFn-0002jz-Sf
	for grub-devel@gnu.org; Mon, 22 Jun 2009 12:59:59 +0200
Date: Mon, 22 Jun 2009 12:59:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090622105959.GI8969@thorin>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<1245631353.9864.7.camel@mj>
	<ca0f59980906212038y399d300dl65a984e816e6a081@mail.gmail.com>
	<20090622094429.GB8969@thorin>
	<ca0f59980906220326i37739672y4c5150abe830257c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980906220326i37739672y4c5150abe830257c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Mon, 22 Jun 2009 11:00:10 -0000

On Mon, Jun 22, 2009 at 06:26:02PM +0800, Bean wrote:
> On Mon, Jun 22, 2009 at 5:44 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Mon, Jun 22, 2009 at 11:38:35AM +0800, Bean wrote:
> >> >
> >> > I'm feeling uneasy about having a parser in GRUB that is not used by
> >> > default, but it's not related to the quality of the patch.
> >>
> >> Actually, this is about to change.
> >
> > I don't mind LUA being supported if it's useful for some users, but I'm
> > not satisfied with ditching GRUB scripting engine with something external.
> >
> > We really should discuss it with Marco or Okuji before changing the
> > default parser to something else.
> 
> Hi,
> 
> No need to change the default parser, with the #! syntax, we can call
> the lua script from main grub.cfg, and the parser will switch back to
> sh on return, something like this:

Ok, that's nice.  I was more thinking about our grub.cfg-generation scripts
though.  I think those should stay with the current parser.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


