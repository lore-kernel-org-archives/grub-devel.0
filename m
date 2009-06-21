Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIKrh-0006Bw-7j
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 07:05:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIKrf-0006AV-Oi
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:05:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIKrb-00069z-6j
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:05:35 -0400
Received: from [199.232.76.173] (port=55997 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIKrb-00069w-1A
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:05:31 -0400
Received: from aybabtu.com ([69.60.117.155]:34338)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIKra-0005Sh-HA
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:05:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIJoh-0002wi-4o
	for grub-devel@gnu.org; Sun, 21 Jun 2009 11:58:27 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIKrX-0007D7-Dy
	for grub-devel@gnu.org; Sun, 21 Jun 2009 13:05:27 +0200
Date: Sun, 21 Jun 2009 13:05:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621110527.GA27710@thorin>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890906182308i67d33260w7e5c6ea71ab3c44c@mail.gmail.com>
	<d7ead6de0906190453y7e5754cdm32f1931495afc56a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0906190453y7e5754cdm32f1931495afc56a@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Sun, 21 Jun 2009 11:05:35 -0000

On Fri, Jun 19, 2009 at 01:53:18PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Fri, Jun 19, 2009 at 8:08 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
> 
> > Hi again,
> >
> > Could the hfspbless patch be updated and hopefully committted to provide
> > the hfspbless module as standard in grub2.
> >
>  Attached to this e-mail and on my personal git repository in branch bless
> the rediff. I was thinking of adding ppc mac support but haven't done it yet
> I think we can incorporate apple intel support without the ppc counterpart
> yet. Does anyone object?

Hi!

Please observe the usual hierrachy, i.e. ieee1275-specific stuff in a ieee1275/
directory, same for powerpc-specific stuff, etc.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


