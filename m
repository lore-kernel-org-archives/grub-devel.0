Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHDod-0005u1-HY
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 04:17:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHDoc-0005tU-B1
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:17:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHDoa-0005sX-JR
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:17:17 -0400
Received: from [199.232.76.173] (port=59667 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHDoa-0005sU-AW
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:17:16 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:15670)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHDoX-0000oe-L3
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:17:14 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1547054tia.10
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 01:17:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Q0cryXD5RvdjKORky+bc8Z/nsI+VN1+uhOqJjnzO5Ls=;
	b=ie1TK619TbhUZnLBnpo4A2cqf3UwdAYDi8qa0eR9MlicwFDTlWMJNBrVKS8uMcfHv8
	ImejD4OqU10aTt3OsQbNAOXQNyp0wNVHhreISQhh4A0/cXr+eqRpsVfT+9xpgpqYbU+0
	AKjx75v9NfdLbEt6S39CF58N1xc1ffcKr1tuU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=YSoZcmEBw3fI6gTKpO2ZM+lETUkR/1FeN6msdacTrKb/ImJQwqxoO32SBkTRlu8vUK
	8mgYkx/txLoUxKKEqRUsilHOmHhgPOAPaAvJhV5eAInUpNyvDwmkD384tE/HKDbtUjiq
	r6fpX+dZtkFIOHks83gUZxsXDkakkkJsrJQoY=
Received: by 10.110.93.12 with SMTP id q12mr5786640tib.16.1215764226409;
	Fri, 11 Jul 2008 01:17:06 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 11 Jul 2008 01:17:06 -0700 (PDT)
Message-ID: <ca0f59980807110117ycd1b586s5ed66d60e7e46e9f@mail.gmail.com>
Date: Fri, 11 Jul 2008 16:17:06 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <AE1B09919A134F0E9D76869E67654202@fz>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<D3847051B34641FA9E3E67FBBDEF6C01@fz>
	<ca0f59980807110025m3ad93c8at706dcde24131dd97@mail.gmail.com>
	<AE1B09919A134F0E9D76869E67654202@fz>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Fri, 11 Jul 2008 08:17:18 -0000

On Fri, Jul 11, 2008 at 3:35 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> From: "Bean" <bean123ch@gmail.com>
> Sent: Friday, July 11, 2008 9:25 AM
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Subject: Re: [PATCH] ext4 extent support
>
>> Hi,
>>
>> Can you make a small test image with uninit_bg flag enabled ?
>>
>> --
>> Bean
>
> Attached, i made it 30 MB big, because that's the size of the /boot I tested
> with but that shouldn't matter
> Thanks for working on it, very nice :)

Hi,

Is the image empty ? Perhaps you can add a few files to it. Also, you
can use grub-fstest to check if grub can access it, For example:

grub-fstest ext4.img ls /
grub-fstest ext4.img ls /boot
grub-fstest ext4.img hex /boot/grub.cfg

-- 
Bean


