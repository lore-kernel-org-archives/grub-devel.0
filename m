Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMSUp-0006iP-PG
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 14:58:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMSUn-0006fZ-TA
	for grub-devel@gnu.org; Fri, 25 Jul 2008 14:58:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMSUm-0006dh-EZ
	for grub-devel@gnu.org; Fri, 25 Jul 2008 14:58:29 -0400
Received: from [199.232.76.173] (port=37264 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMSUm-0006dW-8K
	for grub-devel@gnu.org; Fri, 25 Jul 2008 14:58:28 -0400
Received: from lethe.ofobscurity.com ([64.85.165.57]:40145)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1KMSUl-00086z-Hi
	for grub-devel@gnu.org; Fri, 25 Jul 2008 14:58:28 -0400
Received: from user-160u3tu.cable.mindspring.com ([76.15.15.190]
	helo=anan7.local) by lethe.ofobscurity.com with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>) id 1KMSUb-0007ig-Cp
	for grub-devel@gnu.org; Fri, 25 Jul 2008 14:58:17 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: CoreDump.us
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 25 Jul 2008 14:58:23 -0400
User-Agent: KMail/1.9.9
References: <ca0f59980807250938k5632157l1ab12a89d1f74bab@mail.gmail.com>
	<200807251319.38699.Chris.Knadle@coredump.us>
	<ca0f59980807251045s13f8f1a6h1bb49b333df30878@mail.gmail.com>
In-Reply-To: <ca0f59980807251045s13f8f1a6h1bb49b333df30878@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807251458.23483.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Misc patches for grub2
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
X-List-Received-Date: Fri, 25 Jul 2008 18:58:30 -0000

On Friday 25 July 2008, Bean wrote:
> On Sat, Jul 26, 2008 at 1:19 AM, Chris Knadle <Chris.Knadle@coredump.us> 
wrote:
> > On Friday 25 July 2008, Bean wrote:
> >> 4. rename appleloader command to bootcamp
> >>
> >> The name appleloader may be a little confusing, bootcamp seems to be a
> >> better choice.
> >
> >   Rather than patching all of the content from appleloader.c to
> > bootcamp.c you may want to consider doing a 'git-mv' to rename the file
> > instead.
>
> Yes, i do use git-mv to rename files, but when i use git-diff to
> generate the patch, it looks like this.

   Oh...  Okay I think I understand why.  'git-diff -M' can detect the renames 
and just list them, but the 'patch' command can't use that to incorporate the 
renames, which is probably why the -M behavior isn't the default.  

   So...  nevermind.  ;-)

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us


