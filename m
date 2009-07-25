Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUkIr-00029d-Rp
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:40:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUkIq-00027e-LO
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:40:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUkIl-00026o-Vh
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:40:56 -0400
Received: from [199.232.76.173] (port=40982 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUkIl-00026l-Ru
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:40:51 -0400
Received: from aybabtu.com ([69.60.117.155]:55939)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MUkIl-0006Xx-Fl
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:40:51 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUjCi-0002Gp-2E
	for grub-devel@gnu.org; Sat, 25 Jul 2009 17:30:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUkIj-0003Jd-1p
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:40:49 +0200
Date: Sat, 25 Jul 2009 18:40:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090725164049.GN12326@thorin>
References: <1248461206.3510.76.camel@fz.local> <1248466144.6620.16.camel@mj>
	<d7ead6de0907241337v2f4e44bfl5c86dff44f98d15d@mail.gmail.com>
	<1248468960.6620.22.camel@mj>
	<d7ead6de0907241417p281b8621if1ab9f8e3d02772@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907241417p281b8621if1ab9f8e3d02772@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [Fwd: Re: Bug#495949: grub-common: grub-probe segfaults]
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
X-List-Received-Date: Sat, 25 Jul 2009 16:40:56 -0000

On Fri, Jul 24, 2009 at 11:17:08PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Fri, Jul 24, 2009 at 10:56 PM, Pavel Roskin<proski@gnu.org> wrote:
> > On Fri, 2009-07-24 at 22:37 +0200, Vladimir 'phcoder' Serbinenko wrote:
> >
> >> Actualy I already fixed this in my patch for installing on
> >> partitionless devices. Since there were no oppositions I'll commit it
> >
> > OK, go ahead.  I just realized that your patch is a subset of my patch,
> > so it would be fair if you apply your part under your name.
> I'm not that credit-seeker. I comitted my patch before I saw your
> message and the goal was to avoid work duplication

Next time, please wait a bit more to gather input, unless something is
absolutely obvious.  This thread is less than 24h old and I just sent a
comment now that I had a chance to read it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


