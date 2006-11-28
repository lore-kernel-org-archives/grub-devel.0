Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gox5N-0004DU-Um
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 02:08:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gox5L-0004BQ-DJ
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:08:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gox5J-00049E-3V
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:08:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gox5I-00048Y-Bi
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:08:52 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gox5H-0002Qm-Lt
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:08:51 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 305833CCA0181
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 10:59:41 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id ED7973CCA017B
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 10:59:40 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 28 Nov 2006 08:08:46 +0100
User-Agent: KMail/1.8.2
References: <1163466980.1801.44.camel@basalt>
	<200611250356.51500.okuji@enbug.org>
	<1399.84.242.81.204.1164536314.squirrel@drak.ucw.cz>
In-Reply-To: <1399.84.242.81.204.1164536314.squirrel@drak.ucw.cz>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200611280808.47507.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000068, version=0.17.2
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
X-List-Received-Date: Tue, 28 Nov 2006 07:08:56 -0000

On Sunday 26 November 2006 11:18, Tom=E1=B9 Ebenlendr wrote:
> And should the multiboot header file be "Grub's"?

If the header is written for GRUB, yes. If it has no relationship with GRUB=
,=20
no. That's very simple.

> What about having=20
> "Multiboot's" header as a part of "Multiboot project".=20

Multiboot Specification is not a part of GRUB in any sense. It is discussed=
 in=20
this list, only because that is the most realistic at the moment, as all=20
Multiboot developers are GRUB developers, too, AFAIK.

It is perfectly reasonable to provide sample code with the Multiboot=20
Specification. However, there is no reason to use the same code in GRUB. Th=
e=20
code for GRUB is written for GRUB, and the header can be quite different fr=
om=20
such sample code. For instance, look at GNU Mach. It does not use any code=
=20
from GNU GRUB, even though both are GNU projects. This makes sense, because=
=20
the requirement for a project is different from that for another.

I repeat: GRUB is not a library. GRUB does not need to provide a generic=20
implementation which can be reused for other projects, and should not try t=
o=20
do it.

Okuji


