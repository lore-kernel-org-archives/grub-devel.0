Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkQT8-0004Fb-7I
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 13:26:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkQT5-0004Cd-N6
	for grub-devel@gnu.org; Thu, 08 Dec 2005 13:26:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkQT0-00049a-CB
	for grub-devel@gnu.org; Thu, 08 Dec 2005 13:26:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkQT0-00049P-4Q
	for grub-devel@gnu.org; Thu, 08 Dec 2005 13:26:06 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkQU3-0006ft-L9
	for grub-devel@gnu.org; Thu, 08 Dec 2005 13:27:11 -0500
Received: from kotoba.storever.com (kotoba.oasis.nexedi.com [212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 87CB33C32065A
	for <grub-devel@gnu.org>; Thu,  8 Dec 2005 19:44:46 +0100 (CET)
Received: from ip6-localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 66E1D3C320657
	for <grub-devel@gnu.org>; Thu,  8 Dec 2005 19:44:46 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 8 Dec 2005 19:25:42 +0100
User-Agent: KMail/1.7.2
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
In-Reply-To: <1134059234.15370.23.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200512081925.42374.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500000, version=0.17.2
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
X-List-Received-Date: Thu, 08 Dec 2005 18:26:12 -0000

On Thursday 08 December 2005 05:27 pm, Peter Jones wrote:
> That being said, what's the reasoning for using this uncommon and
> lossely defined extension in the first place?

Because it is documented very well in the manual and it makes our development 
easier. If you don't use nested functions, you must pass many arguments 
explicitly. This just bloats the code, and makes code less readable, since 
you often have to pass arguments which are not necessary at the first glance. 
I can say that this is a deficiency in ANSI C.

As you may know, most languages support nested definitions. GCC fixes such a 
bad design. So why not using it?

> For that matter, is there a specific intent to use GNU C rather than
> ANSI/ISO C?  I haven't extensively read the list archives, so feel free
> to point me at them if this has been widely discussed.

Anyway, we need a lot of code specific to GCC besides nested functions. For 
example, how do you define that a structure must be packed? Some extensions 
are necessary for low level programming, because the C standard is too poor.

> There's a major point of contention being ignored here.  OS vendors
> don't want to ship executables which require an executable stack.  Full
> stop.

I'd like to hear your opinion as a distributor about the trend of prohibiting 
executable stacks. For me, it sounds just like a paranoid. I can understand 
it when a program takes input from a different user. However, in the context 
of GRUB, what is the benefit? I haven't heard any good reason behind it so 
far.

Okuji



