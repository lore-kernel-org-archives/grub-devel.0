Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVtzA-0003xL-Sj
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:13:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVtz7-0003rz-NE
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:13:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVtz2-0003hs-Jk
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:13:20 -0400
Received: from [199.232.76.173] (port=48987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVtz2-0003hf-CN
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:13:16 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:50782)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MVtz1-0005Zh-Op
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:13:16 -0400
Received: from [85.180.13.133] (e180013133.adsl.alicedsl.de [85.180.13.133])
	by mrelayeu.kundenserver.de (node=mrelayeu3) with ESMTP (Nemesis)
	id 0MKxQS-1MVtz03cmj-000pA4; Tue, 28 Jul 2009 23:13:15 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090728180004.GG32726@thorin>
References: <1248544051.3667.14.camel@fz.local> <20090728180004.GG32726@thorin>
Content-Type: text/plain
Date: Tue, 28 Jul 2009 23:14:06 +0200
Message-Id: <1248815646.3682.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19MFLRjsnndfBBainX+YxRJEa01KuLlktRa+xH
	vH3JoJQfqgbogGoxf1XRnyRZQhvEvg6sJ8jrHwNcjKhIWjR2ZO
	1nGXl37byADi3DvanAxzK18aEIJDTzS
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: search --help says --file is default but it fails when not
 specified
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
X-List-Received-Date: Tue, 28 Jul 2009 21:13:22 -0000

Am Dienstag, den 28.07.2009, 20:00 +0200 schrieb Robert Millan:
> On Sat, Jul 25, 2009 at 07:47:31PM +0200, Felix Zielcke wrote:
> > Currently help output of search says that --file option is the default
> > but a `search /file' fails with `unspecified search type'.
> > So which behaviour do we want?
> 
> I'd stick with what we used to have, unless it's trouble supporting that
> from a technical POV.
> 

Ah just saw that you changed that behaviour in r2361, but you forgot to
update the help text.

-- 
Felix Zielcke
Proud Debian Maintainer



