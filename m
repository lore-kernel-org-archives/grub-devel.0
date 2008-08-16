Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KULNa-0003Qm-JK
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 08:59:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KULNY-0003QG-1v
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:59:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KULNW-0003PC-BC
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:59:35 -0400
Received: from [199.232.76.173] (port=44631 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KULNW-0003P9-68
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:59:34 -0400
Received: from aybabtu.com ([69.60.117.155]:41611)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KULNV-00057M-G1
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:59:33 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KULF6-0000AF-2z
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:50:52 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KULMJ-00022y-63
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:58:19 +0200
Date: Sat, 16 Aug 2008 14:58:19 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080816125819.GI6334@thorin>
References: <1218888325.4051.17.camel@fz.local> <48A6C8DC.3050303@nic.fi>
	<1218890593.5316.6.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1218890593.5316.6.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] Is it okay to just use GNU extensions or should
	an	alternative be provided too?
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
X-List-Received-Date: Sat, 16 Aug 2008 12:59:36 -0000

On Sat, Aug 16, 2008 at 02:43:13PM +0200, Felix Zielcke wrote:
> Am Samstag, den 16.08.2008, 15:32 +0300 schrieb Vesa Jääskeläinen:
> > 
> > Please use what ever we have on grub source code already. Then it work
> > fine also in standalone grub.
> 
> Maybe this time my mail was a bit too short? :)
> especially, I ask for asprintf in util/misc.c so just GRUB_UTIL.
> 
> But Marco and I thought it would be good to make a general discussion
> about GNU extentions.
> GCC is needed anyway because of the nested function but what about glibc
> or other stuff?

For code that is to be shared with real GRUB, we should only use GRUB's own
functions, so there's no concern there.

For util/ code, IMO we should be careful not to break other systems.  GCC is
widely available, so it's not such a big concern, but not so for Glibc.

In general, I think we should avoid the complication of implementing two
versions of our code (one with GNU-isms and one without) by only implementing
the portable one.

As for asprintf, I think unless/untill someone reports that it is missing on
a system where GRUB is usable (i.e. where we have loaders for their kernel),
we shouldn't worry about it.

> But yeah maybe there's even in the kernel a use for asprintf,
> so maybe a good idea to make a grub_asprintf?

Probably not (because of space reasons), unless we find it terribly needed.

But it's also possible to have it in real GRUB without having it in kernel.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


