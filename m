Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWkSi-0008Rc-Db
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2007 22:34:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWkSg-0008OH-MV
	for grub-devel@gnu.org; Wed, 28 Mar 2007 22:34:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWkSe-0008MP-Vd
	for grub-devel@gnu.org; Wed, 28 Mar 2007 22:34:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWkSe-0008Lw-JL
	for grub-devel@gnu.org; Wed, 28 Mar 2007 21:34:00 -0500
Received: from nz-out-0506.google.com ([64.233.162.234])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <colyli@gmail.com>) id 1HWkQ7-00057a-0m
	for grub-devel@gnu.org; Wed, 28 Mar 2007 22:31:23 -0400
Received: by nz-out-0506.google.com with SMTP id s1so35176nze
	for <grub-devel@gnu.org>; Wed, 28 Mar 2007 19:31:22 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to:references:content-type:date:message-id:mime-version:x-mailer:content-transfer-encoding;
	b=Of9Y3FMF3qkOmKhPI84kVJcz6EPgJ+1PZacWLbECpHV5eiwZfdn4y4g4Eoh+zxDS+YGtmRV4B1rpATsGH7zUFeohz4jh9YEyKhjorjd/iAeApw1rVqxnpJ22Oiluw1iCbXejg02uPBYfu+6deO9NjKjrZLoEfroDyktoS4Ccrfg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:subject:from:to:in-reply-to:references:content-type:date:message-id:mime-version:x-mailer:content-transfer-encoding;
	b=h915NCbx9tIubLdtzBbh48Inf8QfL2B3QVqUP57Vudu+HY7KJ/o7Gn8waDPqyJXirqpEsIYbL/Ho0TtqIMW14KbNiNVhr1dtMeQMpyH92vBZKBLUcO2XO0ahnaKD7fjRyjsaXScteG/NrbyTNx5r6iSDQh/g0yRCbv6lfDBrf5U=
Received: by 10.64.241.3 with SMTP id o3mr385474qbh.1175135482202;
	Wed, 28 Mar 2007 19:31:22 -0700 (PDT)
Received: from ?192.100.110.126? ( [123.113.177.128])
	by mx.google.com with ESMTP id m2sm234867nzf.2007.03.28.19.31.15;
	Wed, 28 Mar 2007 19:31:19 -0700 (PDT)
From: coly <colyli@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200703282045.14142.okuji@enbug.org>
References: <e12e59640703240526g5e9c112di550962f312f910b8@mail.gmail.com>
	<200703250001.45797.okuji@enbug.org>
	<E78E9A1A-D550-4C82-B0C4-D2F054D1DC22@gmail.com>
	<200703282045.14142.okuji@enbug.org>
Content-Type: text/plain; charset=utf-8
Date: Thu, 29 Mar 2007 10:35:33 +0800
Message-Id: <1175135734.27498.5.camel@colyT43.site>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 
Content-Transfer-Encoding: 8bit
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Two SoC ideas (comments are welcome!)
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
X-List-Received-Date: Thu, 29 Mar 2007 02:34:02 -0000

This is a good idea. The new structures can do what "modaddr" command
can, but more flexible.

Coly

在 2007-03-28三的 19:45 +0100，Yoshinori K. Okuji写道：
> On Sunday 25 March 2007 00:38, Andrei E. Warkentin wrote:
> > I was thinking something along an array of memory descriptor structs,
> > listing -
> > - Base
> > - Length
> > - Type (Conventional memory, Kernel + Modules, GRUB structures like
> > the MBI
> > - Attributes (read protected, write protected, cacheability attributes)
> >
> > The advantages over the old mmap_ entries being that the kernel has a
> > clear idea
> > of what is available memory, what is memory used by the bootloader
> > (and its structures like the MBI), and what
> > memory is used by everything associated with the loaded kernel (which
> > includes modules, additional ELF sections and the section headers
> > loaded).
> 
> I understand your idea. This looks good to me. Does anybody object to making 
> this change?
> 
> Okuji
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



