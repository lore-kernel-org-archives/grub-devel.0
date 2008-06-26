Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBtUF-0003SG-LD
	for mharc-grub-devel@gnu.org; Thu, 26 Jun 2008 11:34:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBtUD-0003S6-Pd
	for grub-devel@gnu.org; Thu, 26 Jun 2008 11:34:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBtUC-0003Ru-Fg
	for grub-devel@gnu.org; Thu, 26 Jun 2008 11:34:12 -0400
Received: from [199.232.76.173] (port=47022 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBtUC-0003Rr-AU
	for grub-devel@gnu.org; Thu, 26 Jun 2008 11:34:12 -0400
Received: from ag-out-0708.google.com ([72.14.246.250]:28222)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KBtUB-0006A6-Ve
	for grub-devel@gnu.org; Thu, 26 Jun 2008 11:34:12 -0400
Received: by ag-out-0708.google.com with SMTP id 31so449497agc.10
	for <grub-devel@gnu.org>; Thu, 26 Jun 2008 08:34:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=wlN/By++HwD3d6IBydTtiwbsl0hz/i/YRuNdqJboYsg=;
	b=SW26aPEqtGDkWG+iqj9gPsosyjVneqW/7oRMbJKHA4En2TMTUG/HL2VIKWvNUCDYCh
	lER5XjcGJna+hRmyPbpcS4s+7xIGAHEf8xXOvnQPiYRZGyjvLpN2dWfP75oELydXogEe
	VW0NyHdDQRsl3yMFS8m1Y/b4+Roixfn+yRCcI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=DjmGLfwJb2bAEt9toumvQXt80egiWwZn7f7jnbwoWKQroH7f2E3WvbkXsGrABZp8/O
	l4TRNwO+Fg7VIchyJG76iU3ouScYVzfEx+AAKOzeiDwcyrFLcKaZG0QwWoZle2VCF90I
	hXz5XPavGs82gjXdj9kO1lJ5Eejo6lBlKF3Gw=
Received: by 10.110.11.1 with SMTP id 1mr38367tik.2.1214494448134;
	Thu, 26 Jun 2008 08:34:08 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 26 Jun 2008 08:34:07 -0700 (PDT)
Message-ID: <ca0f59980806260834v4dc34415r87b93647229f002c@mail.gmail.com>
Date: Thu, 26 Jun 2008 23:34:07 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080626141354.GC7511@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<20080626141354.GC7511@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: macbook keyboard workaround (Re: [PATCH] Loading windows in
	macbook)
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
X-List-Received-Date: Thu, 26 Jun 2008 15:34:14 -0000

On Thu, Jun 26, 2008 at 10:13 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Jun 25, 2008 at 04:11:18AM +0800, Bean wrote:
>> Hi,
>>
>> This patch fix two problem that can cause problem for grub-pc in macbook.
>
> Somewhat unrelated but, it just made me remember:
>
> I received reports that performing the keyboard workaround for macbook
> twice would hang GRUB.  This is typically done when chain-loading GRUB 2
> core.img from GRUB Legacy.
>
> Does this sound plausible?  Is the workaround in GRUB 2 meant to support
> system states in which it has already been performed?
>

The keyboard patch for grub2 should not affect system state. It's
basically a polling mode read, with halt to prevent busy waiting.
Also, I have tried chainloading core.img from grub2, and it works
fine.

-- 
Bean


