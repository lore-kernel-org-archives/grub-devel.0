Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IsFQe-00087a-OA
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2007 05:25:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IsFQc-00084c-4w
	for grub-devel@gnu.org; Wed, 14 Nov 2007 05:25:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IsFQZ-00081a-Kx
	for grub-devel@gnu.org; Wed, 14 Nov 2007 05:25:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IsFQZ-00081D-CY
	for grub-devel@gnu.org; Wed, 14 Nov 2007 05:24:59 -0500
Received: from py-out-1112.google.com ([64.233.166.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IsFQY-0006PI-AL
	for grub-devel@gnu.org; Wed, 14 Nov 2007 05:24:58 -0500
Received: by py-out-1112.google.com with SMTP id a73so2879969pye
	for <grub-devel@gnu.org>; Wed, 14 Nov 2007 02:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=BuY2FLvrKE26oc744mRZg9bFWagN1vpONZXkCHNC47I=;
	b=HblnP773mKR0NbKN4s5QA+5HwCdvc7AtjGslUriZiSZJbK8w5r5Ti97sWPOYIdkTQFSurbKZ1hZbp6R9i0dhCXAxkZXqzeTFe1wRLsnwfyr1ttUL0ER6V7kXT90nkOxVNQPzA6a6sY2xfvR7R4/en3I1P8LChRsCmNDggpsmgEg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=l+wMFm0DsI9u/FDjMyO34JLlyAjMK9B9nPtLlNIrSOxoxRS7wdAc+vcW3lX+M3+M49/Bfc4nrhcMwpqQ2pIKj45p314JP3J58m3r15lfi8DY0SEblDj/aZo2KoouhxafDWUBP9/BT6Kc9X/ik1ip3yVBz1V4mTn/z5GJCTwgC+g=
Received: by 10.35.115.18 with SMTP id s18mr1693757pym.1195035897752;
	Wed, 14 Nov 2007 02:24:57 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Wed, 14 Nov 2007 02:24:57 -0800 (PST)
Message-ID: <ca0f59980711140224y29a71308r5633fb444ef04979@mail.gmail.com>
Date: Wed, 14 Nov 2007 18:24:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <94a0ccbc0711140048x6805b54bm8725930c65a9a4d3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <94a0ccbc0711140048x6805b54bm8725930c65a9a4d3@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: HOWTO needed: how to add my own module to making list?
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
X-List-Received-Date: Wed, 14 Nov 2007 10:25:02 -0000

Hi,

On Nov 14, 2007 4:48 PM, Oleg Strikov <oleg.strikov@gmail.com> wrote:
> Good day!
> Ive created my own grub file validation module, but I can only make it by
> renaming to standart "hello module" :(
>
> What ive done:
> 1) add my module source into ./commands folder
> 2) add validate.mod to pkgdata_MODULES (common.rmk)
> 3) add some template data
>     # For validate.mod.
>     validate_mod_SOURCES = commands/validate.c
>     validate_mod_CFLAGS = $(COMMON_CFLAGS)
>     validate_mod_LDFLAGS = $(COMMON_LDFLAGS)
> to the same file
>
> What point ive forgotten?

make sure you install "ruby".

-- 
Bean


