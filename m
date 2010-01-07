Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NT0Cs-00014y-Ej
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 16:47:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NT0Cp-0000zj-4R
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:47:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NT0Ck-0000t1-7N
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:47:46 -0500
Received: from [199.232.76.173] (port=55286 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NT0Cj-0000si-S5
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:47:42 -0500
Received: from mx20.gnu.org ([199.232.41.8]:26164)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NT0Ci-0005WH-WA
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:47:41 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT0Ci-0001Co-8b
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:47:40 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT0Ch-0001Uq-CV
	for grub-devel@gnu.org; Thu, 07 Jan 2010 22:47:39 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT0Cg-0006yJ-SR
	for grub-devel@gnu.org; Thu, 07 Jan 2010 22:47:38 +0100
Date: Thu, 7 Jan 2010 22:47:38 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107214738.GA26788@thorin>
References: <20100107195957.793f75e7@shiva.selfip.org>
	<20100107151345.GE3010@turki.gavron.org>
	<1262878076.11765.15.camel@fz.local>
	<20100107083324.18b34fc4@svelte>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100107083324.18b34fc4@svelte>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: GRUB 1.98 available in debian lenny, How to get fancy terminal ?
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
X-List-Received-Date: Thu, 07 Jan 2010 21:47:47 -0000

On Thu, Jan 07, 2010 at 08:33:24AM -0800, Colin D Bennett wrote:
> 
> BTW, the theme document is also on the wiki at
> <http://grub.enbug.org/ThemeFormat>.
> 
> I am about to build GRUB for testing again, from the experimental
> branch, and I can migrate my example themes to the new format.  It
> looks from the source like the changes are mostly related to allowing
> proportional position/size specifications.

Hi Colin,

More important than the format, is that we need a basic theme that only
depends on the fonts we currently provided.  Of course, this can be improved
as long as the new fonts are free (patches against the build system welcome),
but for now we only build single-size unifont.

(Aside from that, adding new fonts would introduce a delay for distributors
as they need to add new packages, get them approved, etc.  So in the interest
in bringing gfxmenu to mainstream as soon as possible, I would _strongly_
recommend to use the existing fonts for now)

Also, if you'd like to make an official GRUB theme with GNU-based image set,
you're more than welcome.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


