Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MhAPx-000657-Sr
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 18:59:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MhAPw-000652-PK
	for grub-devel@gnu.org; Fri, 28 Aug 2009 18:59:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MhAPw-00064o-0Y
	for grub-devel@gnu.org; Fri, 28 Aug 2009 18:59:36 -0400
Received: from [199.232.76.173] (port=50462 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MhAPv-00064l-Q6
	for grub-devel@gnu.org; Fri, 28 Aug 2009 18:59:35 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:15955)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MhAPv-0003d0-CS
	for grub-devel@gnu.org; Fri, 28 Aug 2009 18:59:35 -0400
Received: by fg-out-1718.google.com with SMTP id 22so110866fge.12
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 15:59:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=ObI9PuUzOGW/BpzXHseT0lGtisgTMl6GCc99G727v/o=;
	b=SbgfEv6GjSnSXNn6A5qdQf0Zn/4nGSty3V+b0NWIDSKI9Au8oQuhVir4vEa1dw8d9p
	vdTuZRVjM5MlzC9GJmzbGkKPJ1I+nF1VmoWJ1qAq637y9525Xzu/QqMkdJO+C6KIz48i
	5asDt0W9oWUQe+kkyq+3Woat7zLVE2X6CJgJE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=dvfCDLbSa7qiNdfkrabmh2jH9xk/DrTMn3A02pPU9mxNDJsLc7EJoMaLsPz7tVbe/R
	+qpTt7q6JqAAVlRwJODvqYhR3ByLnOcvCyrLXvvD7nY2RkVHQdmt16FYEl/zcMySUgPD
	TrzQ3rHOgrtI4qR/xTF2B3geLUb9sd4rCTE2M=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.214.12 with SMTP id m12mr190403fgg.55.1251500373336; Fri, 
	28 Aug 2009 15:59:33 -0700 (PDT)
In-Reply-To: <d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
	<d7ead6de0904190350k385a507al76d5211fed3db832@mail.gmail.com>
	<48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
	<d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
Date: Sat, 29 Aug 2009 00:59:33 +0200
X-Google-Sender-Auth: c0f2eafecc282c0d
Message-ID: <a5d587fb0908281559k56d6d65bsafc1925f2986351c@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Fri, 28 Aug 2009 22:59:36 -0000

Hello

the bless command is nice.

2009/4/19 Vladimir Serbinenko <phcoder@gmail.com>:
> Thank you for the testing and info.
>>
>> Redundant info -
>> I checked the OSX bless utility, it requires both folder and file, or it
>> will not agree to bless the file.
>
> I'm nearly sure now that folder blessing (+tbxi attribute) is used on ppc
> macs and file blessing on=C2=A0 intel macs. Now the question is how we do=
 it. We
> can either keep the current syntax or IMO it's better to have two command=
s:

Wouldn't it be reasonable to bless both the file and the directory?

> intelmacbless and ppcmacbless both accepting file as an argument. First o=
ne
> updates finderInfo[1] and the second one updates finderInfo[0] and sets
> filetype of given file to tbxi and if any other file has the type tbxi in
> the same directory then change it to any other value (e.g. tbxj)

Couldn't the bless command check the machine type of the file and
change file type on ppc files and bless the file for i386 files?

It's OK if the command has parameters that specify what to do and are
explained in the help but it should just do the right thing when you
specify the file to bless.

Would it be possible to make an i386+ppc efi boot CD this way? Would
the i386 grub boot on 64bit systems or are two CDs needed for i386 and
amd64?

Thanks

Michal


