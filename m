Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZQ5M-0007uO-1s
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 10:06:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZQ5K-0007uB-9D
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:06:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZQ5F-0007to-I3
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:06:17 -0400
Received: from [199.232.76.173] (port=59671 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZQ5F-0007tl-Er
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:06:13 -0400
Received: from mail-bw0-f207.google.com ([209.85.218.207]:33286)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MZQ5E-0002gU-V6
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:06:13 -0400
Received: by bwz3 with SMTP id 3so1475462bwz.2
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 07:06:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZM7biyXCIXwAxt6GmG6VZOAIcuDbRnXtOrjbLljFY7s=;
	b=lGjgi0XAAkSf36w5rnJPQmDYH9J8lfrq749xYvhU6Be4QGDD/G/fjDOWZV/Mu9ju+n
	bYEP7G+L+diu5GLcJc1gFxn1edFZTfLkYtCw3bEuU9tKqomRQlxUOlsF2jDr5XiIe0kQ
	RmwhJxl71ztn48JW/6fiVQYlXVvD/FQeuait8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Fw2JDfCyOhWvUU63YGpXgnJ9QUoCD5iUWgtvs7bNUX7W3kOBBq8rOQ7uOnemoJ/h3D
	A1UaKBviFDY5WEU27q7xXpfGRt+sl/3JwH5fLu7MEQvZ9EmFd4bTY/EDiaG5wV+QdkEi
	h0MDsN0uYY4zYQ/2vm232fABnDpcPG1wxaFlQ=
MIME-Version: 1.0
Received: by 10.204.70.196 with SMTP id e4mr3252290bkj.65.1249653971878; Fri, 
	07 Aug 2009 07:06:11 -0700 (PDT)
In-Reply-To: <d7ead6de0908070701lf0c082w92245d27f49fc256@mail.gmail.com>
References: <20090807134614.GA8719@thorin>
	<d7ead6de0908070701lf0c082w92245d27f49fc256@mail.gmail.com>
Date: Fri, 7 Aug 2009 16:06:11 +0200
Message-ID: <d7ead6de0908070706k5b594aech51d263164a6e7bc8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Solving the grub-pe2elf problem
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
X-List-Received-Date: Fri, 07 Aug 2009 14:06:18 -0000

On Fri, Aug 7, 2009 at 4:01 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Fri, Aug 7, 2009 at 3:46 PM, Robert Millan<rmh@aybabtu.com> wrote:
>>
>> Hi,
>>
>> I thought of a possible solution to the grub-pe2elf problem. =A0It seems=
 that
>> it is burdensome to produce ELF binaries on Windows, but building PE bin=
aries
>> or even PE/win32 executables on GNU/Linux is not (thanks to Mingw32 tool=
chain
>> which is available on most distributions).
>>
If you see pe2elf as being too much of a burden we may switch to
objconv: http://www.agner.org/optimize/. It's already used in
conjunction with Apple Mach-O toolchain. It's not a GNU project but is
licensed under GPL.
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


