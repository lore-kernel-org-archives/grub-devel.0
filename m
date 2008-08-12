Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KT2Yz-0000WR-D7
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 18:42:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KT2Yy-0000Vr-0L
	for grub-devel@gnu.org; Tue, 12 Aug 2008 18:42:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KT2Yu-0000SE-M7
	for grub-devel@gnu.org; Tue, 12 Aug 2008 18:41:59 -0400
Received: from [199.232.76.173] (port=39357 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KT2Yu-0000Rr-8n
	for grub-devel@gnu.org; Tue, 12 Aug 2008 18:41:56 -0400
Received: from aybabtu.com ([69.60.117.155]:48948)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KT2Yt-00036w-Ne
	for grub-devel@gnu.org; Tue, 12 Aug 2008 18:41:56 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KT2Qo-0003CY-Cg
	for grub-devel@gnu.org; Wed, 13 Aug 2008 00:33:34 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KT2Xh-0000qU-HG
	for grub-devel@gnu.org; Wed, 13 Aug 2008 00:40:41 +0200
Date: Wed, 13 Aug 2008 00:40:41 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080812224041.GB3141@thorin>
References: <1218558487.19045.8.camel@fz.local>
	<1218558734.19045.10.camel@fz.local> <87fxp9di59.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87fxp9di59.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] kern/err.c + disk/raid.c error handling fixes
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
X-List-Received-Date: Tue, 12 Aug 2008 22:42:00 -0000

On Tue, Aug 12, 2008 at 11:42:58PM +0200, Marco Gerards wrote:
> >           [GRUB_UTIL] (grub_print_error): Use fprintf (stderr, ...) instead of   
> >           grub_printf.
> 
> Why?
> 
> It would be better to make a util/misc.c:grub_print_error instead of this

Problem is that kern/err.c is already included in grub-probe.  So then we would
have to add util/misc.c:grub_print_error _and_ disable grub_print_error.

> Please use -up for diff, you can use:
> $ svn diff --diff-cmd diff -x -up

Thanks for the tip, I've been looking for this ;-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


