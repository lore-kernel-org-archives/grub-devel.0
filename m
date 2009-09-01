Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiWks-0007LG-4W
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 13:02:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiWkp-0007Ij-Mb
	for grub-devel@gnu.org; Tue, 01 Sep 2009 13:02:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiWkk-0007ET-Qo
	for grub-devel@gnu.org; Tue, 01 Sep 2009 13:02:47 -0400
Received: from [199.232.76.173] (port=56022 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiWkk-0007EI-Di
	for grub-devel@gnu.org; Tue, 01 Sep 2009 13:02:42 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:60892)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MiWkj-0003Qe-N3
	for grub-devel@gnu.org; Tue, 01 Sep 2009 13:02:42 -0400
Received: by bwz22 with SMTP id 22so152360bwz.42
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 10:02:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=czc5DQ+EQXHlmdsbNF8s0p+2qiBuq80Ws1ghogMJSaw=;
	b=kn+p1tBQk44xmTECIyHGBRkoOK5vgwoAZBKBdZ7Xkfp/AWnt7KKGhVaCx6hIC8sHf7
	Y6WGTXSIJa+ilSvMQ1+ENCBdbAKFyWhKAyFnoq1FMJjQs5TibF/xMBxDr/K5um8a7LQL
	C7Ld68uxxpOyAca1+0wEJlIJ4mUgjgss8fA+w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=D4a+n/YQcb0yOmLejn6KRHNamn/+ilrnQGyWQ59Yo80z6yq4RL1Rl8uCyO4pKNZ1Il
	IKUhppSOu0o8bpTNw4tgfSs5TDMdIQuRty1XtUgYGEsu3/FTUdzmJu9ULOBRT4SgxtuF
	QlyK2dFbINfzCoXCglpwrAI/yPBGr1DdP0pj8=
MIME-Version: 1.0
Received: by 10.204.34.83 with SMTP id k19mr5681949bkd.96.1251824559793; Tue, 
	01 Sep 2009 10:02:39 -0700 (PDT)
In-Reply-To: <ca0f59980909010719w1996577fj455563f98a6a8e4b@mail.gmail.com>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
	<ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
	<d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
	<ca0f59980909010719w1996577fj455563f98a6a8e4b@mail.gmail.com>
Date: Tue, 1 Sep 2009 19:02:39 +0200
Message-ID: <d7ead6de0909011002q2c71c9fau57d7a76729b7b917@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Tue, 01 Sep 2009 17:02:48 -0000

On Tue, Sep 1, 2009 at 4:19 PM, Bean<bean123ch@gmail.com> wrote:
> On Tue, Sep 1, 2009 at 10:12 PM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
>> On Tue, Sep 1, 2009 at 4:04 PM, Bean<bean123ch@gmail.com> wrote:
>>> On Tue, Sep 1, 2009 at 9:44 PM, Vladimir 'phcoder'
>>> Serbinenko<phcoder@gmail.com> wrote:
>>>> It looks like grub2's codebase triggers bugs in old compiler. I don't
>>>> feel like we should support these compilers at all. Hence this patch.
>>>> If someone wants to use older compiler he's free to patch this check
>>>> out but this way he's aware that we don't support gcc prior to 4.2
>>>
>>> Hi,
>>>
>>> I don't think it's gcc's version that's causing the problem, it's the
>>> bug of some local port like apple's gcc. In fact, I've been using
>>> mingw gcc 3.4.5 for a long time and doesn't seem to have issue. It'd
>>> be nice to locate the specific bug and write a small test problem to
>>> check for it (something like NESTED_FUNC_ATTR), instead of reply
>>> blindly on gcc version. (what if apple's gcc-4.2 also contain some bug
>>> ?)
>> There was a test to check for it but it was removed because there is
>> no way to do such check in cross-compiler environment.
>> Even if gcc<4.2 seem to work ok I think we shouldn't waste resources
>> on it and officially declare a minimal requirement ("you're free to go
>> under requirement but don't post bugreports if you do")
>
> Hi,
>
> Could you post a small test problem that illustrate the bug ?
Yves Blusseau reported to me that modules compiled with gcc-4.0 based
Apple's CC failed whereas the ones compiled with gcc-4.2 worked well.
As MacOSX is the only OS I'm aware of which ships pre-4.2 gcc by
default (the actually ship both 4.0 and 4.2) I thought it may be just
a gcc 4.0 bug. Even if it's not so I still think dropping support for
old building environments is a good thing since it decreases bug
possibilities and so maintainance work too. If you want to add
--disable-gcc-check it's ok with me. Just take my patch as base,
replace the check line with
#if defined (__GNUC__) && (__GNUC__ < 4 || (__GNUC__ == 4 &&
__GNUC_MINOR__ < 2))
add --disable-gcc-check and commit (since it's approved by Robert
Millan in another mail)
>
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


