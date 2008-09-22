Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Khbzq-0003lO-N7
	for mharc-grub-devel@gnu.org; Sun, 21 Sep 2008 23:21:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Khbzo-0003lJ-Nk
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:21:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Khbzm-0003l7-Dg
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:21:55 -0400
Received: from [199.232.76.173] (port=48812 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Khbzm-0003l4-6q
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:21:54 -0400
Received: from wa-out-1112.google.com ([209.85.146.181]:63330)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Khbzm-00011n-3T
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:21:54 -0400
Received: by wa-out-1112.google.com with SMTP id m34so908810wag.10
	for <grub-devel@gnu.org>; Sun, 21 Sep 2008 20:21:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=h4J+PaFfWxn+JcJ4Qr2dvBKcxPfdDhlZWxFlorSjw0U=;
	b=sG8F9r3NevgXaFXkTwfsI6q/U2cYt25X64JBpERC8xvyhs+BqQ44uBvFfXhVc0Q8PQ
	afkhXTrwYg0ULo/1zAGYOeYyPEbkhPu9rLOjtovZIKNnRb2I4kG957I5lSLHIYzF9amz
	YRqbTP9JbQt9GdQFPE4arhM6aXnbJUKVfJ+8g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Z6DdQBfrYxbQhfcX8tASrYukF4dFNyuR08NTkDFP86B6rwM0VVscREzcLrz2siMvmU
	LA+VptbMnOF23kZG86+gQYRxiiwO7rDTA8oNR8VXWs/610bgd9v8NT9TNlJ8M2IUo3/s
	6Bsq/qEDGM1oxVEsQxQI6UxIF7kFmU1liFkYY=
Received: by 10.115.74.1 with SMTP id b1mr3841974wal.169.1222053712582;
	Sun, 21 Sep 2008 20:21:52 -0700 (PDT)
Received: by 10.115.22.4 with HTTP; Sun, 21 Sep 2008 20:21:52 -0700 (PDT)
Message-ID: <ca0f59980809212021w3a04e8c1q8071b33266d41619@mail.gmail.com>
Date: Mon, 22 Sep 2008 11:21:52 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48D70C72.6010701@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48D70C72.6010701@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: configure grub makefile in cygwin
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
X-List-Received-Date: Mon, 22 Sep 2008 03:21:57 -0000

On Mon, Sep 22, 2008 at 11:09 AM, 黄武 <huangwu1@gmail.com> wrote:
> Hello,everyone.
> I'm a new guy in this field,But really interesting in Grub ,I want to learn
> how the system boot up.
> These days I start to read the source code of the grub2 ,but now I stopped
> in a small problem.
> In cygwin I want to complie the source ,first I should to run the
> "configure" file to create a makefile for my platform, but after I do this ,
> I got this
> I have googled ,but feel unlucky.
> Please give me some advices .
> Thanks !

Hi,

From the file layout, you're using grub legacy, which doesn't work in
cygwin. Also, the line character is not right, make sure you don't
convert from Linux style '\n' to Windows style '\r\n'.


-- 
Bean


