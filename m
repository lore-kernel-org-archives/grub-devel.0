Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gp1Fi-0006JI-To
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 06:35:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gp1Fh-0006IT-5C
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:35:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gp1Ff-0006Hc-DO
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:35:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gp1Ff-0006HQ-8m
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:35:51 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gp1Fe-0001gE-Mr
	for grub-devel@gnu.org; Tue, 28 Nov 2006 06:35:50 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 80E683CCA01E0
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 15:26:46 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 44CDC3CCA017B
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 15:26:46 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 28 Nov 2006 12:35:48 +0100
User-Agent: KMail/1.8.2
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<200611250446.13574.okuji@enbug.org>
	<87psb7hqc4.fsf@night.trouble.net>
In-Reply-To: <87psb7hqc4.fsf@night.trouble.net>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611281235.48809.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.168050, version=0.17.2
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
X-List-Received-Date: Tue, 28 Nov 2006 11:35:53 -0000

On Tuesday 28 November 2006 10:29, Johan Rydberg wrote:
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> > On Saturday 25 November 2006 04:33, Hollis Blanchard wrote:
> >> That's exactly the point: there will be no difference. Both
> >> architectures will use 64-bit types.
> >
> > No. Both should use 32-bit, because GRUB transfers control in 32-bit
> > mode. Passing 64-bit addresses would be useless in this case. Note that
> > the memory map information is 64-bit even in the previous version of
> > Multiboot Spec.
>
> That will not be true for x86_64-efi, which will have to run in long
> mode.

Oh, sorry. I meant "x86_64-pc" in the previous message. I just omitted "pc". 
When the firmware is different, it is feasible to make a different spec, 
but...

But is it true that EFI starts with 64-bit mode? Where is it defined? In UEFI? 
Could you give me a pointer?

Okuji


