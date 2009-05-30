Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAWgI-0003EV-R5
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 18:05:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAWgF-0003D8-A8
	for grub-devel@gnu.org; Sat, 30 May 2009 18:05:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAWgA-0003Ah-3c
	for grub-devel@gnu.org; Sat, 30 May 2009 18:05:30 -0400
Received: from [199.232.76.173] (port=56929 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAWg9-0003Ab-JN
	for grub-devel@gnu.org; Sat, 30 May 2009 18:05:25 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:59394)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAWg9-000643-31
	for grub-devel@gnu.org; Sat, 30 May 2009 18:05:25 -0400
Received: by fxm17 with SMTP id 17so7570711fxm.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 15:05:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IejLMRRxvHXO0qzjqNzW0MaSp5tfcK8f7f4Sfpr33e0=;
	b=wZyZSc7cgKoW32gnsHIwsJGh23HmdbHYTZ+I8sZy3FaewzhZ3qx3IZ6aH5qoc+LC8K
	Tv2vbX/SO2ksc7JNi771nEGTVUQGfOyx3AlFs++X5S8f/U+yt6ZHZ6U53frCx0E33Fsv
	hIpikQGQtZE4TVY7taXfUdO0MmfYCn6KuC/xA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=McNwhdi0T0VNRTtmVxxG092seceLX/KiyJf3BBgRN2AvR6lzqjvleNQFqoNs7sgRYE
	EHGGfZ5lBEX7wDbrZ+TvdF5K8nF9sapntpU1ox1r1qMLJnZ8CQaU7WQkqXGQcwGLQokY
	3roZ93PXRycZjHzv6E/AWnerWabrHiWLlpFFc=
MIME-Version: 1.0
Received: by 10.204.64.136 with SMTP id e8mr3958911bki.46.1243721123926; Sat, 
	30 May 2009 15:05:23 -0700 (PDT)
In-Reply-To: <1243720207.26819.4.camel@mj>
References: <d7ead6de0905301443n5e66d8c2lac83a7f3915c10a5@mail.gmail.com>
	<1243720207.26819.4.camel@mj>
Date: Sun, 31 May 2009 00:05:23 +0200
Message-ID: <d7ead6de0905301505t5c200833ye38b3d9cd8f84c42@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix scripting problems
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
X-List-Received-Date: Sat, 30 May 2009 22:05:32 -0000

On Sat, May 30, 2009 at 11:50 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Sat, 2009-05-30 at 23:43 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> Hello. This patch fixes a bunch of bugs in scripting engine
>
> Please give a detailed description of the changes.
It fixes the following bugs:
-lexer failing if variable isn't terminated by space
Lexer changed as discussed previously
-arguments like foo${bar}baz were handled as foo ${bar} baz. Now the
constructions like ($drive)/file work
Added additional parsing to lexer ("yet another parser" suggested by
comment) which now gives tokens of type arg instead of NAME/VAR
-parser not exiting after an error (it continued prompting for new line)
lexer doesn't ask for continuing line after syntax error
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


