Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbUIb-0000eV-G0
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 13:13:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbUIZ-0000eG-Kx
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:13:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbUIY-0008LP-Om
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:13:35 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:36732)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fbUIY-0008Kt-GT
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:13:34 -0400
Received: by mail-wm0-x244.google.com with SMTP id s14-v6so15135874wmc.1
	for <grub-devel@gnu.org>; Fri, 06 Jul 2018 10:13:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=JalqROYnxPqHuID7lgUbba++zQafH3T8PJnto7JbwDY=;
	b=TYKrHfvCKs9cIdIyCxc34cJdzEPclJxLeJ4GRRicGjKLKPv5tkw5DEn3Imbt8dNx5s
	zGYdhyV6BEpWUfoj6q47o1UBZzpgwNRFYAaPKwubKeY4z3+ZtvrUoAb5XXBtE4XNNioq
	lLxA+sK7enNBZKdi7uS+/EKNXka+7lJVz/VKM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=JalqROYnxPqHuID7lgUbba++zQafH3T8PJnto7JbwDY=;
	b=nbZ2N5VnyMRLP/lnbSyqVxEfJ+554x3rMT4isaOh6Skq/2YOvxPi6J+hvQVDVZywU4
	8rdBoC3evjFjrLxpMpLMnyNj8a5+C0iqb1Cstu9OOzxstGstb0XaeWNv2o/o7vLTYZHp
	n7jiaTbFjndMcQ0RZj/kEVsjTCBY15DNHsOOPdEDe6wzHqBFccg04b/H4ka09X+Jt1iB
	nYCrPcS13Okf998XbsrmkedwVFSeAdveq6l+5JaoSoUc0CUwRN0ak2Mh+P7kVa6sMsES
	oMKlSyLmmjIqgcIR7u5FtzSmEe/Y3pvPwmnq9JL/FjRePxIvw7nPnbIDOPpvWWAOIHWm
	J1HQ==
X-Gm-Message-State: APt69E2NJzS0zhYAL/0QJF6kOZlSs1lxNnXlHuQbY/YfWCOIyB5aR9qT
	N5e28FzaHRK/IDPQsx4UFWpfdOkziHQ=
X-Google-Smtp-Source: AAOMgpe+KgTZLQyXsKqa5f8tPnispOjgpBruzvGXfWdFt6Q2VrgUCo4aZieOuaciie2ajqdoPQDl8g==
X-Received: by 2002:a1c:30d2:: with SMTP id
	w201-v6mr6593184wmw.47.1530897213550; 
	Fri, 06 Jul 2018 10:13:33 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	w21-v6sm12601765wmw.29.2018.07.06.10.13.32
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 06 Jul 2018 10:13:32 -0700 (PDT)
Date: Fri, 6 Jul 2018 18:13:30 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 1/6] efi: add central copy of grub_efi_find_mmap_size
Message-ID: <20180706171330.43hpzvrnx5mbanaf@bivouac.eciton.net>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-2-leif.lindholm@linaro.org>
	<20180706150045.GM26572@olila.local.net-space.pl>
	<20180706162117.xljs52leaozqq3km@bivouac.eciton.net>
	<20180706165551.GS26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706165551.GS26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 06 Jul 2018 17:13:36 -0000

On Fri, Jul 06, 2018 at 06:55:51PM +0200, Daniel Kiper wrote:
> On Fri, Jul 06, 2018 at 05:21:17PM +0100, Leif Lindholm wrote:
> > On Fri, Jul 06, 2018 at 05:00:45PM +0200, Daniel Kiper wrote:
> > > On Wed, Jun 27, 2018 at 06:17:15PM +0100, Leif Lindholm wrote:
> > > > There are several implementations of this function in the tree.
> > > > Add a central version in grub-core/efi/mm.c.
> > >
> > > I am happy with the code itself but I am not sure why you are
> > > not replacing these "several implementations of this function"
> > > in the existing code. I would like to see a patch which does that.
> >
> > I am happy to submit further cleanup patches once this set gets in,
> > but this is a fundamental change in behaviour compared to those other
> > bits of code (which I do not exercise or use). It is also a
> > fundamental change in behaviour compared to the previous version
> > submitted. I feel a temporary duplication minimises risk of further
> > disruption.
> 
> OK, I will take this patch if you promise to fix this in separate patch
> series later. Later means weeks not years. Of course I am happy to help
> with this.

I promise to send an RFC out next week.
After that, I'll be basically offline for two weeks.

What I cannot promise is validating my patches outside of QEMU/Ovmf,
or figuring out special workarounds if it turns out this new mechanism
does not work on some (broken) UEFI implementations. If we come across
anything like that, then I would suggest we keep the duplication.

The RFC will remove all caching of the memory map, which always felt a
bit dubious to me.

/
    Leif

