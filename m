Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQYEc-0006gP-AX
	for mharc-grub-devel@gnu.org; Mon, 13 Jul 2009 22:59:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQYEZ-0006ft-UQ
	for grub-devel@gnu.org; Mon, 13 Jul 2009 22:59:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQYEU-0006fe-Js
	for grub-devel@gnu.org; Mon, 13 Jul 2009 22:59:10 -0400
Received: from [199.232.76.173] (port=56036 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQYEU-0006fb-C4
	for grub-devel@gnu.org; Mon, 13 Jul 2009 22:59:06 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:55264)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MQYET-0001d1-VP
	for grub-devel@gnu.org; Mon, 13 Jul 2009 22:59:06 -0400
Received: by pxi31 with SMTP id 31so2079305pxi.14
	for <grub-devel@gnu.org>; Mon, 13 Jul 2009 19:59:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wuBW8btFDQhRZLUcYEc3NPnpGROlxEmsWg+VxURcWQg=;
	b=hrJAh1dHpKBex3BMdElLzazUWx8l7qKVIB1GJAQNTQIq3sOYpc6VecKKNVyM8ReWQU
	gWk3NF6hc9GnHhA/Him4FQubjUA4R+Cp2sQxDQ+MMUaI/ZwjN8XV7HykM3tPQdx0gLcj
	VzrQIXtGHfQiqZL7IaWdUjCHsnPtWSYnrOO/E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=uY+oMRsB+V/NBu0G8sYD2/zLh3j90FPxaAOj5emqBBtIkhGly/FeZNB9cxoUSJVucB
	Urf+NVQEFUdeQY0fmL13fl12kq/sdxlnfwmwuBpvkWLlU0rMV+XSI0Y1dmWu0/iMJxUD
	kGTYURcV4mjTNZzAxL/TbRCZNcxkxLAw00s5s=
MIME-Version: 1.0
Received: by 10.114.113.16 with SMTP id l16mr9782139wac.21.1247540343144; Mon, 
	13 Jul 2009 19:59:03 -0700 (PDT)
In-Reply-To: <ada98ce0907131838j6ef5f053j1380c46f978f9ec7@mail.gmail.com>
References: <ada98ce0907131838j6ef5f053j1380c46f978f9ec7@mail.gmail.com>
Date: Tue, 14 Jul 2009 10:59:03 +0800
Message-ID: <ca0f59980907131959m1fa347c2i9dcbb2eadf454443@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Matrix of commands to modules?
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
X-List-Received-Date: Tue, 14 Jul 2009 02:59:12 -0000

Hi,

The command.lst file contains this information, for example,

freebsd: bsd

freebsd command is in bsd module.

On Tue, Jul 14, 2009 at 9:38 AM, Chris Smart<mail@christophersmart.com> wrote:
> Hi all,
>
> Is there a resource somewhere which tells users which module a
> specific command is in?
> For example, which module contains the 'fakebios' command?
>
> Thanks,
> Chris
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


