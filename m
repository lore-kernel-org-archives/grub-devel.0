Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HU1RF-0003dA-GF
	for mharc-grub-devel@gnu.org; Wed, 21 Mar 2007 10:05:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HU1RE-0003b1-Dm
	for grub-devel@gnu.org; Wed, 21 Mar 2007 10:05:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HU1RC-0003X5-Vv
	for grub-devel@gnu.org; Wed, 21 Mar 2007 10:05:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HU1RC-0003Wp-Pj
	for grub-devel@gnu.org; Wed, 21 Mar 2007 09:05:14 -0500
Received: from an-out-0708.google.com ([209.85.132.243])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1HU1PW-0002yw-0P
	for grub-devel@gnu.org; Wed, 21 Mar 2007 10:03:30 -0400
Received: by an-out-0708.google.com with SMTP id b8so267165ana
	for <grub-devel@gnu.org>; Wed, 21 Mar 2007 07:03:28 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ZY0f5digsq9jZBsxA5+gXa/GCDdRltusjxPFW1oVcBlUJ+1a+30IaqqYvTZK6sMtTPBEG564soQDPoqmq1U7bHpPI911+85Lpp33ar69XHj1AVMl+LsNxBxrdL3sbJVLIRdA0E5FX50kak9qPVmDhGIo5Pm4FziH+5500C9At4E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jTFOB9QDOzX1mfXI7MdhjipAcaErtO5/9Kt4ic3XODZBV/0TfL7Zwo7Hrg/UJFNRwQ9Nd+JLUflDkKUEznMca3UIKTlKGL9O2BTj9hm5IvvtwKcwTDYKTExkm0HiUVU8osyYrF+AMn+4LKeIv6X/HYfSS83GxcCjWamXdnzbLaQ=
Received: by 10.100.120.5 with SMTP id s5mr477656anc.1174485808587;
	Wed, 21 Mar 2007 07:03:28 -0700 (PDT)
Received: by 10.100.47.2 with HTTP; Wed, 21 Mar 2007 07:03:28 -0700 (PDT)
Message-ID: <9f50a7a00703210703m4072dc12t5bd1385669cf450b@mail.gmail.com>
Date: Wed, 21 Mar 2007 09:03:28 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200703211650.30289.redbyte@paradox-neo.uz>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200703211650.30289.redbyte@paradox-neo.uz>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Mystery with parsing of grub.cfg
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
X-List-Received-Date: Wed, 21 Mar 2007 14:05:16 -0000

This is fixed in current CVS. It was broken by a patch for nested
menus, but has been fixed.

On 3/21/07, Kirill REDbyte Novikov <redbyte@paradox-neo.uz> wrote:
> Hi all!
>
> Didn't find any info abt this problem in google. After reinstallation of grub
> 1.97, OS choosing menu simply disappears (on some PCs), instead of it command
> line (not resque!) shown. System boots normally after entering number of
> commands. The question is simple as that - how to get back os choosing menu
> back? =))
>
> Regards,
>
> Kirill "REDbyte" Novikov
> EastLinux Team, QAT Manager
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


