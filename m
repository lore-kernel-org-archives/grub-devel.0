Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOsBu-0002bm-Jh
	for mharc-grub-devel@gnu.org; Fri, 01 Aug 2008 06:48:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOsBt-0002aF-FM
	for grub-devel@gnu.org; Fri, 01 Aug 2008 06:48:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOsBr-0002Y4-Hf
	for grub-devel@gnu.org; Fri, 01 Aug 2008 06:48:56 -0400
Received: from [199.232.76.173] (port=49373 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOsBr-0002Xs-EF
	for grub-devel@gnu.org; Fri, 01 Aug 2008 06:48:55 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:46139)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KOsBq-00075W-UZ
	for grub-devel@gnu.org; Fri, 01 Aug 2008 06:48:55 -0400
Received: by ti-out-0910.google.com with SMTP id u5so249990tia.10
	for <grub-devel@gnu.org>; Fri, 01 Aug 2008 03:48:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=6effNlQJyVD3a7qZmZFL3vyut3oCI8sV1L4zcCFHUaU=;
	b=Pid8MpnMg/OGZ2ngTmQxE1/sa4xKud5n1f2aukpJ3DYngA1npcG5CL+Z/hy4G0VT6x
	XyqiE3yC+iVXdJXWpv6wpg+gTw67lrbA7pgzdjwCwOcf2aHtZtNejwI6E2hO21bu0Eh6
	6JVR8fnMOOiBr27TZQBXRlz2XMld3sUFUVDPk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=p4ZVC9R1pXPcRGEsv60Vs64ffi92D3Z6Bb2ToJlT5tKnmczl69JGDghXtEocGzUEa+
	Q8741cSmlvZRS3nzqFQpaR28/4Nk3ttIQdtQbFPFJeTCwURB4EB6L4IJeX/scWec4qzB
	h8ewXrtjvjtNQ355/2AJCgQzL6ogcp3XjdSRg=
Received: by 10.110.84.2 with SMTP id h2mr8632175tib.53.1217587733113;
	Fri, 01 Aug 2008 03:48:53 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 1 Aug 2008 03:48:53 -0700 (PDT)
Message-ID: <ca0f59980808010348pa8618fbo6cd4b37de82faf46@mail.gmail.com>
Date: Fri, 1 Aug 2008 18:48:53 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87bq0dhvom.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <g6tj0h$aa7$2@ger.gmane.org>
	<ca0f59980807312123t1c1093b3t1a5839b8b533c925@mail.gmail.com>
	<4892907B.8020204@coresystems.de>
	<ca0f59980807312134m62633b2bqce0be310acd1d4de@mail.gmail.com>
	<4892943F.1080000@coresystems.de>
	<ca0f59980807312147s38536842p64f37d6f9c8ac138@mail.gmail.com>
	<87bq0dhvom.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: slight oddity in script parser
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
X-List-Received-Date: Fri, 01 Aug 2008 10:48:57 -0000

On Fri, Aug 1, 2008 at 6:32 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi,
>
> Bean <bean123ch@gmail.com> writes:
>
>> Perhaps we should use automatic tool to generate the lexer, like using
>> bison for the parser. But I recall that Marco encounter some issue
>> with flex, but I can't remember what it's now.
>
> You are right.  I am not happy with the current lexer and would prefer
> a generated lexer like flex.  Unfortunately, flex depends on a POSIX
> environment.

Hi,

Which POSIX feature does it use ? Can it be configured using option ?

-- 
Bean


