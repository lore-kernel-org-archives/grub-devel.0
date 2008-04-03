Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JhKWa-0004uT-27
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2008 04:10:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JhKWX-0004sE-OA
	for grub-devel@gnu.org; Thu, 03 Apr 2008 04:10:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JhKWU-0004oj-Tn
	for grub-devel@gnu.org; Thu, 03 Apr 2008 04:10:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JhKWU-0004od-QJ
	for grub-devel@gnu.org; Thu, 03 Apr 2008 04:10:14 -0400
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JhKWU-00059u-EI
	for grub-devel@gnu.org; Thu, 03 Apr 2008 04:10:14 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1127476tia.10
	for <grub-devel@gnu.org>; Thu, 03 Apr 2008 01:10:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=+NvFL9r0orfUDVPM+7c5OlkADKut3n50MP2oYnyenlU=;
	b=MgqieOaiwzlnMJ2ubB419jimUMHGwvsoja+UfeShxFQsUR09qQHgvZkDW61VvpH/IC6DN/66PawTIZci5zfxbnDzG3VwNG1XIWLNcvOPk/gEtK1uW1dUWW5zTtdMInHpEiVhbjntMWfZEnqLCwjdVfhlwWb018H2+wg0iMHFRjg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=IGNC6EJi08TCGAyzB/uj/uFtUVpk0+hQlf+7LaVxm8PWEVs2OD2U5T/4xpF4/jjaOQjTvfHwrojrKhbqYNRISo8PNl7OYC9z+I5NLyU3ozVKkR1aDpaJewjqfmdFmiUAwT5BTM+n+P+TTOQwRmIEjYKj5DllVSaefIFeAB2tZH4=
Received: by 10.110.105.10 with SMTP id d10mr4424125tic.52.1207209807797;
	Thu, 03 Apr 2008 01:03:27 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 3 Apr 2008 01:03:27 -0700 (PDT)
Message-ID: <ca0f59980804030103k34726ec6yc12c5e3404b07a0b@mail.gmail.com>
Date: Thu, 3 Apr 2008 16:03:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47F403A7.80707@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1Ihl95-0ez6x60@fwd32.aul.t-online.de> <47F403A7.80707@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Thu, 03 Apr 2008 08:10:17 -0000

On Thu, Apr 3, 2008 at 6:07 AM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> On Tue, Oct 16, 2007, Christian Franke wrote:
>
> > I would like to contribute my Cygwin port of grub2.
> >
> >
>
>  Just for info: GRUB2 is now available as an experimental package in the
> Cygwin distribution.

Hi,

That's nice, but how do you create elf file in cygwin, use cross
compilation tools ? Also, are tools like grub-setup working in cygwin
environment ?

-- 
Bean


