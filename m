Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQgqh-0006hr-MG
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 13:38:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60623)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQgqf-0006hA-MA
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:38:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQgqe-0004T4-KS
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:38:17 -0500
Received: from mail-we0-x230.google.com ([2a00:1450:400c:c03::230]:44984)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQgqe-0004So-DZ
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:38:16 -0500
Received: by wesk11 with SMTP id k11so5417520wes.11
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 10:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=rcyq3GSzD2Y3yHPxL9185sUUhQHCcE+GDSRo6KL5IAA=;
	b=f0huIr5lkphAhOXi/qB2cuP6u+5WGl4gV8w+Lq/fGjR3wCrQS2UWHoFn1UDFq7V7OA
	gsZZkfKu7CozRqoaKzyqZnzNYH9AWuOI4E6oYvy55fPo1xEIRonIDKWzSwJKcx0OqXAh
	8dC4OS7peX9iu2Y7kANtpvmY3KPanzLif3hwXBY/EJwShCknVxaIA6fP5QGH+D7sYskX
	5B6NBcAreQYhC8xKK2muRfy8oCZb2hMUy8JD19mTp26pr/kEWsc35NSrrVN7KjB9NBog
	hdcjmnbxiz/MD6BrQ7HRiMw7ZowciHZCmNOq75sHlEYAC8r3WAFDzjw7bCXK21CSBlA5
	MKTA==
MIME-Version: 1.0
X-Received: by 10.181.29.168 with SMTP id jx8mr9122851wid.8.1424889495249;
	Wed, 25 Feb 2015 10:38:15 -0800 (PST)
Received: by 10.194.45.37 with HTTP; Wed, 25 Feb 2015 10:38:15 -0800 (PST)
In-Reply-To: <20150225162352.GT4278@bivouac.eciton.net>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
	<20150225162352.GT4278@bivouac.eciton.net>
Date: Wed, 25 Feb 2015 19:38:15 +0100
Message-ID: <CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Feb 2015 18:38:18 -0000

Why u think the native div code would crash on most devices? I support
ARMv7+ only anyway.

On Wed, Feb 25, 2015 at 5:23 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> On Wed, Feb 25, 2015 at 03:45:40PM +0000, Leif Lindholm wrote:
>> > >> Some technical info:
>> > >> ARMv7
>> > >> Linaro GCC 4.9
>>
>> I don't see any calls to any of the __aeabi helpers generated for this
>> file with current head. Which specific Linaro toolchain are you using?
>> (mine is"Linaro GCC 4.9-2014.09").
>
> Scratch that, I do see them. Just failing to drive the tools properly.
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

