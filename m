Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J6nKq-0001h8-Ej
	for mharc-grub-devel@gnu.org; Mon, 24 Dec 2007 08:27:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J6nKp-0001fR-2n
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:27:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J6nKm-0001c2-C7
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:27:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J6nKm-0001bp-04
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:27:08 -0500
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J6nKl-0008CR-JF
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:27:07 -0500
Received: by py-out-1112.google.com with SMTP id a73so3398618pye.14
	for <grub-devel@gnu.org>; Mon, 24 Dec 2007 05:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=5/kamyUn2EXDawkrFuuZXZvJCk8C6Q+2U6fBXgMXTLo=;
	b=cftYSn1AGJ71HRGnOXgYckLQvP60vwYYUa86iXm2IUMK8U39qJMXCiccs0QboAFP6S1+0miakHaDG9IJoZl9ysUMmojr+q4trodsLdGkUCNykv6SFWdZ2hg0UUJ5JZhbCKfGSo1G93zxfe4t162jloNl4maKwPtoj/ldmJJdPOQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=E/EflDuLooZKaMu0IPvGGHPXge7IEvfX6EoxtxDl/nvzeSy0t7JlG3+bD3/uM5QbdB2GoxffVofvifnHH8mEKz1f2UC8kS8aA8jqkUZL49cobo17dJeb8aY5QqDa0Q0rhElozkkUXCLl842p2o6hiSFIZJ4apgBDIIZ/vQx0ECg=
Received: by 10.35.128.1 with SMTP id f1mr1414317pyn.63.1198502825052;
	Mon, 24 Dec 2007 05:27:05 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Mon, 24 Dec 2007 05:27:05 -0800 (PST)
Message-ID: <ca0f59980712240527q43edeeb8k90d1195e9844950d@mail.gmail.com>
Date: Mon, 24 Dec 2007 21:27:05 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071224130941.GB23228@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20071216153046.GA11912@thorin> <1197915991.2541.3.camel@dv>
	<20071220173607.GA20508@thorin> <8763ysyoyf.fsf@xs4all.nl>
	<20071221180405.GA14997@thorin> <20071221205431.GA31264@thorin>
	<ca0f59980712212028q7718e771y2ca2057c03bfdec8@mail.gmail.com>
	<20071222121827.GA27503@thorin>
	<ca0f59980712240029x20c6430dq9af0617064ecc912@mail.gmail.com>
	<20071224130941.GB23228@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: embedding filesystems in core image (Re: moving ata
	initialisation to a command)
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
X-List-Received-Date: Mon, 24 Dec 2007 13:27:11 -0000

On Dec 24, 2007 9:09 PM, Robert Millan <rmh@aybabtu.com> wrote:
> I was thinking in moving it to malloc'ed memory, which has the advantage that
> you no longer need to remember a particular region is hardcoded for memdisk
> (also, it hinders portability on platforms where top of memory is reserved).
>
> but this doesn't solve the problem about its original region being corrupted
> (by payload loaders) before we have a chance to copy it.

In that case, you can copy the memdisk back to conventional memory,
alongside with modules.
In startup.S:

codestart:
...
	/* copy modules before cleaning out the bss */
	movl	EXT_C(grub_total_module_size), %ecx
	movl	EXT_C(grub_kernel_image_size), %esi
	addl	%ecx, %esi

->
	movl	EXT_C(grub_total_module_size), %ecx
+      addl    EXT_C(grub_memdisk_image_size), %ecx
	movl	EXT_C(grub_kernel_image_size), %esi
	addl	%ecx, %esi

>
> > I also recommend to add a variable grub_memdisk_image_base in
> > startup.S, normally, this value will be zero,
>
> That's in my patch already.  Or did you mean something else?

But i only see the grub_memdisk_image_size, not the base address.


-- 
Bean


