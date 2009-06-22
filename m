Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIgD5-0005Ix-7e
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 05:53:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIgD2-0005GE-L1
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:53:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIgCx-0005AD-AJ
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:53:03 -0400
Received: from [199.232.76.173] (port=59513 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIgCv-00059t-Lj
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:52:57 -0400
Received: from aybabtu.com ([69.60.117.155]:45965)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIgCu-0002ZV-Sr
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:52:57 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIf9w-0006oi-Cd
	for grub-devel@gnu.org; Mon, 22 Jun 2009 10:45:48 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIg0K-0002Lj-Ed
	for grub-devel@gnu.org; Mon, 22 Jun 2009 11:39:56 +0200
Date: Mon, 22 Jun 2009 11:39:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090622093956.GA8969@thorin>
References: <d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat> <1245627733.15499.5.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245627733.15499.5.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Mon, 22 Jun 2009 09:53:05 -0000

On Sun, Jun 21, 2009 at 07:42:13PM -0400, Pavel Roskin wrote:
> On Sun, 2009-06-21 at 22:09 +0100, Carles Pina i Estany wrote:
> 
> > > Do we really need to localize the bootloader?  I think localization of
> > > the tools should be sufficient.
> > 
> > By the moment I translated this string (as an example):
> > +"      Use the %C and %C keys to select which entry is highlighted.\n"
> > 
> > +"      Press enter to boot the selected OS, 'e' to edit the\n"
> > +"      commands before booting or 'c' for a command-line."
> 
> Actually, Colin D Bennett posted a link to a proposal to eliminate that
> text.  That's the link to the screenshots:
> 
> http://ubuntuforums.org/showpost.php?p=7444286&postcount=24
> 
> There are still words to be translated, but it's significantly less text
> and even it remains untranslated, it would not be as visible as it is
> now.

It looks awesome, we could switch to that!  What does everyone think?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


