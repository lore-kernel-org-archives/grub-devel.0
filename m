Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gp163-0007vO-Jd
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 06:25:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gp161-0007tw-7e
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:25:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gp160-0007t8-8W
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:25:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gp160-0007sx-2j
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:25:52 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gp15z-00080a-9L
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:25:51 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 045993CCA0193
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 15:16:47 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D191F3CCA017B
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 15:16:46 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 28 Nov 2006 12:25:49 +0100
User-Agent: KMail/1.8.2
References: <1163466980.1801.44.camel@basalt>
	<200611280808.47507.okuji@enbug.org>
	<20061128105953.GB13402@neonescio.viaisn.org>
In-Reply-To: <20061128105953.GB13402@neonescio.viaisn.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200611281225.49710.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.002842, version=0.17.2
Subject: Re: [RFC] multiboot2 loader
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
X-List-Received-Date: Tue, 28 Nov 2006 11:25:53 -0000

On Tuesday 28 November 2006 11:59, Jeroen Dekkers wrote:
> On Tue, Nov 28, 2006 at 08:08:46AM +0100, Yoshinori K. Okuji wrote:
> > On Sunday 26 November 2006 11:18, Tom=C3=A1=C5=A1 Ebenlendr wrote:
> > > What about having
> > > "Multiboot's" header as a part of "Multiboot project".
> >
> > Multiboot Specification is not a part of GRUB in any sense. It is
> > discussed in this list, only because that is the most realistic at the
> > moment, as all Multiboot developers are GRUB developers, too, AFAIK.
>
> Not part of GRUB in any sense?

No. It is explicitly written that this specification is to define a neutral=
=20
protocol between a boot loader and an operating system.

> It was developed by GRUB developers,=20
> has always been living in the GRUB repository, the official GRUB
> tarball includes it and AFAIK GRUB is the only bootloader to implement
> it.

I know at least one more project which implements Multiboot: Etherboot. The=
=20
support is partial, but it still supports Multiboot.

I talked about excluding the Multiboot Specification from GRUB with RMS a l=
ong=20
time ago, because it was not really a part of GRUB, and it looked like a pa=
rt=20
of it, although it should be regarded as a generic specification, only=20
because it was bundled with GRUB. And, he said that it was more convenient=
=20
for people who would like to utilize GRUB to include the spec, and the spec=
=20
was small enough to distribute with GRUB. His argument sounded good, so I=20
decided to keep it.

But now it might be better to change my mind, since even _you_ misunderstan=
d=20
it. If you don't get it, how many people would understand?

> Saying that multiboot isn't part of GRUB doesn't really make any=20
> sense to me. It could as well have been named "GRUB boot protocol" and
> nobody would consider that strange.

Don't generalize your idea without asking. The spec is not limited to GRUB,=
=20
and GRUB supports more protocols.

Okuji


