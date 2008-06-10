Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K677K-0007JP-PB
	for mharc-grub-devel@gnu.org; Tue, 10 Jun 2008 12:54:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K677I-0007I0-17
	for grub-devel@gnu.org; Tue, 10 Jun 2008 12:54:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K677G-0007Gp-8L
	for grub-devel@gnu.org; Tue, 10 Jun 2008 12:54:39 -0400
Received: from [199.232.76.173] (port=46407 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K677F-0007GZ-VT
	for grub-devel@gnu.org; Tue, 10 Jun 2008 12:54:38 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:29190)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K677F-0004GA-0W
	for grub-devel@gnu.org; Tue, 10 Jun 2008 12:54:37 -0400
Received: by ti-out-0910.google.com with SMTP id u5so748855tia.10
	for <grub-devel@gnu.org>; Tue, 10 Jun 2008 09:54:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=CWcDh+UaRP0fhTlM5yVKvjdCBiTwiONKzHTjfAzSnJ8=;
	b=qVYMxzCNcXAumTc0/R+GvPnE13aY1GxyLOEvCQ9ZNFtJzQuNaPMBk57YPteVkaZH9I
	KyxL2mM5YjfcmSEYkMlPQeM90ApkjD1K7BVbitNkUQLjPruSaUWzYTXGnt/0XJ5bajrq
	7ygm8vusQK6bCcWtcB0JrmikPT7UVv75V7M94=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=S/QsBwdAr109jJ/O9vYVEZTgafq8++9KKN6srvXDcUT1ap/4+RNP69hEK4uNRQ+AhS
	L2nW/VlSqz1P1ZKwogJLQHrPzeqwRjFKHSO2mAImNvA+qbC09LM1jamIdcR5bEhaCMOE
	qv9oGicgXLPRUGDIQTq5byyF8HXfoStns1iqA=
Received: by 10.110.33.15 with SMTP id g15mr1162735tig.54.1213116875300;
	Tue, 10 Jun 2008 09:54:35 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 10 Jun 2008 09:54:35 -0700 (PDT)
Message-ID: <ca0f59980806100954x276bff26m83519b9e7a35114e@mail.gmail.com>
Date: Wed, 11 Jun 2008 00:54:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080610092642.500b86c4@gibibit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080610092642.500b86c4@gibibit.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: 64 bit arithmetic?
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
X-List-Received-Date: Tue, 10 Jun 2008 16:54:40 -0000

On Wed, Jun 11, 2008 at 12:26 AM, Colin D Bennett <colin@gibibit.com> wrote:
> I'm working on implementing a higher resolution timer using the x86
> TSC.  However, this entails 64-bit arithmetic since on a 2GHz machine
> it will overflow a 32-bit number every couple of seconds (the TSC
> counter CPU cycles since boot).
>
> So to convert the TSC value into a value in milliseconds, I need to do
> 64-bit division, but when I try to build GRUB now, I get
>
>   undefined reference to `__udivdi3'
>
> Is this expected?  Should it be possible for me to do division on
> grub_uint64_t types?
>
> BTW, I'm trying to add it to the kernel image, if this makes a
> difference.

Hi.

You can use grub_divmod64, which is defined in kern/misc.c

-- 
Bean


