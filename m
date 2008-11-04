Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxRlH-0006ng-Bx
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 14:40:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxRlD-0006jD-V2
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:40:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxRl9-0006b3-Ag
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:40:19 -0500
Received: from [199.232.76.173] (port=52814 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxRl9-0006as-6v
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:40:15 -0500
Received: from aybabtu.com ([69.60.117.155]:51341)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KxRl9-0004SB-0s
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:40:15 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KxRkX-0000Ft-Ri
	for grub-devel@gnu.org; Tue, 04 Nov 2008 20:39:38 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KxRk7-0006xL-R8
	for grub-devel@gnu.org; Tue, 04 Nov 2008 20:39:11 +0100
Date: Tue, 4 Nov 2008 20:39:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081104193911.GA26419@thorin>
References: <20081101123229.GA14438@thorin> <20081101190204.GB4639@thorin>
	<49109AB8.4010509@nic.fi> <20081104190751.GA25519@thorin>
	<49109EE7.6050406@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <49109EE7.6050406@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] framework for building modules externally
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
X-List-Received-Date: Tue, 04 Nov 2008 19:40:20 -0000

On Tue, Nov 04, 2008 at 09:13:43PM +0200, Vesa Jääskeläinen wrote:
> 
> Did you have some plan how to automate this ABI versioning :) ? If it is
> not automated I can almost guarantee that we get it wrong at one point
> of time :)

It's not a big problem, at least not for my intended use of this feature.
Debian packages can use strong versioned dependencies to prevent
breakage.  Also, I wouldn't mind reviewing the ChangeLog for "missed" ABI
bumps before I upload a package.

And it surely would have been bumped several times between official releases.

> >> Versioning of the modules would be a good idea indeed to make sure
> >> mismatched modules are not tried together.
> > 
> > This should never happen if user always runs grub-install (which he should
> > do anyway unless he's looking for trouble).  My idea for external modules is
> > that a separate package can put them in $pkglibdir and then grub-install will
> > automaticaly include them the next time it's called.
> 
> How do you treat differences in ABI ?
> 
> Dis-allow loading of module with different value of ABI ? Or were you
> planning that module itself adapts to different versions of GRUB 2 ABI's?

The module itself could:

GRUB_MOD_INIT(foo)
{
  if (grub_abi != GRUB_ABI)
    {
      grub_printf ("abi mismatch!\n");
      return;
    }

  /* register our commands/terminals/disks/whatever */
}

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


