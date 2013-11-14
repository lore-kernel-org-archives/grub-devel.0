Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VguQy-0002yl-Dp
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 05:46:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39132)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VguQq-0002yZ-Fl
	for grub-devel@gnu.org; Thu, 14 Nov 2013 05:45:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VguQh-0007wg-CG
	for grub-devel@gnu.org; Thu, 14 Nov 2013 05:45:52 -0500
Received: from mail-wi0-f179.google.com ([209.85.212.179]:33709)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VguQh-0007wc-6a
	for grub-devel@gnu.org; Thu, 14 Nov 2013 05:45:43 -0500
Received: by mail-wi0-f179.google.com with SMTP id fb10so2237530wid.0
	for <grub-devel@gnu.org>; Thu, 14 Nov 2013 02:45:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=6wYwQBQdZD+n5mwTxKgTfO4j77GUqdW4Hac0WlArGuQ=;
	b=m1L13ofVhBQn3Z8K0UV35KJws2+nDvOQgQvL4MxBgWkmNvgtSRMr2ucxi0N9EWp5CU
	PMFHztHvVPvuZHLXBp2n+AnrEbOdOBQQslTL42rq8OO175L4b/ERXvilkpEvVHFyMTI6
	9lhhxBiWkhyHsu4sQFXJ7TAQSzY0DJZBZUOa99WtnzEB3gM1jPbI5DUKzJ70mk17IX/Z
	nhfqe/jLxbY5T7V4nBrRq9upgwUaV7utaLiZwNslze15ZprqirSILvsbtXRglomGDnWQ
	chuhmEcj9KPYrWTjne6KKt4iA8zccyG0KZoZ1LyVh0XMoJwLRu/tVkqaPyBCXAwjiK7+
	jDxw==
X-Gm-Message-State: ALoCoQmSZcY7/AeQ980tw4dh/7uuOb0qVhSzOo1pUT/4EdB/u3HCX6Y4SaHdQdZwsUt4busAFu0Y
X-Received: by 10.180.198.79 with SMTP id ja15mr1693772wic.36.1384425942279;
	Thu, 14 Nov 2013 02:45:42 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id fu1sm33180431wib.8.2013.11.14.02.45.40
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Thu, 14 Nov 2013 02:45:41 -0800 (PST)
Date: Thu, 14 Nov 2013 11:45:53 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: arm-uboot: misc.S:56: Error: r13 not allowed here -- `sub sp,
	fp, #4'
Message-ID: <20131114104553.GE13408@rocoto.smurfnet.nu>
References: <20131113144919.GB30137@riva.ucam.org> <528397A9.5020406@gmail.com>
	<20131113153654.GV1557@rocoto.smurfnet.nu>
	<52839E7C.2060408@gmail.com>
	<20131113160514.GX1557@rocoto.smurfnet.nu>
	<52841822.1080500@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52841822.1080500@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.179
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Nov 2013 10:45:58 -0000

On Thu, Nov 14, 2013 at 01:24:02AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> >> Hm. I'm confused. According to
> >> http://stuff.mit.edu/afs/sipb/project/egcs/src/egcs/gcc/config/arm/README-interworking:
> >> "Note that specifying -mthumb-interwork does result in slightly larger,
> >> slower code being produced.  This is why interworking support must be
> >> specifically enabled by a switch."
> > 
> > That is fairly outdated documentation (1998).
> > Yes, it was true before armv5te.
> > 
> Hm, the qemu board easiest to test uboot with is versatile pb with
> arm926 with is armv5t. So no need to worry about this. So we require at
> least armv5 and arm support. Any boards outside of those resuirement
> which it makes any sense to support?

I wouldn't have thought so, but then I'm not exactly on the
conservative side in that area. ARMv5 also includes things like the
original Sheevaplug.

/
    Leif

