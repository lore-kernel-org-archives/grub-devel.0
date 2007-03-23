Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HUXrb-00052i-EN
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2007 20:42:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HUXrY-0004z7-QS
	for grub-devel@gnu.org; Thu, 22 Mar 2007 20:42:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HUXrW-0004yd-Fw
	for grub-devel@gnu.org; Thu, 22 Mar 2007 20:42:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HUXrW-0004ya-B0
	for grub-devel@gnu.org; Thu, 22 Mar 2007 19:42:34 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HUXpf-0000RV-Bg
	for grub-devel@gnu.org; Thu, 22 Mar 2007 20:40:39 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 847DD3CEF9F21
	for <grub-devel@gnu.org>; Fri, 23 Mar 2007 05:21:03 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 144033CEF0034
	for <grub-devel@gnu.org>; Fri, 23 Mar 2007 05:21:03 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 23 Mar 2007 01:40:37 +0100
User-Agent: KMail/1.8.2
References: <1174238837.26780.13.camel@diesel>
	<5.2.1.1.2.20070321170919.0267acb8@maildrop.znyx.com>
In-Reply-To: <5.2.1.1.2.20070321170919.0267acb8@maildrop.znyx.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200703230140.37323.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.051940, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Native Endianess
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
X-List-Received-Date: Fri, 23 Mar 2007 00:42:37 -0000

On Thursday 22 March 2007 01:11, Dan Weaver wrote:
> Context:
> The new Multiboot specification uses the term Native Endianess to imply
> that big endian processors can load big endian objects and little endian
> processors can load little endian objects.
>
> Ambiguity:
> The Power PC is considered a Big Endian machine but can be booted in little
> endian mode.  The term Native is vague.
>
> Objective:
> Define a tern or definition that clearly states the ability of the boot
> loader.

Right. Rather than going to define a one-fit-into-all rule, I prefer to 
describe this:

  The native endianess _must_ be defined in every architecture-specific
  section explicitly.

Probably this is necessary for natural address size, etc.

Okuji


