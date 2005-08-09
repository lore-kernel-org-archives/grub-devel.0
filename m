Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2ZDF-00038l-Eb
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2005 14:52:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2ZD7-00035D-9p
	for grub-devel@gnu.org; Tue, 09 Aug 2005 14:52:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2ZD2-00032I-Kb
	for grub-devel@gnu.org; Tue, 09 Aug 2005 14:52:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2ZD1-0002wV-Vi
	for grub-devel@gnu.org; Tue, 09 Aug 2005 14:52:20 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2ZIA-0005iW-Uu
	for grub-devel@gnu.org; Tue, 09 Aug 2005 14:57:39 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A5F2BFFC1FE0
	for <grub-devel@gnu.org>; Tue,  9 Aug 2005 20:43:12 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	9 Aug 05 18:43:12 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 9 Aug 2005 20:42:18 +0200
User-Agent: KMail/1.7.2
References: <200508071939.45278.okuji@enbug.org>
	<200508090832.46271.okuji@enbug.org>
	<68a264cc93143668fe23b0948c24d7b8@penguinppc.org>
In-Reply-To: <68a264cc93143668fe23b0948c24d7b8@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508092042.18530.okuji@enbug.org>
Subject: Re: GRUB 1.90 is released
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
X-List-Received-Date: Tue, 09 Aug 2005 18:52:29 -0000

On Tuesday 09 August 2005 15:43, Hollis Blanchard wrote:
> You mentioned you wanted to release something "in the beginning of
> August." There was no rush this weekend, and I think it would have been
> polite to give people time to fix the PPC build before releasing.

I'm sorry, but I must insist my own idea about this point.

The planning has been written in the wiki. It explicitly said that the date 
would be 2005-08-07.

Besides that, the next weekend is too late. Since I have very little time in 
weekdays, if I had given it up on the 7th, I would have to postpone till the 
13th or 14th. Do you think this is still "the beginning of August"? For me, 
it is the middle of August.

I don't think my action was impolite. Because you or anyone else didn't oppose 
to my proposal of making a release "regardless of the status", I assume that 
it was an approval. Am I wrong?

I'd like to describe why I stick to the scheduling. In GRUB Legacy, I was not 
a release manager at the beginning. Gordon was the official maintainer, and I 
simply assisted him. After that, I had to manage releases myself, but I 
couldn't realize the importance of making a release regularly and quickly, 
since I had no experience. I often missed release points, because I hesitated 
to do it when I felt that something was not working or missing. That affected 
the development badly, since many people kept using old versions and didn't 
try the latest. This is one reason why GRUB Legacy has never been a stable 
version.

That gave me a lesson that it is sometimes necessary to ignore negative things 
to obtain more benefits. I do not want to make the same mistake again in GRUB 
2. If you see successful projects (at the aspect of development), most of 
them make releases very often or regularly. If you see failing projects, most 
of them do not make releases very well. I don't think I need to list up 
examples here.

As long as GRUB 2 is at a developmental phase, I'd like to keep the policy of 
making releases regularly, regardless of the status. That's because I know 
that releases can be extremely delayed, once I accept to put a delay.

At the current stage, the purpose of releases is not to provide ready-to-use 
distributions, but to get more developers interested in GRUB 2, as Marco 
pointed out. If one does not try to look at the source code only because it 
is not compilable, he/she won't take part in the development anyway, so we 
don't have to care.

I hope you would understand my point.

Okuji


