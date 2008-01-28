Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJYWL-0004w4-N4
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 13:15:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJYWJ-0004vU-OU
	for grub-devel@gnu.org; Mon, 28 Jan 2008 13:15:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJYWF-0004vE-Du
	for grub-devel@gnu.org; Mon, 28 Jan 2008 13:15:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJYWF-0004vB-7M
	for grub-devel@gnu.org; Mon, 28 Jan 2008 13:15:43 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJYWE-0004xA-VM
	for grub-devel@gnu.org; Mon, 28 Jan 2008 13:15:43 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJYWA-00089I-Ud
	for grub-devel@gnu.org; Mon, 28 Jan 2008 19:15:39 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJYUV-00052T-5N
	for grub-devel@gnu.org; Mon, 28 Jan 2008 19:13:55 +0100
Date: Mon, 28 Jan 2008 19:13:55 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080128181355.GA19336@thorin>
References: <ca0f59980801020911q1d361171n935bc9352a77c6cb@mail.gmail.com>
	<20080104115318.GC3020@thorin>
	<ca0f59980801040408l55d88017kf0ef8ea336216b8b@mail.gmail.com>
	<ca0f59980801042337o6467b38dnab2df564e1afba89@mail.gmail.com>
	<20080105115220.GF19370@thorin>
	<ca0f59980801050411k15fcb7cye5c83d9d7bc534b2@mail.gmail.com>
	<20080128104516.GA323@thorin>
	<ca0f59980801280648o20e0a9b3n2789c33488d03752@mail.gmail.com>
	<20080128172704.GB17624@thorin>
	<ca0f59980801280935r59ca7bc6la2ed0675686e6c68@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801280935r59ca7bc6la2ed0675686e6c68@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-fstest: debug tool for filesystem driver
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
X-List-Received-Date: Mon, 28 Jan 2008 18:15:48 -0000

On Tue, Jan 29, 2008 at 01:35:35AM +0800, Bean wrote:
> On Jan 29, 2008 1:27 AM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Mon, Jan 28, 2008 at 10:48:13PM +0800, Bean wrote:
> > > +#include <stdio.h>
> > > +#include <unistd.h>
> > > +#include <string.h>
> > > +#include <stdlib.h>
> > > +
> > > +#define _GNU_SOURCE  1
> > > +#include <getopt.h>
> >
> > I suspect this wouldn't work in practice, because any system header can
> > drag <features.h> in.
> 
> i'm not sure about this, in fact, the line is copied from
> grub-probe.c, perhaps i should remove it.

Sure.  If it was needed, removing it would break build on Glibc.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


