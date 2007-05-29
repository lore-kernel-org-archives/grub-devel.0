Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HstDK-0000ra-VA
	for mharc-grub-devel@gnu.org; Tue, 29 May 2007 00:21:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HstDI-0000lC-Iw
	for grub-devel@gnu.org; Tue, 29 May 2007 00:21:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HstDG-0000fC-Lb
	for grub-devel@gnu.org; Tue, 29 May 2007 00:21:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HstDG-0000f5-Ce
	for grub-devel@gnu.org; Tue, 29 May 2007 00:21:38 -0400
Received: from an-out-0708.google.com ([209.85.132.240])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1HstDG-0007tJ-4e
	for grub-devel@gnu.org; Tue, 29 May 2007 00:21:38 -0400
Received: by an-out-0708.google.com with SMTP id c25so445260ana
	for <grub-devel@gnu.org>; Mon, 28 May 2007 21:21:37 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=NBV4RYa046zUYbqWjlJAp/8A9bgVUNFBE40wLDIZlaKhcwwVkTdw+MU7JEC8LZ1pwuBSRyFj0tP9V2cEq6A/xfRTdi0Yb1TbMG+PHjZIms3GOSBpR5b+kd7mtlGYSwkJoci1l21CrN4OXxUd8c7H03aJ7qjBEGiWKoOA+i1m+3Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=SPwWGAGJCfgCNfpE0CurGYCunI9X9gbsNqjrXRfEHGNS2ok8jbRvsd+v4BObGLDzsZDmoq5KuC8JD6UXWgSr5kc2Hs+5PY2euSHTQmzTwnavjidhhxbyZu7cS7MRajjsuWnntKC+CXrEQcWXt7HUJZeT0IWzdlXJOEqalO1L9DY=
Received: by 10.100.32.1 with SMTP id f1mr4926809anf.1180412497100;
	Mon, 28 May 2007 21:21:37 -0700 (PDT)
Received: by 10.100.58.6 with HTTP; Mon, 28 May 2007 21:21:37 -0700 (PDT)
Message-ID: <9f50a7a00705282121v5736e301re426aabfce9ec75d@mail.gmail.com>
Date: Mon, 28 May 2007 23:21:37 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87iraesgsb.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <465322F0.5020109@freemail.gr>
	<9f50a7a00705261614w45d6fa3dt96fb96102d33a1f4@mail.gmail.com>
	<87k5uvrtdt.wl@dekkers.cx>
	<9f50a7a00705261744r51448922l5cd4bdab8eda65f7@mail.gmail.com>
	<87iraesgsb.wl@dekkers.cx>
X-detected-kernel: Linux 2.6 (newer, 2)
Cc: wuwei@freemail.gr
Subject: Re: installing on x86_64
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
X-List-Received-Date: Tue, 29 May 2007 04:21:40 -0000

Ok.. moving over to ubuntu (fiesty) it appears things do work (once
you have all the 32bit shared libs installed). Wow... I was basically
spinning my wheels for a bit there.

I don't appear to have a problem with the binaries though. I will show
what I did:

1) ./configure --program-transform-name="s/grub/grub2/" --prefix=/usr
(this will rename everything grub2 and not conflict with the current
grub install)

2) make && make install

3) grub2-install /dev/sda

I did not reboot. But It ran grub2-install ran fine (and of course all
the programs being tried, which the grub-install script uses) and it
ran and when through the process just fine. I assume based on this the
grub did install just fine (as it would have errored otherwise).


On 5/27/07, Jeroen Dekkers <jeroen@vrijschrift.org> wrote:
> At Sat, 26 May 2007 19:44:09 -0500,
> Jerone Young wrote:
> >
> > Really..exactly waht distro and gcc version are you using. There is
> > still lack for _start with compiling 32-bit binaries using gcc x86-64.
> > I'm currently been testing on Fedora Core 7 beta and I see the problem
> > consistently (though I do need to update it some). Others have
> > reported the problem in the past also. What I do need to know is how
> > you are successfully compiling it . Is your gcc version less then 4.x
> > ?
>
> I'm using Debian, both gcc 4.1 and 4.2 works. Missing _start means
> that your compiler can't generate 32-bit programs. Test this first by
> compiling a simple test program (e.g. "int main (){return 0;}") using
> -m32. That probably doesn't result in a working executable either.
>
> Jeroen Dekkers
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


