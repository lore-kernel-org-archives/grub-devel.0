Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J5vUj-0005o1-6Z
	for mharc-grub-devel@gnu.org; Fri, 21 Dec 2007 22:57:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J5vUh-0005nj-Td
	for grub-devel@gnu.org; Fri, 21 Dec 2007 22:57:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J5vUg-0005nI-Fi
	for grub-devel@gnu.org; Fri, 21 Dec 2007 22:57:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J5vUg-0005nC-9R
	for grub-devel@gnu.org; Fri, 21 Dec 2007 22:57:46 -0500
Received: from py-out-1112.google.com ([64.233.166.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J5vUg-0002PS-AN
	for grub-devel@gnu.org; Fri, 21 Dec 2007 22:57:46 -0500
Received: by py-out-1112.google.com with SMTP id a73so1510036pye.14
	for <grub-devel@gnu.org>; Fri, 21 Dec 2007 19:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=BfixS2O1djg/PBSOZGAdINEUgrdCpZAIs9SalE+VHtw=;
	b=TZNZAvOs7cz5UrKw4L6dep4xZcvYjhgTg+j+0v5W9Tbqi8ntKBeCa3bTzFGjVctfYNE022i5HOsxAvemJav222C+4DS/kBBkIRNsqRiwjRPF+SKJ3EdNSu6mFvMimschhE7/wdwgGqITv6pVrvO3Md2nedKLzLghuf+1aggtwMI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=GvDHSrOoxio0JJEeeSzE/9FeIp3x38XCkIvR+ayzIMv9QJAU2HimVF8YZpfacev+YedYq6LtBhPVi8zv2+Je0F/r5IHfnfeMZNvOvLEdHORwfuSWc6mjsthtSmvnbNzW80TpfirK1hoB8uxDF/CmL/OBpWGpa4A7HZsz2u102Kk=
Received: by 10.35.86.19 with SMTP id o19mr2255382pyl.9.1198295864764;
	Fri, 21 Dec 2007 19:57:44 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Fri, 21 Dec 2007 19:57:44 -0800 (PST)
Message-ID: <ca0f59980712211957l34ffcb4lcf499ed00830e174@mail.gmail.com>
Date: Sat, 22 Dec 2007 11:57:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071221190450.GA23118@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712211050i1651eb20k52a219b333e94f4d@mail.gmail.com>
	<20071221190450.GA23118@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Creating grub/grub2/grldr.mbr bootrom with makerom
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
X-List-Received-Date: Sat, 22 Dec 2007 03:57:48 -0000

On Dec 22, 2007 3:04 AM, Robert Millan <rmh@aybabtu.com> wrote:
> How well does compression work for GRUB 2 ?  core.img is already compressed
> (with lzo); if LZMA makes better results perhaps it'd be a good idea to switch.

in fact, lzma is must better than lzo, a simple test with stage2 from grub 0.97:

original: 99834
lzo : 70945
lzo -9 : 60546
lzma: 51402

For compressed image core.img:
original: 65045
lzma: 60087

-- 
Bean


