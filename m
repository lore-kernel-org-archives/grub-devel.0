Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuG2A-0005AB-Vd
	for mharc-grub-devel@gnu.org; Tue, 12 Dec 2006 17:23:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuG26-00057V-JK
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:23:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuG21-00053o-Pk
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:23:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuG20-00053A-KW
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:23:24 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuG20-0000Hz-FN
	for grub-devel@gnu.org; Tue, 12 Dec 2006 17:23:24 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 8F68F3CD0BB6D
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 02:20:34 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 676473CD0BB68
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 02:20:34 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 12 Dec 2006 23:23:22 +0100
User-Agent: KMail/1.8.2
References: <1163545104.12931.49.camel@basalt>
	<200612052123.10177.okuji@enbug.org>
	<1165532843.8900.53.camel@basalt>
In-Reply-To: <1165532843.8900.53.camel@basalt>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200612122323.22692.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.274737, version=0.17.2
Subject: Re: multiboot2: using tags in the multiboot header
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
X-List-Received-Date: Tue, 12 Dec 2006 22:23:31 -0000

On Friday 08 December 2006 00:07, Hollis Blanchard wrote:
> On Tue, 2006-12-05 at 21:23 +0100, Yoshinori K. Okuji wrote:
> > Is it a good spec which forces one to use sample code to be error-free?
>
> Please be serious.

I am perfectly serious here, although I like kidding.

> I'm really not sure why you have such strong objections to this. We're
> talking about a change that is MINOR in terms of code, but will make the
> interface cleaner and more convenient for everybody. Please take a step
> back and consider.

I have considered a lot. Still, considering. I am open to any new idea, but I 
haven't found your opinion convincing yet. I appreciate very much that you 
attempted to challenge this issue, though.

The reason why I object to your idea is that this is about a specification. It 
is a specification which will be used with no fundamental change for many 
years. Look at Multiboot Specification version 0.x. It has been used for 10 
years now without losing any backward compatibility. If we make a mistake, it 
would be a lot of burden for the users. Even if it is small for a given 
developer, the sum of efforts made by all developers is huge. Therefore, I 
need a good reason for every piece of it.

I said "if we make a mistake". This "we" includes myself. So I have spent some 
weeks only on this part before writing up the draft. Basically, you should 
assume that I have one or more reasons behind every part of the draft. So an 
attempt to change a part of it needs to beat reasons that I had in mind.

Okuji


