Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8FeK-0004k7-LY
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 10:25:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8FeI-0004iu-LD
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:25:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8FeF-0004gs-9L
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:25:34 -0400
Received: from [199.232.76.173] (port=60652 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8FeF-0004gp-32
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:25:31 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:55178)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8FeE-0006F0-1H
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:25:30 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1660329tia.10
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 07:25:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=IEmEoEGiyuNJh+JJ+RSNqguaFTts9w0nlM5EXIo5kIo=;
	b=RrVwqX026EreZ7TeOVrCwn3qZt0uDdtRcyrPpsPtJqyIFYllAD7FvXRt3Jcy+Lnzhh
	Katu97kiVo+Lcmmjtyc+vm3sDThfJx6WE84z2NoJZANn0838qqqE0w6qHeJZpeTIHuxw
	8kXctYd/fjmp0uXgJaHJrWVP+uV/mX1TSnjAU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Z7Regru8MFSgpQFozGEyBE7gWgusua8zA3tcla/E+vWjUchRTVerMNe3+bV8sB10bY
	H3HiNXyLh8ReGaAzbpr+BfIod6QqhVgr/51vgGh95U2ea3XX/ysAj8t2R3b7JfAVoldV
	j13RChYtrukRGAHxDJ/E5eJ1LlyZl1WqSCLNg=
Received: by 10.110.46.14 with SMTP id t14mr4348541tit.28.1213626327876;
	Mon, 16 Jun 2008 07:25:27 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 16 Jun 2008 07:25:27 -0700 (PDT)
Message-ID: <ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
Date: Mon, 16 Jun 2008 22:25:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213594807.5323.8.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
	<1213594807.5323.8.camel@dv>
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
X-List-Received-Date: Mon, 16 Jun 2008 14:25:34 -0000

On Mon, Jun 16, 2008 at 1:40 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Sun, 2008-06-15 at 00:31 +0800, Bean wrote:
>
>> I test it with olpc and it works. I don't have ppc, would someone check it ?
>
> I could make CVS GRUB compile on PowerPC after removing floating point
> code, but I could not get the rescue image to boot in qemu, with or
> without the patch.  I know that it worked before (it would show "out of
> memory" due to Open Hack'Ware limitations, but at least the GRUB code
> was loaded and running).
>
> I'm afraid I won't be able to spend any more time on the PowerPC port.
> If anyone cares, they would need to fix a lot of stuff.

Hi,

I see, you're using qemu to test ppc, maybe I can try it some time. Is
the emulation good, how close to the real hardware ?

btw, do you remember which version works ? We can track down the
problem from there.

-- 
Bean


