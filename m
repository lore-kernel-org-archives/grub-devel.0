Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MK1su-0002TU-9G
	for mharc-grub-devel@gnu.org; Thu, 25 Jun 2009 23:13:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MK1sr-0002TG-UX
	for grub-devel@gnu.org; Thu, 25 Jun 2009 23:13:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MK1sm-0002Nc-7d
	for grub-devel@gnu.org; Thu, 25 Jun 2009 23:13:48 -0400
Received: from [199.232.76.173] (port=52302 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MK1sm-0002NP-4I
	for grub-devel@gnu.org; Thu, 25 Jun 2009 23:13:44 -0400
Received: from wa-out-1112.google.com ([209.85.146.181]:27440)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MK1sl-0001Kv-MK
	for grub-devel@gnu.org; Thu, 25 Jun 2009 23:13:43 -0400
Received: by wa-out-1112.google.com with SMTP id m34so333032wag.26
	for <grub-devel@gnu.org>; Thu, 25 Jun 2009 20:13:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6IGl4MGuulzJc7S7RyLhl9O3xXGrfjitu2lUSAcY3xA=;
	b=OQnk+/xE303++YlDx+xzUvE3alZ7CZW3UrcO6qpsv+uvIJ9gsfLCvw5EpsMQYUz190
	oHxiyuybWhmTWeDeHpP7AkQb+uJB+kaB5pm3u1fuRK7GSPKcWM3VYdqDVt5bFhV6j8Bj
	f/3bD7Im0fqzAhEKcefjx4xTqN9v5Yih4iqPA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=TviwUDbpK7I6wMJQKadtCJhKQS4mGOfHi54I//Xmz+61vhHB0SkvlVEzpK8Moovvag
	r0Gh8+JQxita3Nt4qQYyP8x2z0YQUuqzOuagQnY3qTJMalH+VcMXwTYcoVV5pfIPuasM
	vAjHHLyLZsJxW/fuSZJ4PbzE8dduqc8gqDTbg=
MIME-Version: 1.0
Received: by 10.114.133.1 with SMTP id g1mr4993504wad.162.1245986022628; Thu, 
	25 Jun 2009 20:13:42 -0700 (PDT)
In-Reply-To: <1245958276.18261.53.camel@mj>
References: <ca0f59980906240152h161ee8e7y49f0745715e6ff7b@mail.gmail.com>
	<20090624120651.GB1429@thorin>
	<ca0f59980906240513p129ec56ckf5e5e0cc3649a787@mail.gmail.com>
	<1245958276.18261.53.camel@mj>
Date: Fri, 26 Jun 2009 11:13:42 +0800
Message-ID: <ca0f59980906252013v3e6ff6ffm83ad961be6b9394e@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Support splitting SOURCE in multiple rmk files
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
X-List-Received-Date: Fri, 26 Jun 2009 03:13:50 -0000

On Fri, Jun 26, 2009 at 3:31 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Wed, 2009-06-24 at 20:13 +0800, Bean wrote:
>
>> You can use = or +=, actually the macro is used by genmk.rb to
>> generate the rules, it's not used by Makefile itself, so no problem
>> overriding it.
>
> While at that, it would be nice to use a special notation for the
> partial dependencies.
>
> Something like:
>
> aa:+ aa.o
> aa:+ bb.o

Hi,

Is this new syntax for GNU make ? My version report error when using :+ .

>
> Please don't use "_DEFINED" to mean "rule emitted", it's confusing.

How about  _RULES_DEFINED ?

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
Bean


