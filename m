Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI0lB-0005EA-St
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 07:00:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI0l9-0005Dx-Sy
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:00:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI0l8-0005Dc-59
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:00:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI0l7-0005DR-W5
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:00:42 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JI0l7-0001WZ-Cl
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:00:41 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0OC0e9q080128
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 13:00:40 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1201037771.6688.2.camel@solid.paris.klabs.be>
	<1201125050.20596.29.camel@solid.paris.klabs.be>
	<20080123222741.GB29822@thorin> <200801241005.05806.okuji@enbug.org>
	<41627.195.182.17.33.1201172875.squirrel@www.klabs.be>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jan 2008 13:01:59 +0100
In-Reply-To: <41627.195.182.17.33.1201172875.squirrel@www.klabs.be> (Franklin
	PIAT's message of "Thu, 24 Jan 2008 12:07:55 +0100 (CET)")
Message-ID: <874pd35t54.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: grub manpages...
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
X-List-Received-Date: Thu, 24 Jan 2008 12:00:44 -0000

"Franklin PIAT" <fpiat@bigfoot.com> writes:

> On Thu, January 24, 2008 10:05, Yoshinori K. Okuji wrote:
>> On Wednesday 23 January 2008 23:27, Robert Millan wrote:
>>> On Wed, Jan 23, 2008 at 10:50:50PM +0100, Franklin PIAT wrote:
>>> > Hello,
>>> >
>>> > I've started more manpages :
> [..]
>>> > What would be your preferred file format ?
>> Info is mandantory to be fully compatible with the GNU Coding Standards.
>> And, Info is very convenient to write detailed information, such as a
>> tutorial.
> I personnaly don't like info (actually, I never fount a proper info
> browser). However I'm willing to do what you prefer.

Please have a look at the GRUB Legacy manual.  It's quite big and the
approach cannot directly be compared to a manpage.

>> So having a manual in Info format is a must.
> Fine.
>
>> Manpages are convenient for quick references. Of course, they are good
>> to have. However, maintaining two separate manuals is a pain. That was
>> why GRUB Legacy simply used automatically generated manpages.
> I guess we can do it again.
>
>> So, I accept manually written manpages, only if someone is going to
>> maintain them seriously for a long, long time (years).
> I'm not planning to maintain grub infopages for long time. I'll try
> to keep up-to-date until it gets stable (hopefully not much more than a
> year ;).

Okuji meant manpages.  We are willing to maintain an info manual.
Although your willingness to maintain it for a while will certainly
help.

--
Marco



