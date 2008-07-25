Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMRMg-0007rS-GW
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 13:46:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMRMe-0007rH-QH
	for grub-devel@gnu.org; Fri, 25 Jul 2008 13:46:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMRMc-0007pj-F3
	for grub-devel@gnu.org; Fri, 25 Jul 2008 13:45:59 -0400
Received: from [199.232.76.173] (port=55596 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMRMc-0007pY-9A
	for grub-devel@gnu.org; Fri, 25 Jul 2008 13:45:58 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:58061)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KMRMb-0002ad-My
	for grub-devel@gnu.org; Fri, 25 Jul 2008 13:45:57 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1599134tia.10
	for <grub-devel@gnu.org>; Fri, 25 Jul 2008 10:45:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=q1pi3nXs1+FynMz/qenxvc2/zanvhaOGhI9iyqCh6Aw=;
	b=t/ydJdqarD9FTMREc42HEX6VGB3NBeHFjb+vBBlr4ggMjBs9XxdHobQeGUwC6G30Bm
	96+1keGrfPFh01xYhKcgJpmiHG+fa1hq8cs2mCTwXAKF7w19sMBfXtl24CAaRFa7wbuc
	3SZHdqgZqodWUnZrm7jfP3oy8E4UYHpUYvkWQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Ygr3daxNKnCP3BxTWYskGpb1osFNXjYZKRn8b6RXvVCh33SETadYMR6aSSJwi4Z5Zk
	TH7xrv1ocetYlM0P70ykKo7XBLruUPzFnXV0XeR/vguxpuphitWu4xwTpdjID6qum54I
	oMoecqh09wdWCZXAVF/9v/BV5vOKjybrpcxVw=
Received: by 10.110.68.4 with SMTP id q4mr2101748tia.41.1217007955520;
	Fri, 25 Jul 2008 10:45:55 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 25 Jul 2008 10:45:55 -0700 (PDT)
Message-ID: <ca0f59980807251045s13f8f1a6h1bb49b333df30878@mail.gmail.com>
Date: Sat, 26 Jul 2008 01:45:55 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200807251319.38699.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807250938k5632157l1ab12a89d1f74bab@mail.gmail.com>
	<200807251319.38699.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Misc patches for grub2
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
X-List-Received-Date: Fri, 25 Jul 2008 17:46:00 -0000

On Sat, Jul 26, 2008 at 1:19 AM, Chris Knadle <Chris.Knadle@coredump.us> wrote:
> On Friday 25 July 2008, Bean wrote:
>> 4. rename appleloader command to bootcamp
>>
>> The name appleloader may be a little confusing, bootcamp seems to be a
>> better choice.
>
>   Rather than patching all of the content from appleloader.c to bootcamp.c
> you may want to consider doing a 'git-mv' to rename the file instead.

Hi,

Yes, i do use git-mv to rename files, but when i use git-diff to
generate the patch, it looks like this.

-- 
Bean


