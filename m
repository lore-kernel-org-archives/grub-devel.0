Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZJ3V-0006v6-4S
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 01:31:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZJ3S-0006uM-RH
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:31:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZJ3R-0006uA-5A
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:31:22 -0400
Received: from [199.232.76.173] (port=38367 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZJ3R-0006u7-05
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:31:21 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:56149)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KZJ3Q-0008P1-Jb
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:31:20 -0400
Received: by ti-out-0910.google.com with SMTP id u5so647293tia.10
	for <grub-devel@gnu.org>; Fri, 29 Aug 2008 22:31:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=MmaBqnOrNiSY7TkSVE8Yk9p9QBcNc3b24atsqY5dxpE=;
	b=o7roLO6uW+NW0K+aQYrGBDy1LEK6FF9LOXB+woPedFKcPMBJmxIAlTcA6CH7s9uCK5
	9j4bL2h6QzhUWUjqyqIrCcnW2yJmB1mzkEhy+Uq8Q+dGBy96PjE5zm8NoqG8qeDsrqUH
	FlopErnXdlW6/kXZxCT4Fz7LeLN2uF966DS/c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=BkXUklMZTz7NSr2OHeShFNmgjGuK6opF2oZQlgzLTRiKea5ea3cKbFCSIaQXR7lv4I
	o3GH3/IRzV95YKqyi7zeLU59i3ZW8vJA+8fDiQuecOFeVJNQaWCTUbp3MMOBnwZiunCr
	HhknmJU+wdeDnMZVsaeMOL82WYf42mwQApDRQ=
Received: by 10.110.92.8 with SMTP id p8mr4256716tib.25.1220074278676;
	Fri, 29 Aug 2008 22:31:18 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Fri, 29 Aug 2008 22:31:18 -0700 (PDT)
Message-ID: <ca0f59980808292231u444ff6f4mef231fcaac1afe06@mail.gmail.com>
Date: Sat, 30 Aug 2008 13:31:18 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980808292130le8cf6b2r96c4a4cd16ae4953@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <577426.34688.qm@web31601.mail.mud.yahoo.com>
	<ca0f59980808292130le8cf6b2r96c4a4cd16ae4953@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Sat, 30 Aug 2008 05:31:23 -0000

> Hi,
>
> I thinks it's caused by partition entry pointer %esi which isn't
> correct in grub2, please see if this patch fixes the problem.
>
> --
> Bean
>

Hi,

BTW, you should use the following command:

set root=(hd0,1)
chainloader +1

It's not the same as chainloader (hd0,1)+1, as chainloader command
would use the value of root to decide the boot partition index.

-- 
Bean


