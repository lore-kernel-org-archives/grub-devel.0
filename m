Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCNJG-0003Wy-Ar
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2009 20:29:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCNJE-0003W3-Lr
	for grub-devel@gnu.org; Thu, 04 Jun 2009 20:29:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCNJA-0003Se-5r
	for grub-devel@gnu.org; Thu, 04 Jun 2009 20:29:24 -0400
Received: from [199.232.76.173] (port=52855 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCMRi-0006jX-Ln
	for grub-devel@gnu.org; Thu, 04 Jun 2009 19:34:06 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:57466)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MCI4v-0000dO-Jb
	for grub-devel@gnu.org; Thu, 04 Jun 2009 14:54:17 -0400
Received: by bwz5 with SMTP id 5so1064845bwz.42
	for <grub-devel@gnu.org>; Thu, 04 Jun 2009 11:54:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=HCh7nFaMKtL1JWmPRVavD51+sDuvit8sNanpkvWfVB0=;
	b=AQ9m15a2BKluKUYVlGpUEW+ecd9OaikIrmgvA7L7tLfUGb8uA/kIGQGXTPcByS9O+E
	IARawnaZqSBgagM7BHFfJH2iUZ7crEllP/IVyaQ8AHboxP1Z8EcoTDQWz3ByKSQbAbtH
	ZgX3/c4+62mMPulApVdG9AQP7n3Npez8d3PNo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=sztlHckndG04Rx5+QjEjkT4w216gl5yXbXmj/EoZj3RScg3jyggASulowosQTyBn7Z
	CgU7QJfoHWQr8Vjj9BbV3pMqw6I60nwfZT4jEcWqkjYxTXKF3Q9EWIMJH9Y1sAGY/AYi
	NlwYfkZTjUKpDkIRBaE+r2YKCWYhhCpq7mo/U=
MIME-Version: 1.0
Received: by 10.204.57.67 with SMTP id b3mr2322922bkh.99.1244141653593; Thu, 
	04 Jun 2009 11:54:13 -0700 (PDT)
In-Reply-To: <d7ead6de0905301505t5c200833ye38b3d9cd8f84c42@mail.gmail.com>
References: <d7ead6de0905301443n5e66d8c2lac83a7f3915c10a5@mail.gmail.com>
	<1243720207.26819.4.camel@mj>
	<d7ead6de0905301505t5c200833ye38b3d9cd8f84c42@mail.gmail.com>
Date: Thu, 4 Jun 2009 20:54:13 +0200
Message-ID: <d7ead6de0906041154r646eb44bo37c976d84f06fd9b@mail.gmail.com>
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
X-List-Received-Date: Fri, 05 Jun 2009 00:29:24 -0000

Commited

On Sun, May 31, 2009 at 12:05 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On Sat, May 30, 2009 at 11:50 PM, Pavel Roskin <proski@gnu.org> wrote:
>> On Sat, 2009-05-30 at 23:43 +0200, Vladimir 'phcoder' Serbinenko wrote:
>>> Hello. This patch fixes a bunch of bugs in scripting engine
>>
>> Please give a detailed description of the changes.
> It fixes the following bugs:
> -lexer failing if variable isn't terminated by space
> Lexer changed as discussed previously
> -arguments like foo${bar}baz were handled as foo ${bar} baz. Now the
> constructions like ($drive)/file work
> Added additional parsing to lexer ("yet another parser" suggested by
> comment) which now gives tokens of type arg instead of NAME/VAR
> -parser not exiting after an error (it continued prompting for new line)
> lexer doesn't ask for continuing line after syntax error
>>
>> --
>> Regards,
>> Pavel Roskin
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


