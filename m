Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQdoq-0007R1-RD
	for mharc-grub-devel@gnu.org; Fri, 22 Sep 2006 01:43:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQdoo-0007Kf-RB
	for grub-devel@gnu.org; Fri, 22 Sep 2006 01:43:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQdon-0007IO-Ob
	for grub-devel@gnu.org; Fri, 22 Sep 2006 01:43:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQdon-0007Hk-IB
	for grub-devel@gnu.org; Fri, 22 Sep 2006 01:43:21 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GQdsT-0007xL-02
	for grub-devel@gnu.org; Fri, 22 Sep 2006 01:47:09 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 6B4AA3CBF6446
	for <grub-devel@gnu.org>; Fri, 22 Sep 2006 10:05:08 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id C43B73CBF6445
	for <grub-devel@gnu.org>; Fri, 22 Sep 2006 10:05:07 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 22 Sep 2006 07:42:38 +0200
User-Agent: KMail/1.8.2
References: <20060917203924.GA3073@khazad.dyndns.org>
	<200609210355.54781.okuji@enbug.org>
	<20060921173419.GA25491@khazad.dyndns.org>
In-Reply-To: <20060921173419.GA25491@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200609220742.38442.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499993, version=0.17.2
Subject: Re: [PATCH] don't abort with error if realpath fails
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
X-List-Received-Date: Fri, 22 Sep 2006 05:43:23 -0000

On Thursday 21 September 2006 19:34, Robert Millan wrote:
> Sure.  The purpose of realpath here isn't really to verify device
> existance; that ought to happen later if (and only if) we're actualy going
> to use that device.
>
> Suppose this device.map:
>
> (hd0)	/dev/hda
> (xxx)	/dev/idontexist
>
> Theoricaly, when grub-setup is told to act on (hd0) it shouldn't care that
> /dev/idontexist doesn't exist (it could be listed because it was generated
> by an older grub, because the device disappeared, etc).  However, because
> of the realpath canonicalisation, as a collateral result we get to abort if
> _any_ of the entries are wrong:

I understand what you mean. Thank you.

> My point is that grub should be fault tollerant and not care that
> /dev/idontexist is broken, specialy since device.map is a file that is
> subject for input from either user or older grub (including grub legacy),
> and we have little control about its contents.

I describe my own opinion here. GRUB itself must be extremely fault-tolerant, 
as the user cannot boot up a machine if GRUB fails. However, the installer of 
GRUB must be extremely error-sensitive, as the user cannot boot up a machine 
if the installation happens _wrongly_. If a device map contains any error, 
it's likely that the user made some mistake or skip over erroneous 
information. Personally I much, much prefer that GRUB is not installed in 
this case. Failing in installing GRUB is better than making a machine 
unbootable.

Okuji


