Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FlpKi-0001WX-JZ
	for mharc-grub-devel@gnu.org; Thu, 01 Jun 2006 11:43:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FlpKg-0001Vy-LI
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:43:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FlpKg-0001Vk-9w
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:43:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FlpKg-0001Vh-44
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:43:34 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FlpQw-00026o-S3
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:50:03 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 00CB63CAD2ECE
	for <grub-devel@gnu.org>; Thu,  1 Jun 2006 19:18:36 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 5FF7F3CAD2ECD
	for <grub-devel@gnu.org>; Thu,  1 Jun 2006 19:18:34 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 1 Jun 2006 17:43:31 +0200
User-Agent: KMail/1.8.2
References: <200605262104.55720.okuji@enbug.org>
	<200605310302.20147.okuji@enbug.org>
	<1287.213.192.3.1.1149065969.squirrel@drak.ucw.cz>
In-Reply-To: <1287.213.192.3.1.1149065969.squirrel@drak.ucw.cz>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200606011743.31349.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.052633, version=0.17.2
Subject: Re: configure host and target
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
X-List-Received-Date: Thu, 01 Jun 2006 15:43:34 -0000

On Wednesday 31 May 2006 10:59, Tom=E1=B9 Ebenlendr wrote:
> So if I understand it correctly:
>   Grub & modules (i.e., everything that is run w/o OS) is target.

Yes.

>   Grub-emu (i.e., everythhing that is run in some OS) is host.

Not really. grub-emu is a debugging tool, so, strictly speaking, it would b=
e=20
better to compile grub-emu with the build type...

>   We don't have "make-tools" in c-code nor asm. (This is host in
> some projects:
>     tools that are first compiled and then used while compiling another
>     parts)

They should use a build type instead of a host type, if any. GRUB does not=
=20
have such a program any longer, as I have rewritten genmoddep with awk. IMO=
,=20
it is not required in most cases to write this kind of programs in C these=
=20
days, because scripting languages are good enough to assist build processes.

Okuji


