Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I2K87-00066B-C9
	for mharc-grub-devel@gnu.org; Sun, 24 Jun 2007 00:55:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I2K85-00063F-Fc
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:55:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I2K83-000633-MF
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:55:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I2K83-000630-IG
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:55:15 -0400
Received: from ug-out-1314.google.com ([66.249.92.170])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I2K83-0002Ju-3J
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:55:15 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1212968ugf
	for <grub-devel@gnu.org>; Sat, 23 Jun 2007 21:55:14 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=SVf3TQgYDUyT6cqt2l8GYh/Cqah2yJObnEFydg8cLKFYNP/jMXRPYd/9p8p0qnKIbF8ePobsKTd1WPSAMpXLc+FnGhizRq3uETf5tEVEaijbSCWjcssIwBeiyNbeQ63Lo7Cfw37yMInm+qBlj8iM2MKBNvEy4yz2om6EIE50KVQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=peiT9tQlqXlUTv5FW1gCx7MSMe+j5XB5IwEXonmZnOqFo6yO/jV8v/qFi2+7J9LH0vv8sf9+B+1/VzxzAgX87RrwDQ6yGt/xZfc4EbH0AkkB/kAsBYDBqNHFuqU66m+QMgHS9tLrgVGmaL66itqYacTl8qBRScmCENLIY2ir1Ks=
Received: by 10.78.184.2 with SMTP id h2mr2113022huf.1182660914094;
	Sat, 23 Jun 2007 21:55:14 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 23 Jun 2007 21:55:14 -0700 (PDT)
Message-ID: <8c0c43de0706232155n63d5ec69ncda713e1edebf2f7@mail.gmail.com>
Date: Sun, 24 Jun 2007 00:55:14 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0706232131t48e63e45jf99963529a2f2304@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706232131t48e63e45jf99963529a2f2304@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Loading boot image retrieved from CD-ROM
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
X-List-Received-Date: Sun, 24 Jun 2007 04:55:17 -0000

On 24/06/07, Alex Roman <alex.roman@gmail.com> wrote:
> FUNCTION(grub_eltorito_boot)
>         /* set up to pass boot drive */
>         popl    %edx
>
>     /* address in %ebx */
>     popl    %ebx
>
>     /* count in %ecx */
>     popl    %ecx

Oops.. these got a bit inverted, should pop in the order ecx, edx,
ebx... Still didn't solve my problem though...

-- 
Alex Roman <alex.roman@gmail.com>


