Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHD0l-0003Wq-4y
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 03:25:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHD0j-0003WB-O9
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:25:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHD0i-0003VL-Tn
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:25:45 -0400
Received: from [199.232.76.173] (port=39992 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHD0i-0003V5-Nc
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:25:44 -0400
Received: from mx20.gnu.org ([199.232.41.8]:42666)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1KHD0i-0003Qh-Tj
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:25:45 -0400
Received: from ag-out-0708.google.com ([72.14.246.245])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHD0h-0004e3-7e
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:25:43 -0400
Received: by ag-out-0708.google.com with SMTP id 31so1549498agc.10
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 00:25:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=cmk/XJs+vxKtnv08zV4DTIR5UfOA/bgEsjVzo2OhSEQ=;
	b=nm4Qpl8RLu7tVkUZ9LA5kBukXumB4xU+VFI9acKOLaMMazGVzeO1m6aTS1/UPaEBIK
	y8/Z5wan0jUJuQRJocoF462LesbGauRPMU/h/SYIk3w0Mle9/WnVxADD1X+aADYnUvTv
	b7siU9AdT3dlpx/FiMQuZ2bTsdUJFn0SXYcgU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=apnO2J1W5/Ilqgpmlp87uAaLrKH97/Fkj5LDeR7DYx4kSDZrGNly/No78jZ/IYT1ov
	ygjsSm2fSFVWREmDbwivVMSZh9ll+ZcRJjw/3JBup6O3oJYjxNo5cjtsuJZenQE7fmz8
	gK6sa8KOUd9cgXiOD0Pt+nn8+5Q52WwDmw5Y4=
Received: by 10.110.26.20 with SMTP id 20mr5747470tiz.23.1215761139731;
	Fri, 11 Jul 2008 00:25:39 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 11 Jul 2008 00:25:39 -0700 (PDT)
Message-ID: <ca0f59980807110025m3ad93c8at706dcde24131dd97@mail.gmail.com>
Date: Fri, 11 Jul 2008 15:25:39 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <D3847051B34641FA9E3E67FBBDEF6C01@fz>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<D3847051B34641FA9E3E67FBBDEF6C01@fz>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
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
X-List-Received-Date: Fri, 11 Jul 2008 07:25:45 -0000

On Fri, Jul 11, 2008 at 5:30 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> From: "Bean" <bean123ch@gmail.com>
> Sent: Friday, July 04, 2008 7:59 PM
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Subject: [PATCH] ext4 extent support
>
>> Hi,
>>
>> This patch add support for extents in ext4.
>>
>> --
>> Bean
>>
>
> Any news? Will it be committed soon?
> Just saw that there's a commit on e2fsprogs 1.41 wich enables uninit_bg
> enables for ext4 by default.
> It would be very nice if grub would support that, too :)
>
> huge_file,dir_nlink,extra_isize are enabled now, too but these are ROCOMPAT
> features so no need to worry
>
> Tytso wants to get e2fsprogs 1.41 into lenny [1]
> Woudn' be that bad if grub would support ext4 on lenny
>
> [1] http://lists.debian.org/debian-release/2008/07/msg00120.html

Hi,

Can you make a small test image with uninit_bg flag enabled ?

-- 
Bean


