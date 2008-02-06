Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMf2e-0006RZ-SQ
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2008 02:50:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMf2d-0006RM-KV
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:49:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMf2c-0006Qt-3G
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:49:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMf2b-0006Qn-Q0
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:49:57 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1JMf2b-0003RO-6O
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:49:57 -0500
Received: from ti-out-0910.google.com ([209.85.142.187])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JMf2a-0005jC-1v
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:49:56 -0500
Received: by ti-out-0910.google.com with SMTP id a20so430925tia.10
	for <grub-devel@gnu.org>; Tue, 05 Feb 2008 23:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Ze+pxuCPE9IHBXWCCLMFBOKxnQmB/kZP2/z0YoZFfj8=;
	b=uRnLnLWcMXggu+EmUrceiOPzphj13AwYF8APH5pIhNcrQAplMxVZtnaiGWxRc9kQ0i1td7rWpUinwSGiLjxjdM97VUEGYjIzZ87gJBVD54mSPZAcpOR347STZRoVF7xGRqLeWT21AMPcxmBI/CTb68hgU3Ad3j3KvJJWSZ+qqgo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=IUKczHfGwobnFotGNj90QWvKo8MqMlYVjPShtbYHkNJrAIzkJxnvPZ+jxTHDYuo+FPcLhxW7xPcZtqoz9O0DqMo9IDLCv4Ge8nHCCHFxdfCIyy5xD2BzFy74u3yMM+8VaS4BOMeCO1fMS6K36yNwuWW1DJ5U6EZboZvMRYlm7wk=
Received: by 10.110.21.17 with SMTP id 17mr4691248tiu.46.1202284192466;
	Tue, 05 Feb 2008 23:49:52 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Tue, 5 Feb 2008 23:49:52 -0800 (PST)
Message-ID: <ca0f59980802052349tccb0db3sef2247493a18a0a8@mail.gmail.com>
Date: Wed, 6 Feb 2008 15:49:52 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <bc8c1be60802051501t439fd7e9pca9e9700c4c34d61@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <bc8c1be60802051501t439fd7e9pca9e9700c4c34d61@mail.gmail.com>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] udf filesystem driver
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
X-List-Received-Date: Wed, 06 Feb 2008 07:49:59 -0000

On Feb 6, 2008 7:01 AM, Pantelis Koukousoulas <pkoukousoulas@gmail.com> wrote:
> Hi!
>
> This small patch (on top of yours) makes grub2 compile for me
> with --enable-grub-fstest
>
>
> < util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h
> ---
> > util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h grub_script.tab.h

thanks, but actually, removing #include <script.h> from grub_fstest.c
should be sufficient. i don't know why i put it there in the first
place.

-- 
Bean


