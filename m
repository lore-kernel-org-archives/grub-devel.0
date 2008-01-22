Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH6eI-000109-8I
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 19:05:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH6eF-0000x5-NS
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:05:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH6eE-0000wK-QU
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:05:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH6eE-0000wC-Mv
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:05:50 -0500
Received: from wa-out-1112.google.com ([209.85.146.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1JH6eE-00056F-Ao
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:05:50 -0500
Received: by wa-out-1112.google.com with SMTP id k34so4018820wah.10
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 16:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=FBBI9TqDq/NrZ+Mmd92zzDkkdCZuW79zfmZeQxdtdTM=;
	b=tovLmJ8nrorxXiVQU+DrmsyUQMzqd0dqfWJMqDCUwBq3n5/2zHpZIxzzlRBbt0bfJBEPAf0iIi9eVjJkjp+95dlP9itdfFWhvQAk3/d6uqe7gyZD6wYlD2xYlOFNw9jwef9Pm3IR47DkeC71hVxki2ddMe7ir7Tbd4JyXgFdKrA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=wo3uBmXWHdrKuAvqYSGp5F1IwGlABsa2SKs8tw7CWEXL9mNdZ6J3z6MTx822/gQIl/5daKkslYxPakQ5oFLfM3pDnyJtsgOT7LB1Qzzb1QTf5jN0VKDxIpveUGhh4Xg1SDrUtkmj52SwHRWAqo1ZXmUaoSd35/YwxbRc6oT4w9M=
Received: by 10.114.150.1 with SMTP id x1mr5014829wad.46.1200960349077;
	Mon, 21 Jan 2008 16:05:49 -0800 (PST)
Received: by 10.114.254.10 with HTTP; Mon, 21 Jan 2008 16:05:49 -0800 (PST)
Message-ID: <94a0ccbc0801211605kf1b82fexa8943beca43e6422@mail.gmail.com>
Date: Tue, 22 Jan 2008 00:05:49 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_22302_2421591.1200960349076"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Re: gfxterm / font from grub.cfg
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
X-List-Received-Date: Tue, 22 Jan 2008 00:05:52 -0000

------=_Part_22302_2421591.1200960349076
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

>
> > >Good day!
> >> Can i use something like
> >>
> >> font (hd0,1)/...
> >> set gfxmode=800x600
> >> terminal gfxterm
> >>
> >> from my grub.cfg file?
> >>
> >> When i do that i get empty menu without menuentries >>and :( gfxterm
>
> >What happens if you run those commands manually?  Do >you see any error?
>
> >--
> >Robert Millan


It's my fault! I've forgotten `insmod font` command first, but..
Mb i do not understand grub cfg  processing procedure...but i think that we
should print out smth like `command not found` if it is so?

------=_Part_22302_2421591.1200960349076
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div class="gmail_quote"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">&gt; &gt;Good day!<br>&gt;&gt; Can i use something like<br>&gt;&gt;<br>
&gt;&gt; font (hd0,1)/...<br>&gt;&gt; set gfxmode=800x600<br>&gt;&gt; terminal gfxterm<br>&gt;&gt;<br>&gt;&gt; from my grub.cfg file?<br>&gt;&gt;<br>&gt;&gt; When i do that i get empty menu without menuentries &gt;&gt;and :( gfxterm
<br><br>&gt;What happens if you run those commands manually? &nbsp;Do &gt;you see any error?<br><br>&gt;--<br>&gt;Robert Millan</blockquote><div><br>It&#39;s my fault! I&#39;ve forgotten `insmod font` command first, but..<br>Mb i do not understand grub cfg&nbsp; processing procedure...but i think that we should print out smth like `command not found` if it is so?
<br></div></div><br>

------=_Part_22302_2421591.1200960349076--


