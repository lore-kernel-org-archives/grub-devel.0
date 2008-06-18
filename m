Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8r8U-0007AV-VC
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 02:27:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8r8T-00079u-3s
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:27:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8r8R-00079h-HL
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:27:12 -0400
Received: from [199.232.76.173] (port=34363 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8r8R-00079e-D1
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:27:11 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:50038)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8r8Q-0003B1-U8
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:27:11 -0400
Received: by ti-out-0910.google.com with SMTP id u5so65530tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 23:27:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=af1gl6dffwxg+b6ljPx+SP4gyn8h8dTAx+KPxQefNes=;
	b=l0NkpDXOB5G6OTvMB0vI/vRfaH4a6HJ9VsBDIel0mFshYSOyCIOBhCqU1DNhbOzvRv
	CNu/JipbZcMAE+rX0pzy5/wVw5stBSzKMApLgJOl2xMyDdu9JWsncYuhPA/U7zbO0mg7
	x9uEVFCMOB2WCe1yadfsHrO21Bkw2HEPAf7J4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=UkRU9joeASvpAFxbAw/mKXASzPTcRPUxk4NVp1OG6c5SUC8wOPHmdopNmMCk7VbOyg
	oCPNzsj8URlHMCRQJMxOIfTEm5YJCaF0Te5FCvhVf3m/QN/f9mXiSi9WIVX4CRuaV7aF
	4I3dq7xTrC7eRL+6wWWdO5dUbLr2t4fpF/+P4=
Received: by 10.110.20.17 with SMTP id 17mr146224tit.12.1213770429305;
	Tue, 17 Jun 2008 23:27:09 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 23:27:09 -0700 (PDT)
Message-ID: <ca0f59980806172327k2eb5f06dqaa75633a2de3faad@mail.gmail.com>
Date: Wed, 18 Jun 2008 14:27:09 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48581F63.4070400@dholloway.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200806171725.m5HHPQfx078913@shoebox.dholloway.com>
	<48581F63.4070400@dholloway.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: efi platform and multiboot kernel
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
X-List-Received-Date: Wed, 18 Jun 2008 06:27:13 -0000

On Wed, Jun 18, 2008 at 4:32 AM, David Holloway <daveh@dholloway.com> wrote:
> I've just edumacated myself about how the platforms are defined.
>
> Let me get this straight, the efi platform does not yet support loading a
> multiboot kernel?
>
> I'm working with embedded kernels here, not just Linux.

Hi,

It's not difficult to add multiboot support, but the question is, can
they support efi ? In linux, we can pass the efi system table using
boot parameter, but there is no such thing in multiboot, so the kernel
need to be able to access hardware directly after taking over.

-- 
Bean


