Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gp2QL-0008Q1-BB
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 07:50:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gp2QK-0008PA-3M
	for grub-devel@gnu.org; Tue, 28 Nov 2006 07:50:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gp2QH-0008NF-IH
	for grub-devel@gnu.org; Tue, 28 Nov 2006 07:50:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gp2QH-0008NB-Dk
	for grub-devel@gnu.org; Tue, 28 Nov 2006 07:50:53 -0500
Received: from [212.27.42.35] (helo=smtp5-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gp2QH-0004CD-Ci
	for grub-devel@gnu.org; Tue, 28 Nov 2006 07:50:53 -0500
Received: from imp2-g19.free.fr (imp2-g19.free.fr [212.27.42.2])
	by smtp5-g19.free.fr (Postfix) with ESMTP id 18D8E27B5E
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 13:50:30 +0100 (CET)
Received: by imp2-g19.free.fr (Postfix, from userid 33)
	id 0DD2DAC99; Tue, 28 Nov 2006 13:50:30 +0100 (CET)
Received: from APuteaux-151-1-69-33.w81-249.abo.wanadoo.fr
	(APuteaux-151-1-69-33.w81-249.abo.wanadoo.fr [81.249.120.33]) 
	by imp2-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Tue, 28 Nov 2006 13:50:29 +0100
Message-ID: <1164718229.456c3095edcf4@imp2-g19.free.fr>
Date: Tue, 28 Nov 2006 13:50:29 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<200611250446.13574.okuji@enbug.org>
	<87psb7hqc4.fsf@night.trouble.net>
	<200611281235.48809.okuji@enbug.org>
In-Reply-To: <200611281235.48809.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 81.249.120.33
Content-Transfer-Encoding: quoted-printable
Subject: Re: multiboot2: variable data size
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
X-List-Received-Date: Tue, 28 Nov 2006 12:50:56 -0000

Quoting "Yoshinori K. Okuji" <okuji@enbug.org>:

> On Tuesday 28 November 2006 10:29, Johan Rydberg wrote:
> > "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> > > On Saturday 25 November 2006 04:33, Hollis Blanchard wrote:
> > >> That's exactly the point: there will be no difference. Both
> > >> architectures will use 64-bit types.
> > >
> > > No. Both should use 32-bit, because GRUB transfers control in 32-bi=
t
> > > mode. Passing 64-bit addresses would be useless in this case. Note =
that
> > > the memory map information is 64-bit even in the previous version o=
f
> > > Multiboot Spec.
> >
> > That will not be true for x86_64-efi, which will have to run in long
> > mode.
>
> Oh, sorry. I meant "x86_64-pc" in the previous message. I just omitted =
"pc".
> When the firmware is different, it is feasible to make a different spec=
,
> but...
>
> But is it true that EFI starts with 64-bit mode? Where is it defined? I=
n
> UEFI?
> Could you give me a pointer?
Yes, cf tianocore.org.  When compiled for x64, it is x64 code :-)

Tristan.


