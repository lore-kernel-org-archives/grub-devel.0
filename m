Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GBGBf-0000Py-6H
	for mharc-grub-devel@gnu.org; Thu, 10 Aug 2006 15:27:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GBGBd-0000Nh-Rs
	for grub-devel@gnu.org; Thu, 10 Aug 2006 15:27:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GBGBd-0000Mc-55
	for grub-devel@gnu.org; Thu, 10 Aug 2006 15:27:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GBGBc-0000MG-WD
	for grub-devel@gnu.org; Thu, 10 Aug 2006 15:27:21 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GBGGb-00036f-9R
	for grub-devel@gnu.org; Thu, 10 Aug 2006 15:32:29 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 1DF033C71D96C
	for <grub-devel@gnu.org>; Thu, 10 Aug 2006 23:32:50 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A2A8F3C71D96B
	for <grub-devel@gnu.org>; Thu, 10 Aug 2006 23:32:49 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 10 Aug 2006 21:27:19 +0200
User-Agent: KMail/1.8.2
References: <20060805121612.GA15721@titanium.v3.ca>
In-Reply-To: <20060805121612.GA15721@titanium.v3.ca>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200608102127.20018.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.454699, version=0.17.2
Subject: Re: Build environment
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
X-List-Received-Date: Thu, 10 Aug 2006 19:27:22 -0000

On Saturday 05 August 2006 14:16, Jeff Bailey wrote:
> I'll start by saying that I have nothing but hate for the build
> environment in grub2.

That's your freedom. :p

> I realise that automake can be equally confusing in many ways, but it
> has two main advantages: 1) Everyone knows it already, 2) Other people
> are helping solve bugs with it.

Automake is unacceptable, since it does not support what GRUB 2 requires. For 
instance, how do you specify different compilers for different targets? I can 
enumerate a lot of deficiency in automake, as I was an automake developer, 
but I don't think it's worth doing here. The only way to fix automake is to 
redesign it from scratch; then this is much more work than writing our own 
Makefile generator.

Note that our generator is designed for those who know automake to understand 
very easily. The way of how it works is quite similar to automake.

>  * No autodetection of Makefile snippet, to auto update them.  No
> generic rules to handle the updating when testing.

I do not understand this. What rules do you need?

>  * No obvious well to tell how it's getting to any given phase.  No
> documentation.

Because I think it is too trivial for those who know GNU make.

>  * Dependancy generation is run too early.  Initial dependancies are
> broken.

Yes, I agree. Please feel free to improve it.

>  * No obvious way to add dependancies to specific files that need them.

It is obvious. You just write a dependency as in GNU make. Like automake, 
every line is verbosely copied.

>  * Order in .mk files is important even for seemingly unrelated clauses.

I haven't notified this.

Okuji


