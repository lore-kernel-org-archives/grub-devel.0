Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAqos-0002c4-UV
	for mharc-grub-devel@gnu.org; Fri, 04 Jan 2008 12:58:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAqoq-0002by-RW
	for grub-devel@gnu.org; Fri, 04 Jan 2008 12:58:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAqoo-0002bX-Oh
	for grub-devel@gnu.org; Fri, 04 Jan 2008 12:58:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAqoo-0002bP-Fx
	for grub-devel@gnu.org; Fri, 04 Jan 2008 12:58:54 -0500
Received: from spiffy.freedom.ind.br ([201.35.65.91] helo=freedom.ind.br)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <otavio@freedom.ind.br>) id 1JAqon-0005rD-GZ
	for grub-devel@gnu.org; Fri, 04 Jan 2008 12:58:54 -0500
Received: from freedom.ind.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with ESMTP id 809761B28B9
	for <grub-devel@gnu.org>; Fri,  4 Jan 2008 15:39:02 -0200 (BRST)
Received: from internet.ossystems.com.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with ESMTP id 57A03158C2
	for <grub-devel@gnu.org>; Fri,  4 Jan 2008 15:39:02 -0200 (BRST)
Received: from 201.40.162.47 ([201.40.162.47] helo=internet.ossystems.com.br)
	by mail.freedom.ind.br; 4 Jan 2008 15:39:02 -0200
Received: from neumann (unknown [10.1.0.243])
	by internet.ossystems.com.br (Postfix) with ESMTP id BD6E5C28E
	for <grub-devel@gnu.org>; Fri,  4 Jan 2008 15:39:02 -0200 (BRST)
Received: by neumann (Postfix, from userid 1000)
	id 451E3F1DC28; Fri,  4 Jan 2008 15:39:17 -0200 (BRST)
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1196963148.15804.44.camel@dv> <200712180357.38552.okuji@enbug.org>
	<8763yww6mc.fsf@lab.ossystems.com.br>
	<200712220928.28355.okuji@enbug.org> <87lk7534h2.wl@dekkers.cx>
From: Otavio Salvador <otavio@debian.org>
Organization: O.S. Systems Ltda.
X-URL: http://www.debian.org/~otavio/
X-Attribution: O.S.
Date: Fri, 04 Jan 2008 15:39:17 -0200
In-Reply-To: <87lk7534h2.wl@dekkers.cx> (Jeroen Dekkers's message of "Fri\,
	04 Jan 2008 18\:06\:33 +0100")
Message-ID: <87myrl4hiy.fsf@neumann.lab.ossystems.com.br>
User-Agent: Gnus/5.11 (Gnus v5.11) Emacs/22.1 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Switching to git?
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
X-List-Received-Date: Fri, 04 Jan 2008 17:58:57 -0000

Jeroen Dekkers <jeroen@vrijschrift.org> writes:

> At Sat, 22 Dec 2007 09:28:28 +0100,
> Yoshinori K. Okuji wrote:
>> 
>> On Tuesday 18 December 2007 13:05, Otavio Salvador wrote:
>> > Personally I don't like bazaar due performance problem. It's really
>> > slow for big projects (it wouldn't be a big problem since GRUB is a
>> > small one) and it changes its data format too ofthen.
>> 
>> Hmm, I thought they have fixed the performance issues already? About the data 
>> format, I have no idea. jbailey, do you have any comment? ;)
>
> I've used bzr when working on my summer of code project 1.5 years ago
> and didn't have any issues with performance. And this was before they
> did all the performance improvements. Maybe with big source trees like
> Linux it's still too slow, but for GRUB this is really no problem.

I'm not talking about working locally (looks like this is what you've
done) but pulling and pushing changes remotely.

> The changes in data format shouldn't really be any problem in
> practice, because newer versions can still read the older disk format
> and the network protocol doesn't change most of the time.

I think it's. If you want to gain their performance improvements you
_need_ to upgrade. So _all_ people involved will need to have the need
version installed too.

-- 
        O T A V I O    S A L V A D O R
---------------------------------------------
 E-mail: otavio@debian.org      UIN: 5906116
 GNU/Linux User: 239058     GPG ID: 49A5F855
 Home Page: http://otavio.ossystems.com.br
---------------------------------------------
"Microsoft sells you Windows ... Linux gives
 you the whole house."


