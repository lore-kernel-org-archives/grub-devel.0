Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md4vR-0005Pn-PM
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 12:19:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md4vQ-0005PB-Tv
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:19:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md4vM-0005Lq-AL
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:19:12 -0400
Received: from [199.232.76.173] (port=36639 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md4vM-0005Ln-4R
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:19:08 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:46391)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md4vL-0003Y0-Dl
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:19:07 -0400
Received: by bwz18 with SMTP id 18so2291596bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 09:19:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PSsfgjcF6tS7jo2gXfgiSuja7CfCFwfT7m68UirP86w=;
	b=PnjeUXxuqNBpeuqEmr2IHWYmt7c7djhwAOHf1pn910lzi7Wj5oRqMAhPodoDYMIUTo
	tg8+kFAyhs8bzkxiRfBF8ihFVaRhUXuJx5qDvW+yyr9dFjDp+0j6nQgRmmjHoYqay/9N
	0haL+uArtTUMlJ9I+cdpUun0CmFBgv4gt4E0o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=c9rhKVHyAhUizEbpmUQCskH76ghyNb4LKaYkKYwKU9dM9kxOmZ9XExCzn7aftpJkbT
	ixXi3PYZrq4QSKRtGMqKrPpaF9UbiXXr/R/n2LpC4tJ1hIiWzcfKgKaIM5TUPKKjkd90
	Z7Hu+v326cB4WkfK6qpF5Hmgq/m0gdjPCqQIs=
MIME-Version: 1.0
Received: by 10.204.143.153 with SMTP id v25mr2874437bku.157.1250525946106; 
	Mon, 17 Aug 2009 09:19:06 -0700 (PDT)
In-Reply-To: <200908171751.57668.michael@gorven.za.net>
References: <200908171751.57668.michael@gorven.za.net>
Date: Mon, 17 Aug 2009 18:19:06 +0200
Message-ID: <d7ead6de0908170919v3a6e99bbxb5430d0a6c95132d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Crypto Review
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
X-List-Received-Date: Mon, 17 Aug 2009 16:19:13 -0000

>+#define MAX(a, b)      (a > b ? a : b)
Dangerous. Use ((a)>(b)?(a):(b))
>+               grub_printf("%c%c", hexchars[(buffer[i]>>4)&0xF], hexchars[buffer[i]&0xF] );
Use %02x instead of ad-hoc code. Where is print_buffer used at all?
Perhaps grub_printf or grub_dprintf will be better?
>+struct cipher_list
>+{
>+  grub_cipher_t cipher;
>+  struct cipher_list *next;
>+};
For the reasons of compactness can you reuse list functions from list.h?
>+  if (cipher == NULL)
>+    {
>+      const char *errstr = "Illegal cipher type";
You can use the construction like
switch ()
case ...:
 return ...;
case  ...:
  return ...;
which is more readable imho
Can you move 'hash' command to a separate module (it's not useful to
embed in core.img in many cases)
Cipher interface looks similar to libgcrypt but not hashes. Is it
possible to have an interface similar to libgcrypt? We don't have to
replicate the interface. libgcrypt has goals of speed and we have
goals of size but if libgcrypt-like interface is as small as custom
one I would prefer libgcrypt-like for maintainance reasons.
> --
> http://michael.gorven.za.net
> PGP Key ID 1E016BE8
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


