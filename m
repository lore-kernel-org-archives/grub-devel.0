Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K88En-0006EI-HQ
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 02:30:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K88El-0006Ds-Jn
	for grub-devel@gnu.org; Mon, 16 Jun 2008 02:30:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K88Ej-0006DE-Nw
	for grub-devel@gnu.org; Mon, 16 Jun 2008 02:30:42 -0400
Received: from [199.232.76.173] (port=54541 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K88Ej-0006DA-Il
	for grub-devel@gnu.org; Mon, 16 Jun 2008 02:30:41 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:38199)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K88Ej-0003NY-35
	for grub-devel@gnu.org; Mon, 16 Jun 2008 02:30:41 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1581354tia.10
	for <grub-devel@gnu.org>; Sun, 15 Jun 2008 23:30:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=iuxCY+Fdcg3SJ8xjk4JgIU8J6lfMk+ajDKGPaN19YJ8=;
	b=Ywo8i3g23EczF5HHfkN+QHIiKNdh5V7siYtn9EYu9Ja/QyFHlj+ZaXNTFN7ztUCotP
	cLBYPwnSSmW8bZXdFLDDi5m/yZgdX6DeCRexbxQysZe1l9mUml8C8JhKqlSxo2wSoQl4
	sVh1pY+e+DlcBAl2u6d11S6hRDagNs0mutyYg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ondMOXBx5MI3kz6ZWVZohG3oD0YmGWCBzY8DpYB6V+21HYDJ2tfnyR0+jT6P3XcIkI
	+7n2DvYOhKTcElaNxOSlcinIWk9OgmsHrTtgsCd5alvZrr02EdXKNfDPTgznCsOlumWG
	/jUwrZ5h8L3rS4MZbK5hHyT1JItHE7zjb26mk=
Received: by 10.110.15.19 with SMTP id 19mr4072947tio.42.1213597838066;
	Sun, 15 Jun 2008 23:30:38 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 15 Jun 2008 23:30:38 -0700 (PDT)
Message-ID: <ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
Date: Mon, 16 Jun 2008 14:30:38 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213576320.12833.3.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Mon, 16 Jun 2008 06:30:43 -0000

On Mon, Jun 16, 2008 at 8:32 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Sun, 2008-06-15 at 19:48 +0200, Robert Millan wrote:
>> Floppy support seems to be a constant source of trouble because it's the
>> only disk type that can't be probed for reliably without causing unacceptable
>> delays on some systems.
>>
>> How would you think about splitting it off biosdisk into a separate module?
>>
>> This will probably add some code redundancy, but it also saves a small
>> space in the typical core.img, which is a good trade-off IMHO.
>
> I'm afraid the savings are going to be tiny (if any) on the hard drive
> side, whereas the code duplication will be significant.  The floppy
> module won't have CD-ROM support, and that's it.

Hi,

The fd and hd device share many code, separating them is not a good
idea. Perhaps what we need is a way to optionally disable the floppy
device, for example, with a variable such as no_floppy.

-- 
Bean


