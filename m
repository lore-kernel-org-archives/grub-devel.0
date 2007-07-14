Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I9Zwa-0006rP-Nq
	for mharc-grub-devel@gnu.org; Sat, 14 Jul 2007 01:13:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I9ZwY-0006ox-1K
	for grub-devel@gnu.org; Sat, 14 Jul 2007 01:13:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I9ZwW-0006nh-18
	for grub-devel@gnu.org; Sat, 14 Jul 2007 01:13:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I9ZwV-0006n3-Q5
	for grub-devel@gnu.org; Sat, 14 Jul 2007 01:13:19 -0400
Received: from wa-out-1112.google.com ([209.85.146.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1I9ZwV-0005Vk-ES
	for grub-devel@gnu.org; Sat, 14 Jul 2007 01:13:19 -0400
Received: by wa-out-1112.google.com with SMTP id k34so792188wah
	for <grub-devel@gnu.org>; Fri, 13 Jul 2007 22:13:18 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=nxyBoXs7ZFe+QLr1AQL82WGckTEBYm2tBIsM2YCBVgbko0+n6bs5roIf8e8mOup9AwI9g44mAgv5uNlnV5nPnNSvblujIpVRy213N7uMJ+ryf3W6ke/1NakRiuVYew31TyQPdBEUFER3AN29C/ZHQKXajzVxLuoHPtpSAi1PZm4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=uS8XDZ4Y0cH0i0EJebh4V3CyQZtGxd9TgN4zZpI5Q5uI+KADtstTi5Xhqwoud4+u9SwCnAe74lEMzK2NtsZ+AuM7TP9+QLgRhIQmPKqfP4NsvnsHhcPi2sX4sFK7ahzGCArIUIgqLuskMyccNPaie4mmzbBvM2UZPbKxcktYHwc=
Received: by 10.115.95.1 with SMTP id x1mr2285268wal.1184389998318;
	Fri, 13 Jul 2007 22:13:18 -0700 (PDT)
Received: by 10.114.196.5 with HTTP; Fri, 13 Jul 2007 22:13:18 -0700 (PDT)
Message-ID: <b6a2187b0707132213i7497efberf03e67430ab22638@mail.gmail.com>
Date: Sat, 14 Jul 2007 13:13:18 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070713153739.GA5766@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <b6a2187b0707130505h49c0bc03xc6a766009b8a03f1@mail.gmail.com>
	<20070713153739.GA5766@aragorn>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: grub2 can't boot without active partition on Intel DG965RY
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
X-List-Received-Date: Sat, 14 Jul 2007 05:13:22 -0000

On 7/13/07, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, Jul 13, 2007 at 08:05:46PM +0800, Jeff Chua wrote:


> Sounds like a BIOS bug.  Does GRUB Legacy work when partition is not active?

I'll try that out next week.

Thanks,
Jeff.


