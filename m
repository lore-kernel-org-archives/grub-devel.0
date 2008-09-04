Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbIh6-0000nX-2N
	for mharc-grub-devel@gnu.org; Thu, 04 Sep 2008 13:32:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbIh4-0000lF-43
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:32:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbIh2-0000iU-A1
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:32:29 -0400
Received: from [199.232.76.173] (port=42608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbIh1-0000iL-UB
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:32:28 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:53560)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KbIh1-0005VY-Dy
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:32:27 -0400
Received: from [85.180.61.73] (e180061073.adsl.alicedsl.de [85.180.61.73])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1KbIgz3dBc-0001hc; Thu, 04 Sep 2008 19:32:26 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220546981.16992.35.camel@dv>
References: <1220448464.4164.53.camel@fz.local> <1220485402.5868.8.camel@dv>
	<1220514312.4167.9.camel@fz.local>  <1220546981.16992.35.camel@dv>
Content-Type: text/plain
Date: Thu, 04 Sep 2008 19:32:25 +0200
Message-Id: <1220549545.18782.17.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19QOtW9e7oSZLUgo2FsM2uA1c7ZX74oJI4E40j
	FPqvNGcmxoo+eNbOcZKpuESWoQxea9dWKamxUFr0o8PCiAewed
	GoabD0ZE9pAtTa8498WY61VUN65sqCD
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] update configure.ac to autoconf 2.61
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
X-List-Received-Date: Thu, 04 Sep 2008 17:32:30 -0000

Am Donnerstag, den 04.09.2008, 12:49 -0400 schrieb Pavel Roskin:

> I'm fine with the shorter patch, but I'd like you to wait a couple of
> days in case there are any objections.

Vesa said already on IRC to me that it's fine for me to but he suggests
waiting vor Okuji or Marco which I wanted to do anyway (at least with
the 2.61 requirement)

Now 2.59 shouldn't be any problem at all but yeah just in case :)

> By the way, config.h.in is a generated file, so changes to it don't need
> to be published.  The same applies to configure and *.mk files.

Yep Autoheader generates it, I just wanted to show the difference with
the newer `AC_USE_SYSTEM_EXTENSIONS' in case someone is interested :)
I saw it now even in the docs it's only supported with autoconf >= 2.60

and because I just don't know enough if it would be safe for us to just
start using it I downgraded autoconf to 2.61 for `autupdate'.

It would be better if we use for the SVN ./configure only one autoconf
version.

I just noticed that with current SVN and a ./autogen.sh with autoconf
2.62 creates the config.h.in in my 2.62 patch, which is the only
difference.
So this means that AC_GNU_SOURCE will be in the future just an alias to
it.
A little thing we maybe shouldn't forget totally :)
But for now this is really too early to change configure.ac to it.

-- 
Felix Zielcke



