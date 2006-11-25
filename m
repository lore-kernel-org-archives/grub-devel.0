Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GnnrS-0001R7-De
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 22:05:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GnnrQ-0001Qz-Rf
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:05:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GnnrN-0001QA-DN
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:05:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GnnrN-0001Q4-AR
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:05:45 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GnnrN-0000bO-3V
	for grub-devel@gnu.org; Fri, 24 Nov 2006 22:05:45 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 5FD9A3C79B06D
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:55:14 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 380053C79B06C
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:55:14 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 25 Nov 2006 04:05:43 +0100
User-Agent: KMail/1.8.2
References: <1163545104.12931.49.camel@basalt>
	<1164125928.29331.24.camel@basalt>
	<1164130552.456338f8c9d98@imp3-g19.free.fr>
In-Reply-To: <1164130552.456338f8c9d98@imp3-g19.free.fr>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611250405.43515.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.010232, version=0.17.2
Subject: Re: multiboot2: make multiboot header optional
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
X-List-Received-Date: Sat, 25 Nov 2006 03:05:49 -0000

On Tuesday 21 November 2006 18:35, tgingold@free.fr wrote:
> > Do you have a proposal to solve this problem? Are you advocating
> > dropping the multiboot header, since we can load ELF files without it?
>
> I am advocating dropping multiboot header on ia64 *only*.  Basically even
> if we implement it, nobody will use it.

I don't like this. If we drop it, we should do it on all architectures. If we 
don't, we should keep it on all architectures. We should make it consistent.

Okuji


