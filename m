Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJJuT-0007aA-Rd
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 23:12:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJJuS-0007YQ-SF
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:12:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJJuS-0007Xn-Ad
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:12:00 -0400
Received: from [199.232.76.173] (port=45793 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJJuS-0007Xd-8R
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:12:00 -0400
Received: from ag-out-0708.google.com ([72.14.246.248]:34919)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJJuS-0002xh-2X
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:12:00 -0400
Received: by ag-out-0708.google.com with SMTP id 31so4636207agc.10
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 20:11:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=K6/u5aQTdyB8BawnjYEOSC0U8M4CGfadAf3ntk8UXa4=;
	b=FowBR4Y7f5dvFb6V9kLXucYJi1GNtmzSc0CHoB3f+AkxP1v5ejlmVT92UwhWDkQwPJ
	Ng7x5UQ6R9VGlTt8cZCK2WsGSQ1wwfe+NLac1frOEr1+854RCE64wC2WxUaSmp1Qpf2k
	nNtg/p0ZBySbUHn2zonlOAsb3YoI3b4LBltcQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=meAhxd1rnPihpWL9HK/6veOIBddneBl3GOe/9SRizfeLj8QrztPSx9/xPvdpA9h9I4
	c5XNOfIVwN6rQ5EXye0jmZpy0k1FG+heheL9v52JIahwrp34ZbZbpL+Ugt8oChZODEIy
	7ndby+NVHOIgfsgGLWqeGeOdrzzFRQ9CfmC18=
Received: by 10.110.70.5 with SMTP id s5mr686807tia.21.1216264318314;
	Wed, 16 Jul 2008 20:11:58 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 16 Jul 2008 20:11:58 -0700 (PDT)
Message-ID: <ca0f59980807162011w5bd53a4ck168f8f3aa40cbe5d@mail.gmail.com>
Date: Thu, 17 Jul 2008 11:11:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <g5jgol$6fa$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200807130354.44386.okuji@enbug.org>
	<200807152302.44888.okuji@enbug.org> <1216160633.8266.19.camel@dv>
	<200807160120.50566.okuji@enbug.org> <g5jgol$6fa$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: subversion repository structure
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
X-List-Received-Date: Thu, 17 Jul 2008 03:12:01 -0000

On Wed, Jul 16, 2008 at 8:52 AM, walt <w41ter@gmail.com> wrote:
> I was quite confused when I checked out the new svn sources because I got
> more code than I want or need.  I want only the grub2 sources and not the
> legacy grub, but I get them both anyway.
>
> For example:
>
> # ls -l ~/src/grub2
> drwxr-xr-x  8 wa1ter users 4096 2008-07-15 17:33 grub  <--- I don't need
> this
> drwxr-xr-x 24 wa1ter users 4096 2008-07-15 16:56 grub2
>
> # grep savannah ~/src/grub2/.svn/entries
> svn://svn.savannah.gnu.org/grub/trunk   <--- No mention of grub2?
> svn://svn.savannah.gnu.org/grub
>
> I got to this point after several attempts to fetch the grub2 sources,
> and now I can't remember what I did to get this far.  I'm still confused!
>
> At least there should be clear instructions somewhere telling me how to
> get sources for grub2 *only*, yes/no?

Hi,

Well, you can checkout grub2 source with:

svn checkout svn://svn.savannah.gnu.org/grub/trunk/grub2

-- 
Bean


