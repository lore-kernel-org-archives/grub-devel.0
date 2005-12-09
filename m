Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ekr44-00025P-Nl
	for mharc-grub-devel@gnu.org; Fri, 09 Dec 2005 17:50:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ekr41-00024z-Ku
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:50:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ekr40-00024V-D3
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:50:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ekr40-00024Q-4X
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:50:04 -0500
Received: from [32.97.110.154] (helo=e36.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Ekr5G-0006Jd-MS
	for grub-devel@gnu.org; Fri, 09 Dec 2005 17:51:22 -0500
Received: from d03relay04.boulder.ibm.com (d03relay04.boulder.ibm.com
	[9.17.195.106])
	by e36.co.us.ibm.com (8.12.11/8.12.11) with ESMTP id jB9MndAs020169
	for <grub-devel@gnu.org>; Fri, 9 Dec 2005 17:49:39 -0500
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by d03relay04.boulder.ibm.com (8.12.10/NCO/VERS6.8) with ESMTP id
	jB9MpEmB098782
	for <grub-devel@gnu.org>; Fri, 9 Dec 2005 15:51:15 -0700
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	jB9Mnca6003730
	for <grub-devel@gnu.org>; Fri, 9 Dec 2005 15:49:38 -0700
Received: from iron.austin.ibm.com (iron.austin.ibm.com [9.53.41.19])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	jB9MnckU003718; Fri, 9 Dec 2005 15:49:38 -0700
From: Hollis Blanchard <hollis@penguinppc.org>
To: grub-devel@gnu.org
Date: Fri, 9 Dec 2005 16:49:19 -0600
User-Agent: KMail/1.8.2
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
In-Reply-To: <1134059234.15370.23.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200512091649.19820.hollis@penguinppc.org>
Cc: 
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Fri, 09 Dec 2005 22:50:06 -0000

On Thursday 08 December 2005 10:27, Peter Jones wrote:
>
> That being said, what's the reasoning for using this uncommon and
> lossely defined extension in the first place? =C2=A0The way GRUB (both 2 =
and
> Legacy) uses nested functions, it's no better than just having a method
> vector, and certainly not easier to read.

I do find nested functions very easy to read...

What do you mean by "method vector"?

> Not only that, but the trend=20
> going forward is towards *less* support of executable stacks, not more.
> I wouldn't expect that to stop with us and for Apple, especially now
> that there's widespread support for non-executable pages on Intel
> hardware.

Yes, this is definitely a problem.

> Would you be amicable to patches which
> change code from using nested functions to a more C-like implementation?
> (I don't mean like the patch in my current GRUB Legacy package;
> something cleaner than that hacky approach.)

Do you have any specific ideas? I'm very interested, but I honestly don't k=
now=20
how it could be done (other than the method you described of creating custo=
m=20
structs and passing pointers to those).

> > Enable the executable stack using:
> > 1) Set some bit in the ELF file so the OS knows we want this
> > =C2=A0 (that's what linux does).
> > 2) Enable it using some function.
> > 3) Creating our own stack.
>
> There's a major point of contention being ignored here. =C2=A0OS vendors
> don't want to ship executables which require an executable stack. =C2=A0F=
ull
> stop.

Would be alright if we could enable execute permission only on the specific=
=20
pages needed (as known by GCC)? GCC provides an ENABLE_EXECUTE_STACK macro,=
=20
but it seems that is not currently used on Linux. It is used on the various=
=20
BSDs.

> Currently in RHEL and Fedora Core, we (somewhat kludgedly) fix GRUB not
> to need an executable stack for the normal operations that happen during
> grub-install. =C2=A0If we're ever to move to GRUB 2, it'll either need to=
 not
> use nested functions, or I'm going to wind up doing the same
> modifications to it.
>
> I really hope you're willing to entertain patches that remove use of
> nested functions. =C2=A0If so, I'll certainly put some effort that direct=
ion
> when next I look at moving RHEL and Fedora to GRUB 2.

I am willing to entertain them.

Marco found a nice description from Roland McGrath on this subject:=20
https://www.redhat.com/archives/fedora-devel-list/2003-November/msg00838.ht=
ml

His only suggestions for nested functions were a) do not use function point=
ers=20
with them, or b) rewrite them entirely.

=2DHollis


