Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEmps-00031A-EC
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 09:32:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEmpp-0002yr-LJ
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:32:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEmpo-0002y0-0L
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:32:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEmpn-0002xk-Gt
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:32:11 -0500
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JEmpn-0007sa-6v
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:32:11 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0FEW9II003927
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 15:32:10 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980712310751h3e5af8cet9a729310b008cf0b@mail.gmail.com>
	<87ir1xftyi.fsf@xs4all.nl>
	<ca0f59980801131118p636fa8d1t4c24a32972957d7c@mail.gmail.com>
	<8763xv4a7t.fsf@xs4all.nl>
	<ca0f59980801150430y2cd8b1b2l37076e2d0c670fcf@mail.gmail.com>
	<87abn71ct0.fsf@xs4all.nl>
	<ca0f59980801150557n5ac870f0ve10db27c7588d782@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Jan 2008 15:33:05 +0100
In-Reply-To: <ca0f59980801150557n5ac870f0ve10db27c7588d782@mail.gmail.com>
	(bean123ch@gmail.com's message of "Tue, 15 Jan 2008 21:57:19 +0800")
Message-ID: <87fxwzyx9a.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Bug fix for parser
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
X-List-Received-Date: Tue, 15 Jan 2008 14:32:14 -0000

Bean <bean123ch@gmail.com> writes:

> On Jan 15, 2008 8:41 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>> Right.  I am completely unhappy with the lexer as it is now... :-/
>> The main reason for writing it manually is that flex depends on all
>> kinds of stuff I do not want in GRUB.  Like reading files, etc.
>>
>> Thanks a lot for fixing bugs related to scripting.  Lately I am rather
>> busy and I was the only person who worked on it.  More testing, better
>> error handling, etc is appriciated.
>>
>> I still have an unfinished "test" command on my HD.
>
> thanks, if there is no problem, i would commit this now.

If you mean your patch, that's fine for me.  Please do not forget to
rename script_1.  Are there any other issues I brought up?

--
Marco



