Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJXtX-0003in-Ky
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 12:35:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJXtV-0003ib-LN
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:35:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJXtT-0003iP-9p
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:35:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJXtT-0003iM-51
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:35:39 -0500
Received: from wx-out-0506.google.com ([66.249.82.232])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJXtT-0005yN-Hf
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:35:39 -0500
Received: by wx-out-0506.google.com with SMTP id s7so1236638wxc.24
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 09:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=57N4+pFHuw8pebSYmhmdK9OdYEbS9gzK68rtIotfdSc=;
	b=BdlSYp/pz985+qczj2j+thPJ2H2QpFxwvkplAsDS3AqSSrNkTe7DgwwHgagirtPt23OQvLYTjOuizidrlF4HArFRPqXVZmY6o4JsInRfMEJnEpO62NoY0LW5kDttdcacA8ygGYTA8B1pz9F+4eMeQAs1ujeDiUkytnMYqxNwlkM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=d/qiRbrBb0yvax5bCM+IB07Zma0uVis09KXByBvmUpwXf61bLgM5SpHd/ygBokECzG/Ts88NDnmQiDYqLg9R5tU3k4J+KArvpuZHEMl5a1K/VrAtyOtIKMPvHIQvQguBq/yDNDKX7oJ9YklpKN9CvVCKdGhoiIJaclPU7a8DIhI=
Received: by 10.110.28.2 with SMTP id b2mr2201453tib.39.1201541735259;
	Mon, 28 Jan 2008 09:35:35 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Mon, 28 Jan 2008 09:35:35 -0800 (PST)
Message-ID: <ca0f59980801280935r59ca7bc6la2ed0675686e6c68@mail.gmail.com>
Date: Tue, 29 Jan 2008 01:35:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080128172704.GB17624@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801020911q1d361171n935bc9352a77c6cb@mail.gmail.com>
	<20080104115318.GC3020@thorin>
	<ca0f59980801040408l55d88017kf0ef8ea336216b8b@mail.gmail.com>
	<ca0f59980801042337o6467b38dnab2df564e1afba89@mail.gmail.com>
	<20080105115220.GF19370@thorin>
	<ca0f59980801050411k15fcb7cye5c83d9d7bc534b2@mail.gmail.com>
	<20080128104516.GA323@thorin>
	<ca0f59980801280648o20e0a9b3n2789c33488d03752@mail.gmail.com>
	<20080128172704.GB17624@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Mon, 28 Jan 2008 17:35:42 -0000

On Jan 29, 2008 1:27 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Jan 28, 2008 at 10:48:13PM +0800, Bean wrote:
> > +#include <stdio.h>
> > +#include <unistd.h>
> > +#include <string.h>
> > +#include <stdlib.h>
> > +
> > +#define _GNU_SOURCE  1
> > +#include <getopt.h>
>
> I suspect this wouldn't work in practice, because any system header can
> drag <features.h> in.

i'm not sure about this, in fact, the line is copied from
grub-probe.c, perhaps i should remove it.

-- 
Bean


