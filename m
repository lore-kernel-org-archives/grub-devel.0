Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JS1yN-0005mA-E2
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2008 22:19:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JS1yL-0005ll-41
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:19:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JS1yJ-0005lT-0F
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:19:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JS1yI-0005lQ-Qu
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:19:42 -0500
Received: from ti-out-0910.google.com ([209.85.142.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JS1yI-0007w7-C9
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:19:42 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1428658tia.10
	for <grub-devel@gnu.org>; Wed, 20 Feb 2008 19:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=+XTmoaWx7aeNlRq/fg4yOZBzRr4Xmi64qujYpKcic6E=;
	b=ffgX3wqPUzdnrORhakYckem/NMPDhMjhvdp4b0HMEzk+1WZUSlLhVX0Zrvsj6MkGF+FAVHUsH/XaU58QplkpiswCA377nxdG8LZkELrm7OWI3LDNJ1gvHqxqE78CJPuvwZ2qIVh0MaCAil7Ts6a9Z29MKYD20irNCNP7tNjVJlw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=IaPKmsqAXWLltCr1VzmsJQOvsckUPVDJSL/o9E6OR2dniFOxfip5aavJbM5P8uyID0kvaJoxzN53ldFGEitSiprDBAP9Qjd26YbkW54wQqenwN5Og3v/j67+hIJi7WuMp88yiGpygUZScS0Ub5owiEf/GqOEGoBMirLdkMRCDgY=
Received: by 10.110.8.5 with SMTP id 5mr6441490tih.4.1203563980409;
	Wed, 20 Feb 2008 19:19:40 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Wed, 20 Feb 2008 19:19:40 -0800 (PST)
Message-ID: <ca0f59980802201919l6864a12fj87ef0c38217100e@mail.gmail.com>
Date: Thu, 21 Feb 2008 11:19:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200802202232.03455.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<ca0f59980802191033h41828089r2e558066f928ab1b@mail.gmail.com>
	<1203454607.6203.28.camel@dv> <200802202232.03455.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Thu, 21 Feb 2008 03:19:45 -0000

On Thu, Feb 21, 2008 at 5:32 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Tuesday 19 February 2008 21:56, Pavel Roskin wrote:
>  > But it made me think whether it's right for the "multiboot" command to
>  > try ELF if multiboot fails.
>
>  It is wrong. No fallback, please. If someone wants a fallback, it should be
>  accomplished with scripting.

I agree, in fact, the generic handling rarely works for elf kernels.
The physical address in elf header can't be used directly most of the
time,  and the parameter need to be set properly before jumping to the
entry point.

-- 
Bean


