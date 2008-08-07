Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR3Wq-0005h6-2r
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 07:19:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR3Wp-0005gw-1U
	for grub-devel@gnu.org; Thu, 07 Aug 2008 07:19:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR3Wm-0005gk-JR
	for grub-devel@gnu.org; Thu, 07 Aug 2008 07:19:33 -0400
Received: from [199.232.76.173] (port=49871 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR3Wm-0005gh-DC
	for grub-devel@gnu.org; Thu, 07 Aug 2008 07:19:32 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:3445)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KR3Wl-0008Ul-Vf
	for grub-devel@gnu.org; Thu, 07 Aug 2008 07:19:32 -0400
Received: by ti-out-0910.google.com with SMTP id u5so205614tia.10
	for <grub-devel@gnu.org>; Thu, 07 Aug 2008 04:19:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=VbA9b+2cRySrt7EkjbpHhi+uXWcTypqYTLgUh8xxwP8=;
	b=PdBFNJewg/K0noo/jXswncfdMP+CJLbHgsGYl+0Vlji7V5kzb1FL5idmRIQvdj6kq2
	wBQwDVrvmfTj5kD/4y/BxqqwzZEVQ03XHENYIdRY9lp7pxOxK23bJOFf03oKfKiBhIyK
	RM+lkKk742PsYIfQ8NRMBGN8x3ih/jLE+dJIA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=xoAfnEs1UjoThF2dPmqh2No2Aw2lI5IrC/83WJ4/WKjpICQ39HOTYVxsxM/0P2MFac
	GeFgoaUmN44FsJG8uUwPeeVVTOwWleRii4MQbqBsL4PfLpu2adFzThgrdXgcbN9xLn57
	cI9Qlpr1BFTwssPw55Tprea68ZKw3rbtjhhVw=
Received: by 10.110.41.17 with SMTP id o17mr770946tio.18.1218107969377;
	Thu, 07 Aug 2008 04:19:29 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 7 Aug 2008 04:19:29 -0700 (PDT)
Message-ID: <ca0f59980808070419n4500babfh4fc5a2016b4199d2@mail.gmail.com>
Date: Thu, 7 Aug 2008 19:19:29 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080807102150.GB23424@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
	<20080806113530.GA2718@thorin>
	<ca0f59980808060809q795e484arb8b1181fcc717ac4@mail.gmail.com>
	<20080806195736.GA30755@thorin>
	<ca0f59980808070105w56c4fd23uc0345c6bc2b6f8f5@mail.gmail.com>
	<20080807102150.GB23424@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Thu, 07 Aug 2008 11:19:35 -0000

On Thu, Aug 7, 2008 at 6:21 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Aug 07, 2008 at 04:05:04PM +0800, Bean wrote:
>>       * conf/i386-ieee1275.rmk (pkglib_MODULES): Add chktime.mod.
>>       (chktime_mod_SOURCES): New macro.
>>       (chktime_mod_CFLAGS): Likewise.
>>       (chktime_mod_LDFLAGS): Likewise.
>
> Uhm I'm not sure those have a PC-compatible CMOS ...

Hi,

Yes, I try it with olpc, it works.

-- 
Bean


