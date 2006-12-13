Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gub9L-0004vr-Ec
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 15:56:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gub9J-0004uh-Ll
	for grub-devel@gnu.org; Wed, 13 Dec 2006 15:56:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gub9I-0004tg-0j
	for grub-devel@gnu.org; Wed, 13 Dec 2006 15:56:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gub9H-0004tc-Te
	for grub-devel@gnu.org; Wed, 13 Dec 2006 15:56:19 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gub9I-0002BF-0l
	for grub-devel@gnu.org; Wed, 13 Dec 2006 15:56:20 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 113473CD0BB38
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 00:53:54 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D25193CD0BB34
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 00:53:53 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 13 Dec 2006 21:56:17 +0100
User-Agent: KMail/1.8.2
References: <1163545104.12931.49.camel@basalt>
	<200612122308.26778.okuji@enbug.org>
	<1165983499.10549.16.camel@diesel>
In-Reply-To: <1165983499.10549.16.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200612132156.17902.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499452, version=0.17.2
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
X-List-Received-Date: Wed, 13 Dec 2006 20:56:21 -0000

On Wednesday 13 December 2006 05:18, Hollis Blanchard wrote:
> I'm willing to go along with this, since I realized that only a tiny
> number of people will need to use this flags (and that number does not
> include me :). It seemed to work for GRUB Legacy, so I guess it can work
> here too.

Great. Finally we succeeded to agree (well, with some comprise?). :)

> My loader code doesn't currently read either tags or flags, and since
> most people don't need this functionality I plan to check it in without
> that; it can be added later as needed.

OK. So we can now proceed to the next question: whether it is a good idea to 
omit a header when it is not absolutely required (i.e. ELF and no flags). 
Honestly, I am quite neutral to this decision. I think it is a good 
convention to always put a kind of "magic" (e.g. think of the command "file" 
or libmagic), while the benefit of not writing anything special to Multiboot 
is also attractive.

What do others think about this?

Okuji


