Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LeycH-00057E-DI
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 16:27:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LeycD-00052P-PV
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:26:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LeycB-00050J-Vp
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:26:57 -0500
Received: from [199.232.76.173] (port=41550 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LeycB-0004zw-LR
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:26:55 -0500
Received: from aybabtu.com ([69.60.117.155]:52729)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LeycB-0000Hj-8H
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:26:55 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LeyUZ-0002Iu-C5
	for grub-devel@gnu.org; Wed, 04 Mar 2009 22:19:03 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Leyc7-0008Dv-VG
	for grub-devel@gnu.org; Wed, 04 Mar 2009 22:26:51 +0100
Date: Wed, 4 Mar 2009 22:26:51 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090304212651.GM31201@thorin>
References: <20090303.181508.53165554.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090303.181508.53165554.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 0/7]: Get sparc building again.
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
X-List-Received-Date: Wed, 04 Mar 2009 21:26:58 -0000

On Tue, Mar 03, 2009 at 06:15:08PM -0800, David Miller wrote:
> 
> Here is a series of patches that fix the most obvious sparc bugs and
> get the grub2 tree building again.
> 
> I have code for boot/ that will implement the sparc boot blocks and
> things of that nature, but that will come later.
> 
> First things first, let's get it to actually build. :)

Hi,

I suggest you get rid of sparc64-ieee1275.rmk and use powerpc-ieee1275.rmk
as a basis.  The sparc one has gone completely bitrot, and it'll be more
work to try to fix that than making a few adjustments to the powerpc one.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


