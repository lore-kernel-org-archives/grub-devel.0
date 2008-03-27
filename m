Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JenPY-0006Bo-1c
	for mharc-grub-devel@gnu.org; Thu, 27 Mar 2008 04:24:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JenPV-0006Ax-FW
	for grub-devel@gnu.org; Thu, 27 Mar 2008 04:24:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JenPR-00068V-8g
	for grub-devel@gnu.org; Thu, 27 Mar 2008 04:24:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JenPQ-000686-Vv
	for grub-devel@gnu.org; Thu, 27 Mar 2008 04:24:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JenPQ-00039d-Jz
	for grub-devel@gnu.org; Thu, 27 Mar 2008 04:24:28 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1481586tia.10
	for <grub-devel@gnu.org>; Thu, 27 Mar 2008 01:24:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=EMnPC3F6QCoHx1ahpQvi1KxdmQyEl7m0Kwcg4umtGHQ=;
	b=mN+izoy3BG/Y4ANq5UohY58Sn87VATwF3USw1XFnX7i4txO1UI0bQmatyy1kGCNEPxlmXmz1Yn5vunQvAwZ2Iw974MffMvveZiUH2e1aUood1bXKZqXRNMeQd2uigbfCB+Hwe1YqOHQZ1qjI0C8C8yyE2rzlkulkrJagtTsTicw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jbFoZeGiPeMapL7sp8unN3KZ9wtn2schu94vZqmyoSpUL/nK/xArQc1ve3S4Y8+ZbaYJ2ZOLkl1sMgWiZNZBBKwET3+KmPGqMNJMRzMsHPrwFRm4DXaaikeEvoFVqbNd2/P5cW8bMfFeFWn33tu79yP3rjdnShg4PAK2WZmIL8w=
Received: by 10.110.42.13 with SMTP id p13mr937765tip.31.1206606266120;
	Thu, 27 Mar 2008 01:24:26 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 27 Mar 2008 01:24:26 -0700 (PDT)
Message-ID: <ca0f59980803270124j125b58baoa6dd70fd537d320@mail.gmail.com>
Date: Thu, 27 Mar 2008 16:24:26 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080326220948.xw0fmregqocog0s0@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080326220948.xw0fmregqocog0s0@webmail.spamcop.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Native CD test results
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
X-List-Received-Date: Thu, 27 Mar 2008 08:24:34 -0000

On Thu, Mar 27, 2008 at 10:09 AM, Pavel Roskin <proski@gnu.org> wrote:
>  It turned out that the splash image called isolinux/splash.jpg is
>  actually a png file.  What's worse, GRUB won't use it because it's not
>  8-bit:
>
>  $ identify splash.jpg
>  splash.jpg PNG 640x480 640x480+0+0 DirectClass 16-bit 436.441kb

It's quite easy to support 16-bit png, but i don't have one to test.
would you please send the image to me ?

>  Once I had Fedora 9 installed, I tried to install the latest GRUB on
>  it.  But I would get a strange message: "Warning: syntax error
>  (missing slash) in `'"
>
>  It turned out that grub_parse_color_name_pair() was called from
>  normal/menu.c, which didn't know a prototype for that function.  Even
>  though NULL was passed as the "name" argument,
>  grub_parse_color_name_pair() would see some non-zero value.  Adding
>  the declaration to normal.h fixed the problem.

I think this is caused by compile optimization. grub use -mregparm=3
option, which means use register instead of stack to pass parameter.
When caller encounter a function without prototype, it use the c
calling convention, which conflict with callee. But i think gcc is not
to be blame here, because it just have no way to know better, we could
be calling a function in the c library, in which case, the standard
calling convention is the correct one.

-- 
Bean


