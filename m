Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI0aH-0001bc-54
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 06:49:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI0aF-0001aQ-DE
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:49:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI0aD-0001ZJ-NK
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:49:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI0aD-0001ZA-Ht
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:49:25 -0500
Received: from py-out-1112.google.com ([64.233.166.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JI0aD-0006pg-7c
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:49:25 -0500
Received: by py-out-1112.google.com with SMTP id u52so246965pyb.1
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 03:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zZqjFcTCIvnQ+jvdL/0WA5B4MpUNvY5vh3UdiQj4KV4=;
	b=slBiVJH+E4YfYN2rMJonfS/stgKywRH+mYbPdfDjfrhX+GbOcu0ad5GTS5MZji1HdJaGX5iPo65p0PejhdbGkrVnEKO6XSNjc2AL0isRACNctiH2GeDUE5JxVVJQ+UNzIkfe5OulJppq7Cc94Is5m83BYqzhD1oLYey4YWnFLLQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=vPl3GCjfDTh3yW0uE2lxqucXKpYPfYZFbQQRM+8uA48dCnf5MKKDb7bPA5D1xTEY7cKA0fPLNaZn5VbpJqac10CHvudCYtgymloV1bU9WEjT0/wdJqjsV0H02yK9mFrsPAGw6wdrdigziD99L28l2jUnwZi78iJIkgtdCSmahRs=
Received: by 10.110.39.16 with SMTP id m16mr56253tim.59.1201175363090;
	Thu, 24 Jan 2008 03:49:23 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Thu, 24 Jan 2008 03:49:23 -0800 (PST)
Message-ID: <ca0f59980801240349k355e08f7w214c6d7cc2bcf303@mail.gmail.com>
Date: Thu, 24 Jan 2008 19:49:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080124113244.GA2249@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080122135757.GA11484@thorin>
	<ca0f59980801230818r7978a084o8c75de8ff6269795@mail.gmail.com>
	<ca0f59980801231101k146c19e8g3a305a20f6b630a2@mail.gmail.com>
	<20080123191449.GB15742@thorin>
	<ca0f59980801231124u3f01c4fbv9eaf53f11cf4b358@mail.gmail.com>
	<20080123201534.GA25534@thorin>
	<ca0f59980801231304q41a25f54q4db1bafa20a2ceab@mail.gmail.com>
	<20080123211506.GA27338@thorin>
	<ca0f59980801231940t114abdd9kbee2beb603c04e2b@mail.gmail.com>
	<20080124113244.GA2249@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Thu, 24 Jan 2008 11:49:27 -0000

On Jan 24, 2008 7:32 PM, Robert Millan <rmh@aybabtu.com> wrote:
> Sorry, my question was confusing;  what I meant is, where is it located when
> core.img is started.  But Just checked in our Linux loader, and it seems to be
> at a very high address.
>
> However, a very high address doesn't garantee that it won't be overwritten by
> lzo decompression, just makes it less likely.
>
> Overall, this is why I don't like having to stick to a particular boot
> mechanism.  If our goal is overcome the size limit in memdisk, why not design
> the boot mechanism ourselves?

I'm not familiar with multiboot spec, does it support arbitrary kernel size ?

-- 
Bean


