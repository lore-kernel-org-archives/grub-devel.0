Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiU6E-0002k6-L4
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 10:12:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiU6D-0002k1-Br
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:12:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiU68-0002jZ-Pe
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:12:40 -0400
Received: from [199.232.76.173] (port=56553 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiU68-0002jP-MQ
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:12:36 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:58495)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MiU68-0003iQ-3d
	for grub-devel@gnu.org; Tue, 01 Sep 2009 10:12:36 -0400
Received: by fxm26 with SMTP id 26so36902fxm.42
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 07:12:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=m30apFS93B8oUBkgQvmX3ZhA+EG4kq+dUxZpeivx/0E=;
	b=JYAsVTcJaaFMoa0qN3iJqZ+VnSd7XuNKtAT9fOP213/Wv8yQFDvD7Bddtvk9G4Ebd/
	X19iZY4G+HgcqOEVNXALDwpGOgxSLmecH06a2jsn8+8IgV7bTO4vOflN6ZA+tymSAFd7
	dQDz0O1wucrD60+XuJSHu8qXcKHpFD4ewPbsw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=P+AVlLTtEbsAprhd8YXeth5dglU4RFOWeqr8m0GjSPyM7wqDWLi5XGJaAvEAM2D9ZI
	HvmP2eOislusRj2eWQdJOvjP/ujSIl9dxSZ6MjGJ/VAhyHjpDVkIN83/KIXIIqjnR22I
	xUc2N8Qb9snCwysc3q+3nvmSCTodZugXepyiU=
MIME-Version: 1.0
Received: by 10.204.7.198 with SMTP id e6mr5612055bke.148.1251814340544; Tue, 
	01 Sep 2009 07:12:20 -0700 (PDT)
In-Reply-To: <ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
	<ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
Date: Tue, 1 Sep 2009 16:12:20 +0200
Message-ID: <d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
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
X-List-Received-Date: Tue, 01 Sep 2009 14:12:41 -0000

On Tue, Sep 1, 2009 at 4:04 PM, Bean<bean123ch@gmail.com> wrote:
> On Tue, Sep 1, 2009 at 9:44 PM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
>> It looks like grub2's codebase triggers bugs in old compiler. I don't
>> feel like we should support these compilers at all. Hence this patch.
>> If someone wants to use older compiler he's free to patch this check
>> out but this way he's aware that we don't support gcc prior to 4.2
>
> Hi,
>
> I don't think it's gcc's version that's causing the problem, it's the
> bug of some local port like apple's gcc. In fact, I've been using
> mingw gcc 3.4.5 for a long time and doesn't seem to have issue. It'd
> be nice to locate the specific bug and write a small test problem to
> check for it (something like NESTED_FUNC_ATTR), instead of reply
> blindly on gcc version. (what if apple's gcc-4.2 also contain some bug
> ?)
There was a test to check for it but it was removed because there is
no way to do such check in cross-compiler environment.
Even if gcc<4.2 seem to work ok I think we shouldn't waste resources
on it and officially declare a minimal requirement ("you're free to go
under requirement but don't post bugreports if you do")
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


