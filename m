Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCfNF-0003FC-P1
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 15:46:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCfNE-0003Ez-1X
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:46:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCfN9-0003Ed-L1
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:46:43 -0400
Received: from [199.232.76.173] (port=47682 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCfN9-0003Ea-Ft
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:46:39 -0400
Received: from mail-bw0-f211.google.com ([209.85.218.211]:39076)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MCfN9-0002eb-0Z
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:46:39 -0400
Received: by bwz7 with SMTP id 7so409813bwz.42
	for <grub-devel@gnu.org>; Fri, 05 Jun 2009 12:46:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9jnRuQyDz1UdvSGxXrg3CNfM+j5KghIWa1vdmKs6Bb0=;
	b=BJeZec1HQA+gOJIxOELHIEA5ZSjFq+BZCvK+Q9v4nepLCX0Y2+wnNix+enjTZwwmUg
	kAfVqmulCRzHNnQaUKSllzfpHA9aEEOvXE0Mgu/JtQNKiZ0TV030FRkqI/CTDyF4jVHU
	UQtdtI1Rnp7JClyGZhW6qsRlNeU1ByTYc92yg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=mr+XeONtQUeCubzWhlpGbh6+/yPBMv7jh8AbmgarsuugF/jaMwyVmJXg/3xiQd/Twc
	yDK/mRyAAGO7jvcYH21eDBfIMRdzoehTcUItwwQOM+HVXePXvVeeG2tYhVvyK0cOFHy0
	s4W1rW+r3BQxaxyF3NUkg6GuLo2PPkkscENvk=
MIME-Version: 1.0
Received: by 10.204.117.201 with SMTP id s9mr3575625bkq.36.1244231197857; Fri, 
	05 Jun 2009 12:46:37 -0700 (PDT)
In-Reply-To: <1244229804.4857.154.camel@akroma.ephaone.org>
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
	<20090207210244.GL988@thorin>
	<7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
	<d7ead6de0906010311i7163f9e7n3b5f0ba5d3d450e4@mail.gmail.com>
	<1244015775.2297.46.camel@akroma.ephaone.org>
	<d7ead6de0906030226p5b7683c3n49816dec95424624@mail.gmail.com>
	<1244026488.5031.2.camel@akroma.ephaone.org>
	<1244064185.20653.37.camel@mj>
	<1244229804.4857.154.camel@akroma.ephaone.org>
Date: Fri, 5 Jun 2009 21:46:37 +0200
Message-ID: <d7ead6de0906051246g59f61088ne9509073d9f30e95@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] support of hfsx ( case comparaison )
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
X-List-Received-Date: Fri, 05 Jun 2009 19:46:44 -0000

On Fri, Jun 5, 2009 at 9:23 PM, Michael Scherer<misc@mandriva.org> wrote:
>
>>
>> We may need to use a comparison table as in hfs.c, as least for the
>> first 256 Unicode characters, but it's a separate issue.
>
> That a little bit too complex for me, I have just patched grub for the
> simplest case, and for the issue I faced on my own computer.
It's actually a problem with grub_strcasecmp since it doesn't take
utf8 into account. HFS+ unlike HFS uses Unicode (UTF-16 normalisation
form d to be exact) so no need for special handling here. Improving
strcasecmp is possible and may even be compact. Even if unicode counts
a lot of alphabets only few are bicameral. AFAIK main ones are Latin,
Greek, Cyrillic and Armenian. I hope that in most cases the lowercase
conversion can be done with some simple arithmetic operations
>
> --
> Michael Scherer
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


