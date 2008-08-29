Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZA8B-0002tc-B1
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2008 15:59:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZA89-0002t2-0C
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:59:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZA87-0002sJ-Fe
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:59:36 -0400
Received: from [199.232.76.173] (port=46097 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZA87-0002sD-68
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:59:35 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:50127)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KZA86-0007qf-IY
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:59:34 -0400
Received: by ti-out-0910.google.com with SMTP id u5so580972tia.10
	for <grub-devel@gnu.org>; Fri, 29 Aug 2008 12:59:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=vYboeDgxYS5sFj6G8RN7Sf2xWWGfvbeD064InalHBfY=;
	b=KcEd2Cx4p+jorncV5MvmqXo0ueBkWj2J++KoAIBQX+TSgvOh+oPHfwl2ARHPogo+B8
	Psp94VY4xqzIKGFCzpBaYwQCDphL/L8FLtiWLODqU7qzv9toWmMBjgVaz9E4psQYjECz
	nqzw3QHESqITKgo6WT5a8+m63c0BAfqajotAE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=XLue0Nop1ZMxfsmzwqGZb/uCdvDsbu8IY+C7Z9MwaQRoE3nT1tOgkBF8Y2sMPiPpo4
	YmAQcYafX1VjVlAVEP0z/ulx4utL1cI3+9v3ErYQPPUo5BXb+KCi/Z10xxFnXgCRVM8X
	TktrdazUVDAGBr6vPyutVBWXWOZOwXRPI4yag=
Received: by 10.110.70.5 with SMTP id s5mr3626382tia.55.1220039972997;
	Fri, 29 Aug 2008 12:59:32 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Fri, 29 Aug 2008 12:59:32 -0700 (PDT)
Message-ID: <ca0f59980808291259q4b0f53a0j1125a3b1f54f2b01@mail.gmail.com>
Date: Sat, 30 Aug 2008 03:59:32 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48B18F8E.4070208@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808230711t2fdabb4ev448f2851c7e77222@mail.gmail.com>
	<48B156D5.4020203@t-online.de>
	<ca0f59980808240712p4decc5e7s22f94e48edf37c7b@mail.gmail.com>
	<48B1868A.8050608@nic.fi>
	<ca0f59980808240914yac8a91bo97cfea1cd893b85@mail.gmail.com>
	<48B18960.5030909@nic.fi> <48B18F8E.4070208@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Mingw support for grub2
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
X-List-Received-Date: Fri, 29 Aug 2008 19:59:37 -0000

Hi,

Committed.

BTW, I add a test in configure.ac, so that it can also work with
msys/mingw environment.

-- 
Bean


