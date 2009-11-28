Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NESXi-0002UW-FY
	for mharc-grub-devel@gnu.org; Sat, 28 Nov 2009 14:01:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NESXg-0002UR-Uc
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:01:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NESXb-0002RG-2f
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:01:11 -0500
Received: from [199.232.76.173] (port=43744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NESXa-0002RD-Se
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:01:06 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46661 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NESXa-0007oc-DL
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:01:06 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NESXW-000194-Pz
	for grub-devel@gnu.org; Sat, 28 Nov 2009 20:01:03 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NESXV-0006gW-Je
	for grub-devel@gnu.org; Sat, 28 Nov 2009 20:01:01 +0100
Date: Sat, 28 Nov 2009 20:01:01 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091128190101.GA25683@thorin>
References: <1259181468.2806.15.camel@fz.local> <4B104397.4060806@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B104397.4060806@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub_halt()
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Nov 2009 19:01:13 -0000

On Fri, Nov 27, 2009 at 10:24:39PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Felix Zielcke wrote:
> > grub_halt is on i386-pc defined as `void grub_halt (int no_apm)' but
> > everywhere else as `grub_halt (void)'
> > util/grub-emu.c has a #ifdef for these 2
> >
> > Shouldn't we just add an int parameter everywhere to make this more
> > simple?
> >
> >   
> I think in future we'll have more different halt methods on different
> platforms. So we could do:
> grub_halt (int methods)
> And have e.g.
> GRUB_HALT_DEFAULT_METHODS
> And e.g. on i386:
> #define GRUB_HALT_DEFAULT_METHODS
> (GRUB_HALT_APM|GRUB_HALT_ACPI|GRUB_HALT_HANG)

I was hoping we could remove complexity rather than add more of it.

Why would higher layer (who's just calling grub_halt because it wants the
system to shutdown) want to know about things like APM or ACPI ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


