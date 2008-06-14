Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7bQi-0002oC-SW
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 15:28:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7bQg-0002lb-Lh
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:28:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7bQf-0002kP-PY
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:28:49 -0400
Received: from [199.232.76.173] (port=33830 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7bQf-0002kK-NB
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:28:49 -0400
Received: from po-out-1718.google.com ([72.14.252.154]:24318)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7bQf-0000LE-Fr
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:28:49 -0400
Received: by po-out-1718.google.com with SMTP id c31so8658239poi.1
	for <grub-devel@gnu.org>; Sat, 14 Jun 2008 12:28:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=nSauG8KqZ/75BWqd1oPMiVeDIkL45UvarPhpYudQyzM=;
	b=luqFOmhX72kPxjIHYI/7xov7Vm7zPfuKZkyxSFhFTkCTevbAjgSsWIQ7dYIhpi3ipu
	/GWHNhEKCOsj15Ru3wAlqrszz05vXp6vf5OxJt9wnlE+cbHsENEhspJbV5vFuI9DuF7T
	iKxfJNdkPPCyzNgh+OOlLBEQJcden8ZvxlbNU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=M7znYTlqfimSBouF1kILsuMNrWNj0QeHFBWvECuvgzHA2SqE7r6znXz/W9nJ2624bG
	Y7hIZWzNOW1Nd7HAAachjiAcADKglfSVfPvlkm6aR3+p1gyK5NkH+MGeNFyH/UBA4mC0
	wnToQx7QeucvXrobQQxEq/Cm+Knk9N2E5PsW8=
Received: by 10.140.247.11 with SMTP id u11mr2727315rvh.37.1213471728528;
	Sat, 14 Jun 2008 12:28:48 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Sat, 14 Jun 2008 12:28:48 -0700 (PDT)
Message-ID: <ca0f59980806141228u28a1122ax20f7d106b0ad6702@mail.gmail.com>
Date: Sun, 15 Jun 2008 03:28:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080614192011.GA840@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130007u25b35b31l70028fe2c488ca8e@mail.gmail.com>
	<20080614184757.GH5636@thorin>
	<ca0f59980806141203g3c692e8bocfc3f9deefa85b5a@mail.gmail.com>
	<20080614192011.GA840@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Save/Load environment variable support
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
X-List-Received-Date: Sat, 14 Jun 2008 19:28:51 -0000

On Sun, Jun 15, 2008 at 3:20 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Jun 15, 2008 at 03:03:43AM +0800, Bean wrote:
>>
>> Hi,
>>
>> Yes, this is a standalone command, it's used to support persistent
>> variable. For example, we can archive the result of savedefault using
>> the following command:
>>
>> load_env
>>
>> menuentry aa {
>>   save_env default
>> }
>>
>> load_env loads the environment variable from $prefix/grubenv, and
>> save_env save selected variable to it. grubenv contain a environment
>> block, so that we can manage it using grub-editenv, just like the
>> environment block in the kernel.
>
> Sounds interesting.. does the 8 kiB size assure us that we won't have any
> trouble with filesystems when writing to it?

I first read from the disk, compare content, then write back. If it's
tail packing by the file system, it would fail at the compare stage.

>
> Also, which parts of this would be reused by findroot?

No parts is shared by findroot. Actually, findroot only work on
variable, whose value is fetched in main.c.

-- 
Bean


