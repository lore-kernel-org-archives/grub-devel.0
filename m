Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gnp69-0007cE-W6
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 23:25:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gnp69-0007by-13
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:25:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gnp67-0007ay-Il
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:25:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gnp66-0007al-Uv
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:25:03 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gnp66-0005pR-SV
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:25:03 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 118EE3C79B06D
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 08:14:33 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D61053C79B06C
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 08:14:32 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 25 Nov 2006 05:25:00 +0100
User-Agent: KMail/1.8.2
References: <1163545104.12931.49.camel@basalt>
	<200611250359.19398.okuji@enbug.org>
	<1164425741.3827.23.camel@diesel>
In-Reply-To: <1164425741.3827.23.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611250525.00823.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000341, version=0.17.2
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
X-List-Received-Date: Sat, 25 Nov 2006 04:25:05 -0000

On Saturday 25 November 2006 04:35, Hollis Blanchard wrote:
> > I don't like it very much. My first draft was exactly like this. But,
> > after some discussion in the IRC, I decided to revert my idea, because
> > specifying so many parameters by hand really sucks. It is too
> > error-prone.
>
> Bits are less error-prone?

Less typing is less error-prone.

> How about this:
>         MB_START_TAGS()
>         MB_LOADADDR(0x1234)
>         MB_ENTRYADDR(0x1234)
>         MB_END_TAGS()

How to abbreviate information does not matter. When one implements an OS, she 
must put the definition at somewhere anyway. Even if we provide a sample 
implementation, not all people won't use it, because there are various 
assemblers and compilers. For example, if our example is for GNU as, nasm 
users won't use it. So the spec must be simple.

Okuji


