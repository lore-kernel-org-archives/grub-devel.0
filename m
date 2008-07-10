Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KH1h0-0000Dw-Sj
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 15:20:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KH1gz-0000DZ-TD
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:20:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KH1gy-0000DF-DB
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:20:37 -0400
Received: from [199.232.76.173] (port=43028 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KH1gy-0000D7-7z
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:20:36 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:50478)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KH1gx-0002sm-O9
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:20:36 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1442712tia.10
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 12:20:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ZRb5/0I0CqGB2GhQ52+pkzIwpj6x413I8fMqSOxb0ZI=;
	b=ZRwAuqtqfuqCOhJ8DjHC7LIP1K/kZwKW+rCHLEwD2UyE2Oy8SCQZ/5vCmqsazCGK4r
	//sV1cga8W7ZQkMYOPFgqgS2u7btXPVQNeCdQYLoom+IEzLXHV/UmUfj6nhzbeEKW8Bx
	/Kr7w11w2sJWjdiPJRAtmQeJUtMT9LwNB81j8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=tsC5AxYmhBMZ3w1Ivu0CPRTYG7SxzyDzFh8vBDj3ohvMTwXhislEvcBhgn5Pp50jY9
	z8Xyf0MFbaNyx1tAKtoenj2BL0IFbIVU6GV6flc3+ZyffM3QzIxu9swKaE5YMiXAncRa
	no62mbHisB3SZP7GFtpB2WQzC+6TqekDjs4SE=
Received: by 10.110.57.6 with SMTP id f6mr5439062tia.38.1215717633486;
	Thu, 10 Jul 2008 12:20:33 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 10 Jul 2008 12:20:33 -0700 (PDT)
Message-ID: <ca0f59980807101220oa22ff4t3ef70b234f341e65@mail.gmail.com>
Date: Fri, 11 Jul 2008 03:20:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1215710980.5054.14.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48762C0A.9060201@isaac.cedarswampstudios.org>
	<20080710114900.jom7clri80oswosk-cebfxv@webmail.spamcop.net>
	<4876323D.6020703@isaac.cedarswampstudios.org>
	<ca0f59980807100931k683d60edpccc8ba80d231a7f4@mail.gmail.com>
	<1215710980.5054.14.camel@rd>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] GRUB Loading message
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
X-List-Received-Date: Thu, 10 Jul 2008 19:20:38 -0000

On Fri, Jul 11, 2008 at 1:29 AM, Pavel Roskin <proski@gnu.org> wrote:
> There is no such function.  Somebody could write a cron script that
> would check the Subversion repository and send messages for new commits.
> But such things is not my strong side.  I'll appreciate if somebody else
> does it.

Hi,

I google it a bit, it seems git can send email notification. There is
a script /usr/share/doc/git-core/contrib/hooks/post-receive-email, you
can copy it to the .git/hooks/post-receive. You also need to setup a
few variables using git-config.

-- 
Bean


