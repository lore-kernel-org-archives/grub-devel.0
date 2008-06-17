Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8c4E-0004TP-L5
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 10:21:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8c4D-0004S0-72
	for grub-devel@gnu.org; Tue, 17 Jun 2008 10:21:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8c4A-0004Ot-Hv
	for grub-devel@gnu.org; Tue, 17 Jun 2008 10:21:48 -0400
Received: from [199.232.76.173] (port=56391 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8c4A-0004Og-Di
	for grub-devel@gnu.org; Tue, 17 Jun 2008 10:21:46 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:51441)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8c49-000242-Vk
	for grub-devel@gnu.org; Tue, 17 Jun 2008 10:21:46 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1848402tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 07:21:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=STjSn+0V9X8BLC+0pZCk/vSE5Emzfv2SWg1DGxFuqsI=;
	b=Q+338BGA8OGr9eaDYq8LGcDon1ecAfdOyJ98KPtVTMEW0c2NwVJT3HVGqgtGMB/wEM
	boobpABiTs1IMH6GyaE8wZWcu6uPQcqDRHASBfbgfbvWkF9bwKKchWZObP5mqyQgO6xt
	IIcThixF99htv2bmcNQyypeYDEdRagWOPe8V4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ijHHBDLpP9gFROMf3yfBOeU+3jCIoQzOtS5dyEA+8pQWxDBmRCZOE6d0RUZk5jxUQc
	2sywyorM3qfEMmmfXHJEHaaWNe3J7jeBZynd5bGe6m9Mb66U3GTqHrmr3M+fIlSe3cB4
	tgP4PoBZE8b0HzVLalkf86sUfC5dsQx6V8TXY=
Received: by 10.110.7.18 with SMTP id 18mr5426402tig.32.1213712503840;
	Tue, 17 Jun 2008 07:21:43 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 07:21:43 -0700 (PDT)
Message-ID: <ca0f59980806170721t61ce9ceep3c262efe2d693250@mail.gmail.com>
Date: Tue, 17 Jun 2008 22:21:43 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080616103345.z8afx71pssscs4oo-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
	<1213594807.5323.8.camel@dv>
	<ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
	<20080616103345.z8afx71pssscs4oo-cebfxv@webmail.spamcop.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Tue, 17 Jun 2008 14:21:49 -0000

On Mon, Jun 16, 2008 at 10:33 PM, Pavel Roskin <proski@gnu.org> wrote:
> Quoting Bean <bean123ch@gmail.com>:
>
>> I see, you're using qemu to test ppc, maybe I can try it some time. Is
>> the emulation good, how close to the real hardware ?
>
> qemu uses so called Open Hack'Ware, which doesn't have proper terminal
> support for the menu and doesn't report available memory in the way GRUB
> expects.  The later causes "out of memory" messages, but it can be worked
> around in GRUB by hardcoding memory size.
>
>> btw, do you remember which version works ? We can track down the
>> problem from there.
>
> It was working when grub-mkrescue was added for PowerPC.  According to the
> logs, that's January 31, 2008.
>
> It looks like my G3 PowerMac died yesterday and won't turn on anymore.  The
> same thing happened to my G4 PowerMac several months ago.  So, I guess qemu
> remains the only option for me.

Hi,

Oh, this problem is caused by grub_ofconsole_setcursor. Open Hackware
doesn't like the cursor-on call, if I comment it out, it will continue
to run until the "out of memory" error.

-- 
Bean


