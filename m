Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWGH8-0007Xv-1l
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2009 17:01:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWGH4-0007VE-U4
	for grub-devel@gnu.org; Wed, 29 Jul 2009 17:01:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWGH0-0007RK-Rj
	for grub-devel@gnu.org; Wed, 29 Jul 2009 17:01:22 -0400
Received: from [199.232.76.173] (port=34554 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWGH0-0007Qu-0F
	for grub-devel@gnu.org; Wed, 29 Jul 2009 17:01:18 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:62415)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MWGGz-0000Wy-1J
	for grub-devel@gnu.org; Wed, 29 Jul 2009 17:01:17 -0400
Received: from [85.180.16.90] (e180016090.adsl.alicedsl.de [85.180.16.90])
	by mrelayeu.kundenserver.de (node=mrelayeu3) with ESMTP (Nemesis)
	id 0MKxQS-1MWGGx2Kao-0001Ns; Wed, 29 Jul 2009 23:01:15 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248900553.2859.5.camel@mj>
References: <1248897425.27629.8.camel@fz.local> <1248900553.2859.5.camel@mj>
Content-Type: text/plain
Date: Wed, 29 Jul 2009 23:02:08 +0200
Message-Id: <1248901328.27629.9.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/MeF2cigJX379ao4da+LT+0Iu+aSO0fxA50cn
	byjo6oJoOPHpoXfAay9iySOQv//rC/HQhkLNw6fnp2U5Xj9gLD
	/aGxVafAARICn3COgtS/5dbJzvFQ3WY
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: menuentrys with special or non-ASCII chars aren't displayed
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
X-List-Received-Date: Wed, 29 Jul 2009 21:01:23 -0000

Am Mittwoch, den 29.07.2009, 16:49 -0400 schrieb Pavel Roskin:
> On Wed, 2009-07-29 at 21:57 +0200, Felix Zielcke wrote:
> > When a menuentry contains any character different from [-a-zA-Z] the
> > menuentry isn't shown at all, even when gfxterm + unicode.pf2 is used.
> > Is there any reason why this is done?
> > 
> > On Launchpad there is a bug report open that grub2 can't anymore by
> > default show chinese characters (because of unicode.pff -> ascii.pff
> > switch) and now another one about the not shown menuentrys.
> > So for them it seems it is somehow important.
> 
> I cannot reproduce the problem.  A menu entry with Russian, Chinese,
> Vietnamese and German characters is displayed correctly.  The same
> applies to a menu item consisting only of Chinese characters.
> 
> Maybe your menu title has incorrect UTF-8 sequences?
> 

I just tested this now again and can't reproduce either.
Even with ascii.pf2 loaded it gets shown but of course with ? for the
special chars.

-- 
Felix Zielcke
Proud Debian Maintainer



