Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CHS7F-00064s-Eq
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2004 15:15:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CHS7D-00063d-US
	for grub-devel@gnu.org; Tue, 12 Oct 2004 15:15:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CHS7C-00062e-VV
	for grub-devel@gnu.org; Tue, 12 Oct 2004 15:15:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CHS7C-00062W-Ra
	for grub-devel@gnu.org; Tue, 12 Oct 2004 15:15:18 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CHS02-0007ZF-20
	for grub-devel@gnu.org; Tue, 12 Oct 2004 15:07:54 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CHS01-0001UE-BJ
	for grub-devel@gnu.org; Tue, 12 Oct 2004 12:07:53 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <877jpvj0r9.fsf@night.trouble.net>
References: <6C8637B2-1C58-11D9-AD2F-000A95A0560C@penguinppc.org>
	<877jpvj0r9.fsf@night.trouble.net>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <0224E79D-1C82-11D9-A7DE-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 12 Oct 2004 14:07:49 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79dff5b7452d5ed7c1244e371a6b3523ab350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: Re: ChangeLogs?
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
X-List-Received-Date: Tue, 12 Oct 2004 19:15:20 -0000

On Oct 12, 2004, at 12:37 PM, Johan Rydberg wrote:
>
> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> ChangeLog files are new to me, so could somebody help explain them?
>> (Yes I've read the GNU Coding Standards.)
>>
>> It seems to me that the ChangeLog is an anachronism born in a time
>> before source control systems, and a poor substitute for the actual
>> patch. The GCS does not explain the role of the ChangeLog file in the
>> context of a system like CVS, and I find that to be a glaring
>> omission. Why would you want a ChangeLog when CVS can tell you what
>> *really* happened?
>
> ChangeLogs is must like you said, an inheritance from the time when VC
> systems wasn't wide spread.  But it still fills an function.  CVS, and
> before that, RCS, are both file-based VC systems.  By adding an
> ChangeLog entry describing all changes you get the _feeling_ of a
> changeset / patchset based VC system.  This is also the reason why you
> describe _what_ changed, and not _why_ it changed.

A worthy goal... though you don't need a ChangeLog file for that when 
you have version control logs. Your "changeset comment" just goes in 
the commit message.

Also, you can see that changeset comments on a project like the Linux 
kernel are not nearly as verbose as the ChangeLog standards here.

So I guess I have two issues: 1) the file itself has been long 
obsolete, and 2) the contents of the file aren't as easy to read as 
truly high-level comments, and aren't as explicit as the patch they 
describe.

> Another reason for having ChangeLogs is that it is easier to read an
> ChangeLog than browsing through large amounts of patches.  Say that
> person A commits a patch, or patchset.  Then persons B, C and D
> commits other changes.  And then it's time for you to commit your
> patch, but suddenly nothing works.  You get a segmentation error in
> the function "foobar".  What to do?  Well, the simplest thing is to
> bring up the ChangeLog, search for "foobar", and see if any of these
> changes could possibly be the reason for your troubles.

Even CVS, which is not exactly a shining star of version control, can 
accomplish this task very easily through either "cvs log <file>" or 
"cvs annotate <file>".

> A third reason is that it at times can be hard to interpret patches,
> even if they are in unidiff format.

The description "New function" may be easy to read when a diff is 
messy, but it won't help you discover the source of regressions.

> Summary: It is easy to read ChangeLogs.
>
> But ChangeLogs will most likely go away, or at least change, when
> changeset based VC system (GNU Arch, for example) gets more wide
> spread usage.

I eagerly await that day...

>> I guess my real problem is the level of detail in the ChangeLog: way
>> too much, or way too little. If you want that much detail, read the
>> patch. "New variable" doesn't give you enough detail anyways: What
>> type is it? Where is it initialized? Where is it used? Or it gives you
>> too much detail: maybe you just want to know that there's a firmware
>> bug in certain systems that we work around by setting a flag so later
>> code knows to avoid it.
>
> Remember that you should only describe _what_ you have changed.  If
> you want to clearify something, put it in a comment in the source.

But "new variable" and "new function" isn't even close to telling you 
_what_ .

-Hollis



