Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ni6mD-0003pJ-D4
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2010 08:50:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ni6mB-0003nz-HW
	for grub-devel@gnu.org; Thu, 18 Feb 2010 08:50:43 -0500
Received: from [140.186.70.92] (port=43098 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ni6m9-0003nd-4q
	for grub-devel@gnu.org; Thu, 18 Feb 2010 08:50:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1Ni6m6-0002Z8-Eo
	for grub-devel@gnu.org; Thu, 18 Feb 2010 08:50:41 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:54041)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1Ni6m6-0002Yw-AE
	for grub-devel@gnu.org; Thu, 18 Feb 2010 08:50:38 -0500
Received: by fxm8 with SMTP id 8so8932726fxm.26
	for <grub-devel@gnu.org>; Thu, 18 Feb 2010 05:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=NMnFdftMQXn8P6k68FauZ3WXRhhOhr3sisPGDVO4OfA=;
	b=ZZn6SqMISSlBa0fa+x4LU7ClEpc4kVkM5A4IUgfdHc0bdXS8EwLueBub7SaqpOHLnl
	MLMr4bal+CzmrCxsCO7Z/4OuaATgSZoQKuc8Rlw/Pdx19l4Zjfu2RrwCxyfwQ0XQaHWc
	EyKSqr5dDuCM4TraGsi/s1kwRNvSrrdyf1KE4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	b=jdR8PzLjwudt63rshWoJqbG/Hqqg36C1+MdrWAMcnuPhJd8heeFQwyOYNyqJLVan8V
	CYlz1d03t9X173fvytJNzMdJNTYTJz2SCocfwyhi3eKFbtXmlm55JRxYwkh5OzAXOrf0
	F9t2wyUSwDofofOe5CQAc3ytbIA59ub5CpEIk=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.190.137 with SMTP id x9mr1097492hbh.17.1266501035154; Thu, 
	18 Feb 2010 05:50:35 -0800 (PST)
From: Michal Suchanek <hramrach@centrum.cz>
Date: Thu, 18 Feb 2010 14:50:15 +0100
X-Google-Sender-Auth: bef8b17dc7da965a
Message-ID: <a5d587fb1002180550n2b1a05c2ja5e32174c97a3f77@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: gfxmenu status? [was: Serial and graphical console at the same time]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2010 13:50:44 -0000

On 18 February 2010 01:48, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Wed, Feb 17, 2010 at 05:37:16PM -0700, Joey Korkames wrote:
>> Christian Auby writes:
>>> How would I go about setting up grub2 with both serial console and
>>> graphical console?
>>
>> You can't run simultaneous consoles with a stock grub2 build.
>> The experimental branch does support it though:
>> http://robertmh.wordpress.com/2009/12/25/multiple-grub-terminals/#comment-520
>
> The relevant code was merged into trunk on 2010-01-09.
>

How does the gfxmenu work in this case?

And how does it work in the simpler cases, anyway?

Is there some documentation or at least samples?

Everywhere it's said the menu is MVC based. I am not expert on MVC but
I don't see anything remotely reminiscent of MV separation, the wiki
pages describe just a UI toolkit without most of the MVC parts.

Thanks

Michal


