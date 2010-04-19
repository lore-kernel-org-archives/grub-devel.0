Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3nVX-0002MN-2k
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2010 05:43:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3nVU-0002JW-8K
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:43:08 -0400
Received: from [140.186.70.92] (port=58747 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3nVS-0002I5-JC
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:43:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <baishuwei@gmail.com>) id 1O3nVQ-0006nQ-9J
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:43:06 -0400
Received: from mail-iw0-f202.google.com ([209.85.223.202]:63486)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <baishuwei@gmail.com>) id 1O3nVQ-0006nJ-2I
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:43:04 -0400
Received: by iwn40 with SMTP id 40so3231293iwn.1
	for <grub-devel@gnu.org>; Mon, 19 Apr 2010 02:43:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:content-type;
	bh=o2I1bAN5KoN7TfVOzW74CzgfII4uWbDDinzWypp4RSM=;
	b=in/XLGanWtuoMVDVG3x9cxBGPfJRce/TSpg4clXASfzVL1biejDCoRH/NIOXlTRRQ2
	qEGzl1qDYb3Y91T3TeG0iQyEjk+xKZZzFhYBvpaRYs9bvbDUQzhgHcOhdjuwei0ehsqN
	2qtbNEt3J32tyQlL1mfFOGdHz2/6XyfWOgYAc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=UDcM5EJdoTuIsZmF6go2T13+t/66lcp1qxGsrayZsLVvqn6eIjiuhs7HZyhohsaWbA
	uvjW+SE16j+EiCkXjKws03mQo2uvR2T0MTbS6fKkKwBWcSmYnCpmLilu9XzKkK87vfmp
	CA4lZsscF7mq80b3xdUoDNPfBmmGPuKRiIBDs=
MIME-Version: 1.0
Received: by 10.231.183.67 with HTTP; Mon, 19 Apr 2010 02:43:02 -0700 (PDT)
In-Reply-To: <p2gd019d53c1004190145k1c6d3da9ta6f7b2ee191f53b7@mail.gmail.com>
References: <u2jf3566d61004190106od2513c63te63341d5854c5f1d@mail.gmail.com>
	<p2gd019d53c1004190145k1c6d3da9ta6f7b2ee191f53b7@mail.gmail.com>
Date: Mon, 19 Apr 2010 17:43:02 +0800
Received: by 10.231.153.149 with SMTP id k21mr1828918ibw.17.1271670182749; 
	Mon, 19 Apr 2010 02:43:02 -0700 (PDT)
Message-ID: <g2zf3566d61004190243je98d4506pc170e21d4326532@mail.gmail.com>
From: Bai Shuwei <baishuwei@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: how to compile the grub legacy on AMD64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 Apr 2010 09:43:08 -0000

On 19 April 2010 16:45, BVK Chaitanya <bvk.groups@gmail.com> wrote:
> GRUB Legacy is obsolete.
>
I know GRUB legacy is obsolete, but as my some job based on it. So i
cannot switch to grub-2 now. My host is AMD64 system, and i use the
qemu-system-i386  + ram_disk. I use grub command to test them. But
now, when i use the apt-get install grub, all changed. The grub is
removed and the grub 2.0 is installed. So i cannot test my job. So i
have to rebuild the grub v1.0. The stage1, stage2, and grub are
compiled for 32bits. But i will use the grub --device-map=.. on AMD64.
So how i compile it on my host(AMD64) and a grub (64bit) will be
generated ?

> If you are interested in learning GRUB, I would suggest to explore GRUB-2.
>
>
>
> --
> bvk.chaitanya
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Love other people, as same as love yourself!
Don't think all the time, do it by your hands!

E-Mail: baishuwei@gmail.com


