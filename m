Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSwzj-0000yN-TZ
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 10:36:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSwzi-0000xr-6p
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:36:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSwzf-0000wX-AN
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:36:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSwzf-0000wO-2D
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:36:07 -0400
Received: from [194.109.24.37] (helo=smtp-vbr17.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSx4l-0004Mv-2t
	for grub-devel@gnu.org; Thu, 28 Sep 2006 10:41:23 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr17.xs4all.nl (8.13.8/8.13.8) with ESMTP id k8SEa2rD003865
	for <grub-devel@gnu.org>; Thu, 28 Sep 2006 16:36:04 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159453035.2768.20.camel@to-dhcp25.toronto.redhat.com>
	<8764f812r2.fsf@xs4all.nl>
	<1159453875.2768.26.camel@to-dhcp25.toronto.redhat.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 28 Sep 2006 16:43:49 +0200
In-Reply-To: <1159453875.2768.26.camel@to-dhcp25.toronto.redhat.com> (Anthony
	Green's message of "Thu, 28 Sep 2006 07:31:15 -0700")
Message-ID: <871wpw126y.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: resumo-like functionality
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
X-List-Received-Date: Thu, 28 Sep 2006 14:36:10 -0000

Anthony Green <green@redhat.com> writes:

> On Thu, 2006-09-28 at 16:31 +0200, Marco Gerards wrote:
>> Anthony Green <green@redhat.com> writes:
>> 
>> Hi,
>> 
>> >   I'm just curious... are there any plans for resumo[1]-like
>> > functionality in grub2?
>> 
>> Isn't this just the same as the fallback option in GRUB Legacy?
>
> Looks like it.  Thanks for pointing that out.

I forgot to mention that GRUB 2 does not have support for fallback
yet, currently it is only a GRUB Legacy feature.  If you would like to
work with us on something similar to fallback for GRUB 2, you are more
than welcome.  There are some ideas about how to integrate it into
GRUB 2, it just hasn't been implemented yet.

--
Marco



